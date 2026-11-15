local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map365_ ----------------
-- Fanatics' Tower: 1st Treasure Room

map.touch[0]=||do
	if eventFlagGet(732) or not eventFlagGet(432) or not eventFlagGet(436) then return end
	playSound(150)
	sleep(3/4)
	playSound(187)
	shakeScreen(243)
	eventFlagSet(732, true)
	setUserControl(true)
end

return map
