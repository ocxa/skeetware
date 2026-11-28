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