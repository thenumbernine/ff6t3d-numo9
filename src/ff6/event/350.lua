local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map350_ ----------------
-- Thamasa: Relic Shop

map.touch[0]=||do
	if mapFlagGet(164) then
		setMap{mapIndex=344, dir=2, pos={0x28, 0x20}, useStartEvent=true}
	elseif mapFlagGet(156) then
		setMap{mapIndex=340, dir=2, pos={0x28, 0x20}, useStartEvent=true}
	elseif mapFlagGet(153) then
		setMap{mapIndex=341, dir=2, pos={0x28, 0x20}, useStartEvent=true}
	end
end

map.start=||do
	setMapLayer{layer=2, x=44, y=4, w=1, h=1, data={208}, refresh=true}
	_0bd65f()
	if mapFlagGet(144) then return end
	if not mapFlagGet(142) then return end
	_0b6a03()
end

map.npc[0]=||do
	if mapFlagGet(164) then
		openShopMenu(75)
	elseif not mapFlagGet(125) then
		return _0bd801()
	else
		openShopMenu(45)
	end
end

return map
