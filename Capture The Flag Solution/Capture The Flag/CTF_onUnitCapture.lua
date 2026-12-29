-- onUnitCapture
-- Author: yepzer
-- DateCreated: 12/29/2026 10:14:59 PM
--------------------------------------------------------------
print ("Loaded OK")

--------------------------------------------------------------
function onUnitCapture_notifyPlayer(pPlayer, sText, iX, iY)
	local iNotifyType = NotificationTypes.NOTIFICATION_VICTORY
	pPlayer:AddNotification(iNotifyType, sText, sText, iX, iY)
end

--------------------------------------------------------------
function onUnitCapture(iByPlayer, iByUnit, iCapturedPlayer, iCapturedUnit, bWillBeKilled, iReason)
	print ("onUnitCapture")
end

--------------------------------------------------------------
GameEvents.UnitCaptured.Add( onUnitCapture )