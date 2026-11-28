-- visuals/esp.luau

local ESP_Enabled = Visuals_ESP:AddCheckbox("ESPEnabled", {
    Text = "Enabled",
    Default = false,
})

local ESPSettings = Visuals_ESP:AddDependencyBox()

ESPSettings:SetupDependencies({
    { ESP_Enabled, true },
})


ESPSettings:AddSlider("ESPTransparency", {
    Text = "Transparency",
    Default = 0.80,
    Min = 0,
    Max = 1,
    HideMax = true,
    Rounding = 2,
})


-- Preview
task.spawn(function()
    local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
    Visuals_Preview:AddViewport("VisualPreview", {
        Object = Character,
        Camera = Instance.new("Camera"),
        Interactive = true,
        AutoFocus = true,
        Height = 200,
    })
end)


-- Script
Options.ESPTransparency:OnChanged(function(Value)
    for _, Player in Players:GetPlayers() do
        local ESPObject = ESPLibrary.Get(Player)

        if ESPObject then
            ESPObject:Transparency(Value)
        end
    end
end)

Toggles.ESPEnabled:OnChanged(function(State)
    if State then
        for _, Player in Players:GetPlayers() do
            if Player ~= LocalPlayer then
                ESPLibrary.new(Player, true)
            end
        end

        ConnectionManager:Connect("ESP_PlayerAdded", Players.PlayerAdded, function(Player)
            ESPLibrary.new(Player, true)
        end)
    else
        ESPLibrary.ReleaseAll()
        ConnectionManager:Disconnect("ESP_PlayerAdded")
    end
end)
