local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map34_ ----------------
-- Narshe: Hills Maze (WoR)

map.touch[0] = require 'ff6.event.common'!.SavePoint

map.start=||do
	objEnableCollisionEvent(17, true)
end

map.npc[1]=||do
	eventBattle{eventBattleOptionsIndex=132, background=63}
	PostBattle()
	objSetVisible(17, false)
	mapFlagSet(1685, false)
	fadeIn()
	waitForFade()
	_0c1f9f()
	setUserControl(true)
end

return map
