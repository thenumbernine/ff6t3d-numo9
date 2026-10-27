local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map320_ ----------------
-- Cyan's Dream: Caves

local commonEvents = require 'ff6.event.common'

map.start = commonEvents!._0b6a4c

map.touch[0]=||do
	if not mapFlagGet(388) and not mapFlagGet(496) then
		mapFlagSet(496, true)
		mapFlagSet(1349, true)
	end
end

return map
