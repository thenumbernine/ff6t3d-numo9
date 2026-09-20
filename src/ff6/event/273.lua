return |env|do setfenv(1, env)
---------------- map273_ ----------------
-- Magitek Research Facility: Number 024's Room

map273_npc0=||do
	eventBattle{eventBattleOptionsIndex=72, background=63}
	PostBattle()
	objSetVisible(16, false)
	sortObjects()
	mapFlagSet(1609, false)
	fadeIn()
	waitForFade()
end

end	-- setfenv
