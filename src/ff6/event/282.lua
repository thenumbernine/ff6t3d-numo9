local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map282_ ----------------
-- Umaro's Cave: Second Cave

local commonEvents = require 'ff6.event.common'
local _0cd994 = commonEvents!._0cd994

local LandFromFall = require 'ff6.event.umaros-cave'!.LandFromFall

map.touch[0]=||do
	playSound(169)
	shakeScreen(242)
	setMapLayer{layer=1, x=14, y=30, w=1, h=2, data={241, 146}}
	setMapLayer{layer=2, x=14, y=30, w=1, h=2, data={17, 16}}
	refreshMapLayerChanges()
	_0cd994()	-- common
	setMap{mapIndex=281, dir=2, pos={0x2a, 0x35}, noFadeIn=true}
	LandFromFall()
end

map.touch[1]=||do
	playSound(169)
	shakeScreen(242)
	setMapLayer{layer=1, x=33, y=26, w=1, h=2, data={241, 146}}
	setMapLayer{layer=2, x=33, y=26, w=1, h=2, data={17, 16}}
	refreshMapLayerChanges()
	_0cd994()	-- common
	setMap{mapIndex=281, dir=2, pos={0x3c, 0x32}, noFadeIn=true}
	LandFromFall()
end

return map
