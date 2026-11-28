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
