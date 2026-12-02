-- 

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

-- bootstrap.luau
-- initialize libraries

local repo = "https://raw.githubusercontent.com/deividcomsono/Obsidian/main/"
local Library = Skeetware.Library

if game.PlaceId ~= 142823291 then 
    LocalPlayer:Kick("this isn't mm2 retard")
    return 
end 


if type(Library) == "table" and type(Library.Unload) == "function" then
    Library:Unload()
end


Library =  loadstring(game:HttpGet(repo .. "Library.lua"))()
local SaveManager = loadstring(game:HttpGet(repo .. "addons/SaveManager.lua"))()
Skeetware.Library = Library

-- Load this before the API as the API uses the same connection manager, and will cause the API to BREAK.
local ConnectionManager = loadstring(game:HttpGet("https://evade.lol/v1/lib/connection.lua"))()
ConnectionManager:DisconnectAll() -- Clean-up if the script was loaded previously.

local MM2_API = loadstring(game:HttpGet("https://evade.lol/v1/api/mm2.lua"))()
local ESPLibrary = loadstring(game:HttpGet("https://evade.lol/v1/lib/esp.lua"))(); ESPLibrary.ReleaseAll()
local Test_ESPLibrary = loadstring(game:HttpGet("https://raw.githubusercontent.com/mstudio45/MSESP/refs/heads/main/source.luau"))()

local WeaponService = require(game:GetService("ReplicatedStorage"):WaitForChild("ClientServices"):WaitForChild("WeaponService"));
local RoundEvent = env.RoundEvents

local Options = Library.Options
local Toggles = Library.Toggles
-- loader.luau 
-- Setup script loading menu.
local License = "Free"

local developerTable = {"hhookmetamethod", "UDPzCipher"}
if table.find(developerTable, LocalPlayer.Name) then
    License = "Developer"
end

local Loading = Library:CreateLoading({ Title = Constants.ScriptName, Icon = 95816097006870, TotalSteps = 3})

Loading:SetMessage("Initializing")
Loading:SetDescription("Detecting Experience...")

task.wait(.45)
Loading:SetCurrentStep(1)
Loading:SetDescription("Validating Authentication.")

task.wait(.65)
Loading:ShowSidebarPage(true)
Loading.Sidebar:AddLabel("Experience: Murder Mystery 2"); Loading.Sidebar:AddDivider()
Loading.Sidebar:AddLabel(`User: {LocalPlayer.Name}`)
Loading.Sidebar:AddLabel(`Version: {Constants.Version}`)
Loading.Sidebar:AddLabel(`License: {License}`)

task.wait(.5)
Loading:SetCurrentStep(2)
Loading:SetDescription("Preloading libraries...")

task.wait(.25)
Loading:SetCurrentStep(3) 

Loading:SetDescription("Executing...")

task.wait(.2)
Loading:Continue()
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
-- character/lobby-tp.luau

Character_Teleport:AddButton({
    Text = "Teleport to Lobby",
    Tooltip = "Teleports you to the lobby.",
    Func = function()
    	local Success, Lobby = MM2_API:GetLobby()

        if Success then
            local LobbySpawns = Lobby:WaitForChild("Spawns")
            MM2_API:GotoPosition(LobbySpawns:GetChildren()[1].CFrame)

            Library:Notify({Title = "Teleport to Lobby", Description = "Successfully teleported to the lobby.", Time = 2})
        else
            Library:Notify({Title = "Teleport to Lobby", Description = NotificationMessages.TeleportFailed, Time = 2})
        end
    end
})


-- character/spinbot.luau

Character_Movement:AddToggle("Spinbot", {
    Text = "Spinbot",
    Default = false,
})



-- Script

