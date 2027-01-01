-- CTF_onUnitMove
-- Author: yepzer
-- DateCreated: 12/27/2026 12:01:59 AM
--------------------------------------------------------------
print ("Loaded OK")

--------------------------------------------------------------
function onUnitMove_notifyPlayer(pPlayer, sText, iX, iY)
	local iNotifyType = NotificationTypes.NOTIFICATION_VICTORY
	pPlayer:AddNotification(iNotifyType, sText, sText, iX, iY)
end

--------------------------------------------------------------
function onUnitMove_CheckAndConvert(iPlayer) 
	if (iPlayer == nil) then return nil end
	if (Players[iPlayer] == nil) then return nil end
	if (Players[iPlayer]:IsMinorCiv()) then return nil end
	if (Players[iPlayer]:IsBarbarian()) then return nil end
	return Players[iPlayer]
end

--------------------------------------------------------------
function onUnitMove(iPlayer,iUnit,iX,iY)
	-- INIT
	local pPlayer = onUnitMove_CheckAndConvert(iPlayer)
	if (pPlayer == nil) then return end
	-- pPlayer is a "real" player
	
	local pUnit = pPlayer:GetUnitByID(iUnit)
	local pClass = pUnit:GetUnitClassType()
	local iAnyFlagClass = GameInfoTypes.UNITCLASS_CAPTURETHEFLAG_ANYFLAG	
	if (pClass ~= iAnyFlagClass) then return end
	-- AnyFlag Unit

	if (iX == nil) then return end
	if (iY == nil) then return end
	local pPlot = Map.GetPlot(iX,iY)
	if (not pPlot) then return end
	if (not pPlot:IsCity()) then return end
	-- At a city

	local pCity = pPlot:GetPlotCity()
	if (pCity == nil) then return end
	if (not pCity:IsCapital()) then return end 
	local sCityName = pCity:GetName()
	local iCity = pCity:GetID()
	
	local pCapital = pPlayer:GetCapitalCity()
	if (pCapital == nil) then return end
	local sCapitalName = pCapital:GetName()
	local iCapital = pCapital:GetID()
	-- Captial

	if(not (iCapital == iCity)) then return end
	local sUnitName = pUnit:GetName()

	-- ACT & Notify
	local sMessage = ""..sUnitName.." has reached "..sCityName 
	print(sMessage)
	onUnitMove_notifyPlayer(pPlayer, sMessage, iX, iY)
	Game.SetWinner(pPlayer:GetTeam(), GameInfo.Victories["VICTORY_CAPTURE_THE_FLAG"].ID)

end

--------------------------------------------------------------
GameEvents.UnitSetXY.Add( onUnitMove )