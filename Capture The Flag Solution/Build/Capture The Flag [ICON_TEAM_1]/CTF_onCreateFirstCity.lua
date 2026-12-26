-- CTF_CreateFlagUnits
-- Author: yepzer
-- DateCreated: 9/8/2026 4:46:21 PM
--------------------------------------------------------------

print ("Loaded OK")

--------------------------------------------------------------
function bool2string(bBool)
	if (bBool) then return "true" end
	return "false" 
end

--------------------------------------------------------------
function notifyPlayer(pPlayer, sText, iX, iY)
	local iNotifyType = NotificationTypes.NOTIFICATION_VICTORY
	pPlayer:AddNotification(iNotifyType, sText, sText, iX, iY)
end

--------------------------------------------------------------
function onCreateFirstCity(iPlayer, iX, iY) 

	-- INIT
	if (iPlayer == nil) then return end
	if (Players[iPlayer] == nil) then return end
	if (Players[iPlayer]:IsMinorCiv()) then return end
	if (iX == nil) then return end
	if (iY == nil) then return end

	-- ACT
	if (Players[iPlayer]:GetNumCities() == 1) then
		-- if one city

		pPlayer = Players[iPlayer]
		local bCanTrain = pPlayer:CanTrain(GameInfo.Units["UNIT_OWNFLAG"].ID, true, true, true, false)

		if (bCanTrain) then	
			-- if max not reached		
			pPlayer:InitUnit(GameInfo.Units["UNIT_OWNFLAG"].ID, iX, iY)
			pPlayer:InitUnit(GameInfo.Units["UNIT_ANYFLAG"].ID, iX, iY)

			-- Notify --
			notifyPlayer(pPlayer, "This is your own flag - protect it", iX, iY) 
		end
	end

end 

--------------------------------------------------------------

GameEvents.PlayerCityFounded.Add( onCreateFirstCity )