local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map273_ ----------------
-- Magitek Research Facility: Number 024's Room

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle

map.npc[0]=||do
	eventBattle{eventBattleOptionsIndex=72, background=63}
	PostBattle()
	objSetVisible(16, false)
	sortObjects()
	mapFlagSet(1609, false)
	fadeIn()
	waitForFade()
end

return map
