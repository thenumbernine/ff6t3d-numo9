return |env|do setfenv(1, env)
---------------- map398_ ----------------
-- Solitary Island: Beach (Fish)

map398_npc0=||do
	playSound(192)
	waitForSound()
	sleep(1)
end

map398_npc5=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 16, false)
	end}
	playSound(141)
	giveEsper(63)
	deleteObj(21)
	dialog"\n[TAB 5]Received the Magicite\n[TAB 14]“Palidor”![END]Th"
	mapFlagSet(923, false)
end

map398_npc1=||do
	deleteObj(17)
	mapFlagSet(873, false)
	mapFlagSet(466, true)
end
map398_npc2=||do
	deleteObj(18)
	mapFlagSet(874, false)
	mapFlagSet(467, true)
end
map398_npc3=||do
	deleteObj(19)
	mapFlagSet(875, false)
	mapFlagSet(468, true)
end
map398_npc4=||do
	deleteObj(20)
	mapFlagSet(876, false)
	mapFlagSet(469, true)
end

map398_start=||do
	changeMapPalette(15, 11)
end

end	-- setfenv
