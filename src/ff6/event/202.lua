local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map202_ ----------------
-- Jidoor: Relic Shop

map.start = require 'ff6.event.jidoor'!.InitSongIfNeeded

map.npc[0]=||do
	if eventFlagGet(164) then
		openShopMenu(79)
	else
		openShopMenu(23)
	end
end

return map
