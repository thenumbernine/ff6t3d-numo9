local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map234_ ----------------
-- Opera House: Stage (Intro)

local map231 = require 'ff6.event.231'
map.npc[7] = map231.npc![7]
map.npc[8] = map231.npc![8]
map.npc[9] = map231.npc![9]
map.npc[10] = map231.npc![10]
map.npc[0] = map231.npc![17]

map.start=||do
	spcInterrupt(0xff1081)
	if mapFlagGet(90) then
		_0ad1d8()
	end
	if mapFlagGet(89) then
		_0ad0c2()
	end
end

return map
