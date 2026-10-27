local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map164_ ----------------
-- Mobliz: Item Shop

local commonEvents = require 'ff6.event.common'
local _0c6928 = commonEvents!._0c6928

map.npc[0]=||do
	openShopMenu(12)
	_0c6928()
end

return map
