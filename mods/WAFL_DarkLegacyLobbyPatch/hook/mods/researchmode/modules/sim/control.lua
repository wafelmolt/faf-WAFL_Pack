--------------------------------------------------------------------------------
-- Lobby Limits Patch - hook de /mods/researchmode/modules/sim/control.lua
-- Le filtre d'ordres de ResearchMode (hook/lua/sim/Unit.lua) bloque les
-- ordres de construction de l'IA AVANT le moteur via BuildLocked. On y ajoute
-- les unites interdites au lobby : l'IA ne boucle pas sur des ordres refuses
-- pour des unites qui ne sont plus dans l'arbre de recherche.
--------------------------------------------------------------------------------
do
    local LP_BuildLocked = BuildLocked
    function BuildLocked(army, bpId)
        local f = rawget(_G, 'LobbyPatch_IsRestricted')
        if f ~= nil and type(bpId) == 'string' and f(bpId) then
            return true
        end
        return LP_BuildLocked(army, bpId)
    end

    -- la table publique a ete construite avant ce hook : on la met a jour
    local M = rawget(_G, 'RSR_Control')
    if type(M) == 'table' then
        M.BuildLocked = BuildLocked
    end
end
