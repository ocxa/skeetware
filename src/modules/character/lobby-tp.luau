-- character/lobby-tp.luau

Character_Teleport:AddButton({
    Text = "Teleport to Lobby",
    Tooltip = "Teleports you to the lobby.",
    Func = function()
    	local Success, Lobby = MM2_API:GetLobby()

        if Success then
            local LobbySpawns = Lobby:WaitForChild("Spawns")
            MM2_API:GotoPosition(LobbySpawns:GetChildren()[1].CFrame)

            Library:Notify({Title = "Teleport to Lobby", Description = "Successfully teleported to the lobby.", Time = 2})
        else
            Library:Notify({Title = "Teleport to Lobby", Description = NotificationMessages.TeleportFailed, Time = 2})
        end
    end
})

