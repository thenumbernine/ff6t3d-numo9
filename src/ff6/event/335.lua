local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map335_ ----------------
-- Kefka's Tower: Gold Dragon's Room

local commonEvents = require 'ff6.event.common'
local _0c1f9f = commonEvents!._0c1f9f
local PostBattle = commonEvents!.PostBattle
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC

map.start=||do
	setMapLayer{layer=1, x=87, y=30, w=1, h=4, data={101, 117, 116, 113}, refresh=true}
end

map.npc[0]=||do
	MoveToFaceUpAtNPC()
	for i=1,4 do
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 3)
		end}
		playSound(239)
	end
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
		objJump(objIndex)
		objSetDir(objIndex, 2)
		sleep(8/15)
	end}
	eventBattle{eventBattleOptionsIndex=135, background=63}
	PostBattle()
	objSetVisible(16, false)
	eventFlagSet(1715, false)
	fadeIn()
	waitForFade()
	_0c1f9f()	-- common
	setUserControl(true)
end

return map
