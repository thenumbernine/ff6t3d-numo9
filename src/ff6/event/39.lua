local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map39_ ----------------
-- Narshe South Exterior Intro

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle

map.touch[3]=||do
	if eventFlagGet(305) then return end	-- NarsheGuards5
	createObj(16)
	createObj(17)
	createObj(18)
	createObj(19)
	sortObjects()
	objSetSolid(16, false)
	objSetSolid(17, false)
	objSetSolid(18, false)
	objSetSolid(19, false)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 29, 30)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetPos(objIndex, 29, 29)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 29, 28)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 29, 27)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objSetVisible(16, true)
	objSetVisible(17, true)
	objSetVisible(18, true)
	objSetVisible(19, true)
	sortObjects()
	dialog"GUARD: We must defend the mines!"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 2, 5)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 4)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 6)
	end}
	sleep(3/4)
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 1)
	end}
	eventBattle{eventBattleOptionsIndex=4, background=63}
	PostBattle()
	objSetVisible(18, false)
	objSetVisible(19, false)
	objSetVisible(16, false)
	objSetVisible(17, false)
	sortObjects()
	fadeIn()
	waitForFade()
	eventFlagSet(305, true)	-- NarsheGuards5
	setUserControl(true)
end

map.touch[1]=||do
	if eventFlagGet(299) then return end	-- Narshe_EnteredCave
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	map.touch[0]()
end

map.touch[2]=||do
	if eventFlagGet(299) then return end	-- Narshe_EnteredCave
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	map.touch[0]()
end

map.touch[0]=||do
	if eventFlagGet(299) then return end	-- Narshe_EnteredCave
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	partySetChars(0, 14, 15, 255)
	objSetVehicle(0, 2, true)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objSetVisible(0, true)
	createObj(14)
	createObj(15)
	objSetSolid(14, false)
	objSetSolid(15, false)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetPos(objIndex, 31, 22)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objSetPos(objIndex, 31, 22)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objSetVehicle(14, 2, true)
	objSetVehicle(15, 2, true)
	objSetVisible(14, true)
	objSetVisible(15, true)
	sortObjects()
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=14, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	objScript{objIndex=14, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=15, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"WEDGE: According to our source, the frozen Esper was found in a new mine shaft.\n…Maybe this one."
	sleep(1)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=14, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 2)
		objSetVisible(objIndex, false)
	end}
	sortObjects()
	objSetSolid(14, true)
	objSetSolid(15, true)
	eventFlagSet(299, true)	-- Narshe_EnteredCave
end

return map
