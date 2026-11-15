local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map234_ ----------------
-- Opera House: Stage (Intro)

local operaHouseEvents = require 'ff6.event.opera-house'
local _0ad0c2 = operaHouseEvents!._0ad0c2
local _0ad1d8 = operaHouseEvents!._0ad1d8

local map231 = require 'ff6.event.231'
map.npc[7] = map231.npc![7]
map.npc[8] = map231.npc![8]
map.npc[9] = map231.npc![9]
map.npc[10] = map231.npc![10]
map.npc[0] = map231.npc![17]

map.start=||do
	spcInterrupt(0xff1081)
	if eventFlagGet(90) then
		_0ad1d8()
	end
	if eventFlagGet(89) then
		_0ad0c2()
	end
end

return map
