--------------------------------------------------------------------------------
-- Lobby Limits Patch - hook de /mods/DarkLegacyAI/lua/AI/M28Engineer.lua
--
-- M28 (et donc DLAI) ne lit pas les options IA du lobby
-- LandExpansionsAllowed / NavalExpansionsAllowed. On les applique au point
-- par lequel passe tout choix d'emplacement d'un ingenieur IA :
-- GetBlueprintAndLocationToBuild. Refus = (blueprint, nil), soit la reponse
-- normale "pas d'emplacement trouve", deja geree par M28.
--
--   * expansion terrestre = zone terrestre (hors zone de depart) contenant
--     au moins une usine terrestre ou aerienne de l'IA
--   * expansion navale    = zone d'eau contenant au moins une usine navale
--   * construire dans une zone deja occupee reste toujours permis
--------------------------------------------------------------------------------
do
    local LP_Map = import('/mods/DarkLegacyAI/lua/AI/M28Map.lua')
    local LP_Original = GetBlueprintAndLocationToBuild

    local RESERVE_SECONDS = 90  -- une zone acceptee est reservee le temps que l'usine sorte de terre
    local reserved = {}         -- [armee] = { [cle de zone] = heure d'expiration }
    local warned = {}           -- [armee .. type] = true (un seul log par IA et par type)

    local function Limit(optionName)
        local o = ScenarioInfo.Options
        return o and tonumber(o[optionName])
    end

    local function LandKey(pos)
        if pos == nil then return nil end
        local p, z = LP_Map.GetPlateauAndLandZoneReferenceFromPosition(pos)
        if p and z then return 'L' .. p .. '_' .. z end
        return nil
    end

    local function WaterKey(pos)
        if pos == nil then return nil end
        local wz = LP_Map.GetWaterZoneFromPosition(pos)
        if wz then return 'W' .. wz end
        return nil
    end

    -- zones d'expansion deja utilisees (usines existantes ou en construction
    -- + zones reservees recemment)
    local function ExpansionsInUse(aiBrain, naval, startKey)
        local used, n = {}, 0
        local cat
        if naval then
            cat = categories.STRUCTURE * categories.FACTORY * categories.NAVAL
        else
            cat = categories.STRUCTURE * categories.FACTORY * (categories.LAND + categories.AIR) - categories.NAVAL
        end
        local units = aiBrain:GetListOfUnits(cat, false, false) or {}
        for _, u in units do
            if not u.Dead then
                local k
                if naval then k = WaterKey(u:GetPosition()) else k = LandKey(u:GetPosition()) end
                if k and k ~= startKey and not used[k] then
                    used[k] = true
                    n = n + 1
                end
            end
        end

        local res = reserved[aiBrain:GetArmyIndex()]
        if res then
            local now = GetGameTimeSeconds()
            local prefix = naval and 'W' or 'L'
            for k, t in res do
                if t < now then
                    res[k] = nil
                elseif string.sub(k, 1, 1) == prefix and k ~= startKey and not used[k] then
                    used[k] = true
                    n = n + 1
                end
            end
        end
        return used, n
    end

    -- true = refuser cet emplacement
    local function ShouldRefuse(aiBrain, sBP, tLoc)
        local bp = __blueprints[string.lower(sBP)]
        local h = bp and bp.CategoriesHash
        if not (h and h.FACTORY and h.STRUCTURE) then return false end

        local naval = h.NAVAL and true or false
        local limit = Limit(naval and 'NavalExpansionsAllowed' or 'LandExpansionsAllowed')
        if not limit then return false end

        local startKey = nil
        if not naval then
            startKey = LandKey(LP_Map.GetPlayerStartPosition(aiBrain))
        end
        local key
        if naval then key = WaterKey(tLoc) else key = LandKey(tLoc) end
        if key == nil or key == startKey then return false end

        local used, n = ExpansionsInUse(aiBrain, naval, startKey)
        if used[key] then return false end   -- zone deja a nous : OK

        local army = aiBrain:GetArmyIndex()
        if n >= limit then
            local wk = army .. (naval and 'N' or 'L')
            if not warned[wk] then
                warned[wk] = true
                LOG('[LobbyPatch] IA ' .. tostring(aiBrain.Nickname) .. ' : limite d\'expansions '
                    .. (naval and 'navales' or 'terrestres') .. ' atteinte (' .. limit .. ')')
            end
            return true
        end

        reserved[army] = reserved[army] or {}
        reserved[army][key] = GetGameTimeSeconds() + RESERVE_SECONDS
        return false
    end

    function GetBlueprintAndLocationToBuild(aiBrain, oEngineer, iOptionalEngineerAction, iCategoryToBuild,
            iMaxAreaToSearch, iCatToBuildBy, tAlternativePositionToLookFrom, bNotYetUsedLookForQueuedBuildings,
            oUnitToBuildBy, iOptionalCategoryForStructureToBuild, bBuildCheapestStructure, tLZData, tLZTeamData,
            bCalledFromGetBestLocation, sBlueprintOverride)
        local sBP, tLoc = LP_Original(aiBrain, oEngineer, iOptionalEngineerAction, iCategoryToBuild,
            iMaxAreaToSearch, iCatToBuildBy, tAlternativePositionToLookFrom, bNotYetUsedLookForQueuedBuildings,
            oUnitToBuildBy, iOptionalCategoryForStructureToBuild, bBuildCheapestStructure, tLZData, tLZTeamData,
            bCalledFromGetBestLocation, sBlueprintOverride)

        if sBP and tLoc and aiBrain then
            -- jamais d'erreur dans l'IA a cause du patch
            local ok, refuse = pcall(ShouldRefuse, aiBrain, sBP, tLoc)
            if ok and refuse then
                return sBP, nil
            end
        end
        return sBP, tLoc
    end
end
