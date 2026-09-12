return |env|do setfenv(1, env)
---------------- map24_ ----------------
-- Narshe: Weapon Shop

-- also map94_touch5, map94_touch6, map94_touch7, map162_touch1, 
map24_touch1 = ||do
	if mapFlagGet(437) then return end
	mapFlagSet(437, true)
	fadeOutSong{speed=48}
	sleep(1)
	fadeOut(8)
	waitForFade()
	playSong(184)
	_0acfbd()
	waitForSPC{port=3}
	fadeInPrevSong{speed=32}
	fadeIn(8)
end

map24_npc2=||do
	if mapFlagGet(182) then
		--_0c0b6c
		dialog"I'll stay here.\nThis is my home."
		return
	end
	dialog"I've been waiting for you! [PAUSE]\nI wanted to give you this."
	createObj(17)
	sortObjects()
	sleep(1/2)
	playSound(103)
	_0c9ad5()
	objSetVisible(17, true)
	_0c9ad5()
	dialog"I ran a Weapon Shop for 70 years!\nThis stone gives off an eerie aura![CLEAR]If I melted it, and forged a sword, it'd be powerful![CLEAR]Well?\nMake this stone into a sword?\n[PROMPT] Leave it the stone “Ragnarok”\n[PROMPT] Make it the sword “Ragnarok”"
	callForDialogResult(
		||do
			dialog"Right."
			playSound(103)
			_0c9ad5()
			objSetVisible(17, false)
			_0c9ad5()
			playSound(141)
			giveEsper(70)
			mapFlagSet(182, true)
		end,
		||do
			dialog"Right."
			playSound(103)
			_0c9ad5()
			objSetVisible(17, false)
			_0c9ad5()
			giveItem(27)
			mapFlagSet(182, true)
		end
	)
end

map24_touch0=||do
	if not mapFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x20, 0x20}, useStartEvent=true}
end

-- also map25_start, map26_start, map27_start, map28_start, map29_start, map30_start
map24_start=||do
	if mapFlagGet(460) then return end
	if mapFlagGet(164) then
		playSong(79)
	else
		playSong(23)
	end
end

map24_npc0=||do
	if mapFlagGet(164) then
		--_0cd25f
		openShopMenu(68)
	elseif mapFlagGet(107) then
		--_0cd25c
		openShopMenu(41)
	else
		openShopMenu(0)
	end
end

end	-- setfenv
