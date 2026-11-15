local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map320_ ----------------
-- Cyan's Dream: Caves

local commonEvents = require 'ff6.event.common'

map.start = commonEvents!._0b6a4c

map.touch[0]=||do
	if not eventFlagGet(388) and not eventFlagGet(496) then
		eventFlagSet(496, true)
		eventFlagSet(1349, true)
	end
end

return map
