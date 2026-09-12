return |env|do setfenv(1, env)
---------------- map155_ ----------------
-- Baren Falls: Interior

map155_start=||do
	spcInterrupt(0x801e10)
end
map155_touch1=||do
	spcInterrupt(0xbb0881)
end

map155_touch0=||do
	if mapFlagGet(496) then return end
	mapFlagSet(496, true)
	return _0b6a37()
end

end	-- setfenv
