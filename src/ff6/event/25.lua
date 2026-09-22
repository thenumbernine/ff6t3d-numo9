return |env|do setfenv(1, env)
---------------- map25_ ----------------
-- Narshe: Armor Shop

map25_touch0=||do
	if not mapFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x2e, 0x0c}, useStartEvent=true}
end

map25_touch1=||do
	if not mapFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x2b, 0x0d}, useStartEvent=true}
end

map25_start = assert(map30_start)

map25_npc0=||do
	if mapFlagGet(164) then
		--_0cd274
		openShopMenu(69)
	elseif mapFlagGet(107) then
		--_0cd271
		openShopMenu(42)
	else
		openShopMenu(1)
	end
end

end	-- setfenv
