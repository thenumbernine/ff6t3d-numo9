local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map204_ ----------------
-- Jidoor: Weapon Shop

map.start = require 'ff6.event.jidoor'!.InitSongIfNeeded

map.npc[0]=||do
	if eventFlagGet(164) then
		openShopMenu(76)
	else
		openShopMenu(20)
	end
end

return map
