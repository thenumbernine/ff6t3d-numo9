local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map201_ ----------------
-- Jidoor: Item Shop

map.npc[0]=||do
	if mapFlagGet(164) then
		openShopMenu(78)
	else
		openShopMenu(22)
	end
end

map.start = assert(_0b441d)	-- jidoor

return map
