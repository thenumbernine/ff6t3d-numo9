local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map291_ ----------------
-- Kefka's Tower: Guardian's Room

local commonEvents = require 'ff6.event.common'
local _0c9ae0 = commonEvents!._0c9ae0
local PostBattle = commonEvents!.PostBattle

map.touch[1] = commonEvents!.SavePoint

map.start=||do
	changeMapPalette(15, 13)
end

map.touch[0]=||do
	if eventFlagGet(188) then return end
	playSound(108)
	_0c9ae0()	-- common
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	playSound(108)
	_0c9ae0()	-- common
	sleep(1/2)
	eventBattle{eventBattleOptionsIndex=140, background=63}
	PostBattle()
	objSetVisible(16, false)
	objSetVisible(17, false)
	objSetVisible(18, false)
	objSetVisible(19, false)
	objSetVisible(20, false)
	objSetVisible(21, false)
	objSetVisible(22, false)
	objSetVisible(23, false)
	objSetVisible(24, false)
	createObj(25)
	sortObjects()
	objSetVisible(25, true)
	eventFlagSet(1723, false)
	eventFlagSet(1722, true)
	fadeIn()
	waitForFade()
	eventFlagSet(188, true)
	setUserControl(true)
end

return map
