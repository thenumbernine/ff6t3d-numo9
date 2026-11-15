local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map175_ ----------------
-- Serpent Trench: Caves

local crescentMountainEvents = require 'ff6.event.crescent-mountain'
local _0a8b8e = crescentMountainEvents!._0a8b8e
local _0a8be3 = crescentMountainEvents!._0a8be3

-- map175 only
local _0aee5a=||do
	setMapLayer{layer=1, x=47, y=38, w=6, h=6, data={0, 0, 17, 28, 84, 106, 0, 0, 17, 28, 17, 83, 17, 17, 17, 28, 17, 0, 28, 28, 28, 28, 28, 17, 28, 28, 241, 28, 28, 178, 179, 180, 28, 178, 179, 232}, refresh=true}
	setMapLayer{layer=2, x=49, y=42, w=1, h=1, data={1}, refresh=true}
end

map.touch[3]=||do
	if eventFlagGet(496) then return end
	eventFlagSet(496, true)
	setUserControl(true)
	_0aee5a()
	playSound(234)
	setLayerVel(3, 0, -8, true)
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 5, 7}
		sleep(5/60)
	end
	setLayerVel(3, 0, 0, true)
end

map.touch[0]=||do
	setMap{mapIndex=2, dir=2, pos={0x53, 0x43}, vehicle=1}
	vehicleScript{cb=|objIndex|do
		vehicleMove(36, 14)
		sleep(3/60)
		vehicleMove(17, 7)
		vehicleMove(32, 16)
		sleep(1/60)
		if not eventFlagGet(295) then return _0a8b8e(objIndex) end
		endScript()
	end}
end

map.touch[1]=||do
	setMap{mapIndex=2, dir=2, pos={0x1f, 0x21}, vehicle=1}
	vehicleScript{cb=|objIndex|do
		vehicleMove(4, 4)
		sleep(2/60)
		vehicleMove(48, 16)
		sleep(32/60)
		vehicleMove(8, 22)
		sleep(4/60)
		vehicleMove(68, 16)
		if not eventFlagGet(295) then return _0a8be3(objIndex) end
		return map.touch[2]()
	end}
end

map.touch[2]=||do
	if not eventFlagGet(496) then return end
	setMap{mapIndex=175, zUpper=true, dir=2, pos={0x0b, 0x13}}
end

map.start=||do
	if not eventFlagGet(496) then return end
	setMapLayer{layer=3, x=46, y=38, w=7, h=7, data={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}, refresh=true}
	return _0aee5a()
end

return map
