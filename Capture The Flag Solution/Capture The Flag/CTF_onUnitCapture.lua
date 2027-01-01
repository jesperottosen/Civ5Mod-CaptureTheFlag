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
function onUnitCapture_notiFy(pPlayer, pUnit, sInfo)
		-- INIT
		local pPlot = pUnit:GetPlot()
		local iX = plotOK(pPlot:GetX())
		local iY = plotOK(pPlot:GetY())

		-- ACT
		onUnitCapture_notifyPlayer(pPlayer, sInfo, iX, iY)
end

--------------------------------------------------------------
function onUnitCapture_notifyPlayer(pPlayer, sInfo, iX, iY)
		-- ACT
		print(sInfo)
		local iNotifyType = NotificationTypes.NOTIFICATION_VICTORY
		pPlayer:AddNotification(iNotifyType, sInfo, sInfo, iX, iY)
end

--------------------------------------------------------------
function onUnitCapture(iByPlayer, iByUnit, iCapturedPlayer, iCapturedUnit, bWillBeKilled, iReason)
	-- INIT
	local pCapturedPlayer = onUnitCapture_CheckAndConvert(iCapturedPlayer)
	if (pCapturedPlayer == nil) then return end
	-- pCapturedPlayer is a "real" player

	if (iCapturedUnit == nil) then return end
	local pUnit = pCapturedPlayer:GetUnitByID(iCapturedUnit)
	if (pUnit == nil) then return end
	local sUnitName = pUnit:GetName()
	local pClass = pUnit:GetUnitClassType()
	-- pUnit is OK
	
	local iOwnFlagClass = GameInfoTypes.UNITCLASS_CAPTURETHEFLAG_OWNFLAG	
	local iAnyFlagClass = GameInfoTypes.UNITCLASS_CAPTURETHEFLAG_ANYFLAG
	
	-- ACT
	if (pClass == iOwnFlagClass) then 
		-- OwnFlag Unit
		local sCapturedPlayerName = pCapturedPlayer:GetName()
		local sInfo = ""..sCapturedPlayerName.." lost "..sUnitName
		onUnitCapture_notiFy(pCapturedPlayer, pUnit, sInfo)

		local pByPlayer = onUnitCapture_CheckAndConvert(iByPlayer)
		if (pByPlayer ~= nil) then 
			local sByPlayerName = pByPlayer:GetName()
			local sInfo = ""..sByPlayerName.." captured "..sUnitName
			onUnitCapture_notiFy(pByPlayer, pUnit, sInfo) 
		end
	end

	-- ACT
	if (pClass == iAnyFlagClass) then 
		-- AnyFlag Unit
		local sCapturedPlayerName = pCapturedPlayer:GetName()
		local sInfo = ""..sCapturedPlayerName.." lost "..sUnitName
		onUnitCapture_notiFy(pCapturedPlayer, pUnit, sInfo)

		local pByPlayer = onUnitCapture_CheckAndConvert(iByPlayer)
		if (pByPlayer ~= nil) then 
			local sByPlayerName = pByPlayer:GetName()
			local sInfo = ""..sByPlayerName.." captured "..sUnitName
			onUnitCapture_notiFy(pByPlayer, pUnit, sInfo) 
		end
	end

	-- DEFAULT
	return
end

--------------------------------------------------------------
GameEvents.UnitCaptured.Add( onUnitCapture )