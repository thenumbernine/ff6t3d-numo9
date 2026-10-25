local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map69_ ----------------
-- Cave to South Figaro (Locke/Celes)

map.touch[0]=||do
	if mapFlagGet(174) then return end
	mapFlagSet(174, true)
	spcInterrupt(0x400082)
	playSound(6)
	nop()
	spcInterrupt(0xff0082)
end

map.touch[1]=||do
	if mapFlagGet(175) then return end
	mapFlagSet(175, true)
	spcInterrupt(0x800082)
	playSound(6)
	nop()
	spcInterrupt(0xff0082)
end

map.start[]=||do
	if mapFlagGet(173) then return end
	mapFlagSet(173, true)
	mapFlagSet(460, false)
	playSong(24)
end

return env
