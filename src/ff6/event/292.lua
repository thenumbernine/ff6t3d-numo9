local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map292_ ----------------
-- Kefka's Tower: Small Switch Room

local _0c1305=||do
	setMapLayer{layer=1, x=81, y=13, w=4, h=3, data={32, 34, 196, 197, 7, 7, 212, 213, 105, 105, 66, 64}}
	setMapLayer{layer=2, x=82, y=13, w=3, h=3, data={77, 78, 62, 74, 77, 78, 110, 0, 0}}
	refreshMapLayerChanges()
end

map.start=||do
	if not eventFlagGet(98) then return end
	_0c1305()
end

map.touch[0]=||do
	if eventFlagGet(98) then return end
	playSound(150)
	sleep(1/2)
	if eventFlagGet(712) then return end
	setMapLayer{layer=1, x=81, y=13, w=3, h=3, data={32, 196, 197, 7, 212, 213, 105, 66, 64}}
	setMapLayer{layer=2, x=81, y=13, w=3, h=3, data={76, 77, 78, 77, 74, 77, 109, 0, 0}}
	refreshMapLayerChanges()
	playSound(187)
	sleep(2/60)
	_0c1305()
	playSound(187)
	eventFlagSet(98, true)
end

return map
