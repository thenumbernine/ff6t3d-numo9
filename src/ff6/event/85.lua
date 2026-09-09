return |env|do setfenv(1, env)
---------------- map85_ ----------------
--- South Figaro: Item Shop

map85_npc0 = assert(map76_npc0)

map85_npc2=||do
	if mapFlagGet(164) then
		--_0a788d
		openShopMenu(63)
	else
		openShopMenu(8)
	end
end

map85_npc1=||do
	if mapFlagGet(259) then return _0a7f0d() end
	dialog"Avoid the armored soldiers! They have no sense of humor!"
end

map85_touch0=||do
	if not mapFlagGet(164) then return end
	setMap{mapIndex=74, zUpper=true, dir=2, pos={0x2c, 0x20}, useStartEvent=true}
end

end	-- setfenv
