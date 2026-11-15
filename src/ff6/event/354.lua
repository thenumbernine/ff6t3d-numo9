local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map354_ ----------------
-- Kefka's Tower: Goddess/Skull Dragon Rooms

local commonEvents = require 'ff6.event.common'
local _0c1f9f = commonEvents!._0c1f9f
local PostBattle = commonEvents!.PostBattle
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC

local kefkasTowerEvents = require 'ff6.event.kefkas-tower'
local _0c17b2 = kefkasTowerEvents!._0c17b2
local _0c17df = kefkasTowerEvents!._0c17df

map.touch[3] = commonEvents!.SavePoint

map.start=||do
	changeMapPalette(15, 16)
	setMapLayer{layer=1, x=77, y=30, w=1, h=4, data={101, 117, 117, 113}, refresh=true}
end

map.touch[0]=map.touch[1]:=map.touch[2]:=||do
	if eventFlagGet(115) then return end
	eventBattle{eventBattleOptionsIndex=99, background=63}
	PostBattle()
	createObj(19)
	sortObjects()
	fadeIn()
	waitForFade()
	_0c17b2()
	objSetVisible(16, false)
	objSetVisible(17, false)
	objSetVisible(18, false)
	eventFlagSet(1713, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 10, false)
	end}
	sleep(1/2)
	playSound(141)
	objSetVisible(19, true)
	eventFlagSet(1721, true)
	eventFlagSet(115, true)
	_0c17df()
	setUserControl(true)
end

map.npc[4]=||do
	MoveToFaceUpAtNPC()
	for i=1,4 do
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 3)
		end}
		playSound(239)
	end
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
		objJump(objIndex)
		objSetDir(objIndex, 2)
		sleep(8/15)
	end}
	eventBattle{eventBattleOptionsIndex=136, background=63}
	PostBattle()
	objSetVisible(20, false)
	eventFlagSet(1716, false)
	fadeIn()
	waitForFade()
	_0c1f9f()	-- common
	setUserControl(true)
end

return map
