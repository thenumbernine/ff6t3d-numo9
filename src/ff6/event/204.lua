return |env|do setfenv(1, env)
---------------- map204_ ----------------
-- Jidoor: Weapon Shop

map204_start=||do
	if mapFlagGet(438) then return end
	_0b441d()
end

map204_npc0=||do
	if mapFlagGet(164) then
		openShopMenu(76)
	else
		openShopMenu(20)
	end
end

end	-- setfenv
