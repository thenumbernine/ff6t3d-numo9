local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map181_ ----------------
-- Mt. Zozo: Cyan's Cliff

map.npc[2] = require 'ff6.event.189'.npc![0]

map.npc[3]=||do
	playSound(141)
	dialog"Found the key to [CYAN]'s treasure chest."
	objSetVisible(19, false)
	eventFlagSet(1669, false)
	eventFlagSet(663, true)
	setUserControl(true)
end

return map
