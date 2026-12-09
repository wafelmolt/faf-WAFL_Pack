--------------------------------------------------------------------------------
-- Lobby Limits Patch - hook de /mods/researchmode/data/researches.lua
-- (fichier lu par la sim ET par l'UI de ResearchMode)
--
-- QoL : les recherches qui ne servent a rien a cause des restrictions du
-- lobby disparaissent du panneau. Regle "a)" : une recherche n'est cachee
-- que si TOUTES les unites qu'elle concerne sont interdites.
--   * recherche d'unite (U_<id>)        -> cachee si l'unite est interdite
--   * buffs LAND / AIR / NAVY (+ veteran) -> caches si toutes les unites
--     mobiles constructibles du domaine (hors ingenieurs/ACU) sont interdites
--   * SUPPORT avec liste d'unites (ab.units) -> cachee si toutes sont interdites
--   * les paliers T2/T3 restent : ils ouvrent aussi les ameliorations d'ACU
--     et les capacites.
-- Les recherches cachees passent par le systeme "desactive au lobby" de
-- ResearchMode (OPT.off) : refusees par Enqueue, ignorees par l'IA,
-- masquees dans le panneau et les templates.
--------------------------------------------------------------------------------
do
    local OFF_KEY = 'LobbyPatch_Off'

    local function IsRestricted(id)
        if type(id) ~= 'string' then return false end
        local f = rawget(_G, 'LobbyPatch_IsRestricted')        -- cote sim
        if f then return f(id) end
        local set = rawget(_G, 'LobbyPatch_UIRestricted')       -- cote UI (Sync)
        return set ~= nil and set[string.lower(id)] == true
    end

    -- Meme regle que ResearchMode : produite par une usine ou un ingenieur
    local function Buildable(bp)
        local cats = bp.Categories
        if cats == nil then return false end
        for i = 1, table.getn(cats) do
            local c = tostring(cats[i])
            if string.sub(c, 1, 7) == 'BUILTBY'
               and (string.find(c, 'FACTORY', 1, true) or string.find(c, 'ENGINEER', 1, true)) then
                return true
            end
        end
        return false
    end

    -- Produite UNIQUEMENT par des usines (aucun BUILTBY*ENGINEER)
    local function FactoryOnly(bp)
        local cats = bp.Categories
        if cats == nil then return false end
        local factory = false
        for i = 1, table.getn(cats) do
            local c = tostring(cats[i])
            if string.sub(c, 1, 7) == 'BUILTBY' then
                if string.find(c, 'ENGINEER', 1, true) then return false end
                if string.find(c, 'FACTORY', 1, true) then factory = true end
            end
        end
        return factory
    end

    -- Domaine d'une unite, meme regle que ResearchMode (apply.lua DomainOf)
    local function DomainOfHash(h)
        if h.COMMAND or h.STRUCTURE then return nil end
        if h.AIR then return 'AIR' end
        if h.NAVAL then return 'NAVY' end
        return 'LAND'
    end

    -- Usines du domaine (T1 constructible + T2/T3 par amelioration)
    local factoryCat = { LAND = 'LAND', AIR = 'AIR', NAVY = 'NAVAL' }
    local function FactoriesAllRestricted(domain)
        local any = false
        for _, bp in __blueprints do
            local id = bp.BlueprintId
            local h = bp.CategoriesHash
            if type(id) == 'string' and h ~= nil and h.STRUCTURE and h.FACTORY
               and h[factoryCat[domain]] and not h.INSIGNIFICANT then
                any = true
                if not IsRestricted(id) then return false end
            end
        end
        return any
    end

    -- Unite de renseignement sans arme (sonar T3, eclaireurs...) : les buffs
    -- d'attaque/defense/mobilite ne la concernent pas vraiment.
    -- Arme "reelle" : ni arme de mort (explosion a la destruction), ni factice
    local function RealWeapon(w)
        if type(w) ~= 'table' or w.DummyWeapon then return false end
        local label = string.lower(tostring(w.Label or ''))
        if string.find(label, 'death', 1, true) then return false end
        if w.WeaponCategory == 'Death' then return false end
        return true
    end

    local function UnarmedIntel(bp, h)
        if h.MOBILESONAR then return true end   -- sonars T3 : toujours exclus
        if not (h.INTELLIGENCE or h.SCOUT) then return false end
        if bp.Weapon == nil then return true end
        for i = 1, table.getn(bp.Weapon) do
            if RealWeapon(bp.Weapon[i]) then return false end
        end
        return true
    end

    -- true si plus aucune unite du domaine n'est obtenable
    local function DomainFullyRestricted(domain)
        local noFactory = FactoriesAllRestricted(domain)
        local any, blockers, seen = false, {}, {}
        for _, bp in __blueprints do
            local id = bp.BlueprintId
            local h = bp.CategoriesHash
            if type(id) == 'string' and not seen[id] and h ~= nil and h.MOBILE
               and DomainOfHash(h) == domain
               and not h.ENGINEER and not h.SUBCOMMANDER
               and not h.INSIGNIFICANT and not h.DUMMYUNIT
               and not UnarmedIntel(bp, h) and Buildable(bp) then
                seen[id] = true
                any = true
                local gone = IsRestricted(id) or (noFactory and FactoryOnly(bp))
                if not gone and table.getn(blockers) < 10 then
                    table.insert(blockers, id)
                end
            end
        end
        if not any then return false end
        if table.getn(blockers) > 0 then
            LOG('[LobbyPatch] ResearchMode : buffs ' .. domain .. ' visibles, unites encore obtenables : '
                .. table.concat(blockers, ', '))
            return false
        end
        return true
    end

    -- 1) Recherches d'unites : la liste est filtree pour la sim et pour l'UI
    local LP_CollectModUnits = CollectModUnits
    function CollectModUnits()
        local list = LP_CollectModUnits()
        local out, hidden = {}, 0
        for i = 1, table.getn(list) do
            if IsRestricted(list[i].id) then
                hidden = hidden + 1
            else
                table.insert(out, list[i])
            end
        end
        if hidden > 0 then
            LOG('[LobbyPatch] ResearchMode : ' .. hidden .. ' recherche(s) d\'unite cachee(s) (restrictions du lobby)')
        end
        return out
    end

    -- 2) Buffs et capacites : cote sim uniquement (le panneau recoit OPT.off)
    -- rawget : cote UI, lire un global inexistant declencherait le
    -- garde "strict globals"
    local SI = rawget(_G, 'ScenarioInfo')
    if rawget(_G, 'LobbyPatch_IsRestricted') ~= nil and SI ~= nil
       and SI.Options ~= nil then
        local ScenarioInfo = SI
        local domainOff = {}
        for _, key in { 'LAND', 'AIR', 'NAVY' } do
            domainOff[key] = DomainFullyRestricted(key)
        end

        local hidden = {}
        for i = 1, table.getn(RESEARCH) do
            local def = RESEARCH[i]
            local cls = def.classes and def.classes[1]
            local hide = false
            if cls and domainOff[cls] then
                hide = true
            elseif def.ab ~= nil and type(def.ab.units) == 'table'
                   and table.getn(def.ab.units) > 0 then
                hide = true
                for j = 1, table.getn(def.ab.units) do
                    if not IsRestricted(def.ab.units[j]) then
                        hide = false
                        break
                    end
                end
            end
            if hide then
                LOBBY_GROUPS[def.id] = OFF_KEY
                table.insert(hidden, def.id)
            end
        end

        if table.getn(hidden) > 0 then
            ScenarioInfo.Options[OFF_KEY] = 'disabled'
            LOG('[LobbyPatch] ResearchMode : recherches cachees : ' .. table.concat(hidden, ', '))
        end
    end
end
