return |env|do setfenv(1, env)
---------------- map34_ ----------------
-- Narshe: Hills Maze (WoR)

map34_touch0 = assert(SavePoint)

map34_start=||do
	objEnableCollisionEvent(17, true)
end

map34_npc1=||do
	eventBattle{eventBattleOptionsIndex=132, background=63}
	PostBattle()
	objSetVisible(17, false)
	mapFlagSet(1685, false)
	fadeIn()
	waitForFade()
	_0c1f9f()
	setUserControl(true)
end

end	-- setfenv
