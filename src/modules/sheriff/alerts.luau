-- sheriff/alerts.luau

Sheriff_Alerts:AddToggle("GunDropAlert", {
    Text = "Gun Drop",
    Tooltip = "Alerts you when the gun is dropped.",
    Default = false,
})

Sheriff_Alerts:AddToggle("GunPickupAlert", {
    Text = "Gun Pickup",
    Tooltip = "Alerts you when the gun is picked up.",
    Default = false,
})


-- Script
Toggles.GunDropAlert:OnChanged(function(State)
    ConnectionManager:Disconnect("GunDrop")

    if State then
        Library:Notify({Title = "Gun Drop Alerts", Description = "Alerts for gun drop have been enabled.", Time = 3})
        ConnectionManager:Connect("GunDropAlert", RoundEvent.GunDrop, function()
            Library:Notify({Title = "Gun Drop Alerts", Description = "The gun has been dropped.", Time = 2})
        end)
    else
        Library:Notify({Title = "Gun Drop Alerts", Description = "Alerts for gun drop have been disabled.", Time = 3})
    end
end)

Toggles.GunPickupAlert:OnChanged(function(State)
    ConnectionManager:Disconnect("GunGrab")

    if State then
        Library:Notify({Title = "Gun Pickup Alerts", Description = "Alerts for gun pickup have been enabled.", Time = 3})
        ConnectionManager:Connect("GunGrabAlert", RoundEvent.GunGrab, function()
            Library:Notify({Title = "Gun Grab Alerts", Description = "The gun has been picked up.", Time = 2})
        end)
    else
        Library:Notify({Title = "Gun Pickup Alerts", Description = "Alerts for gun pickup have been disabled.", Time = 3})
    end
end)



