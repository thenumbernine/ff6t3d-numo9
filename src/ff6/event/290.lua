return |env|do setfenv(1, env)
---------------- map290_ ----------------
-- Maranda: Armor Shop

map290_start=||do
	setMapLayer{layer=2, x=44, y=4, w=1, h=1, data={211}, refresh=true}
	map196_start()
end

map290_npc0=||do
	if mapFlagGet(164) then
		openShopMenu(81)
	else
		openShopMenu(38)
	end
end

end	-- setfenv
