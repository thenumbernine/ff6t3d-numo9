return |env|do setfenv(1, env)
---------------- map366_ ----------------
-- Fanatics' Tower: Top Treasure Room

map366_touch0=||do
	mapFlagSet(730, true)
	if mapFlagGet(731) then return end
	mapFlagSet(1689, true)
end

end	-- setfenv
