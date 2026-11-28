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