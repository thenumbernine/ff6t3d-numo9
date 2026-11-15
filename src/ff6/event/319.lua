local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map319_ ----------------
-- Cyan's Dream: Cliffs

local commonEvents = require 'ff6.event.common'
local _0b6a4c = commonEvents!._0b6a4c
local _0b6a55 = commonEvents!._0b6a55
local _0b6a22 = commonEvents!._0b6a22
local _0b6a09 = commonEvents!._0b6a09
local _0ac7fe = commonEvents!._0ac7fe

map.start = commonEvents!._0b6a4c

map.touch[1]=||do
	if eventFlagGet(388) then return end
	changeMapPalette(14, 4)
	map.start()
	setUserControl(true)
	objSetSolid(16, false)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(4/15)
		objSetDir(objIndex, 2)
		sleep(4/15)
		objSetDir(objIndex, 1)
		sleep(4/15)
		objSetDir(objIndex, 3)
		sleep(4/15)
		objSetDir(objIndex, 2)
		sleep(5/15)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 3)
		objSetVisible(objIndex, false)
	end}
	objSetVisible(17, false)
	deleteObj(17)
	sortObjects()
	eventFlagSet(1349, false)
	eventFlagSet(388, true)
	objSetSolid(16, true)
end

map.touch[0]=||do
	playSound(169)
	setMapLayer{layer=1, x=13, y=25, w=4, h=1, data={248, 249, 250, 251}, refresh=true}
	setScreenLocked(true)
	sleep(1/2)
	eventFlagSet(391, false)
	playSound(186)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 3)
	end}
	pixelateScreen(5)
	fadeOut(5)
	waitForFade()
	objStatusAnd(49, 0xfff7)
	objStatusAnd(50, 0xfff7)
	objStatusAnd(51, 0xfff7)
	sleep(2)
	objSetVehicle(49, 0, false)
	setScreenLocked(false)
	setMap{mapIndex=126, dir=2, pos={0x08, 0x08}, noFadeIn=true, useStartEvent=true, async=true}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	sleep(2)
	pixelateScreen(8)
	fadeIn(4)
	sleep(15/4)
	_0b6a09()	-- common
	setUserControl(false)
	sleep(5/4)
	playSound(24)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(4/15)
		objSetDir(objIndex, 1)
		sleep(4/15)
		objSetDir(objIndex, 0)
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objAction(objIndex, 10, false)
	end}
	eventFlagSet(1351, true)
	createObj(17)
	createObj(18)
	sortObjects()
	changeMapPalette(15, 0)
	_0b6a55()	-- common
	pixelateScreen(14)
	flashScreenColor(32)
	playSound(2)
	objSetVisible(17, true)
	pixelateScreen(14)
	flashScreenColor(32)
	playSound(2)
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(3/15)
	end}
	pixelateScreen(14)
	flashScreenColor(32)
	playSound(2)
	objSetVisible(18, true)
	flashScreenColor(32)
	sleep(1)
	fadeInSong(23, 48)
	dialog("\nPlease…\n[PAUSE]Save my husband…\n[PAUSE]Save [CYAN]…", {hideBG=true,bottomOfScreen=true})
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	dialog("Where are we?!", {bottomOfScreen=true})
	sleep(3/4)
	dialog("\nWe're inside…\n[PAUSE][CYAN]'s soul…", {hideBG=true,bottomOfScreen=true})
	sleep(1)
	eventFlagSet(1527, true)
	createObj(16)
	sortObjects()
	_0b6a22()	-- common
	deleteObj(16)
	sortObjects()
	eventFlagSet(1527, false)
	sleep(1)
	dialog("\nMy husband… [PAUSE][CYAN] continues to torture himself…[CLEAR]\nHe failed to defend Doma…\n[PAUSE]The world's slowly dying…\n[PAUSE]and then there's his family…", {hideBG=true,bottomOfScreen=true})
	objScript{objIndex=18, block=true, cb=|objIndex|do
		sleep(2/15)
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
	end}
	dialog("\nA beast known as Wrexsoul is taking advantage of him.", {hideBG=true,bottomOfScreen=true})
	objScript{objIndex=49, block=true, cb=|objIndex|do
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do _0ac7fe() end	-- common
	objScript{objIndex=49, block=true, cb=|objIndex|do
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	sleep(3/4)
	dialog("Wrexsoul is a composite monster, made up of wretched spirits who were dispatched in meaningless wars.", {hideBG=true,bottomOfScreen=true})
	sleep(3/4)
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		repeat
			objJump(objIndex)
			sleep(4/15)
		until false
	end}
	dialog("\nThey're wreaking havoc on Papa!\nPlease help him!!", {hideBG=true,bottomOfScreen=true})
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(4/15)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(3/15)
		objSetDir(objIndex, 0)
		sleep(3/15)
		objAction(objIndex, 33, false)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	fadeOutSong(80)
	sleep(8/4)
	pixelateScreen(13)
	sleep(3/4)
	objSetVisible(17, false)
	objSetVisible(18, false)
	pixelateScreen(13)
	eventFlagSet(1352, true)
	createObj(19)
	sortObjects()
	pixelateScreen(13)
	playSound(209)
	objSetVisible(19, true)
	sleep(3/4)
	dialog("\nPlease… [PAUSE]help [CYAN]…[CLEAR]\nPapa doesn't deserve this…!", {hideBG=true,bottomOfScreen=true})
	eventFlagSet(1351, false)
end

return map
