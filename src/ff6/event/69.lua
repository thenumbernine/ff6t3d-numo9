return |env|do setfenv(1, env)
---------------- map69_ ----------------
-- Cave to South Figaro (Locke/Celes)

map69_touch0=||do
	if mapFlagGet(174) then return end
	mapFlagSet(174, true)
	spcInterrupt(0x400082)
	playSound(6)
	waitforSound()
	spcInterrupt(0xff0082)
end
map69_touch1=||do
	if mapFlagGet(175) then return end
	mapFlagSet(175, true)
	spcInterrupt(0x800082)
	playSound(6)
	waitforSound()
	spcInterrupt(0xff0082)
end

map69_start=||do
	if mapFlagGet(173) then return end
	mapFlagSet(173, true)
	mapFlagSet(460, false)
	playSong(24)
end

end	-- setfenv
