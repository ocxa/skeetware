-- constants.luau
-- Static configuration.

-- // Services
local Players = game:GetService("Players")
local LocalPlayer = Players.LocalPlayer
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local env = getgenv()


-- // Environment Variables
local Skeetware = env.Skeetware or {}
env.Skeetware = Skeetware

Skeetware.Constants = Skeetware.Constants or {}
Skeetware.Library = Skeetware.Library or {}
local Library = Skeetware.Library
local Constants = Skeetware.Constants


-- // Constants
Constants.PlaceId = 142823291
Constants.Version = "v1.3.1a"
Constants.ScriptName = "skeetware"

Constants.NotificationMessages = {
    RoundNotOngoing = "The round hasn't started yet.",
    NotSheriff = "You are not the sheriff.",
    NotMurderer = "You are not the murderer.",
    ShootAttempt = "Attempted to shoot",
    ShotFailed = "Failed to shoot",
    ShotSuccess = "Successfully shot",
    GunDropped = "The gun is dropped.",
    TeleportFailed = "Failed to teleport.",
}

Constants.Roles = {
    Murderer = "Murderer",
    Sheriff  = "Sheriff",
    Innocent = "Innocent",
}

local NotificationMessages = Constants.NotificationMessages
