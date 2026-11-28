-- main/server.luau

Main_Server:AddButton({
    Text = "Serverhop",
    Tooltip = "Makes you join a different server.",
    DoubleClick = true,
    Risky = true,
    Func = function()
        game:GetService("TeleportService"):Teleport(game.PlaceId)
    end
})

Main_Server:AddDivider("Info")
Main_Server:AddLabel(`[Ping]: {math.floor(LocalPlayer:GetNetworkPing() * 1000) .. "ms"}`)