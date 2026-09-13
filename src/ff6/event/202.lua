return |env|do setfenv(1, env)
---------------- map202_ ----------------
-- Jidoor: Relic Shop

map202_start=||do
	if mapFlagGet(438) then return end
	_0b441d()
end

map202_npc0=||do
	if mapFlagGet(164) then
		openShopMenu(79)
	else
		openShopMenu(23)
	end
end

end	-- setfenv
