local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map312_ ----------------
-- Tzen: Relic Shop

map.touch[0]=||do
	if eventFlagGet(164) then
		setMap{mapIndex=305, dir=2, pos={0x19, 0x09}, useStartEvent=true}
	else
		setMap{mapIndex=306, dir=2, pos={0x19, 0x09}, useStartEvent=true}
	end
end

map.npc[0]=||do
	if eventFlagGet(164) then
		openShopMenu(55)
	else
		openShopMenu(32)
	end
end

map.start = require 'ff6.event.tzen'!.Start

return map
