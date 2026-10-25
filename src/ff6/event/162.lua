return |env|do setfenv(1, env)
---------------- map162_ ----------------
-- Mobliz: Relic Shop

map162_touch1 = require 'ff6.event.24'.touch![1]

map162_touch0=||do
	if mapFlagGet(164) then
		--_0c508f::
		setMap{mapIndex=158, dir=2, pos={0x0d, 0x0c}, useStartEvent=true}
		spcInterrupt(0xff0181)
	else
		setMap{mapIndex=157, dir=2, pos={0x0d, 0x0c}, useStartEvent=true}
	end
end

-- also map163_start
map162_start=||do
	if not mapFlagGet(460) then
		if not mapFlagGet(164) then
			playSong(42)
		--_0c5145
		elseif mapFlagGet(191) then
			--_0c5152
			spcInterrupt(0xff8081)
			playSong(5)
		else
			playSong(57)
			spcInterrupt(0x800181)
		end
	end
end

map162_npc0=||do
	openShopMenu(11)
	_0c6928()
end

end	-- setfenv
