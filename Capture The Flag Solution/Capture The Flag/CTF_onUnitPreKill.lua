-- CTF_onUnitPreKill
-- Author: yepzer
-- DateCreated: 1/1/2027 8:48:51 PM
--------------------------------------------------------------
print("loaded OK")

--------------------------------------------------------------
function onUnitPreKill_CheckAndConvert(iPlayer) 
	if (iPlayer == nil) then return nil end
	if (Players[iPlayer] == nil) then return nil end
	if (Players[iPlayer]:IsMinorCiv()) then return nil end
	if (Players[iPlayer]:IsBarbarian()) then return nil end
	return Players[iPlayer]
end

--------------------------------------------------------------
function onUnitPreKill_UpdateDB(sKey, iChange)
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
function onUnitPreKill_notifyPlayer(pPlayer, sText, iX, iY)
	print(sText)
	local iNotifyType = NotificationTypes.NOTIFICATION_VICTORY
	pPlayer:AddNotification(iNotifyType, sText, sText, iX, iY)
end

--------------------------------------------------------------
function onUnitPreKill(iPlayer, iUnit, iUnitType, iX, iY, bDelay, iByPlayer)
	-- INIT
	local pPlayer = onUnitPreKill_CheckAndConvert(iPlayer)
	if (pPlayer == nil) then return end
	-- pPlayer is a "real" player

	if (iUnit == nil) then return end
	local pUnit = pPlayer:GetUnitByID(iUnit)
	if (pUnit == nil) then return end
	local iUnitClass = pUnit:GetUnitClassType()
	-- pUnit is a real unit
	
	local iOwnFlagClass = GameInfoTypes.UNITCLASS_CAPTURETHEFLAG_OWNFLAG	
	local iAnyFlagClass = GameInfoTypes.UNITCLASS_CAPTURETHEFLAG_ANYFLAG
	local iActivePlayer = Game.GetActivePlayer()
	
	-- ACT
	if (iUnitClass == iOwnFlagClass) then 
		-- OwnFlag Unit

		-- Notify and DB , only once
		if (iPlayer ~= iActivePlayer) then 
			local sMessage = ""..pUnit:GetName().." killed"
			onUnitPreKill_notifyPlayer(pPlayer, sMessage, iX, iY)

			-- DB
			onUnitPreKill_UpdateDB("UNIT_OWNFLAG", -1)
		end
	end

	-- ACT
	if (iUnitClass == iAnyFlagClass) then 
		-- AnyFlag Unit

		-- Notify and DB , only once
		if (iPlayer ~= iActivePlayer) then 
			local sMessage = ""..pUnit:GetName().." killed"
			onUnitPreKill_notifyPlayer(pPlayer, sMessage, iX, iY)

			-- DB
			onUnitPreKill_UpdateDB("UNIT_ANYFLAG", -1)
		end
	end

	-- DEFAULT
	return

end 

--------------------------------------------------------------
GameEvents.UnitPrekill.Add( onUnitPreKill )