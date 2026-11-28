-- character/spinbot.luau

Character_Movement:AddToggle("Spinbot", {
    Text = "Spinbot",
    Default = false,
})



-- Script

Toggles.Spinbot:OnChanged(function(State)
    ConnectionManager:Disconnect("Spinbot")

    if not State then
        for Index, Object in pairs(LocalPlayer.Character.HumanoidRootPart:GetChildren()) do
            if Object.Name == "Spinning" then
                Object:Destroy()
            end
        end
    elseif State then
        local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
        local HRP = Character:WaitForChild("HumanoidRootPart")
        local Spin = Instance.new("BodyAngularVelocity")

        Spin.Parent = HRP
        Spin.Name = "Spinning"
        Spin.MaxTorque = Vector3.new(0, math.huge, 0)
        Spin.AngularVelocity = Vector3.new(0, 30, 0)

        ConnectionManager:Connect("Spinbot", LocalPlayer.CharacterAdded, function(Character)
            local HRP = Character:WaitForChild("HumanoidRootPart", 5)
            local Spin = Instance.new("BodyAngularVelocity")

            Spin.Parent = HRP
            Spin.Name = "Spinning"
            Spin.MaxTorque = Vector3.new(0, math.huge, 0)
            Spin.AngularVelocity = Vector3.new(0, 30, 0)
        end)
    end
end)