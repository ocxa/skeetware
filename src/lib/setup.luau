-- setup.luau
-- Defining library structure.

-- // Window
local Window = Library:CreateWindow({
    Title = Constants.ScriptName,
    Footer = "DEVELOPER PREVIEW - CHANGES ARE SUBJECT TO HAPPEN.",
    NotifySide = "Left",
})

Window:SetAnimations({ ToggleWindow = true, TabSwitch = true, Groupbox = true, Dropdown = true, KeyPicker = true }, 0.22, 26, "bottom")

-- // Tabs
local Tabs = {
    Main = Window:AddTab("Main", "user"),
    Sheriff = Window:AddTab("Sheriff", "locate"),
    Murderer = Window:AddTab("Murderer", "sword"),
    Rage = Window:AddTab("Rage", "flame"),
    Visuals = Window:AddTab("Visuals", "eye"),
    Character = Window:AddTab("Character", "blocks"),
    ["UI Settings"] = Window:AddTab("UI Settings", "settings"),
}

local Groupboxes = {
    Main = {
        Info = Tabs.Main:AddGroupbox({ Side = "Left", Name = "Information", IconName = "info", DisableCollapsing = true, PopOut = false }),
        Round = Tabs.Main:AddGroupbox({ Side = "Right", Name = "Round", IconName = "house", PopOut = false, DisableCollapsing = true, }),
        Server = Tabs.Main:AddGroupbox({ Side = "Right", Name = "Server", IconName = "server", PopOut = false, DisableCollapsing = true, }),
    },
    Sheriff = {
        Blatant = Tabs.Sheriff:AddGroupbox({ Side = "Left", Name = "Blatant", IconName = "flame", DisableCollapsing = true, }),
        Weapon = Tabs.Sheriff:AddGroupbox({ Side = "Right", Name = "Weapon", IconName = "crosshair", DisableCollapsing = true, }),
        Alerts = Tabs.Sheriff:AddGroupbox({ Side = "Right", Name = "Alerts", IconName = "circle-alert", DisableCollapsing = true, }),
        Triggerbot = Tabs.Sheriff:AddTabbox({ Side = "Left", Name = "Triggerbot", PopOut = false, }),
    },
    Murderer = {
        Blatant = Tabs.Murderer:AddGroupbox({ Side = "Left", Name = "Blatant", IconName = "flame", PopOut = false, DisableCollapsing = true, }),
        --Targeting = Tabs.Murderer:AddTabbox({ Side = "Right", Name = "Targeting", PopOut = false, DisableCollapsing = true, })
        Utility = Tabs.Murderer:AddGroupbox({ Side = "Right", Name = "Utility", IconName = "sliders-horizontal", PopOut = false, DisableCollapsing = true, }),
    },
    Rage = {
        Targeting = Tabs.Rage:AddTabbox({ Side = "Left", Name = "Targeting", PopOut = false, DisableCollapsing = true, }),
        Automatic = Tabs.Rage:AddGroupbox({ Side = "Right", Name = "Automatic", PopOut = false, DisableCollapsing = true, }),
    },
    Visuals = {
        World = Tabs.Visuals:AddGroupbox({ Side = "Left", Name = "World", IconName = "earth", PopOut = false, DisableCollapsing = true, }),
        ESP = Tabs.Visuals:AddGroupbox({ Side = "Left", Name = "ESP", IconName = "eye", PopOut = false, DisableCollapsing = true, }),
        Preview = Tabs.Visuals:AddGroupbox({ Side = "Right", Name = "Preview", IconName = "scan-eye", PopOut = false, DisableCollapsing = true,})
    },
    Character = {
        Movement = Tabs.Character:AddGroupbox({ Side = "Left", Name = "Movement", IconName = "move", PopOut = false, DisableCollapsing = true, }),
        Body = Tabs.Character:AddGroupbox({ Side = "Left", Name = "Body", IconName = "person-standing", PopOut = false, DisableCollapsing = true, }),
        Teleport = Tabs.Character:AddGroupbox({ Side = "Right", Name = "Teleport", IconName = "map", PopOut = false, DisableCollapsing = true, }),
    },
    UI_Settings = {
        Settings = Tabs["UI Settings"]:AddGroupbox({ Side = "Left", Name = "Settings", Description = "Configure skeetware.", IconName = "settings", PopOut = false,})
    }
}


-- // Pre-defined groupboxes
local Main_Server = Groupboxes.Main.Server
local Main_Round = Groupboxes.Main.Round
local Main_Info = Groupboxes.Main.Info

local Sheriff_Blatant = Groupboxes.Sheriff.Blatant
local Sheriff_Weapon = Groupboxes.Sheriff.Weapon
local Sheriff_Alerts = Groupboxes.Sheriff.Alerts
local Sheriff_Triggerbot = Groupboxes.Sheriff.Triggerbot

local Murderer_Blatant = Groupboxes.Murderer.Blatant
--local Murderer_Targeting = Groupboxes.Murderer.Targeting
local Murderer_Utility = Groupboxes.Murderer.Utility

local Rage_Targeting = Groupboxes.Rage.Targeting
local Rage_Automatic = Groupboxes.Rage.Automatic

local Visuals_World = Groupboxes.Visuals.World
local Visuals_ESP = Groupboxes.Visuals.ESP
local Visuals_Preview = Groupboxes.Visuals.Preview

local Character_Movement = Groupboxes.Character.Movement
local Character_Body = Groupboxes.Character.Body
local Character_Teleport = Groupboxes.Character.Teleport

local UI_Settings = Groupboxes.UI_Settings.Settings

-- Create tabs for tabboxes.
local Rage_Targets = Rage_Targeting:AddTab("Targets")
local Rage_Whitelist = Rage_Targeting:AddTab("Whitelist")
