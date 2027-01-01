-- CTF_onUnitCapture
-- Author: yepzer
-- DateCreated: 12/29/2026 10:14:59 PM
--------------------------------------------------------------
print ("Loaded OK")

--------------------------------------------------------------
function onUnitCapture_CheckAndConvert(iPlayer) 
	if (iPlayer == nil) then return nil end
	if (Players[iPlayer] == nil) then return nil end
	if (Players[iPlayer]:IsMinorCiv()) then return nil end
	if (Players[iPlayer]:IsBarbarian()) then return nil end
	return Players[iPlayer]
end

--------------------------------------------------------------
function onUnitCapture_UpdateDB(sKey, iChange)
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
function plotOK(z)
	if (z == nil) then return -1 end
	return z
end

--------------------------------------------------------------
function onUnitCapture_notifyPlayer(pPlayer, sInfo, iX, iY)
		-- INIT
		local sPlayer = pPlayer:GetName()
		
		-- ACT
		print("Hey "..sPlayer..": "..sInfo)
		local iNotifyType = NotificationTypes.NOTIFICATION_VICTORY
		pPlayer:AddNotification(iNotifyType, sInfo, sInfo, iX, iY)
end

--------------------------------------------------------------
function onUnitCapture_prepText(pByPlayer, pCapturedPlayer, pCapturedUnit)
		local sUnit = pCapturedUnit:GetName()
		local sCaptured = pCapturedPlayer:GetName()
		local sBy = pByPlayer:GetName()
		return ""..sBy.." captured "..sUnit.." from "..sCaptured
end


--------------------------------------------------------------
function onUnitCapture_doNotifyCapture(pByPlayer, pCapturedPlayer, pCapturedUnit)
		-- INIT
		local pPlot = pCapturedUnit:GetPlot()
		local iX = plotOK(pPlot:GetX())
		local iY = plotOK(pPlot:GetY())
		local iBy = pByPlayer:GetID()
		local iCap = pCapturedPlayer:GetID()
		local sInfo = onUnitCapture_prepText(pByPlayer, pCapturedPlayer, pCapturedUnit)

		-- ACT
		for iSomePlayer=0, GameDefines.MAX_MAJOR_CIVS-1 do
			-- iterate players
			-- INIT
			if ((iSomePlayer ~= iBy) and (iSomePlayer ~= iCap)) then
				-- overwrite position if none of the involved players
				iX = -1
				iY = -1
			end

			-- ACT
			local pSomePlayer = Players[iSomePlayer]
			if (pSomePlayer:IsAlive()) then
				onUnitCapture_notifyPlayer(pSomePlayer, sInfo, iX, iY)
			end 

		end
end

--------------------------------------------------------------
function onUnitCapture(iByPlayer, iByUnit, iCapturedPlayer, iCapturedUnit, bWillBeKilled, iReason)
	-- INIT
	local pCapturedPlayer = onUnitCapture_CheckAndConvert(iCapturedPlayer)
	if (pCapturedPlayer == nil) then return end
	-- pCapturedPlayer is a "real" player

	if (iCapturedUnit == nil) then return end
	local pCapturedUnit = pCapturedPlayer:GetUnitByID(iCapturedUnit)
	if (pCapturedUnit == nil) then return end
	local iUnitClass = pCapturedUnit:GetUnitClassType()
	-- pCapturedUnit is a real unit
	
	local iOwnFlagClass = GameInfoTypes.UNITCLASS_CAPTURETHEFLAG_OWNFLAG	
	local iAnyFlagClass = GameInfoTypes.UNITCLASS_CAPTURETHEFLAG_ANYFLAG
	
	-- ACT
	if (iUnitClass == iOwnFlagClass) then 
		-- OwnFlag Unit
		local pByPlayer = onUnitCapture_CheckAndConvert(iByPlayer)
		if (pByPlayer == nil) then return end
		-- pByPlayer is a "real" player

		-- ACT
		onUnitCapture_doNotifyCapture(pByPlayer, pCapturedPlayer, pCapturedUnit)

		-- DB
		onUnitCapture_UpdateDB("UNIT_OWNFLAG", -1)
		onUnitCapture_UpdateDB("UNIT_ANYFLAG", 1)
	end

	-- ACT
	if (iUnitClass == iAnyFlagClass) then 
		-- AnyFlag Unit
 		local pByPlayer = onUnitCapture_CheckAndConvert(iByPlayer)
		if (pByPlayer == nil) then return end
		-- pByPlayer is a "real" player

		-- ACT
		onUnitCapture_doNotifyCapture(pByPlayer, pCapturedPlayer, pCapturedUnit)

		-- DB
		onCreateFirstCity_UpdateDB("UNIT_ANYFLAG", 0)
	end

	-- DEFAULT
	return
end

--------------------------------------------------------------
GameEvents.UnitCaptured.Add( onUnitCapture )