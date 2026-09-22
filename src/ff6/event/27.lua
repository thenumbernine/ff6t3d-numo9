return |env|do setfenv(1, env)
---------------- map27_ ----------------
-- Narshe: Relic Shop

map27_touch0=||do
	if not mapFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x1d, 0x1b}, useStartEvent=true}
end

map27_start = assert(map30_start)

map27_npc0=||do
	if mapFlagGet(164) then
		openShopMenu(70)
	elseif mapFlagGet(107) then
		openShopMenu(43)
	else
		openShopMenu(2)
	end
end

end	-- setfenv
