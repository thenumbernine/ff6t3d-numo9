local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map281_ ----------------
-- Umaro's Cave: Other Caves

local commonEvents = require 'ff6.event.common'
local _0cd994 = commonEvents!._0cd994

local LandFromFall = require 'ff6.event.umaros-cave'!.LandFromFall

map.touch[0]=||do
	if eventFlagGet(437) then return end
	eventFlagSet(633, true)	-- WoB_UnusedUmaroCave
	eventFlagSet(437, true)
end

map.touch[1]=||do
	playSound(169)
	shakeScreen(242)
	setMapLayer{layer=1, x=10, y=54, w=1, h=2, data={241, 146}}
	setMapLayer{layer=2, x=10, y=54, w=1, h=2, data={17, 16}}
	refreshMapLayerChanges()
	_0cd994()
	setMap{mapIndex=281, dir=2, pos={0x30, 0x32}, noFadeIn=true}
	LandFromFall()
end

map.touch[2]=||do
	playSound(169)
	shakeScreen(242)
	setMapLayer{layer=1, x=11, y=53, w=1, h=2, data={241, 146}}
	setMapLayer{layer=2, x=11, y=53, w=1, h=2, data={17, 16}}
	refreshMapLayerChanges()
	_0cd994()
	setMap{mapIndex=281, dir=2, pos={0x31, 0x31}, noFadeIn=true}
	LandFromFall()
end

map.touch[3]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	playSound(150)
	sleep(1/2)
	playSound(169)
	shakeScreen(242)
	setMapLayer{layer=1, x=31, y=9, w=1, h=2, data={241, 146}}
	setMapLayer{layer=2, x=31, y=9, w=1, h=2, data={17, 16}}
	refreshMapLayerChanges()
	_0cd994()
	setMap{mapIndex=281, dir=2, pos={0x3b, 0x26}, noFadeIn=true}
	LandFromFall()
end

map.touch[4]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	playSound(150)
	sleep(1/2)
	playSound(169)
	shakeScreen(242)
	setMapLayer{layer=1, x=40, y=12, w=1, h=2, data={241, 146}}
	setMapLayer{layer=2, x=40, y=12, w=1, h=2, data={17, 16}}
	refreshMapLayerChanges()
	_0cd994()
	setMap{mapIndex=283, dir=2, pos={0x3a, 0x15}, noFadeIn=true}
	LandFromFall()
end

return map
