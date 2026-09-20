return |env|do setfenv(1, env)
---------------- map312_ ----------------
-- Tzen: Relic Shop

map312_touch0=||do
	if mapFlagGet(164) then
		setMap{mapIndex=305, dir=2, pos={0x19, 0x09}, useStartEvent=true}
	else
		setMap{mapIndex=306, dir=2, pos={0x19, 0x09}, useStartEvent=true}
	end
end

map312_npc0=||do
	if mapFlagGet(164) then
		openShopMenu(55)
	else
		openShopMenu(32)
	end
end

map312_start = assert(map307_start)

end	-- setfenv
