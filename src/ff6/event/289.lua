return |env|do setfenv(1, env)
---------------- map289_ ----------------
-- Maranda: Weapon Shop

map289_npc0=||do
	if mapFlagGet(164) then
		openShopMenu(80)
	else
		openShopMenu(37)
	end
end

map289_start=||do
	setMapLayer{layer=2, x=54, y=12, w=1, h=1, data={210}, refresh=true}
	map196_start()
end

end	-- setfenv
