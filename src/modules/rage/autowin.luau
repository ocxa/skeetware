-- rage/autowin.luau

Rage_Automatic:AddToggle("AutoWin", {
    Text = "Auto Win",
    Tooltip = "Automatically wins the round.",
    Default = false,
})


-- Script
Toggles.AutoWin:OnChanged(function(State)
    ConnectionManager:Disconnect("AutoKillAll_RoundStart")

    if State then
        ConnectionManager:Connect("AutoKillAll_RoundStart", RoundEvent.RoundStart, function()
            local Success, Murderer = MM2_API:GetMurderer()
            local RoundOngoing = MM2_API:RoundOngoing()

            if Success and RoundOngoing then
                if Murderer == LocalPlayer then
                    for _, Player in pairs(Players:GetPlayers()) do
                        if Player then
                            MM2_API:MurderPlayer(Player)
                        end
                    end
                end
            end
        end)
    end
end)