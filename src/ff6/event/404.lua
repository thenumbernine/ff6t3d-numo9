local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map404_ ----------------
-- Ebot's Rock: Teleport Caves

local ebotsRockEvents = require 'ff6.event.ebots-rock'
local _0b6ffc = ebotsRockEvents!._0b6ffc
local _0b7013 = ebotsRockEvents!._0b7013
local _0b702a = ebotsRockEvents!._0b702a
local _0b7041 = ebotsRockEvents!._0b7041
local _0b7058 = ebotsRockEvents!._0b7058
local _0b706b = ebotsRockEvents!._0b706b
local _0b707e = ebotsRockEvents!._0b707e
local _0b7091 = ebotsRockEvents!._0b7091
local _0b6ef9 = ebotsRockEvents!._0b6ef9

local _0b752f=||do
	setMapLayer{layer=1, x=15, y=15, w=1, h=1, data={18}, refresh=true}
end
local _0b7536=||do
	setMapLayer{layer=1, x=5, y=27, w=1, h=1, data={18}, refresh=true}
end
local _0b753d=||do
	setMapLayer{layer=1, x=22, y=28, w=1, h=1, data={18}, refresh=true}
end
local _0b7544=||do
	setMapLayer{layer=1, x=26, y=6, w=1, h=1, data={18}, refresh=true}
end
local _0b754b=||do
	setMapLayer{layer=1, x=5, y=7, w=1, h=1, data={18}, refresh=true}
end

local _0b7418=||do
	eventFlagSet(472, true)
	if math.random() < .5 then
		--_0b742a
		if math.random() < .5 then
			--_0b7436
			dialog"\n  Received 2 pieces of “Coral.”"
			eventVars[7] += 2
		else
			dialog"\n  Received a piece of “Coral.”"
			eventVars[7] += 1
		end
	elseif math.random() < .5 then
		--_0b743e
		dialog"\n  Received 3 pieces of “Coral.”"
		eventVars[7] += 3
	else
		dialog"\n  Received 5 pieces of “Coral.”"
		eventVars[7] += 5
	end
end

map.touch[0]=||do
	setMapLayer{layer=1, x=3, y=6, w=1, h=1, data={122}, refresh=true}
	_0b6ef9()
end
map.touch[1]=||do
	setMapLayer{layer=1, x=15, y=4, w=1, h=1, data={122}, refresh=true}
	_0b6ef9()
end
map.touch[2]=||do
	setMapLayer{layer=1, x=25, y=5, w=1, h=1, data={122}, refresh=true}
	_0b6ef9()
end
map.touch[3]=||do
	setMapLayer{layer=1, x=3, y=16, w=1, h=1, data={122}, refresh=true}
	_0b6ef9()
end
map.touch[4]=||do
	setMapLayer{layer=1, x=18, y=16, w=1, h=1, data={122}, refresh=true}
	_0b6ef9()
end
map.touch[5]=||do
	setMapLayer{layer=1, x=26, y=17, w=1, h=1, data={122}, refresh=true}
	_0b6ef9()
end
map.touch[6]=||do
	setMapLayer{layer=1, x=4, y=27, w=1, h=1, data={122}, refresh=true}
	_0b6ef9()
end
map.touch[7]=||do
	setMapLayer{layer=1, x=14, y=28, w=1, h=1, data={122}, refresh=true}
	_0b6ef9()
end
map.touch[8]=||do
	setMapLayer{layer=1, x=28, y=27, w=1, h=1, data={122}, refresh=true}
	_0b6ef9()
end

map.npc[0]=||do
	if eventFlagGet(506) then return end
	eventFlagSet(506, true)
	playSound(166)
	_0b752f()
	_0b7418()
end
map.npc[1]=||do
	if eventFlagGet(507) then return end
	eventFlagSet(507, true)
	playSound(166)
	_0b7536()
	_0b7418()
end
map.npc[2]=||do
	if eventFlagGet(508) then return end
	eventFlagSet(508, true)
	playSound(166)
	_0b753d()
	_0b7418()
end
map.npc[3]=||do
	if eventFlagGet(509) then return end
	eventFlagSet(509, true)
	playSound(166)
	_0b7544()
	_0b7418()
end
map.npc[4]=||do
	if eventFlagGet(510) then return end
	eventFlagSet(510, true)
	playSound(166)
	_0b754b()
	_0b7418()
end

map.start=||do
	showLamp(20)

	--_0b750c
	if eventFlagGet(506) then _0b752f() end

	--_0b7513
	if eventFlagGet(507) then _0b7536() end

	--_0b751a
	if eventFlagGet(508) then _0b753d() end

	--_0b7521
	if eventFlagGet(509) then _0b7544() end

	--_0b7528
	if eventFlagGet(510) then _0b754b() end

	--_0b74a5
	if eventFlagGet(505) then
		setMapLayer{layer=1, x=23, y=17, w=1, h=1, data={13}, refresh=true}
	end

	if eventFlagGet(497) then return _0b6ffc() end
	if eventFlagGet(498) then return _0b7013() end
	if eventFlagGet(499) then return _0b702a() end
	if eventFlagGet(500) then return _0b7041() end
	if eventFlagGet(501) then return _0b7058() end
	if eventFlagGet(502) then return _0b706b() end
	if eventFlagGet(503) then return _0b707e() end
	if eventFlagGet(504) then return _0b7091() end
end

return map
