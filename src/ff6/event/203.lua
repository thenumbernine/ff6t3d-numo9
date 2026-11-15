local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map203_ ----------------
-- Jidoor: Armor Shop

map.start = require 'ff6.event.jidoor'!.InitSongIfNeeded

map.npc[0]=||do
	if eventFlagGet(164) then
		openShopMenu(77)
	else
		openShopMenu(21)
	end
end

return map
