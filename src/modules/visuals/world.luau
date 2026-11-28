-- visuals/world.luau

Visuals_World:AddSlider("PlayerFOV", {
    Text = "Field of View",
    Default = 70,
    Min = 30,
    Max = 120,
    Suffix = "°",
})


-- Script
Options.PlayerFOV:OnChanged(function(Value)
    workspace.CurrentCamera.FieldOfView = Value
end)