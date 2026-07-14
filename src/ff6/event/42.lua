return |env|do setfenv(1, env)
---------------- map42_ ----------------
-- Narshe Tritoch Mines Intro

-- used by map42_touch0 when you find Tritoch
-- and by map22_npc0, map24_npc2, map331_npc0 etc
_0c9ad5=||do
	for i=1,20 do
		changeBackgroundPalette{func=0, color=1, intensity=3}
	end
	for i=1,20 do
		changeBackgroundPalette{func=1, color=1, intensity=3}
	end
end

map42_touch0=||do
	if mapFlagGet(1) then return end
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
	end}
	partySetChars(0, 14, 15, 255)
	objSetVehicle(0, 2, true)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objSetVisible(0, true)
	createObj(14)
	createObj(15)
	objSetSolid(14, false)
	objSetSolid(15, false)
	objScript{objIndex=14, block=true, cb=|objIndex|do
		objSetPos(objIndex, 87, 12)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objSetPos(objIndex, 87, 12)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objSetVehicle(14, 2, true)
	objSetVehicle(15, 2, true)
	objSetVisible(14, true)
	objSetVisible(15, true)
	sortObjects()
	setScreenLocked(true)
	objScript{objIndex=0, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=14, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=15, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 4)
	end}
	sleep(2)
	dialog("This is the frozen Esper…", {bottomOfScreen=true})
	sleep(1)
	playSound(103)
	_0c9ad5()
	sleep(1/2)
	objScript{objIndex=14, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=15, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	playSound(103)
	_0c9ad5()
	sleep(1/2)
	disableFixedColorMath()
	playSound(103)
	for i=1,28 do
		changeBackgroundPalette{func=0, color=1, intensity=3}
	end
	sleep(2)
	playSong(0)
	mapFlagSet(460, true)
	sleep(1/4)
	eventBattle{eventBattleOptionsIndex=77, background=63, noSound=true, noBlur=true}
	objSetSolid(14, true)
	objSetSolid(15, true)
	objStatusAnd(14, 0x0000)
	objStatusAnd(15, 0x0000)
	objStatusAnd(0, 0x0000)
	objIncHP(0, math.huge)
	objIncMP(0, math.huge)
	giveItem(246)
	giveItem(246)
	mapFlagSet(449, false)
	objSetVehicle(0, 0, false)
	objSetVehicle(14, 0, false)
	objSetVehicle(15, 0, false)
	objSetVisible(14, false)
	objSetVisible(15, false)
	sortObjects()
	charSetParty(14, 0)
	charSetParty(15, 0)
	deleteObj(14)
	deleteObj(15)
	sortObjects()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	setScreenLocked(false)
	setMap{mapIndex=30, zUpper=true, dir=3, pos={0x3d, 0x1d}, noFadeIn=true, async=true}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		objSetSpeed(objIndex, 2)
	end}
	createObj(17)
	objSetVisible(17, true)
	sortObjects()
	sleep(2)
	fadeIn(1)
	waitForFade()
	fadeInSong{song=5, speed=0, altStart=true}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	playSound(44)
	setMapLayer{layer=1, x=66, y=33, w=1, h=2, data={4, 20}, refresh=true}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 6)
		objMove(objIndex, 3, 2)
	end}
end

end	-- setfenv
