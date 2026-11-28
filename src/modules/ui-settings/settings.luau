-- ui-settings/settings.luau

local function OnUnload()
    for Index, Object in pairs(LocalPlayer.Character.HumanoidRootPart:GetChildren()) do
        if Object.Name == "Spinning" then
            Object:Destroy()
        end
    end

    ConnectionManager:DisconnectAll() 
    ESPLibrary:ReleaseAll()

    workspace.CurrentCamera.FieldOfView = 70
end


UI_Settings:AddButton("Unload", function()
    OnUnload()
    
    Library:Unload()
end)

UI_Settings:AddDivider()

UI_Settings:AddCheckbox("Crosshair", {
    Text = "Toggle Custom Crosshair",
    Default = true,
    Callback = function(State)
        Library.ShowCustomCursor = State
    end
})

