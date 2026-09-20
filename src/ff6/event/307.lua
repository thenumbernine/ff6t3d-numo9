return |env|do setfenv(1, env)
---------------- map307_ ----------------
-- Tzen: Item Shop

map307_touch0=||do
	if mapFlagGet(164) then
		setMap{mapIndex=305, dir=2, pos={0x15, 0x17}, useStartEvent=true}
	else
		setMap{mapIndex=306, dir=2, pos={0x15, 0x17}, useStartEvent=true}
	end
end

map307_npc0=||do
	if mapFlagGet(164) then
		openShopMenu(54)
	else
		openShopMenu(31)
	end
end

-- also map308_start, map309_start, map310_start, map311_start, map312_start
map307_start=||do
	if mapFlagGet(460) then
		return
	elseif mapFlagGet(164) then
		playSong(52)
	elseif mapFlagGet(155) or not mapFlagGet(125) then
		playSong(29)
	else
		playSong(42)
	end
end

end	-- setfenv
