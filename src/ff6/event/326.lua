local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map326_ ----------------
-- Albrook: Inn

map.npc[1]=||do
	dialog"I'm a scholar of weapons. 1000 years ago, during the War of the Magi, 2 so-called Atma Weapons existed.[CLEAR]One changed a person's power into a sword, the other was an monster, bred for mass destruction."
end

map.start = require 'ff6.event.albrook'!.Start

map.npc[0]=||do
	if eventFlagGet(164) then
		openShopMenu(49)
	else
		openShopMenu(25)
	end
end

map.touch[0]=||do
	if eventFlagGet(164) then
		setMap{mapIndex=324, dir=2, pos={0x17, 0x15}, useStartEvent=true}
	else
		setMap{mapIndex=323, dir=2, pos={0x17, 0x15}, useStartEvent=true}
	end
end

return map
