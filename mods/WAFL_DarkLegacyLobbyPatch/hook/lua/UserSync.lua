--------------------------------------------------------------------------------
-- Lobby Limits Patch - hook de /lua/UserSync.lua (UI)
-- Recoit la liste des unites interdites au lobby AVANT les autres OnSync,
-- pour que le panneau de ResearchMode la connaisse des sa construction.
--------------------------------------------------------------------------------
do
    local LP_OnSync = OnSync
    function OnSync()
        if Sync.LobbyPatchRestricted ~= nil then
            rawset(_G, 'LobbyPatch_UIRestricted', Sync.LobbyPatchRestricted)
        end
        LP_OnSync()
    end
end
