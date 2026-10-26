local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map204_ ----------------
-- Jidoor: Weapon Shop

map.start=||do
	if mapFlagGet(438) then return end
	_0b441d()
end

map.npc[0]=||do
	if mapFlagGet(164) then
		openShopMenu(76)
	else
		openShopMenu(20)
	end
end

return map
