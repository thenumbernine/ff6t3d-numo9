local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map201_ ----------------
-- Jidoor: Item Shop

map.start = require 'ff6.event.jidoor'!.InitSong

map.npc[0]=||do
	if eventFlagGet(164) then
		openShopMenu(78)
	else
		openShopMenu(22)
	end
end

return map
