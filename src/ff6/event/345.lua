return |env|do setfenv(1, env)
---------------- map345_ ----------------
-- Thamasa: Armory

map345_touch0=||do
	if mapFlagGet(164) then
		setMap{mapIndex=344, dir=2, pos={0x0e, 0x27}, useStartEvent=true}
	elseif mapFlagGet(156) then
		setMap{mapIndex=340, dir=2, pos={0x0e, 0x27}, useStartEvent=true}
	elseif mapFlagGet(153) then
		setMap{mapIndex=341, dir=2, pos={0x0e, 0x27}, useStartEvent=true}
	end
end

map345_touch1=||do
	if mapFlagGet(164) then
		setMap{mapIndex=344, dir=2, pos={0x14, 0x27}, useStartEvent=true}
	elseif mapFlagGet(156) then
		setMap{mapIndex=340, dir=2, pos={0x14, 0x27}, useStartEvent=true}
	elseif mapFlagGet(153) then
		setMap{mapIndex=341, dir=2, pos={0x14, 0x27}, useStartEvent=true}
	end
end

map345_start=||do
	_0bd65f()
	if mapFlagGet(144) then return end
	if not mapFlagGet(142) then return end
	_0b6a03()
end

map345_npc0=||do
	if mapFlagGet(164) then
		openShopMenu(72)
	elseif not mapFlagGet(125) then
		return _0bd801()
	else
		openShopMenu(33)
	end
end
map345_npc1=||do
	if mapFlagGet(164) then
		openShopMenu(73)
	elseif not mapFlagGet(125) then
		return _0bd801()
	else
		openShopMenu(34)
	end
end

end	-- setfenv
