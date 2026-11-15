local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map331_ ----------------
-- Kefka's Tower: Atma's Room

local commonEvents = require 'ff6.event.common'
local _0c9ad5 = commonEvents!._0c9ad5
local PostBattle = commonEvents!.PostBattle

map.touch[1] = commonEvents!.SavePoint

map.start=||do
	setMapLayer{layer=1, x=86, y=46, w=1, h=3, data={3, 5, 21}}
	setMapLayer{layer=2, x=86, y=46, w=1, h=3, data={101, 17, 54}}
	refreshMapLayerChanges()
end

map.touch[0]=||do
	setMap{mapIndex=329, dir=2, pos={0x70, 0x07}, useStartEvent=true}
	setMapLayer{layer=1, x=112, y=5, w=1, h=2, data={4, 20}, refresh=true}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(1/4)
	for i=1,3 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 22, false)
		end}
		sleep(2/60)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
		end}
		sleep(2/60)
	end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	sleep(4/60)
	playSound(186)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 6)
		objAction(objIndex, 9, false)
	end}
	playSound(181)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
		objEnableAnimation(objIndex)
	end}
	setUserControl(true)
end

map.npc[0]=||do
	eventBattle{eventBattleOptionsIndex=112, background=63}
	PostBattle()
	createObj(17)
	sortObjects()
	objSetVisible(16, false)
	eventFlagSet(1725, false)
	fadeIn()
	waitForFade()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	sleep(4/60)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 10, false)
	end}
	sleep(1/2)
	_0c9ad5()	-- common
	objSetVisible(17, true)
	eventFlagSet(1726, true)
	setUserControl(true)
end

return map
