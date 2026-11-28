-- rage/kill-targets.luau

Rage_Automatic:AddToggle("AutoKillTargets", {
    Text = "Kill Targets",
    Tooltip = "Automatically kills all selected targets when murderer.",
    Default = false,
})


-- Script
Toggles.AutoKillTargets:OnChanged(function(State)
    ConnectionManager:Disconnect("AutoKillTargets")

    if State then
        ConnectionManager:Connect("AutoKillTargets", RoundEvent.RoundStart, function()
            local Success, Murderer = MM2_API:GetMurderer()
            local RoundOngoing = MM2_API:RoundOngoing()

            if Success and RoundOngoing then
                if Murderer == LocalPlayer then
                    for _, Player in pairs(Options.RageTargets.Values) do
                        if Player then
                            MM2_API:MurderPlayer(Player)
                        end
                    end
                end
            end
        end)
    end
end)