Toggles.Spinbot:OnChanged(function(State)
    ConnectionManager:Disconnect("Spinbot")

    if not State then
        for Index, Object in pairs(LocalPlayer.Character.HumanoidRootPart:GetChildren()) do
            if Object.Name == "Spinning" then
                Object:Destroy()
            end
        end
    elseif State then
        local Character = LocalPlayer.Character or LocalPlayer.CharacterAdded:Wait()
        local HRP = Character:WaitForChild("HumanoidRootPart")
        local Spin = Instance.new("BodyAngularVelocity")

        Spin.Parent = HRP
        Spin.Name = "Spinning"
        Spin.MaxTorque = Vector3.new(0, math.huge, 0)
        Spin.AngularVelocity = Vector3.new(0, 30, 0)

        ConnectionManager:Connect("Spinbot", LocalPlayer.CharacterAdded, function(Character)
            local HRP = Character:WaitForChild("HumanoidRootPart", 5)
            local Spin = Instance.new("BodyAngularVelocity")

            Spin.Parent = HRP
            Spin.Name = "Spinning"
            Spin.MaxTorque = Vector3.new(0, math.huge, 0)
            Spin.AngularVelocity = Vector3.new(0, 30, 0)
        end)
    end
end)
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






-- main/data.luau

Main_Info:AddLabel("Murderer: ", false)
Main_Info:AddLabel("Sheriff: ", false)
Main_Info:AddLabel("Innocents: ", false)
Main_Info:AddLabel("Map: ", false)



-- main/roles.luau

Main_Round:AddButton({
    Text = "Get Murderer",
    Tooltip = "Displays who the Murderer is.",
    Func = function()
    	local _, Murderer = MM2_API:GetMurderer()
		local content = ""

		if typeof(Murderer) == "Instance" then
			content = "The murderer is "..Murderer.Name.."."
		elseif not MM2_API:RoundOngoing() then
			content = NotificationMessages.RoundNotOngoing
		else
			content = Murderer
		end

		Library:Notify({Title = "Get Murderer", Description = content, Time = 4})
    end
})

Main_Round:AddButton({
    Text = "Get Sheriff",
    Tooltip = "Displays who the Sheriff is.",
    Func = function()
        local SheriffSuccess, Sheriff = MM2_API:GetSheriff() 
        local MapSuccess, Map = MM2_API:GetMap()
		local content = ""
    
		if not MapSuccess then
            content = Map
        elseif not SheriffSuccess then
            SheriffSuccess, Sheriff = MM2_API:GetSheriff()
        end
        
		if SheriffSuccess then
			content = "The sheriff is "..tostring(Sheriff.Name).."."
		elseif not MM2_API:RoundOngoing() then
			content = NotificationMessages.RoundNotOngoing
		elseif not SheriffSuccess and Map:FindFirstChild("GunDrop") then
			content = NotificationMessages.GunDropped
        else
			content = Sheriff -- will return a string explaining the error
		end

		Library:Notify({Title = "Get Sherrif", Description = content, Time = 4})
    end
})


-- main/server.luau

Main_Server:AddButton({
    Text = "Serverhop",
    Tooltip = "Makes you join a different server.",
    DoubleClick = true,
    Risky = true,
    Func = function()
        game:GetService("TeleportService"):Teleport(game.PlaceId)
    end
})

Main_Server:AddDivider("Info")
Main_Server:AddLabel(`[Ping]: {math.floor(LocalPlayer:GetNetworkPing() * 1000) .. "ms"}`)
-- murderer/instant-throw.luau


Murderer_Utility:AddToggle("InstantThrow", {
    Text = "Instant Throw",
    Tooltip = "Bypasses the knifes long wind-up prior to throwing.",
    Default = false,
})



Toggles.InstantThrow:OnChanged(function(State)
    ConnectionManager:Disconnect("InstantThrow")

    if not State then
        return
    end

    ConnectionManager:Connect("InstantThrow", UserInputService.InputBegan, function(Input, ProcessedEvent)
        if ProcessedEvent then return end

        if Input.KeyCode == Enum.KeyCode.E then
            local Knife = MM2_API:Equip(true)
            if not Knife then return end

            local Events = Knife.Events
            pcall(function()
                local CursorPos = WeaponService:GetMouseTargetCFrame()
                Events.KnifeThrown:FireServer(Knife.Handle.CFrame, CursorPos)
            end)
        end
    end)
end)
-- murderer/kill-all.luau

