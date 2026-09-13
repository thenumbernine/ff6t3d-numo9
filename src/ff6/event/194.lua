return |env|do setfenv(1, env)
---------------- map194_ ----------------
-- Kohlingen: General Store

-- also called by map192_start, map193_start, map197_start
map194_start=||do
	if mapFlagGet(729) then return end
	if mapFlagGet(215) then
		_0c3b0e()
	elseif mapFlagGet(164) then
		_0c6f7b()
	else
		playSong(42)
	end
end

map194_touch0=||do
	if not mapFlagGet(164) then return end
	setMap{mapIndex=189, dir=2, pos={0x0e, 0x0f}, useStartEvent=true}
end
map194_touch1=||do
	if not mapFlagGet(164) then return end
	setMap{mapIndex=189, dir=2, pos={0x0b, 0x0d}, useStartEvent=true}
end

map194_npc0=||do
	if mapFlagGet(164) then
		openShopMenu(65)
	else
		openShopMenu(17)
	end
end
map194_npc1=||do
	if mapFlagGet(164) then
		openShopMenu(66)
	else
		openShopMenu(18)
	end
end
map194_npc2=||do
	if mapFlagGet(164) then
		openShopMenu(67)
	else
		openShopMenu(19)
	end
end

end	-- setfenv
