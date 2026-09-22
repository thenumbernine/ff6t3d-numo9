return |env|do setfenv(1, env)
---------------- map181_ ----------------
-- Mt. Zozo: Cyan's Cliff

map181_npc2 = assert(map189_npc0)

map181_npc3=||do
	playSound(141)
	dialog"Found the key to [CYAN]'s treasure chest."
	objSetVisible(19, false)
	mapFlagSet(1669, false)
	mapFlagSet(663, true)
	setUserControl(true)
end

end	-- setfenv
