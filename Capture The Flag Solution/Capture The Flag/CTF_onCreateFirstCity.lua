-- CTF_onCreateFirstCity
-- Author: yepzer
-- DateCreated: 9/8/2026 4:46:21 PM
--------------------------------------------------------------
print ("Loaded OK")

--------------------------------------------------------------
function onCreateFirstCity_UpdateDB(sKey, iChange)
	-- INIT
	local db = Modding.OpenSaveData()
	local iValue = db.GetValue(sKey)
	if (iValue == nil) then iValue = 0 end

	-- ACT
	iValue = iValue + iChange
	db.SetValue(sKey, iValue)
	print(""..sKey..": "..iValue)
end

--------------------------------------------------------------
function onCreateFirstCity_CheckAndConvert(iPlayer) 
	if (iPlayer == nil) then return nil end
	if (Players[iPlayer] == nil) then return nil end
	if (Players[iPlayer]:IsMinorCiv()) then return nil end
	if (Players[iPlayer]:IsBarbarian()) then return nil end
	return Players[iPlayer]
end

--------------------------------------------------------------
function onCreateFirstCity_notifyPlayer(pPlayer, sText, iX, iY)
	print(sText)
	local iNotifyType = NotificationTypes.NOTIFICATION_VICTORY
	pPlayer:AddNotification(iNotifyType, sText, sText, iX, iY)
end

--------------------------------------------------------------
function onCreateFirstCity(iPlayer, iX, iY) 

	-- INIT
	local pPlayer = onCreateFirstCity_CheckAndConvert(iPlayer)
	if (pPlayer == nil) then return end
	if (iX == nil) then return end
	if (iY == nil) then return end

	-- ACT
	if (pPlayer:GetNumCities() == 1) then
		-- if one city
		local bCanTrain = pPlayer:CanTrain(GameInfo.Units["UNIT_OWNFLAG"].ID, true, true, true, false)

		if (bCanTrain) then	
			-- if max not reached		
			local pFlagUnit = pPlayer:InitUnit(GameInfo.Units["UNIT_OWNFLAG"].ID, iX, iY)
			local sPlayerAdj = pPlayer:GetCivilizationAdjective()
			local sNewName = ""..sPlayerAdj.." Flag [ICON_TEAM_1]"
			pFlagUnit:SetName(sNewName)
			
			-- Notify --
			local sMessage = "This is your "..sNewName
			onCreateFirstCity_notifyPlayer(pPlayer, sMessage , iX, iY)

			-- DB
			onCreateFirstCity_UpdateDB("UNIT_OWNFLAG", 1)
		end
	end

end 

--------------------------------------------------------------
GameEvents.PlayerCityFounded.Add( onCreateFirstCity )