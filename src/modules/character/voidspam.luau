-- character/voidspam.luau

Character_Body:AddToggle("Voidspam", {
    Text = "Voidspam",
    Tooltip = "Rapidly teleports you around the void, preventing players from killing you.",
    Default = false,
})


-- Script
local function GetRandomPosition()
    return Vector3.new(
        math.random(-5000, 5000),
        math.random(50, 500),
        math.random(-5000, 5000)
    )
end

local Voidspam_LastPos
Toggles.Voidspam:OnChanged(function(State)
    ConnectionManager:Disconnect("Voidspam")

    local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    local Root = Character:WaitForChild("HumanoidRootPart")
    
    if State then
        Library:Notify({Title = "Voidspam", Description = "Successfully enabled Voidspam.", Time = 3})
        Voidspam_LastPos = Root.CFrame

        ConnectionManager:Connect("Voidspam", RunService.Heartbeat, function()
            if not Character.Parent or not Root.Parent then
                ConnectionManager:Disconnect("Voidspam")
                Toggles.Voidspam:SetValue(false)

                return
            end

            Root.CFrame = CFrame.new(GetRandomPosition())
            Root.AssemblyLinearVelocity = Vector3.zero
            Root.AssemblyAngularVelocity = Vector3.zero
        end)
    else
        Library:Notify({Title = "Voidspam", Description = "Successfully disabled Voidspam.", Time = 3})

        Root.CFrame = Voidspam_LastPos
    end
end)





