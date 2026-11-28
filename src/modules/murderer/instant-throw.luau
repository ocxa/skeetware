-- murderer/instant-throw.luau


Murderer_Utility:AddToggle("InstantThrow", {
    Text = "Instant Throw",
    Tooltip = "Bypasses the knifes long wind-up prior to throwing.",
    Default = false,
})



Toggles.InstantThrow:OnChanged(function(State)
    ConnectionManager:Disconnect("InstantThrow")

    if not State then
        return
    end

    ConnectionManager:Connect("InstantThrow", UserInputService.InputBegan, function(Input, ProcessedEvent)
        if ProcessedEvent then return end

        if Input.KeyCode == Enum.KeyCode.E then
            local Knife = MM2_API:Equip(true)
            if not Knife then return end

            local Events = Knife.Events
            pcall(function()
                local CursorPos = WeaponService:GetMouseTargetCFrame()
                Events.KnifeThrown:FireServer(Knife.Handle.CFrame, CursorPos)
            end)
        end
    end)
end)