-- onUnitCapture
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
function plotOK(z)
	if (z == nil) then return -1 end
	return z
end

--------------------------------------------------------------
function onUnitCapture_notifyPlayer(pPlayer, sInfo, iX, iY)
		-- ACT
		print(sInfo)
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
function onUnitCapture(iByPlayer, iByUnit, iCapturedPlayer, iCapturedUnit, bWillBeKilled, iReason)
	-- INIT
	local pCapturedPlayer = onUnitCapture_CheckAndConvert(iCapturedPlayer)
	if (pCapturedPlayer == nil) then return end
	-- pCapturedPlayer is a "real" player

	local pByPlayer = onUnitCapture_CheckAndConvert(iByPlayer)
	if (pByPlayer == nil) then return end
	-- pByPlayer is a "real" player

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
			
		local sInfo = onUnitCapture_prepText(pByPlayer, pCapturedPlayer, pCapturedUnit)

		local pPlot = pCapturedUnit:GetPlot()
		local iX = plotOK(pPlot:GetX())
		local iY = plotOK(pPlot:GetY())

		onUnitCapture_notifyPlayer(pCapturedPlayer, sInfo, iX, iY) 
		onUnitCapture_notifyPlayer(pByPlayer, sInfo, iX, iY)
	end

	-- ACT
	if (iUnitClass == iAnyFlagClass) then 
		-- AnyFlag Unit
		local sInfo = onUnitCapture_prepText(pByPlayer, pCapturedPlayer, pCapturedUnit)

		local pPlot = pCapturedUnit:GetPlot()
		local iX = plotOK(pPlot:GetX())
		local iY = plotOK(pPlot:GetY())

		onUnitCapture_notifyPlayer(pCapturedPlayer, sInfo, iX, iY) 
		onUnitCapture_notifyPlayer(pByPlayer, sInfo, iX, iY)
	end

	-- DEFAULT
	return
end

--------------------------------------------------------------
GameEvents.UnitCaptured.Add( onUnitCapture )