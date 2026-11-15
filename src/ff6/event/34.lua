local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map34_ ----------------
-- Narshe: Hills Maze (WoR)

local commonEvents = require 'ff6.event.common'
local _0c1f9f = commonEvents!._0c1f9f
local PostBattle = commonEvents!.PostBattle

map.touch[0] = commonEvents!.SavePoint

map.start=||do
	objEnableCollisionEvent(17, true)
end

map.npc[1]=||do
	eventBattle{eventBattleOptionsIndex=132, background=63}
	PostBattle()
	objSetVisible(17, false)
	eventFlagSet(1685, false)
	fadeIn()
	waitForFade()
	_0c1f9f()
	setUserControl(true)
end

return map
