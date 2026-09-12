return |env|do setfenv(1, env)
---------------- map26_ ----------------
-- Narshe: Item Shop

map26_touch0=||do
	if not mapFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x29, 0x18}, useStartEvent=true}
end

map26_start = assert(map24_start)

map26_npc0=||do
	if mapFlagGet(164) then
		openShopMenu(71)
	elseif mapFlagGet(107) then
		openShopMenu(44)
	else
		openShopMenu(3)
	end
end

end	-- setfenv
