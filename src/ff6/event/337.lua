local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map337_ ----------------
-- Kefka's Tower: Lower Switch Room

local commonEvents = require 'ff6.event.common'
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid

-- 337 only
local _0c1241=||do
	setMapLayer{layer=1, x=7, y=15, w=1, h=4, data={85, 101, 206, 53}}
	setMapLayer{layer=2, x=7, y=15, w=1, h=4, data={231, 231, 140, 231}}
	setMapLayer{layer=1, x=8, y=17, w=1, h=1, data={207}}
	refreshMapLayerChanges()
end

-- 337 only
local _0c125b=||do
	setMapLayer{layer=1, x=9, y=15, w=1, h=4, data={82, 98, 206, 50}}
	setMapLayer{layer=2, x=9, y=15, w=1, h=4, data={215, 215, 139, 231}}
	setMapLayer{layer=1, x=8, y=17, w=1, h=1, data={207}}
	refreshMapLayerChanges()
end

-- called by 337 and _0c14cd
local _0c1229=||do
	setMapLayer{layer=1, x=7, y=10, w=3, h=2, data={8, 9, 10, 24, 25, 26}}
	setMapLayer{layer=2, x=7, y=10, w=3, h=2, data={7, 7, 7, 226, 226, 226}}
	refreshMapLayerChanges()
end

-- 337 only
local _0c14cd=||do
	if eventFlagGet(128) or not eventFlagGet(712) or not eventFlagGet(716) then return end
	sleep(1/2)
	_0c1229()
	playSound(187)
	objSetVisible(22, false)
	eventFlagSet(1702, false)
	eventFlagSet(128, true)
	if eventFlagGet(116) then return end
	eventFlagSet(1711, false)
	eventFlagSet(1714, true)
	setUserControl(true)
end

-- 337 only
local _0c1544=||do
	dialog"Look out!\nGet outta the way!"
end

map.start=||do
	if eventFlagGet(208) then
		setMapLayer{layer=1, x=14, y=4, w=1, h=2, data={5, 21}}
		setMapLayer{layer=2, x=14, y=4, w=1, h=1, data={1}}
		refreshMapLayerChanges()
		setMapLayer{layer=1, x=2, y=4, w=1, h=2, data={5, 21}}
		setMapLayer{layer=2, x=2, y=4, w=1, h=1, data={1}}
		refreshMapLayerChanges()
	end
	if eventFlagGet(99) then
		_0c1241()
	end
	if eventFlagGet(100) then
		_0c125b()
	end
	if eventFlagGet(128) then
		_0c1229()
	end
	return
end

map.touch[0]=||do
	if eventFlagGet(712) then return end
	playSound(150)
	eventFlagSet(712, true)
	_0c14cd()
end

map.touch[1]=||do
	if eventFlagGet(716) then return end
	playSound(150)
	eventFlagSet(716, true)
	_0c14cd()
end

map.npc[6]=||do
	dialog"Locked!"
end

map.npc[2]=||do
	if eventFlagGet(712) then return _0c1544() end
	PartySetNotSolid()
	objSetSolid(18, false)
	objSetSolid(20, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 24, false)
	end}
	sleep(1/2)
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 1)
	end}
	playSound(186)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 4)
	end}
	playSound(187)
	createObj(20)
	sortObjects()
	objSetVisible(20, true)
	objSetVisible(18, false)
	eventFlagSet(1706, true)
	eventFlagSet(1701, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
	end}
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 8)
	end}
	_0c1241()
	playSound(187)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 8)
	end}
	setScreenLocked(false)
	PartySetSolid()
	eventFlagSet(99, true)
	setUserControl(true)
end

map.npc[3]=||do
	if eventFlagGet(716) then return _0c1544() end
	PartySetNotSolid()
	objSetSolid(19, false)
	objSetSolid(21, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 24, false)
	end}
	sleep(1/2)
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 1)
	end}
	playSound(186)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 4)
	end}
	playSound(187)
	createObj(21)
	sortObjects()
	objSetVisible(21, true)
	objSetVisible(19, false)
	eventFlagSet(1707, true)
	eventFlagSet(1703, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
	end}
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 8)
	end}
	_0c125b()
	playSound(187)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 8)
	end}
	setScreenLocked(false)
	PartySetSolid()
	eventFlagSet(100, true)
	setUserControl(true)
end

map.touch[2]=||do
	if eventFlagGet(208) then return end
	setMapLayer{layer=1, x=14, y=4, w=1, h=2, data={5, 21}}
	setMapLayer{layer=2, x=14, y=4, w=1, h=1, data={1}}
	refreshMapLayerChanges()
	playSound(187)
	sleep(1/2)
	setMapLayer{layer=1, x=2, y=4, w=1, h=2, data={5, 21}}
	setMapLayer{layer=2, x=2, y=4, w=1, h=1, data={1}}
	refreshMapLayerChanges()
	playSound(187)
	eventFlagSet(208, true)
end

return map
