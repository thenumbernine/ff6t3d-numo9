return |env|do setfenv(1, env)
---------------- map309_ ----------------
-- Tzen: Weapon Shop

map309_touch0=||do
	if mapFlagGet(164) then
		setMap{mapIndex=305, dir=2, pos={0x06, 0x18}, useStartEvent=true}
	else
		setMap{mapIndex=306, dir=2, pos={0x06, 0x18}, useStartEvent=true}
	end
end

map309_npc0=||do
	if mapFlagGet(164) then
		openShopMenu(52)
	else
		openShopMenu(29)
	end
end

map309_start = assert(map307_start)

end	-- setfenv
