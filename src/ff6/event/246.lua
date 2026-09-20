return |env|do setfenv(1, env)
---------------- map246_ ----------------
-- Vector: Weapon Shop

map246_touch0=||do
	if mapFlagGet(123) then
		setMap{mapIndex=253, dir=2, pos={0x0b, 0x36}, useStartEvent=true}
	else
		setMap{mapIndex=242, dir=2, pos={0x0b, 0x36}, useStartEvent=true}
	end
end

map246_npc0=||do
	openShopMenu(27)
end

end	-- setfenv
