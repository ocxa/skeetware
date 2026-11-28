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

