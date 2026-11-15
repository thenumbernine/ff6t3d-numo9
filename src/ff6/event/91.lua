local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map91_ ----------------
--- South Figaro: Docks

local docksEvents = require 'ff6.event.docks'
local NikeahBound = docksEvents!.NikeahBound
local GetAway = docksEvents!.GetAway

-- also map47_npc0
map.npc[0] = NikeahBound
map.npc[1] = NikeahBound

-- also map90_npc1=map90_npc2, map90_npc3, map90_npc4, map187_npc1, map187_npc2, map187_npc3, map187_npc4
-- used by:
-- 90 (WoR cave to south figaro turtle room)
-- 91 (south figaro docks)
-- 187 (nikeah docks)
map.npc[2] = GetAway
map.npc[3] = GetAway
map.npc[4] = GetAway
map.npc[5] = GetAway

map.start = docksEvents!.DocksStart

map.touch[0]=map.touch[1]:=map.touch[2]:=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=74, zUpper=true, dir=0, pos={0x13, 0x36}, useStartEvent=true}
end

map.touch[3]=map.touch[4]:=||do
	if not eventFlagGet(72) or eventFlagGet(630) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	playSong(43)
	dialog"Imperial troops are milling about.\nGotta jam without being seen!"
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 3)
	end}
	sleep(1)
	createObj(23)
	objSetVisible(23, true)
	objScript{objIndex=23, cb=|objIndex|do
		objMove(objIndex, 3, 2)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
	end}
	sleep(3/4)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	fadeOut(4)
	waitForFade()
	objSetVisible(49, false)
	eventFlagSet(460, true)
	setMap{mapIndex=47, zUpper=true, dir=0, pos={0x32, 0x22}, useStartEvent=true, async=true}
	eventFlagSet(460, false)
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 3, 2)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
	end}
	sleep(3/4)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objSetVisible(49, true)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objAction(objIndex, 9, false)
		sleep(8/15)
		objSetDir(objIndex, 3)
	end}
	dialog"Use caution."
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 4)
	end}
	setMap{mapIndex=0, dir=0, pos={0x55, 0x6f}}
	endScript()
end

return map
