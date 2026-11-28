-- sheriff/triggerbot.luau

local Triggerbot_Main = Sheriff_Triggerbot:AddTab("Triggerbot")
local Triggerbot_Settings = Sheriff_Triggerbot:AddTab("Settings")

Triggerbot_Main:AddToggle("ToggleTriggerbot", {
    Text = "Triggerbot",
    Tooltip = "Automatically fires the gun when your crosshair is positioned over them.",
    Default = false,
})

Triggerbot_Settings:AddDropdown("TriggerbotMethod", {
    Text = "Firing Method",
    Tooltip = "Determines how triggerbot fires the gun. Blatant prioritizes accuracy, whilst Legit is less noticeable.",
    Values = { "Legit", "Blatant" },
    Default = 1,
    Multi = false,
})

Triggerbot_Settings:AddDropdown("TriggerbotTargets", {
    Text = "Targets",
    Tooltip = "Roles in which Triggerbot will attempt to shoot.",
    Disabled = true,
    Values = { Murderer = "Murderer", Innocent = "Innocent" },
    Default = "Murderer",
    Multi = true,
})

Triggerbot_Settings:AddSlider("TriggerbotDelay", {
    Text = "Shot Delay",
    Tooltip = "The delay between hovering over a player, and a shot being fired.",
    Default = 0,
    Min = 0,
    Max = 1.5,
    Rounding = 2,
})


-- Script
Toggles.ToggleTriggerbot:OnChanged(function(State)
    ConnectionManager:Disconnect("TriggerBot")

    if State then
        Library:Notify({Title = "Trigger Bot", Description = "Successfully enabled Trigger Bot.", Time = 3})
        local Mouse = LocalPlayer:GetMouse()
        local Debounce = false
        
        ConnectionManager:Connect("TriggerBot", Mouse.Move, function()
            local Hit = Mouse.Target

            if not Mouse or not Hit then 
                return 
            end

            local Character = Hit:FindFirstAncestorOfClass("Model")
            local PlayerHit = Character and Players:GetPlayerFromCharacter(Character)

            if PlayerHit and PlayerHit ~= LocalPlayer then
                -- TODO: make targeting classes
                -- local SelectedRoles = Options.TriggerbotTargets.Value
                -- local Valid = false

                -- if SelectedRoles.Innocent then
                -- end

                local Success, Murderer = MM2_API:GetMurderer()
                if Success and Murderer == PlayerHit then
                    local IsLegit = false

                    if Options.TriggerbotMethod and Options.TriggerbotMethod.Value == "Legit" then
                        IsLegit = true
                    end

                    if Options.TriggerbotDelay then
                        task.wait(Options.TriggerbotDelay.Value)
                    end

                    local ShootSuccess = MM2_API:ShootPlayer(PlayerHit, IsLegit) -- bool for legit
                    
                    if not Debounce and ShootSuccess then
                        Debounce = true
                        Library:Notify({Title = "Trigger Bot", Description = `Attempted to shoot {PlayerHit.Name}.`, Time = 2})

                        task.delay(2, function()
                            Debounce = false
                        end)
                    end
                end
            end
        end)
    else
        Library:Notify({Title = "Trigger Bot", Description = "Successfully disabled Trigger Bot.", Time = 3})
    end
end)
