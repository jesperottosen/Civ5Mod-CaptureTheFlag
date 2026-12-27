-- onUnitMove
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
function onUnitMove(iPlayer,iUnit,iX,iY)
	-- INIT
	if (iPlayer == nil) then return end
	if (Players[iPlayer] == nil) then return end
	if (Players[iPlayer]:IsMinorCiv()) then return end
	
	local pPlayer = Players[iPlayer]
	if (pPlayer:IsBarbarian()) then return end
	
	local pUnit = pPlayer:GetUnitByID(iUnit)
	local pClass = pUnit:GetUnitClassType()
	print ("pClass: "..pClass)

	local iAnyFlagClass = GameInfoTypes.UNITCLASS_CAPTURETHEFLAG_ANYFLAG
	print ("iAny: "..iAnyFlagClass)
	
	if (pClass ~= iAnyFlagClass) then return end
	print ("2")

	if (iX == nil) then return end
	if (iY == nil) then return end
	local pPlot = Map.GetPlot(iX,iY)
	if (not pPlot) then return end
	if (not pPlot:IsCity()) then return end
	print ("3")

	-- ACT & Notify
	local capital = pPlayer:GetCapitalCity()
	if (capital == nil) then return end
	if (capital:GetX() == iX and capital:GetY() == iY) then
		onUnitMove_notifyPlayer(pPlayer, "An enemy flag has reached your capital", iX, iY)
		Game.SetVictoryValid(GameInfo.Victories["VICTORY_CAPTURE_THE_FLAG"].ID, true)
		Game.SetWinner(Game.GetActiveTeam(), GameInfo.Victories["VICTORY_CAPTURE_THE_FLAG"].ID)
	end
end
--------------------------------------------------------------
GameEvents.UnitSetXY.Add( onUnitMove )