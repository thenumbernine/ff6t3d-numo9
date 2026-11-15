local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map3_ ----------------
-- Empty
-- setMap from:
-- WorldTent()
-- BlackjackGround()
-- used by top of kefka's tower (356, 357)

local airshipEvents = require 'ff6.event.airship'
map.touch[1] = airshipEvents!.FloatingIslandCinematic

local commonEvents = require 'ff6.event.common'
map.touch[0] = commonEvents!.TentAnimationWorld

map.start=||do
	if not eventFlagGet(701) then return end
	objSetVisible(49, false)
	eventFlagSet(701, false)
end

return map
