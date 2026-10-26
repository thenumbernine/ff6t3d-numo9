local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map161_ ----------------
-- Mobliz: Arsenal

map.npc[0]=||do
	openShopMenu(9)
	_0c6928()	-- hide mobliz letter
end
map.npc[1]=||do
	openShopMenu(10)
	_0c6928()	-- hide mobliz letter
end

return map
