return |env|do setfenv(1, env)
---------------- map310_ ----------------
-- Tzen: Armor Shop

map310_touch0=||do
	if mapFlagGet(164) then
		setMap{mapIndex=305, dir=2, pos={0x08, 0x13}, useStartEvent=true}
	else
		setMap{mapIndex=306, dir=2, pos={0x08, 0x13}, useStartEvent=true}
	end
end

map310_npc0=||do
	if mapFlagGet(164) then
		openShopMenu(53)
	else
		openShopMenu(30)
	end
end

map310_start = assert(map307_start)

end	-- setfenv
