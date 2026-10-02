return |env|do setfenv(1, env)
---------------- map365_ ----------------
-- Fanatics' Tower: 1st Treasure Room

map365_touch0=||do
	if mapFlagGet(732) or not mapFlagGet(432) or not mapFlagGet(436) then return end
	playSound(150)
	sleep(3/4)
	playSound(187)
	shakeScreen(243)
	mapFlagSet(732, true)
	setUserControl(true)
end

end	-- setfenv
