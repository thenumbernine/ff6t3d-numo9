local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map398_ ----------------
-- Solitary Island: Beach (Fish)

map.npc[0]=||do
	playSound(192)
	nop()
	sleep(1)
end

map.npc[5]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 16, false)
	end}
	playSound(141)
	giveEsper(63)
	deleteObj(21)
	dialog"\n[TAB 5]Received the Magicite\n[TAB 14]“Palidor”![END]Th"
	eventFlagSet(923, false)
end

map.npc[1]=||do
	deleteObj(17)
	eventFlagSet(873, false)
	eventFlagSet(466, true)
end
map.npc[2]=||do
	deleteObj(18)
	eventFlagSet(874, false)
	eventFlagSet(467, true)
end
map.npc[3]=||do
	deleteObj(19)
	eventFlagSet(875, false)
	eventFlagSet(468, true)
end
map.npc[4]=||do
	deleteObj(20)
	eventFlagSet(876, false)
	eventFlagSet(469, true)
end

map.start=||do
	changeMapPalette(15, 11)
end

return map
