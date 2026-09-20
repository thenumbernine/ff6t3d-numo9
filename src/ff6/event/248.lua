return |env|do setfenv(1, env)
---------------- map248_ ----------------
-- Vector: Armor Shop

map248_touch0=||do
	if mapFlagGet(123) then
		setMap{mapIndex=253, dir=2, pos={0x0b, 0x2b}, useStartEvent=true}
	else
		setMap{mapIndex=242, dir=2, pos={0x0b, 0x2b}, useStartEvent=true}
	end
end

map248_npc0=||do
	openShopMenu(28)
end

end	-- setfenv
