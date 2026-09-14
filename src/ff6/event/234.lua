return |env|do setfenv(1, env)
---------------- map234_ ----------------
-- Opera House: Stage (Intro)

map234_npc7 = assert(map231_npc7)
map234_npc8 = assert(map231_npc8)
map234_npc9 = assert(map231_npc9)
map234_npc10 = assert(map231_npc10)
map234_npc0 = assert(map231_npc17)

map234_start=||do
	spcInterrupt(0xff1081)
	if mapFlagGet(90) then
		_0ad1d8()
	end
	if mapFlagGet(89) then
		_0ad0c2()
	end
end

end	-- setfenv