Murderer_Blatant:AddButton({
    Text = "Murder Everyone",
    Risky = true,
    Func = function()
        local RoundOngoing = MM2_API:RoundOngoing()
		local _, Murderer = MM2_API:GetMurderer()
		local content = "Successfully killed everyone."
		
		if Murderer == LocalPlayer and RoundOngoing then
			for Index, Player in pairs(Players:GetPlayers()) do
                if Player and Player.Character then
				    MM2_API:MurderPlayer(Player) -- Function fails silently if player isn't alive.
                end
			end
		elseif not RoundOngoing then
			content = NotificationMessages.RoundNotOngoing
		elseif Murderer ~= LocalPlayer then
			content = NotificationMessages.NotMurderer
		end

		if content then
			Library:Notify({Title = "Murder Everyone", Description = content, Time = 2})
		end
    end
})
-- murderer/kill-sheriff.luau

Murderer_Blatant:AddButton({
    Text = "Murder Sheriff",
    Func = function()
       	local _, Murderer = MM2_API:GetMurderer()
		local Success, Sheriff = MM2_API:GetSheriff()
        local RoundOngoing = MM2_API:RoundOngoing()

		local content = ""
		
		if Success and Murderer == LocalPlayer and RoundOngoing then
			local Result = MM2_API:MurderPlayer(Sheriff)
			if Result then
				content = `Attempted to stab {Sheriff.Name}.`
			end
		elseif not RoundOngoing then
			content = NotificationMessages.RoundNotOngoing
		elseif Murderer ~= LocalPlayer then
			content = NotificationMessages.NotMurderer
		elseif not Success then
			content = Sheriff
		end

		Library:Notify({Title = "Murder Sheriff", Description = content, Time = 2})
    end
})
-- rage/autowin.luau

Rage_Automatic:AddToggle("AutoWin", {
    Text = "Auto Win",
    Tooltip = "Automatically wins the round.",
    Default = false,
})


-- Script
Toggles.AutoWin:OnChanged(function(State)
    ConnectionManager:Disconnect("AutoKillAll_RoundStart")

    if State then
        ConnectionManager:Connect("AutoKillAll_RoundStart", RoundEvent.RoundStart, function()
            local Success, Murderer = MM2_API:GetMurderer()
            local RoundOngoing = MM2_API:RoundOngoing()

            if Success and RoundOngoing then
                if Murderer == LocalPlayer then
                    for _, Player in pairs(Players:GetPlayers()) do
                        if Player then
                            MM2_API:MurderPlayer(Player)
                        end
                    end
                end
            end
        end)
    end
end)
-- rage/kill-targets.luau

Rage_Automatic:AddToggle("AutoKillTargets", {
    Text = "Kill Targets",
    Tooltip = "Automatically kills all selected targets when murderer.",
    Default = false,
})


-- Script
Toggles.AutoKillTargets:OnChanged(function(State)
    ConnectionManager:Disconnect("AutoKillTargets")

    if State then
        ConnectionManager:Connect("AutoKillTargets", RoundEvent.RoundStart, function()
            local Success, Murderer = MM2_API:GetMurderer()
            local RoundOngoing = MM2_API:RoundOngoing()

            if Success and RoundOngoing then
                if Murderer == LocalPlayer then
                    for _, Player in pairs(Options.RageTargets.Values) do
                        if Player then
                            MM2_API:MurderPlayer(Player)
                        end
                    end
                end
            end
        end)
    end
end)
-- rage/targeting.luau

Rage_Targets:AddDropdown("RageTargets", {
    Text = "Targets",
    Multi = true,
    AllowNull = true,
    SpecialType = "Player", -- handles adding/removing players
    ExcludeLocalPlayer = true,
    Values = {},
})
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




-- sheriff/kill-murderer.luau

