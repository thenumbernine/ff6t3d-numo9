local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map69_ ----------------
-- Cave to South Figaro (Locke/Celes)

map.touch[0]=||do
	if eventFlagGet(174) then return end
	eventFlagSet(174, true)
	spcInterrupt(0x400082)
	playSound(6)
	nop()
	spcInterrupt(0xff0082)
end

map.touch[1]=||do
	if eventFlagGet(175) then return end
	eventFlagSet(175, true)
	spcInterrupt(0x800082)
	playSound(6)
	nop()
	spcInterrupt(0xff0082)
end

map.start=||do
	if eventFlagGet(173) then return end
	eventFlagSet(173, true)
	eventFlagSet(460, false)
	playSong(24)
end

return map
