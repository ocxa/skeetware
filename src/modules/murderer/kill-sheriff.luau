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