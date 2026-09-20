return |env|do setfenv(1, env)
---------------- map327_ ----------------
-- Albrook: Armor Shop

map327_start = assert(map325_start)

map327_npc1=||do
	if mapFlagGet(164) then
		dialog"I finished the Emperor's portrait. It was a true representation of the Emperor… but he hated it.[CLEAR]I ended selling it to Owzer, a rich man who lives in Jidoor."
	else
		dialog"Emperor Gestahl himself asked me to do his portrait…\nWhat if he doesn't like it…?"
	end
end

map327_npc0=||do
	if mapFlagGet(164) then
		openShopMenu(50)
	else
		openShopMenu(26)
	end
end

map327_touch0=||do
	if mapFlagGet(164) then
		setMap{mapIndex=324, dir=2, pos={0x27, 0x15}, useStartEvent=true}
	else
		setMap{mapIndex=323, dir=2, pos={0x27, 0x15}, useStartEvent=true}
	end
end

end	-- setfenv
