local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map125_ ----------------
-- Doma Castle: Exterior (Cyan's Dream)

local commonEvents = require 'ff6.event.common'
local _0b6a4c = commonEvents!._0b6a4c

local map120_start = require 'ff6.event.120'!.start

map.start=||do
	map120_start()
	_0b6a4c()
end

map.touch[0]=map.touch[1]:=||do
	if eventFlagGet(403) then return end
	eventFlagSet(1350, true)
	createObj(16)
	createObj(17)
	sortObjects()
	changeMapPalette(15, 0)
	changeMapPalette(14, 4)
	_0b6a4c()
	objSetVisible(16, true)
	objSetVisible(17, true)
	objSetSolid(16, false)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 9, true)
	end}
	setUserControl(true)
	sleep(3/4)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			objJump(objIndex)
			sleep(4/15)
		until false
	end}
	dialog("Papa…fishing is boring! [SLEEP 9][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	sleep(5/4)
	dialog("This is part of your training. We must all learn patience. [SLEEP 9][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(5/15)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	dialog("I love fishing! [SLEEP 9][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	sleep(1)
	objSetVisible(17, false)
	objSetVisible(16, false)
	objSetSolid(16, true)
	pixelateScreen(13)
	eventFlagSet(403, true)
	eventFlagSet(1350, false)
end

map.touch[2]=map.touch[3]:=||do
	if eventFlagGet(408) then return end
	setUserControl(true)
	eventFlagSet(1350, true)
	createObj(18)
	createObj(19)
	sortObjects()
	changeMapPalette(15, 0)
	changeMapPalette(14, 4)
	_0b6a4c()
	objSetVisible(18, true)
	objSetVisible(19, true)
	objSetSolid(18, false)
	objSetSolid(19, false)
	sleep(3/4)
	for i=1,4 do
		playSound(71)
		objScript{objIndex=19, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 4)
			objMove(objIndex, 1, 1)
			objDisableAnimation(objIndex)
			objAction(objIndex, 10, true)
			objJump(objIndex)
			objMove(objIndex, 3, 1)
			sleep(5/15)
		end}
		playSound(71)
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 4)
			objMove(objIndex, 3, 1)
			objDisableAnimation(objIndex)
			objJump(objIndex)
			objMove(objIndex, 1, 1)
			sleep(5/15)
		end}
	end
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		objEnableAnimation(objIndex)
		sleep(4/15)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		repeat
			objAction(objIndex, 34, true)
			sleep(5/15)
			objSetDir(objIndex, 1)
			sleep(8/15)
		until false
	end}
	dialog("Excellent concentration!\n[PAUSE]With a little more practice,\nyou'll be Doma's best fencer! [SLEEP 9][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		sleep(2/15)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 2)
		repeat
			objJump(objIndex)
			sleep(3/15)
		until false
	end}
	dialog("Yippee! Papa praised me!\n[PAUSE]I'm gonna go tell Mama! [SLEEP 9][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
	end}
	objSetVisible(19, false)
	objSetVisible(18, false)
	objSetSolid(18, true)
	objSetSolid(19, true)
	pixelateScreen(13)
	eventFlagSet(1350, false)
	eventFlagSet(408, true)
end

return map
