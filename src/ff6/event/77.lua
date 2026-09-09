return |env|do setfenv(1, env)
---------------- map77_ ----------------
--- South Figaro: Arsenal

map77_npc2=||do
	if mapFlagGet(164) then
		--_0a7869
		openShopMenu(60)
	else
		openShopMenu(5)
	end
end

map77_npc3=||do
	if mapFlagGet(164) then
		--_0a7875
		openShopMenu(61)
	else
		openShopMenu(6)
	end
end

map77_npc0=||do
	if mapFlagGet(259) then return _0a7f0d() end
	dialog"Imperial soldiers are pigs!\nGreen Suits live to brawl…"
end

map77_npc1=||do
	if mapFlagGet(259) then return _0a7f0d() end
	dialog"Lower ranking soldiers like to brawl. Try humiliating them by stealing their clothes!"
end

map77_touch0=||do
	if not mapFlagGet(164) then return end
	setMap{mapIndex=74, zUpper=true, dir=2, pos={0x1d, 0x13}, useStartEvent=true}
end
map77_touch1=||do
	if not mapFlagGet(164) then return end
	setMap{mapIndex=74, zUpper=true, dir=2, pos={0x23, 0x13}, useStartEvent=true}
end

end	-- setfenv
