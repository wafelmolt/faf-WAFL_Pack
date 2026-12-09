--------------------------------------------------------------------------------
-- Lobby Limits Patch (Dark Legacy + ResearchMode) - v2
-- Hook de /lua/simInit.lua : ce code est ajoute a la fin du simInit de FAF.
--
-- Fait respecter :
--   * les restrictions d'unites du lobby (ScenarioInfo.BuildRestrictions)
--   * le cap d'unites du lobby (ScenarioInfo.Options.UnitCap)
--
-- Cas connus :
--   * DarkLegacy/hook/lua/simInit.lua met le cap a 1 000 000 -> ramene au lobby
--   * researchmode/modules/sim/control.lua debloque via RemoveBuildRestriction
--     + GAME.RemoveRestriction -> les restrictions du lobby sont reappliquees
--   * researchmode/modules/sim/abilities.lua fait spawn des unites de capacite
--     entre SetIgnoreArmyUnitCap(true/false) -> laissees passer
--------------------------------------------------------------------------------
do
    local CFG = {
        SkirmishOnly        = true,  -- ne rien toucher en coop/campagne
        EnforceRestrictions = true,  -- re-appliquer les restrictions du lobby
        EnforceUnitCap      = true,  -- cap max = cap du lobby (+ partage allie FAF)
        BlockScriptedSpawns = true,  -- bloquer les unites creees par script si interdites / cap plein
        WatchdogTicks       = 20,    -- verification toutes les 2 s (10 ticks = 1 s)
        Debug               = false, -- logs detailles

        -- unites qu'on laisse toujours apparaitre par script (effets, leurres...)
        SpawnWhitelist = {
            xea0004 = true,  -- dummy de vision (FAF / ResearchMode)
            rmeye01 = true,  -- oeil ResearchMode
            uel0101 = true,  -- utilise par ResearchMode pour une explosion (abilities.lua:962)
        },
    }

    local PREFIX = '[LobbyPatch] '
    local active = false
    local baseCap = {}        -- cap du lobby par armee
    local ignoreCap = {}      -- armee -> nb de verifications depuis SetIgnoreArmyUnitCap(true)
    local restrictedSet = nil -- [bpid] = true, calcule une fois au debut

    local _AddBuildRestriction    = AddBuildRestriction
    local _RemoveBuildRestriction = RemoveBuildRestriction
    local _SetArmyUnitCap         = SetArmyUnitCap
    local _SetIgnoreArmyUnitCap   = SetIgnoreArmyUnitCap
    local _CreateUnitHPR          = CreateUnitHPR
    local _CreateUnit             = CreateUnit

    local function dbg(msg)
        if CFG.Debug then LOG(PREFIX .. msg) end
    end

    local function ArmyIndex(army)
        if type(army) == 'number' then return army end
        local brain = GetArmyBrain(army)
        return brain and brain:GetArmyIndex()
    end

    local function LobbyRestrictions()
        return CFG.EnforceRestrictions and ScenarioInfo.BuildRestrictions
    end

    local function RestrictionsEnabled()
        if not CFG.EnforceRestrictions or not ScenarioInfo.BuildRestrictions then
            return false
        end
        if CFG.SkirmishOnly and ScenarioInfo.type ~= 'skirmish' then
            return false
        end
        return true
    end

    -- Liste fixe des unites interdites au lobby (independante de ce que les
    -- mods font ensuite aux tables de game.lua).
    local function BuildRestrictedSet()
        restrictedSet = {}
        local r = ScenarioInfo.BuildRestrictions
        if not r then return end
        local ok, list = pcall(EntityCategoryGetUnitList, r)
        if ok and list then
            for _, id in list do
                restrictedSet[string.lower(id)] = true
            end
            return
        end
        -- repli : test blueprint par blueprint
        for _, bp in __blueprints do
            local id = bp.BlueprintId
            if type(id) == 'string' and bp.CategoriesHash then
                local ok2, inside = pcall(EntityCategoryContains, r, id)
                if ok2 and inside then
                    restrictedSet[string.lower(id)] = true
                end
            end
        end
    end

    -- Utilise aussi par les hooks ResearchMode (recherches cachees, ordres IA).
    -- Calcul paresseux : appelable des SetupSession, avant BeginSession.
    rawset(_G, 'LobbyPatch_IsRestricted', function(bpId)
        if type(bpId) ~= 'string' or not RestrictionsEnabled() then
            return false
        end
        if restrictedSet == nil then BuildRestrictedSet() end
        return restrictedSet[string.lower(bpId)] or false
    end)
    local LobbyPatch_IsRestricted = rawget(_G, 'LobbyPatch_IsRestricted')

    -- envoie la liste a l'UI (panneau de recherche)
    local function PublishToUI()
        if RestrictionsEnabled() then
            if restrictedSet == nil then BuildRestrictedSet() end
            Sync.LobbyPatchRestricted = restrictedSet
        end
    end

    -- Cap max autorise : cap du lobby + part des allies MORTS (FAF partage le
    -- cap d'un allie mort entre les allies vivants, sauf option "none").
    local function CapBound(i)
        local bound = baseCap[i] or 0
        local share = ScenarioInfo.Options.ShareUnitCap
        if share == 'none' then return bound end

        local dead, alive = 0, 0
        for j, cap in pairs(baseCap) do
            if j == i or IsAlly(i, j) then
                local brain = ArmyBrains[j]
                if brain and brain:IsDefeated() then
                    dead = dead + cap
                else
                    alive = alive + 1
                end
            end
        end
        if alive > 0 and dead > 0 then
            bound = bound + math.ceil(dead / alive)
        end
        return bound
    end

    ----------------------------------------------------------------------------
    -- Restrictions (cote moteur)
    ----------------------------------------------------------------------------
    RemoveBuildRestriction = function(army, cats)
        _RemoveBuildRestriction(army, cats)
        local r = active and LobbyRestrictions()
        if r then
            _AddBuildRestriction(army, r)
            dbg('RemoveBuildRestriction : restrictions du lobby reappliquees (armee ' .. tostring(army) .. ')')
        end
    end

    ----------------------------------------------------------------------------
    -- Cap d'unites
    ----------------------------------------------------------------------------
    SetArmyUnitCap = function(army, cap)
        local i = ArmyIndex(army)
        if active and CFG.EnforceUnitCap and i and baseCap[i] then
            local bound = CapBound(i)
            if cap > bound then
                dbg('SetArmyUnitCap(' .. tostring(cap) .. ') ramene a ' .. bound)
                cap = bound
            end
        end
        return _SetArmyUnitCap(army, cap)
    end

    SetIgnoreArmyUnitCap = function(army, flag)
        local i = ArmyIndex(army)
        if i then
            if flag then ignoreCap[i] = 0 else ignoreCap[i] = nil end
        end
        return _SetIgnoreArmyUnitCap(army, flag)
    end

    ----------------------------------------------------------------------------
    -- Unites creees par script
    ----------------------------------------------------------------------------
    local function SpawnAllowed(bpId, army)
        if not (active and CFG.BlockScriptedSpawns) then return true end
        if type(bpId) ~= 'string' then return true end

        local id = string.lower(bpId)
        if CFG.SpawnWhitelist[id] then return true end

        local bp = __blueprints[id]
        local i = ArmyIndex(army)
        if not bp or not i then return true end

        local h = bp.CategoriesHash or {}
        if h.COMMAND or h.INSIGNIFICANT or h.DUMMYUNIT then return true end

        -- spawn encadre par SetIgnoreArmyUnitCap(true/false) = capacite
        -- ResearchMode ou transfert FAF : on laisse passer.
        if ignoreCap[i] then return true end

        if LobbyPatch_IsRestricted(id) then
            WARN(PREFIX .. 'spawn bloque (unite restreinte au lobby) : ' .. id)
            return false
        end

        if CFG.EnforceUnitCap then
            local cost = (bp.General and bp.General.CapCost) or 1
            if cost > 0 and GetArmyUnitCostTotal(i) + cost > GetArmyUnitCap(i) then
                dbg('spawn bloque (cap atteint) : ' .. id .. ' armee ' .. i)
                return false
            end
        end
        return true
    end

    CreateUnitHPR = function(bp, army, x, y, z, pitch, yaw, roll)
        if not SpawnAllowed(bp, army) then return nil end
        return _CreateUnitHPR(bp, army, x, y, z, pitch, yaw, roll)
    end

    CreateUnit = function(bp, army, tx, ty, tz, qx, qy, qz, qw, layer)
        if not SpawnAllowed(bp, army) then return nil end
        return _CreateUnit(bp, army, tx, ty, tz, qx, qy, qz, qw, layer)
    end

    ----------------------------------------------------------------------------
    -- Verification periodique (rattrape les copies locales des fonctions moteur
    -- et le cap 1 000 000 de Dark Legacy, y compris apres la mort d'une armee)
    ----------------------------------------------------------------------------
    local function Watchdog()
        local pass = 0
        while true do
            WaitTicks(CFG.WatchdogTicks)
            pass = pass + 1
            if pass <= 3 then PublishToUI() end
            local r = LobbyRestrictions()
            for i, brain in ArmyBrains do
                if not brain:IsDefeated() then
                    if r then
                        _AddBuildRestriction(i, r)
                    end
                    if CFG.EnforceUnitCap and baseCap[i] then
                        local bound = CapBound(i)
                        if GetArmyUnitCap(i) > bound then
                            dbg('cap de l\'armee ' .. i .. ' ramene a ' .. bound)
                            _SetArmyUnitCap(i, bound)
                        end
                        local age = ignoreCap[i]
                        if age and age < 2 then
                            ignoreCap[i] = age + 1
                        else
                            ignoreCap[i] = nil
                            _SetIgnoreArmyUnitCap(i, false)
                        end
                    end
                end
            end
        end
    end

    ----------------------------------------------------------------------------
    -- Activation
    ----------------------------------------------------------------------------
    local LP_OldBeginSession = BeginSession
    function BeginSession()
        LP_OldBeginSession()

        if CFG.SkirmishOnly and ScenarioInfo.type ~= 'skirmish' then
            LOG(PREFIX .. 'partie non-skirmish, patch inactif')
            return
        end

        -- cap de reference = valeur du lobby (et pas GetArmyUnitCap, que
        -- Dark Legacy a peut-etre deja passe a 1 000 000)
        local lobbyCap = tonumber(ScenarioInfo.Options.UnitCap)
        for i, brain in ArmyBrains do
            baseCap[i] = lobbyCap or GetArmyUnitCap(i)
        end

        BuildRestrictedSet()
        PublishToUI()
        if LobbyRestrictions() then
            -- lu par le hook de /lua/game.lua (RemoveRestriction de ResearchMode)
            rawset(_G, 'LobbyPatch_RestrictionsCat', ScenarioInfo.BuildRestrictions)
        end

        active = true
        LOG(PREFIX .. 'actif - cap lobby : ' .. tostring(lobbyCap)
            .. ', restrictions : ' .. tostring(ScenarioInfo.BuildRestrictions ~= nil))

        -- application immediate
        for i, brain in ArmyBrains do
            if CFG.EnforceUnitCap and GetArmyUnitCap(i) > CapBound(i) then
                _SetArmyUnitCap(i, CapBound(i))
            end
        end
        ForkThread(Watchdog)
    end
end
