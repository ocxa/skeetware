-- sheriff/weapon.luau

Sheriff_Weapon:AddButton({
    Text = "Pickup Gun",
    Func = function()
       	local _, Result = MM2_API:PickupGun()
		Library:Notify({Title = "Pickup Gun", Description = Result, Time = 2})
    end
})

Sheriff_Weapon:AddDivider()

Sheriff_Weapon:AddToggle("AutoPickupGun", {
    Text = "Auto Pickup Gun",
    Default = false,
})


-- Script
Toggles.AutoPickupGun:OnChanged(function(State)
    ConnectionManager:Disconnect("AutoPickup")

    if State then
        Library:Notify({Title = "Auto Pickup Gun", Description = "Successfully enabled automatic gun pickup.", Time = 3})
        ConnectionManager:Connect("AutoPickup", RoundEvent.GunDrop, function()
            local _, Murderer = MM2_API:GetMurderer()

            if LocalPlayer ~= Murderer then
                Library:Notify({Title = "Gun Dropped", Description = "The gun has been dropped, attempting to pick it up.", Time = 2})
                task.wait(0.05) -- Wait a bit to let it load.
                MM2_API:PickupGun()
            end
        end)
    else
        Library:Notify({Title = "Auto Pickup Gun", Description = "Successfully disabled automatic gun pickup.", Time = 3})
    end
end)
