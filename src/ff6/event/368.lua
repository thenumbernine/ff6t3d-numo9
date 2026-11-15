local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map368_ ----------------
-- Fanatics' Tower: 3rd Treasure Room

local commonEvents = require 'ff6.event.common'
local _0c1f9f = commonEvents!._0c1f9f
local PostBattle = commonEvents!.PostBattle

map.npc[0]=||do
	eventBattle{eventBattleOptionsIndex=139, background=63}
	PostBattle()
	objSetVisible(16, false)
	eventFlagSet(1684, false)
	fadeIn()
	waitForFade()
	dialog"\n[TAB 6]Got “Pearl Lance”![END]"
	giveItem(33)
	_0c1f9f()
	setUserControl(true)
end

map.start=||do
	objEnableCollisionEvent(16, true)
end

return map
