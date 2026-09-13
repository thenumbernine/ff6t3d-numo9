return |env|do setfenv(1, env)
---------------- map203_ ----------------
-- Jidoor: Armor Shop

map203_start=||do
	if mapFlagGet(438) then return end
	_0b441d()
end

map203_npc0=||do
	if mapFlagGet(164) then
		openShopMenu(77)
	else
		openShopMenu(21)
	end
end

end	-- setfenv
