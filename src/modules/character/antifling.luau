-- character/antifling.luau

Character_Body:AddToggle("Antifling", {
    Text = "Antifling",
    Default = false,
})


-- Script

-- helper functioin
local function CanCollide(State: boolean)
    for i, Player in pairs(Players:GetPlayers()) do
        local Character = Player.Character

        if Player ~= LocalPlayer and Character then
            for _, Part in pairs(Character:GetDescendants()) do
                if Part:IsA("BasePart") then
                    Part.CanCollide = State
                end
            end
        end
    end
end

Toggles.Antifling:OnChanged(function(State)
    ConnectionManager:Disconnect("AntiFling")

    if not State then
        CanCollide(true)
        return
    end

    ConnectionManager:Connect("AntiFling", RunService.Stepped, function()
        CanCollide(false)
    end)
end)