return |env|do setfenv(1, env)
---------------- map368_ ----------------
-- Fanatics' Tower: 3rd Treasure Room

map368_npc0=||do
	eventBattle{eventBattleOptionsIndex=139, background=63}
	PostBattle()
	objSetVisible(16, false)
	mapFlagSet(1684, false)
	fadeIn()
	waitForFade()
	dialog"\n[TAB 6]Got “Pearl Lance”![END]"
	giveItem(33)
	_0c1f9f()
	setUserControl(true)
end

map368_start=||do
	objEnableCollisionEvent(16, true)
end

end	-- setfenv
