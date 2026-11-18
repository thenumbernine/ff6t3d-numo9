local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map278_ ----------------
-- Gogo's Cave: Gogo's Room

local commonEvents = require 'ff6.event.common'
local _0ad015 = commonEvents!._0ad015
local _0ad00f = commonEvents!._0ad00f
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC
local CountParty = commonEvents!.CountParty

map.npc[0]=||do
	MoveToFaceUpAtNPC()
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	objSetVisible(49, false)
	_0ad00f()
	sleep(1)
	dialog("Shrouded in odd clothing,\n…is this a man…?\n…a woman…?\n…or should we ask…?", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	charResetStats(12, 12)
	createObj(12)
	objSetSprite(12, 12)
	objSetPal(12, 3)
	charSetName(12, 12)
	charNameChange(12)
	objStatusAnd(12, 0x4008)
	objIncHP(12, math.huge)
	objIncMP(12, math.huge)
	changeBackgroundPalette{func=5, color=7, intensity=0}
	fadeIn(16)
	sleep(1/2)
	_0ad015()
	objSetVisible(49, true)
	sleep(3/4)
	dialog("CREATURE: I am [GOGO], master of the simulacrum…[CLEAR]My miming skills will astonish you.", {bottomOfScreen=true})
	sleep(3/4)
	objScript{objIndex=16, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	dialog("[GOGO]: Yes…I have been idle for too long. If I deem you worthy, I'll mime your actions in battle.[CLEAR]But first you must tell me what you're doing here.", {async=true,bottomOfScreen=true})
	objScript{objIndex=16, cb=|objIndex|do
		sleep(4/15)
		repeat
			objAction(objIndex, 32, false)
			sleep(3/15)
			objSetDir(objIndex, 2)
			sleep(6/15)
		until false
	end}
	waitForDialogWindow()
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	dialog("[GOGO]: What an unusual tale…[CLEAR]But I sense that you're trying to help make things right again. This should be fun.\nWhen do we leave?", {async=true,bottomOfScreen=true})
	waitForDialogWindow()
	objSetSolid(16, false)
	sleep(3/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetVisible(objIndex, false)
	end}
	deleteObj(16)
	eventFlagSet(1355, false)
	eventFlagSet(212, true)	-- GogosCave_gotGogo
	eventFlagSet(748, true)	-- charInit_gogo
	eventFlagSet(764, true)	-- charAvail_gogo

	local gameState = require 'ff6.gamestate'
	gameState.unlockJob'Mime'

	CountParty()
	if eventFlagGet(419) then
		charSetParty(12, 0)
	else
		charSetParty(12, 1)
	end
end

return map
