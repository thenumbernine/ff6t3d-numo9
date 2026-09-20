return |env|do setfenv(1, env)
---------------- map326_ ----------------
-- Albrook: Inn

map326_npc1=||do
	dialog"I'm a scholar of weapons. 1000 years ago, during the War of the Magi, 2 so-called Atma Weapons existed.[CLEAR]One changed a person's power into a sword, the other was an monster, bred for mass destruction."
end

map326_start = assert(map325_start)

map326_npc0=||do
	if mapFlagGet(164) then
		openShopMenu(49)
	else
		openShopMenu(25)
	end
end

map326_touch0=||do
	if mapFlagGet(164) then
		setMap{mapIndex=324, dir=2, pos={0x17, 0x15}, useStartEvent=true}
	else
		setMap{mapIndex=323, dir=2, pos={0x17, 0x15}, useStartEvent=true}
	end
end

end	-- setfenv
