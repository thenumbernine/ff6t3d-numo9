return |env|do setfenv(1, env)
---------------- map68_ ----------------
-- Cave to South Figaro (WoR)

map68_npc0=||do
	dialog"SIGFRIED: Pretty dangerous from here on. I'll go in first and clear out all the monsters. Wait here."
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		objSetVisible(objIndex, false)
	end}
	mapFlagSet(920, false)
	mapFlagSet(921, true)
end

end	-- setfenv
