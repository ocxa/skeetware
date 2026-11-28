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