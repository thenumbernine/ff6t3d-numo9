local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map162_ ----------------
-- Mobliz: Relic Shop

local commonEvents = require 'ff6.event.common'
local _0c6928 = commonEvents!._0c6928

map.touch[1] = require 'ff6.event.24'.touch![1]

map.touch[0]=||do
	if eventFlagGet(164) then
		--_0c508f::
		setMap{mapIndex=158, dir=2, pos={0x0d, 0x0c}, useStartEvent=true}
		spcInterrupt(0xff0181)
	else
		setMap{mapIndex=157, dir=2, pos={0x0d, 0x0c}, useStartEvent=true}
	end
end

-- also map163_start
map.start=||do
	if not eventFlagGet(460) then
		if not eventFlagGet(164) then
			playSong(42)
		--_0c5145
		elseif eventFlagGet(191) then
			--_0c5152
			spcInterrupt(0xff8081)
			playSong(5)
		else
			playSong(57)
			spcInterrupt(0x800181)
		end
	end
end

map.npc[0]=||do
	openShopMenu(11)
	_0c6928()
end

return map
