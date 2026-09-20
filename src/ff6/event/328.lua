return |env|do setfenv(1, env)
---------------- map328_ ----------------
-- Albrook: Item Shop

map328_start = assert(map325_start)

map328_npc0=||do
	if mapFlagGet(164) then
		openShopMenu(48)
	else
		openShopMenu(24)
	end
end

map328_touch0=||do
	if mapFlagGet(164) then
		setMap{mapIndex=324, dir=2, pos={0x07, 0x0f}, useStartEvent=true}
	else
		setMap{mapIndex=323, dir=2, pos={0x07, 0x0f}, useStartEvent=true}
	end
end

end	-- setfenv
