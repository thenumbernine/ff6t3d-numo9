local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map179_ ----------------
-- Mt. Zozo: Interior

local commonEvents = require 'ff6.event.common'
local _0c1f9f = commonEvents!._0c1f9f
local PostBattle = commonEvents!.PostBattle

map.touch[1] = commonEvents!.SavePoint

-- 179 only
local _0c439f=||do
	eventFlagSet(458, true)
	objEnableCollisionEvent(16, true)
	objSetSolid(16, false)
	objScript{objIndex=16, cb=|objIndex|do
		repeat
			objSetSpeed(objIndex, 5)
			objMove(objIndex, 1, 3)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 8)
			objMove(objIndex, 2, 3)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objMove(objIndex, 2, 6)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 11)
			objMoveDiag(objIndex, 11)
			objMoveDiag(objIndex, 11)
			objMoveDiag(objIndex, 11)
			objMoveDiag(objIndex, 11)
			objMoveDiag(objIndex, 11)
			objMoveDiag(objIndex, 11)
			objMoveDiag(objIndex, 11)
			objMove(objIndex, 0, 6)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMove(objIndex, 1, 1)
		until false
	end}
end

map.touch[0]=||do
	if eventFlagGet(665) or eventFlagGet(666) then return end
	playSound(166)
	setMapLayer{layer=1, x=47, y=6, w=1, h=1, data={18}, refresh=true}
	createObj(16)
	sortObjects()
	sleep(1/2)
	objSetVisible(16, true)
	playSound(141)
	eventFlagSet(1670, true)
	eventFlagSet(665, true)
	sleep(1)
	_0c439f()
	setUserControl(true)
end

map.start=||do
	if not eventFlagGet(665) then return end
	setMapLayer{layer=1, x=47, y=6, w=1, h=1, data={18}, refresh=true}
	if not eventFlagGet(665) or eventFlagGet(666) then return end
	if eventFlagGet(438) then return end
	return _0c439f()
end

map.npc[0]=||do
	eventBattle{eventBattleOptionsIndex=133, background=63}
	PostBattle()
	objSetVisible(16, false)
	eventFlagSet(1670, false)
	eventFlagSet(666, true)
	fadeIn()
	waitForFade()
	_0c1f9f()
	setUserControl(true)
end

return map
