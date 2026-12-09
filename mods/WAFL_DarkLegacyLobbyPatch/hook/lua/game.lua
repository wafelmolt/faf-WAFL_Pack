--------------------------------------------------------------------------------
-- Lobby Limits Patch - hook de /lua/game.lua
-- ResearchMode appelle GAME.RemoveRestriction(cats, army) quand une recherche
-- est terminee. On le laisse faire, puis on remet les restrictions du lobby
-- pour qu'une unite interdite au lobby le reste meme une fois recherchee.
-- (Inactif cote UI et hors skirmish : la variable n'existe pas.)
--------------------------------------------------------------------------------
do
    local LP_RemoveRestriction = RemoveRestriction
    function RemoveRestriction(cats, army)
        LP_RemoveRestriction(cats, army)
        local lobby = rawget(_G, 'LobbyPatch_RestrictionsCat')
        if lobby then
            AddRestriction(lobby)
        end
    end
end
