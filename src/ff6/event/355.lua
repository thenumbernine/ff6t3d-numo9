local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map355_ ----------------
-- Kefka's Tower: Doom/Upper Switch Rooms

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle

local kefkasTowerEvents = require 'ff6.event.kefkas-tower'
local _0c17b2 = kefkasTowerEvents!._0c17b2
local _0c17df = kefkasTowerEvents!._0c17df

map.touch[7] = commonEvents!.SavePoint

-- 355 only
local _0c12b1=||do
	setMapLayer{layer=1, x=38, y=14, w=3, h=5, data={68, 98, 69, 68, 82, 69, 226, 98, 226, 2, 82, 2, 2, 98, 2}}
	setMapLayer{layer=2, x=38, y=14, w=3, h=5, data={17, 0, 17, 33, 0, 33, 190, 0, 191, 206, 0, 207, 222, 0, 223}}
	refreshMapLayerChanges()
end

-- 355 only
local _0c12db=||do
	setMapLayer{layer=1, x=38, y=10, w=3, h=4, data={28, 98, 25, 68, 82, 69, 68, 98, 69, 68, 82, 69}}
	setMapLayer{layer=2, x=38, y=10, w=3, h=4, data={17, 33, 17, 33, 0, 33, 17, 0, 17, 33, 0, 33}}
	refreshMapLayerChanges()
end

-- 355 only
local _0c1275=||do
	setMapLayer{layer=1, x=38, y=6, w=3, h=3, data={69, 55, 116, 85, 55, 84, 101, 55, 100}}
	setMapLayer{layer=2, x=38, y=6, w=3, h=3, data={221, 1, 20, 237, 1, 252, 221, 220, 220}}
	refreshMapLayerChanges()
end

-- 355 only
local _0c1293=||do
	setMapLayer{layer=1, x=38, y=3, w=3, h=3, data={8, 5, 6, 25, 21, 28, 69, 55, 68}}
	setMapLayer{layer=2, x=38, y=3, w=3, h=3, data={221, 0, 173, 237, 0, 173, 253, 1, 189}}
	refreshMapLayerChanges()
end

map.start=||do
	changeMapPalette(15, 16)
	if eventFlagGet(113) then
		_0c12b1()
		_0c12db()
	end
	if eventFlagGet(103) then
		_0c1275()
		_0c1293()
	end
	if eventFlagGet(101) then
		setMapLayer{layer=1, x=36, y=7, w=1, h=3, data={69, 69, 69}}
		setMapLayer{layer=2, x=36, y=9, w=1, h=1, data={17}}
		refreshMapLayerChanges()
	end
	if eventFlagGet(102) then
		setMapLayer{layer=1, x=42, y=7, w=1, h=3, data={68, 68, 68}}
		setMapLayer{layer=2, x=42, y=9, w=1, h=1, data={17}}
		refreshMapLayerChanges()
	end
end

map.touch[0]=||do
	if eventFlagGet(101) then return end
	setMapLayer{layer=1, x=36, y=7, w=1, h=3, data={69, 69, 69}}
	setMapLayer{layer=2, x=36, y=9, w=1, h=1, data={17}}
	refreshMapLayerChanges()
	playSound(187)
	eventFlagSet(101, true)
end

map.touch[1]=||do
	if eventFlagGet(102) then return end
	setMapLayer{layer=1, x=42, y=7, w=1, h=3, data={68, 68, 68}}
	setMapLayer{layer=2, x=42, y=9, w=1, h=1, data={17}}
	refreshMapLayerChanges()
	playSound(187)
	eventFlagSet(102, true)
end

map.touch[2]=map.touch[3]:=map.touch[4]:=||do
	setCharSwitchFlags(0xe4)
	if eventFlagGet(417) and not eventFlagGet(709) then
		playSound(150)
		eventFlagSet(709, true)
	end
	setCharSwitchFlags(0xe4)
	if eventFlagGet(418) and not eventFlagGet(713) then
		playSound(150)
		eventFlagSet(713, true)
	end
	setCharSwitchFlags(0xe4)
	if eventFlagGet(419) and not eventFlagGet(717) then
		playSound(150)
		eventFlagSet(717, true)
	end

	--_0c15f8
	if not eventFlagGet(709) or not eventFlagGet(713) or not eventFlagGet(717) then return end
	if not eventFlagGet(103) then
		_0c1275()
		playSound(187)
		sleep(1/4)
		_0c1293()
		playSound(187)
		sleep(1/2)
		eventFlagSet(103, true)
	end
	if eventFlagGet(113) then
		--_0c1636
		eventFlagSet(709, false)
		eventFlagSet(713, false)
		eventFlagSet(717, false)
		if not eventFlagGet(208) then return end
		setMapLayer{layer=1, x=38, y=10, w=3, h=4, data={22, 23, 24, 38, 55, 40, 38, 55, 40, 54, 55, 56}}
		setMapLayer{layer=2, x=38, y=10, w=3, h=4, data={17, 33, 17, 0, 0, 0, 0, 0, 0, 0, 0, 0}}
		refreshMapLayerChanges()
		playSound(187)
		sleep(1/4)
		setMapLayer{layer=1, x=38, y=14, w=3, h=5, data={70, 71, 72, 96, 96, 96, 226, 96, 226, 1, 96, 1, 2, 96, 2}}
		setMapLayer{layer=2, x=38, y=14, w=3, h=5, data={0, 0, 0, 0, 0, 0, 190, 0, 191, 206, 0, 207, 222, 0, 223}}
		refreshMapLayerChanges()
		playSound(187)
		sleep(1/2)
		eventFlagSet(113, false)
		setUserControl(true)
	else
		_0c12b1()
		playSound(187)
		sleep(1/2)
		_0c12db()
		playSound(187)
		sleep(1/2)
		eventFlagSet(113, true)
		eventFlagSet(709, false)
		eventFlagSet(713, false)
		eventFlagSet(717, false)
		setUserControl(true)
	end
end

map.touch[5]=||do
	if eventFlagGet(113) then
		setMap{mapIndex=337, dir=2, pos={0x08, 0x05}, useStartEvent=true}
	else
		setMap{mapIndex=337, dir=2, pos={0x08, 0x0c}, useStartEvent=true}
	end
end

map.touch[6]=||do
	if eventFlagGet(114) then return end
	eventBattle{eventBattleOptionsIndex=98, background=63}
	PostBattle()
	createObj(22)
	sortObjects()
	fadeIn()
	waitForFade()
	_0c17b2()
	objSetVisible(19, false)
	objSetVisible(20, false)
	objSetVisible(21, false)
	eventFlagSet(1712, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
		objJump(objIndex)
		objMoveDiag(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(3/15)
		objAction(objIndex, 10, false)
		objEnableAnimation(objIndex)
	end}
	sleep(1/2)
	playSound(141)
	objSetVisible(22, true)
	eventFlagSet(1720, true)
	eventFlagSet(114, true)
	_0c17df()
	setUserControl(true)
end

local map409 = require 'ff6.event.409'
map.touch[8] = map409.touch![0]
map.touch[9] = map409.touch![1]

return map