Sheriff_Blatant:AddButton({
    Text = "Shoot Murderer",
    Func = function()
        local MurdererExists, Murderer = MM2_API:GetMurderer()
		local RoundOngoing = MM2_API:RoundOngoing()
		local content = NotificationMessages.ShotFailed.." the murderer."

		if MurdererExists and RoundOngoing then
			local success = MM2_API:ShootPlayer(Murderer)
			if success then
				content = NotificationMessages.ShootAttempt..` {Murderer.Name}).`
			else
				content = NotificationMessages.NotSheriff
			end
		elseif not RoundOngoing then
			content = NotificationMessages.RoundNotOngoing
		elseif not MurdererExists then
			content = Murderer
		end

        Library:Notify({Title = "Shoot Murderer", Description = content, Time = 2})
    end
})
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

-- -- visuals/new-esp.luau

-- Visuals_ESP:AddCheckbox("ESPToggle", {
--     Text = "Enabled",
--     Default = false,
-- })

-- local ESPConfig = Toggles.ESPToggle:AddDependencyBox()

-- ESPConfig:SetupDependencies({
--     { ESP_Enabled, true },
-- })


-- ESPConfig:AddSlider("ESPTransparency", {
--     Text = "Transparency",
--     Default = 0.80,
--     Min = 0,
--     Max = 1,
--     HideMax = true,
--     Rounding = 2,
-- })


-- -- Script
-- local function Register(Player: Player)
--     if Player == Players.LocalPlayer then return end

--     local ESPInstance, RandomColor = nil, BrickColor.random().Color;    
--     local function onCharAdded(Rig)
--         Rig:WaitForChild("HumanoidRootPart", math.huge)

--         ESPInstance = ESPLibrary:Add({
--             Name = Player.Name,

--             Model = Rig,
--             TextModel = Rig.Head, 

--             Color = RandomColor,
--             MaxDistance = 10000,

--             TextSize = 17,

--             ESPType = "Highlight",
            
--             FillColor = RandomColor,
--             OutlineColor = RandomColor,
--             FillTransparency = .85,
--             OutlineTransparency = 0,

--             Box3D = {
--                 Enabled = true,
--                 Color = RandomColor,
--                 Thickness = 1,
--             },

--             Skeleton = {
--                 Enabled = true,
--                 Color = Color3.new(255,255,255),
--                 Thickness = 1,
--                 Transparency = 0.25
--             }
--         })
--     end

--     onCharAdded(player.Character or player.CharacterAdded:Wait())
--     Player.CharacterAdded:Connect(onCharAdded)
-- end

-- for _, Player in Players:GetPlayers() do Register(Player) end
-- Players.PlayerAdded:Connect(Register)

-- Options.ESPTransparency:OnChanged(function(Value)
--     for _, Player in Players:GetPlayers() do
--         local ESPObject = ESPLibrary.Get(Player)

--         if ESPObject then
--             ESPObject:Transparency(Value)
--         end
--     end
-- end)

-- Toggles.ESPEnabled:OnChanged(function(State)
--     if State then
--         for _, Player in Players:GetPlayers() do
--             if Player ~= LocalPlayer then
--                 ESPLibrary.new(Player, true)
--             end
--         end

--         ConnectionManager:Connect("ESP_PlayerAdded", Players.PlayerAdded, function(Player)
--             ESPLibrary.new(Player, true)
--         end)
--     else
--         ESPLibrary.ReleaseAll()
--         ConnectionManager:Disconnect("ESP_PlayerAdded")
--     end
-- end)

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
-- save.luau
-- Obsidian save/load manager.

SaveManager:SetLibrary(Library)

SaveManager:IgnoreThemeSettings()
SaveManager:SetIgnoreIndexes({ "Voidspam" })

-- Map out folder structure
SaveManager:SetFolder(".atmosphere/murder-mystery-2")

-- Builds our config menu on the right side of our tab
SaveManager:BuildConfigSection(Tabs["UI Settings"])
SaveManager:LoadAutoloadConfig()