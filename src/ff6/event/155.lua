local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map155_ ----------------
-- Baren Falls: Interior

local commonEvents = require 'ff6.event.common'
local _0b6a37 = commonEvents!._0b6a37

map.start=||do
	spcInterrupt(0x801e10)
end
map.touch[1]=||do
	spcInterrupt(0xbb0881)
end

map.touch[0]=||do
	if eventFlagGet(496) then return end
	eventFlagSet(496, true)
	return _0b6a37()
end

return map
