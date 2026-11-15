local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map246_ ----------------
-- Vector: Weapon Shop

map.touch[0]=||do
	if eventFlagGet(123) then
		setMap{mapIndex=253, dir=2, pos={0x0b, 0x36}, useStartEvent=true}
	else
		setMap{mapIndex=242, dir=2, pos={0x0b, 0x36}, useStartEvent=true}
	end
end

map.npc[0]=||do
	openShopMenu(27)
end

return map
