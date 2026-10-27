local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map187_ ----------------
-- Nikeah: Docks

local ChooseAScenarioKupo = require 'ff6.event.story-3-fork'!.ChooseAScenarioKupo

local docksEvents = require 'ff6.event.docks'
local GetAway = docksEvents!.GetAway
local _0a92ca = docksEvents!._0a92ca

map.npc[0] = docksEvents!.SouthFigaroBound
map.npc[1] = GetAway
map.npc[2] = GetAway
map.npc[3] = GetAway
map.npc[4] = GetAway

map.touch[0]=||do
	if mapFlagGet(172) or not mapFlagGet(888) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		sleep(4/15)
		objAction(objIndex, 9, false)
		sleep(6/15)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 9, true)
		objEnableAnimation(objIndex)
	end}
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 8)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	dialog"GERAD: Oh, yeah, you know how to get into Figaro Castle, don't you?![CLEAR]HENCHMAN: G'ho ho, do we ever!"
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objAction(objIndex, 22, false)
		sleep(2/15)
		objAction(objIndex, 24, false)
	end}
	dialog"GERAD: Yeah, You lead the way since it's buried."
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 8)
	end}
	setScreenLocked(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 7)
		objMove(objIndex, 2, 4)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		objAction(objIndex, 9, false)
	end}
	sleep(2)
	mapFlagSet(1022, true)
	return _0a92ca()
end

map.start=||do
	if mapFlagGet(164) then
		playSong(29)
	else
		playSong(42)
	end
end

return map
