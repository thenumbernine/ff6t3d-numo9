return |env|do setfenv(1, env)
---------------- map70_ ----------------
-- Cave to South Figaro: Turtle Room (Locke/Celes)

map70_touch1=||do
	if mapFlagGet(176) then return end
	mapFlagSet(176, true)
	spcInterrupt(0xc00082)
	playSound(6)
	dialog"[LOCKE]: What IS that noise?"
	waitforSound()
	spcInterrupt(0xff0082)
end

map70_touch0=||do
	if mapFlagGet(30) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	shakeScreen(247)
	playSound(165)
	sleep(10/4)
	dialog"[LOCKE]: Huh?\n[CELES]: Something's coming outta the wall!!"
	spcInterrupt(0x000882)
	sleep(1/4)
	shakeScreen(244)
	spcInterrupt(0xff0082)
	eventBattle{eventBattleOptionsIndex=67, background=63}
	PostBattle()
	fadeIn()
	sleep(1)
	dialog"[LOCKE]: Whew!!!\nLooks like we're in the clear!"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	mapFlagSet(30, true)
	objSetVisible(49, false)
	fadeOut()
	sleep(16/4)
	mapFlagSet(460, false)
	mapFlagSet(809, false)
	_0aad4c()	-- in ff6.event.story-3-fork
end

map70_touch2 = assert(map73_touch1)

end	-- setfenv
