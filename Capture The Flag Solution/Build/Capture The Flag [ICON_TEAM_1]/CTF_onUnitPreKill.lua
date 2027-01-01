-- CTF_onUnitPreKill
-- Author: yepzer
-- DateCreated: 1/1/2027 8:48:51 PM
--------------------------------------------------------------
print("loaded OK")

--------------------------------------------------------------
function onUnitPreKill(iPlayer, iUnit, iUnitType, iX, iY, bDelay, iByPlayer)
	print("pre kill")
end 

--------------------------------------------------------------
GameEvents.UnitPrekill.Add( onUnitPreKill )