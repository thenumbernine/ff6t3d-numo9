local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map68_ ----------------
-- Cave to South Figaro (WoR)

map.npc[0]=||do
	dialog"SIGFRIED: Pretty dangerous from here on. I'll go in first and clear out all the monsters. Wait here."
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		objSetVisible(objIndex, false)
	end}
	eventFlagSet(920, false)
	eventFlagSet(921, true)
end

return map
