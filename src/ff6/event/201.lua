return |env|do setfenv(1, env)
---------------- map201_ ----------------
-- Jidoor: Item Shop

map201_npc0=||do
	if mapFlagGet(164) then
		openShopMenu(78)
	else
		openShopMenu(22)
	end
end

map201_start=assert(_0b441d)

end	-- setfenv
