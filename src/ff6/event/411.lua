return |env|do setfenv(1, env)
---------------- map411_ ----------------
-- Kefka's Tower: Final Switch Room

map411_start=||do
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 5, 7}
		changeBackgroundPalette{func=4, color=7, intensity=3, 9, 11}
	end
end
map411_touch0=map411_touch1:=map411_touch2:=||do
	setCharSwitchFlags(0xe4)
	if mapFlagGet(417) and not mapFlagGet(710) then
		playSound(150)
		mapFlagSet(710, true)
	end
	setCharSwitchFlags(0xe4)
	if mapFlagGet(418) and not mapFlagGet(714) then
		playSound(150)
		mapFlagSet(714, true)
	end
	setCharSwitchFlags(0xe4)
	if mapFlagGet(419) and not mapFlagGet(718) then
		playSound(150)
		mapFlagSet(718, true)
	end
	if not mapFlagGet(710) or not mapFlagGet(714) or not mapFlagGet(718) then return end
	fadeOutSong(192)
	playSound(103)
	_0c9ad5()	-- common
	scrollBackgroundLayer{layer=3, _1scomp=true, hscroll=0, vscroll=-10}
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 5, 7}
		changeBackgroundPalette{func=4, color=7, intensity=3, 9, 11}
	end
	sleep(4/4)
	for i=1,1 do
		changeBackgroundPalette{func=1, color=2, intensity=3, 5, 7}
		changeBackgroundPalette{func=1, color=2, intensity=3, 9, 11}
		sleep(1/4)
	end
	for i=1,3 do
		changeBackgroundPalette{func=1, color=3, intensity=3, 5, 7}
		changeBackgroundPalette{func=1, color=3, intensity=3, 9, 11}
		sleep(1/4)
	end
	for i=1,2 do
		changeBackgroundPalette{func=1, color=1, intensity=3, 6, 7}
		changeBackgroundPalette{func=1, color=1, intensity=3, 9, 11}
		sleep(1/4)
	end
	for i=1,1 do
		changeBackgroundPalette{func=1, color=2, intensity=3, 7, 7}
		changeBackgroundPalette{func=1, color=2, intensity=3, 9, 11}
		sleep(1/4)
	end
	for i=1,3 do
		changeBackgroundPalette{func=1, color=3, intensity=3, 10, 11}
		sleep(1/4)
	end
	for i=1,3 do
		changeBackgroundPalette{func=1, color=3, intensity=3, 11, 11}
		sleep(1/4)
	end
	scrollBackgroundLayer{layer=3, _1scomp=true, hscroll=0, vscroll=0}
	sleep(1/2)
	playSound(103)
	for i=1,8 do
		changeBackgroundPalette{func=4, color=6, intensity=3, 1, 3}
		changeBackgroundPalette{func=4, color=6, intensity=3, 12, 127}
		sleep(1/4)
	end
	playSound(39)
	sleep(1/2)
	fadeOut(2)
	waitForFade()
	playSong(0)
	mapFlagSet(710, false)
	mapFlagSet(714, false)
	mapFlagSet(718, false)
	if mapFlagGet(559) then return end

	return FinalBattleEnding()
end

-- only FinalBattleEnding
local _0a0553=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 15, 27)
	end}
	objSetVisible(49, true)
	sortObjects()
end

-- only FinalBattleEnding
local _0a055d=||do
	SetPartyForCharFlag()
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(3/4)
	partySetActive(3)
	sortObjects()
end

-- only FinalBattleEnding
local _0a37d4=||do
	changeBackgroundPalette{func=2, color=7, intensity=3, 16, 79}
	changeBackgroundPalette{func=2, color=7, intensity=3, 96, 127}
	sleep(4/60)
	changeBackgroundPalette{func=7, color=7, intensity=3, 16, 79}
	changeBackgroundPalette{func=7, color=7, intensity=3, 96, 127}
	sleep(6/60)
end

-- only FinalBattleEnding
local _0a3d82=||do
	setCharSwitchFlags(0xe3)
	if mapFlagGet(416) then
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objSetPos(objIndex, 15, 21)
			objSetDir(objIndex, 0)
		end}
	end
	if mapFlagGet(417) then
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objSetPos(objIndex, 15, 22)
			objSetDir(objIndex, 0)
		end}
	end
	if mapFlagGet(420) then
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetPos(objIndex, 10, 22)
			objSetDir(objIndex, 0)
		end}
	end
	if mapFlagGet(422) then
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetPos(objIndex, 16, 22)
			objSetDir(objIndex, 0)
		end}
	end
	if mapFlagGet(421) then
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objSetPos(objIndex, 14, 22)
			objSetDir(objIndex, 0)
		end}
	end
	if mapFlagGet(418) then
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objSetPos(objIndex, 17, 22)
			objSetDir(objIndex, 0)
		end}
	end
	if mapFlagGet(419) then
		objScript{objIndex=3, block=true, cb=|objIndex|do
			objSetPos(objIndex, 13, 22)
			objSetDir(objIndex, 0)
		end}
	end
	if mapFlagGet(423) then
		objScript{objIndex=7, block=true, cb=|objIndex|do
			objSetPos(objIndex, 18, 22)
			objSetDir(objIndex, 0)
		end}
	end
	if mapFlagGet(424) then
		objScript{objIndex=8, block=true, cb=|objIndex|do
			objSetPos(objIndex, 12, 22)
			objSetDir(objIndex, 0)
		end}
	end
	if mapFlagGet(425) then
		objScript{objIndex=9, block=true, cb=|objIndex|do
			objSetPos(objIndex, 19, 22)
			objSetDir(objIndex, 0)
		end}
	end
	if mapFlagGet(426) then
		objScript{objIndex=10, block=true, cb=|objIndex|do
			objSetPos(objIndex, 11, 22)
			objSetDir(objIndex, 0)
		end}
	end
	if mapFlagGet(427) then
		objScript{objIndex=11, block=true, cb=|objIndex|do
			objSetPos(objIndex, 20, 22)
			objSetDir(objIndex, 0)
		end}
	end
	if mapFlagGet(428) then
		objScript{objIndex=12, block=true, cb=|objIndex|do
			objSetPos(objIndex, 12, 23)
			objSetDir(objIndex, 0)
		end}
	end
	if not mapFlagGet(429) then return end
	objScript{objIndex=13, block=true, cb=|objIndex|do
		objSetPos(objIndex, 19, 23)
		objSetDir(objIndex, 0)
	end}
end

-- only FinalBattleEnding
local _0a3e3a=||do
	setMapLayer{layer=2, x=8, y=1, w=15, h=14, data={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}}
	refreshMapLayerChanges()
end

-- only called from map411 so I could make this local...
FinalBattleEnding=||do
	setMap{mapIndex=336, zUpper=true, dir=2, pos={0x0f, 0x14}, noFadeIn=true, async=true}
	setScreenLocked(true)
	playSong(0)
	spcInterrupt(0xa04d11)
	playSound(251)
	spcInterrupt(0x602082)
	changeBackgroundPalette{func=5, color=7, intensity=0, 5, 7}
	partySetMap(1, 336)
	partySetMap(2, 336)
	partySetMap(3, 336)
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	partySetActive(3)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 0, 0)
	end}
	objSetVisible(49, true)
	sortObjects()
	partySetActive(2)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 0, 0)
	end}
	objSetVisible(49, true)
	sortObjects()
	partySetActive(1)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 15, 27)
	end}
	objSetVisible(49, true)
	sortObjects()
	fadeIn()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 5)
	end}
	SetPartyForCharFlag()
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	sleep(3/4)
	setScreenLocked(true)
	partySetActive(2)
	sortObjects()
	_0a0553()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 3)
	end}
	_0a055d()
	_0a0553()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 0)
	end}
	_0a055d()
	map336_start()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 6)
	end}
	sleep(1)
	spcInterrupt(0xff0082)
	playSound(205)
	dialog("\n\n\n[TAB 5]Welcome, friends![END]", {hideBG=true})
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	playSound(212)
	showPyramidObject(16)
	setFixedColorMathAdd(2, 0, 2)
	sleep(1/4)
	for i=1,31 do
		changeBackgroundPalette{func=6, color=7, intensity=3, 5, 7}
		sleep(2/60)
	end
	changeSpritePalette{func=5, color=7, intensity=0, 48, 63}
	createObj(16)
	objSetVisible(16, true)
	sortObjects()
	objScript{objIndex=16, cb=|objIndex|do
		objAction(objIndex, 29, false)
	end}
	sleep(1/2)
	for i=1,31 do
		changeSpritePalette{func=6, color=7, intensity=0, 48, 63}
		sleep(2/60)
	end
	playSound(251)
	spcInterrupt(0x602082)
	sleep(1/2)
	dialog("I knew you'd make it here, so\nI've prepared some suitable\nentertainment for you!", {hideBG=true})
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 7)
	end}
	dialog("How long are you going to let the destruction continue?[CLEAR]KEFKA: I've tapped into the ultimate power. Observe.!", {hideBG=true,bottomOfScreen=true})
	_0ac819()	-- kefkas-tower

	-- begin _0ac853
	objScript{objIndex=0, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=3, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=9, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=10, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=11, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=12, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=13, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	-- end _0ac853

	objSetSolid(17, false)
	objSetSolid(18, false)
	objSetSolid(19, false)
	objSetSolid(20, false)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 9, true)
		sleep(3/15)
		objAction(objIndex, 16, false)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 0)
		repeat
			objMove(objIndex, 0, 1)
			objMove(objIndex, 2, 1)
		until false
	end}
	sleep(1/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	dialog("KEFKA: Such magnificent power!\nYou are like insects to me!", {hideBG=true,bottomOfScreen=true})
	partySetActive(2)
	sortObjects()
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objAction(objIndex, 16, true)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 0)
		repeat
			objMove(objIndex, 0, 1)
			objMove(objIndex, 2, 1)
		until false
	end}
	sleep(1/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	dialog("KEFKA: I will exterminate everyone, and everything!", {hideBG=true,bottomOfScreen=true})
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 25, false)
		sleep(2/15)
		objAction(objIndex, 16, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objAction(objIndex, 31, false)
		objMoveDiag(objIndex, 8)
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 8)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 4)
		objAction(objIndex, 40, false)
		objEnableAnimation(objIndex)
	end}
	partySetActive(3)
	sortObjects()
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(2/15)
		objAction(objIndex, 25, true)
		sleep(2/15)
		objAction(objIndex, 16, true)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objAction(objIndex, 31, false)
		objMoveDiag(objIndex, 7)
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 4)
		objAction(objIndex, 40, false)
		objEnableAnimation(objIndex)
	end}
	partySetActive(1)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	dialog("People will keep rebuilding the things you take from them!", {hideBG=true,bottomOfScreen=true})
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 0, 8)
	end}
	sleep(1)
	setFixedColorMathAdd(2, 0, 0)
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 5, 7}
	end
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(4/15)
		objAction(objIndex, 23, false)
	end}
	dialog("KEFKA: Then I'll destroy those too. Why do people rebuild things they know are going to be destroyed?[CLEAR]Why do people cling to life when they know they can't live forever?[CLEAR]Think how meaningless each of your lives is!", {async=true,hideBG=true})
	sleep(3/4)
	objWaitFor(48)
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 80, 95}
		sleep(1/60)
	end
	changeBackgroundPalette{func=1, color=1, intensity=3, 94, 94}
	for i=1,2 do
		changeBackgroundPalette{func=1, color=1, intensity=3, 93, 93}
	end
	for i=1,3 do
		changeBackgroundPalette{func=1, color=1, intensity=3, 92, 92}
	end
	for i=1,4 do
		changeBackgroundPalette{func=1, color=1, intensity=3, 91, 91}
	end
	for i=1,5 do
		changeBackgroundPalette{func=1, color=1, intensity=3, 90, 90}
	end
	for i=1,6 do
		changeBackgroundPalette{func=1, color=1, intensity=3, 89, 89}
	end
	for i=1,7 do
		changeBackgroundPalette{func=1, color=1, intensity=3, 88, 88}
	end
	for i=1,8 do
		changeBackgroundPalette{func=1, color=1, intensity=3, 87, 87}
	end
	for i=1,9 do
		changeBackgroundPalette{func=1, color=1, intensity=3, 86, 86}
	end
	for i=1,10 do
		changeBackgroundPalette{func=1, color=1, intensity=3, 85, 85}
	end
	for i=1,11 do
		changeBackgroundPalette{func=1, color=1, intensity=3, 84, 84}
	end
	for i=1,12 do
		changeBackgroundPalette{func=1, color=1, intensity=3, 83, 83}
	end
	for i=1,13 do
		changeBackgroundPalette{func=1, color=1, intensity=3, 82, 82}
	end
	for i=1,14 do
		changeBackgroundPalette{func=1, color=1, intensity=3, 81, 81}
	end
	for i=1,15 do
		changeBackgroundPalette{func=1, color=1, intensity=3, 95, 95}
	end
	waitForDialogWindow()
	setFixedColorMathAdd(2, 0, 2)
	sleep(1/4)
	for i=1,31 do
		changeBackgroundPalette{func=6, color=7, intensity=3, 5, 7}
		sleep(2/60)
	end
	objScript{objIndex=16, cb=|objIndex|do
		sleep(8/15)
		objSetDir(objIndex, 1)
	end}
	setCharSwitchFlags(0xe3)
	charSwitch{
		{0, ||do
			objScript{objIndex=0, block=true, cb=|objIndex|do
				objSetPos(objIndex, 18, 15)
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 4)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 3)
			end}
			dialog("It's not the net result of one's life that's important![CLEAR]It's the day-to-day concerns, the personal victories, and the celebration of life.and love!", {hideBG=true})
		end},
		{1, ||do
			objScript{objIndex=1, block=true, cb=|objIndex|do
				objSetPos(objIndex, 18, 15)
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 4)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 3)
			end}
			dialog("It's not the net result of one's life that's important![CLEAR]It's the day-to-day concerns, the personal victories, and the celebration of life.and love!", {hideBG=true})
		end},
		{4, ||do
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objSetPos(objIndex, 18, 15)
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 4)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 3)
			end}
			dialog("It's not the net result of one's life that's important![CLEAR]It's the day-to-day concerns, the personal victories, and the celebration of life.and love!", {hideBG=true})
		end},
		{6, ||do
			objScript{objIndex=6, block=true, cb=|objIndex|do
				objSetPos(objIndex, 18, 15)
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 4)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 3)
			end}
			dialog("It's not the net result of one's life that's important![CLEAR]It's the day-to-day concerns, the personal victories, and the celebration of life.and love!", {hideBG=true})
		end},
		{5, ||do
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objSetPos(objIndex, 18, 15)
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 4)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 3)
			end}
			dialog("It's not the net result of one's life that's important![CLEAR]It's the day-to-day concerns, the personal victories, and the celebration of life.and love!", {hideBG=true})
		end},
		{2, ||do
			objScript{objIndex=2, block=true, cb=|objIndex|do
				objSetPos(objIndex, 18, 15)
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 4)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 3)
			end}
			dialog("It's not the net result of one's life that's important![CLEAR]It's the day-to-day concerns, the personal victories, and the celebration of life.and love!", {hideBG=true})
		end},
		{3, ||do
			objScript{objIndex=3, block=true, cb=|objIndex|do
				objSetPos(objIndex, 18, 15)
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 4)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 3)
			end}
			dialog("It's not the net result of one's life that's important![CLEAR]It's the day-to-day concerns, the personal victories, and the celebration of life.and love!", {hideBG=true})
		end},
		{7, ||do
			objScript{objIndex=7, block=true, cb=|objIndex|do
				objSetPos(objIndex, 18, 15)
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 4)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 3)
			end}
			dialog("It's not the net result of one's life that's important![CLEAR]It's the day-to-day concerns, the personal victories, and the celebration of life.and love!", {hideBG=true})
		end},
		{8, ||do
			objScript{objIndex=8, block=true, cb=|objIndex|do
				objSetPos(objIndex, 18, 15)
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 4)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 3)
			end}
			dialog("It's not the net result of one's life that's important![CLEAR]It's the day-to-day concerns, the personal victories, and the celebration of life.and love!", {hideBG=true})
		end},
		{9, ||do
			objScript{objIndex=9, block=true, cb=|objIndex|do
				objSetPos(objIndex, 18, 15)
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 4)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 3)
			end}
			dialog("It's not the net result of one's life that's important![CLEAR]It's the day-to-day concerns, the personal victories, and the celebration of life.and love!", {hideBG=true})
		end},
		{10, ||do
			objScript{objIndex=10, block=true, cb=|objIndex|do
				objSetPos(objIndex, 18, 15)
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 4)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 3)
			end}
			dialog("It's not the net result of one's life that's important![CLEAR]It's the day-to-day concerns, the personal victories, and the celebration of life.and love!", {hideBG=true})
		end},
		{11, ||do
			objScript{objIndex=11, block=true, cb=|objIndex|do
				objSetPos(objIndex, 18, 15)
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 4)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 3)
			end}
			dialog("It's not the net result of one's life that's important![CLEAR]It's the day-to-day concerns, the personal victories, and the celebration of life.and love!", {hideBG=true})
		end},
		{12, ||do
			objScript{objIndex=12, block=true, cb=|objIndex|do
				objSetPos(objIndex, 18, 15)
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 4)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 3)
			end}
			dialog("It's not the net result of one's life that's important![CLEAR]It's the day-to-day concerns, the personal victories, and the celebration of life.and love!", {hideBG=true})
		end},
		{13, ||do
			objScript{objIndex=13, block=true, cb=|objIndex|do
				objSetPos(objIndex, 18, 15)
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 4)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 3)
			end}
			dialog("It's not the net result of one's life that's important![CLEAR]It's the day-to-day concerns, the personal victories, and the celebration of life.and love!", {hideBG=true})
		end},
	}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 16, true)
	end}
	sleep(1)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
		sleep(1/15)
		objSetDir(objIndex, 3)
	end}
	charSwitch{
		{0, ||do
			objScript{objIndex=0, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 5)
				objAction(objIndex, 31, false)
				objDisableAnimation(objIndex)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 10)
				objMove(objIndex, 3, 1)
				objAction(objIndex, 11, false)
				objSetSpeed(objIndex, 2)
				objJumpHigh(objIndex)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objSetSpeed(objIndex, 1)
				objJump(objIndex)
				objMove(objIndex, 2, 1)
				objAction(objIndex, 40, false)
				sleep(12/15)
				objAction(objIndex, 9, true)
			end}
			dialog("It's enough if people are able to experience the joy that each day can bring!", {hideBG=true})
		end},
		{1, ||do
			objScript{objIndex=1, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 5)
				objAction(objIndex, 31, false)
				objDisableAnimation(objIndex)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 10)
				objMove(objIndex, 3, 1)
				objAction(objIndex, 11, false)
				objSetSpeed(objIndex, 2)
				objJumpHigh(objIndex)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objSetSpeed(objIndex, 1)
				objJump(objIndex)
				objMove(objIndex, 2, 1)
				objAction(objIndex, 40, false)
				sleep(12/15)
				objAction(objIndex, 9, true)
			end}
			dialog("It's enough if people are able to experience the joy that each day can bring!", {hideBG=true})
		end},
		{4, ||do
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 5)
				objAction(objIndex, 31, false)
				objDisableAnimation(objIndex)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 10)
				objMove(objIndex, 3, 1)
				objAction(objIndex, 11, false)
				objSetSpeed(objIndex, 2)
				objJumpHigh(objIndex)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objSetSpeed(objIndex, 1)
				objJump(objIndex)
				objMove(objIndex, 2, 1)
				objAction(objIndex, 40, false)
				sleep(12/15)
				objAction(objIndex, 9, true)
			end}
			dialog("It's enough if people are able to experience the joy that each day can bring!", {hideBG=true})
		end},
		{6, ||do
			objScript{objIndex=6, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 5)
				objAction(objIndex, 31, false)
				objDisableAnimation(objIndex)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 10)
				objMove(objIndex, 3, 1)
				objAction(objIndex, 11, false)
				objSetSpeed(objIndex, 2)
				objJumpHigh(objIndex)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objSetSpeed(objIndex, 1)
				objJump(objIndex)
				objMove(objIndex, 2, 1)
				objAction(objIndex, 40, false)
				sleep(12/15)
				objAction(objIndex, 9, true)
			end}
			dialog("It's enough if people are able to experience the joy that each day can bring!", {hideBG=true})
		end},
		{5, ||do
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 5)
				objAction(objIndex, 31, false)
				objDisableAnimation(objIndex)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 10)
				objMove(objIndex, 3, 1)
				objAction(objIndex, 11, false)
				objSetSpeed(objIndex, 2)
				objJumpHigh(objIndex)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objSetSpeed(objIndex, 1)
				objJump(objIndex)
				objMove(objIndex, 2, 1)
				objAction(objIndex, 40, false)
				sleep(12/15)
				objAction(objIndex, 9, true)
			end}
			dialog("It's enough if people are able to experience the joy that each day can bring!", {hideBG=true})
		end},
		{2, ||do
			objScript{objIndex=2, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 5)
				objAction(objIndex, 31, false)
				objDisableAnimation(objIndex)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 10)
				objMove(objIndex, 3, 1)
				objAction(objIndex, 11, false)
				objSetSpeed(objIndex, 2)
				objJumpHigh(objIndex)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objSetSpeed(objIndex, 1)
				objJump(objIndex)
				objMove(objIndex, 2, 1)
				objAction(objIndex, 40, false)
				sleep(12/15)
				objAction(objIndex, 9, true)
			end}
			dialog("It's enough if people are able to experience the joy that each day can bring!", {hideBG=true})
		end},
		{3, ||do
			objScript{objIndex=3, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 5)
				objAction(objIndex, 31, false)
				objDisableAnimation(objIndex)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 10)
				objMove(objIndex, 3, 1)
				objAction(objIndex, 11, false)
				objSetSpeed(objIndex, 2)
				objJumpHigh(objIndex)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objSetSpeed(objIndex, 1)
				objJump(objIndex)
				objMove(objIndex, 2, 1)
				objAction(objIndex, 40, false)
				sleep(12/15)
				objAction(objIndex, 9, true)
			end}
			dialog("It's enough if people are able to experience the joy that each day can bring!", {hideBG=true})
		end},
		{7, ||do
			objScript{objIndex=7, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 5)
				objAction(objIndex, 31, false)
				objDisableAnimation(objIndex)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 10)
				objMove(objIndex, 3, 1)
				objAction(objIndex, 11, false)
				objSetSpeed(objIndex, 2)
				objJumpHigh(objIndex)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objSetSpeed(objIndex, 1)
				objJump(objIndex)
				objMove(objIndex, 2, 1)
				objAction(objIndex, 40, false)
				sleep(12/15)
				objAction(objIndex, 9, true)
			end}
			dialog("It's enough if people are able to experience the joy that each day can bring!", {hideBG=true})
		end},
		{8, ||do
			objScript{objIndex=8, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 5)
				objAction(objIndex, 31, false)
				objDisableAnimation(objIndex)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 10)
				objMove(objIndex, 3, 1)
				objAction(objIndex, 11, false)
				objSetSpeed(objIndex, 2)
				objJumpHigh(objIndex)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objSetSpeed(objIndex, 1)
				objJump(objIndex)
				objMove(objIndex, 2, 1)
				objAction(objIndex, 40, false)
				sleep(12/15)
				objAction(objIndex, 9, true)
			end}
			dialog("It's enough if people are able to experience the joy that each day can bring!", {hideBG=true})
		end},
		{9, ||do
			objScript{objIndex=9, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 5)
				objAction(objIndex, 31, false)
				objDisableAnimation(objIndex)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 10)
				objMove(objIndex, 3, 1)
				objAction(objIndex, 11, false)
				objSetSpeed(objIndex, 2)
				objJumpHigh(objIndex)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objSetSpeed(objIndex, 1)
				objJump(objIndex)
				objMove(objIndex, 2, 1)
				objAction(objIndex, 40, false)
				sleep(12/15)
				objAction(objIndex, 9, true)
			end}
			dialog("It's enough if people are able to experience the joy that each day can bring!", {hideBG=true})
		end},
		{10, ||do
			objScript{objIndex=10, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 5)
				objAction(objIndex, 31, false)
				objDisableAnimation(objIndex)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 10)
				objMove(objIndex, 3, 1)
				objAction(objIndex, 11, false)
				objSetSpeed(objIndex, 2)
				objJumpHigh(objIndex)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objSetSpeed(objIndex, 1)
				objJump(objIndex)
				objMove(objIndex, 2, 1)
				objAction(objIndex, 40, false)
				sleep(12/15)
				objAction(objIndex, 9, true)
			end}
			dialog("It's enough if people are able to experience the joy that each day can bring!", {hideBG=true})
		end},
		{11, ||do
			objScript{objIndex=11, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 5)
				objAction(objIndex, 31, false)
				objDisableAnimation(objIndex)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 10)
				objMove(objIndex, 3, 1)
				objAction(objIndex, 11, false)
				objSetSpeed(objIndex, 2)
				objJumpHigh(objIndex)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objSetSpeed(objIndex, 1)
				objJump(objIndex)
				objMove(objIndex, 2, 1)
				objAction(objIndex, 40, false)
				sleep(12/15)
				objAction(objIndex, 9, true)
			end}
			dialog("It's enough if people are able to experience the joy that each day can bring!", {hideBG=true})
		end},
		{12, ||do
			objScript{objIndex=12, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 5)
				objAction(objIndex, 31, false)
				objDisableAnimation(objIndex)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 10)
				objMove(objIndex, 3, 1)
				objAction(objIndex, 11, false)
				objSetSpeed(objIndex, 2)
				objJumpHigh(objIndex)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objSetSpeed(objIndex, 1)
				objJump(objIndex)
				objMove(objIndex, 2, 1)
				objAction(objIndex, 40, false)
				sleep(12/15)
				objAction(objIndex, 9, true)
			end}
			dialog("It's enough if people are able to experience the joy that each day can bring!", {hideBG=true})
		end},
		{13, ||do
			objScript{objIndex=13, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 5)
				objAction(objIndex, 31, false)
				objDisableAnimation(objIndex)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 10)
				objMove(objIndex, 3, 1)
				objAction(objIndex, 11, false)
				objSetSpeed(objIndex, 2)
				objJumpHigh(objIndex)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objSetSpeed(objIndex, 1)
				objJump(objIndex)
				objMove(objIndex, 2, 1)
				objAction(objIndex, 40, false)
				sleep(12/15)
				objAction(objIndex, 9, true)
			end}
			dialog("It's enough if people are able to experience the joy that each day can bring!", {hideBG=true})
		end},
	}
	setFixedColorMathAdd(2, 0, 0)
	for i=1,4 do
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 21, false)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
	end
	dialog("KEFKA: And have you found your “joy”, in this nearly dead world of ours?", {hideBG=true})
	sleep(1)
	setFixedColorMathAdd(2, 0, 1)
	charSwitch{
		{0, ||do
			objScript{objIndex=0, block=true, cb=|objIndex|do
				objEnableAnimation(objIndex)
				objSetDir(objIndex, 1)
			end}
			sleep(1)
			dialog("Yes!", {hideBG=true})
			objScript{objIndex=0, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 2)
				objDisableAnimation(objIndex)
				objAction(objIndex, 22, false)
				objJumpHigh(objIndex)
				objMove(objIndex, 2, 4)
				objEnableAnimation(objIndex)
			end}
		end},
		{1, ||do
			objScript{objIndex=1, block=true, cb=|objIndex|do
				objEnableAnimation(objIndex)
				objSetDir(objIndex, 1)
			end}
			sleep(1)
			dialog("Yes!", {hideBG=true})
			objScript{objIndex=1, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 2)
				objDisableAnimation(objIndex)
				objAction(objIndex, 22, false)
				objJumpHigh(objIndex)
				objMove(objIndex, 2, 4)
				objEnableAnimation(objIndex)
			end}
		end},
		{4, ||do
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objEnableAnimation(objIndex)
				objSetDir(objIndex, 1)
			end}
			sleep(1)
			dialog("Yes!", {hideBG=true})
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 2)
				objDisableAnimation(objIndex)
				objAction(objIndex, 22, false)
				objJumpHigh(objIndex)
				objMove(objIndex, 2, 4)
				objEnableAnimation(objIndex)
			end}
		end},
		{6, ||do
			objScript{objIndex=6, block=true, cb=|objIndex|do
				objEnableAnimation(objIndex)
				objSetDir(objIndex, 1)
			end}
			sleep(1)
			dialog("Yes!", {hideBG=true})
			objScript{objIndex=6, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 2)
				objDisableAnimation(objIndex)
				objAction(objIndex, 22, false)
				objJumpHigh(objIndex)
				objMove(objIndex, 2, 4)
				objEnableAnimation(objIndex)
			end}
		end},
		{5, ||do
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objEnableAnimation(objIndex)
				objSetDir(objIndex, 1)
			end}
			sleep(1)
			dialog("Yes!", {hideBG=true})
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 2)
				objDisableAnimation(objIndex)
				objAction(objIndex, 22, false)
				objJumpHigh(objIndex)
				objMove(objIndex, 2, 4)
				objEnableAnimation(objIndex)
			end}
		end},
		{2, ||do
			objScript{objIndex=2, block=true, cb=|objIndex|do
				objEnableAnimation(objIndex)
				objSetDir(objIndex, 1)
			end}
			sleep(1)
			dialog("Yes!", {hideBG=true})
			objScript{objIndex=2, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 2)
				objDisableAnimation(objIndex)
				objAction(objIndex, 22, false)
				objJumpHigh(objIndex)
				objMove(objIndex, 2, 4)
				objEnableAnimation(objIndex)
			end}
		end},
		{3, ||do
			objScript{objIndex=3, block=true, cb=|objIndex|do
				objEnableAnimation(objIndex)
				objSetDir(objIndex, 1)
			end}
			sleep(1)
			dialog("Yes!", {hideBG=true})
			objScript{objIndex=3, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 2)
				objDisableAnimation(objIndex)
				objAction(objIndex, 22, false)
				objJumpHigh(objIndex)
				objMove(objIndex, 2, 4)
				objEnableAnimation(objIndex)
			end}
		end},
		{7, ||do
			objScript{objIndex=7, block=true, cb=|objIndex|do
				objEnableAnimation(objIndex)
				objSetDir(objIndex, 1)
			end}
			sleep(1)
			dialog("Yes!", {hideBG=true})
			objScript{objIndex=7, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 2)
				objDisableAnimation(objIndex)
				objAction(objIndex, 22, false)
				objJumpHigh(objIndex)
				objMove(objIndex, 2, 4)
				objEnableAnimation(objIndex)
			end}
		end},
		{8, ||do
			objScript{objIndex=8, block=true, cb=|objIndex|do
				objEnableAnimation(objIndex)
				objSetDir(objIndex, 1)
			end}
			sleep(1)
			dialog("Yes!", {hideBG=true})
			objScript{objIndex=8, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 2)
				objDisableAnimation(objIndex)
				objAction(objIndex, 22, false)
				objJumpHigh(objIndex)
				objMove(objIndex, 2, 4)
				objEnableAnimation(objIndex)
			end}
		end},
		{9, ||do
			objScript{objIndex=9, block=true, cb=|objIndex|do
				objEnableAnimation(objIndex)
				objSetDir(objIndex, 1)
			end}
			sleep(1)
			dialog("Yes!", {hideBG=true})
			objScript{objIndex=9, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 2)
				objDisableAnimation(objIndex)
				objAction(objIndex, 22, false)
				objJumpHigh(objIndex)
				objMove(objIndex, 2, 4)
				objEnableAnimation(objIndex)
			end}
		end},
		{10, ||do
			objScript{objIndex=10, block=true, cb=|objIndex|do
				objEnableAnimation(objIndex)
				objSetDir(objIndex, 1)
			end}
			sleep(1)
			dialog("Yes!", {hideBG=true})
			objScript{objIndex=10, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 2)
				objDisableAnimation(objIndex)
				objAction(objIndex, 22, false)
				objJumpHigh(objIndex)
				objMove(objIndex, 2, 4)
				objEnableAnimation(objIndex)
			end}
		end},
		{11, ||do
			objScript{objIndex=11, block=true, cb=|objIndex|do
				objEnableAnimation(objIndex)
				objSetDir(objIndex, 1)
			end}
			sleep(1)
			dialog("Yes!", {hideBG=true})
			objScript{objIndex=11, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 2)
				objDisableAnimation(objIndex)
				objAction(objIndex, 22, false)
				objJumpHigh(objIndex)
				objMove(objIndex, 2, 4)
				objEnableAnimation(objIndex)
			end}
		end},
		{12, ||do
			objScript{objIndex=12, block=true, cb=|objIndex|do
				objEnableAnimation(objIndex)
				objSetDir(objIndex, 1)
			end}
			sleep(1)
			dialog("Yes!", {hideBG=true})
			objScript{objIndex=12, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 2)
				objDisableAnimation(objIndex)
				objAction(objIndex, 22, false)
				objJumpHigh(objIndex)
				objMove(objIndex, 2, 4)
				objEnableAnimation(objIndex)
			end}
		end},
		{13, ||do
			objScript{objIndex=13, block=true, cb=|objIndex|do
				objEnableAnimation(objIndex)
				objSetDir(objIndex, 1)
			end}
			sleep(1)
			dialog("Yes!", {hideBG=true})
			objScript{objIndex=13, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 2)
				objDisableAnimation(objIndex)
				objAction(objIndex, 22, false)
				objJumpHigh(objIndex)
				objMove(objIndex, 2, 4)
				objEnableAnimation(objIndex)
			end}
		end},
	}
	partySetActive(2)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 18, 22)
		objSetDir(objIndex, 0)
	end}
	partySetActive(3)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 12, 22)
		objSetDir(objIndex, 0)
	end}
	partySetActive(1)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 15, 21)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 1)
	end}
	charSwitch{
		{0, ||do
			dialog("[TERRA]: I know what love is…!", {hideBG=true,bottomOfScreen=true})
		end},
	}
	charSwitch{
		{1, ||do
			dialog("[LOCKE]: And I have learned to celebrate life…and the living.", {hideBG=true,bottomOfScreen=true})
		end},
	}
	charSwitch{
		{2, ||do
			dialog("[CYAN]: My family lives on inside of me.", {hideBG=true,bottomOfScreen=true})
		end},
	}
	charSwitch{
		{3, ||do
			dialog("[SHADOW]: I know what friendship is… and family…", {hideBG=true,bottomOfScreen=true})
		end},
	}
	charSwitch{
		{4, ||do
			dialog("[EDGAR]: It is my dream to build a kingdom in which I can guarantee freedom, and dignity.", {hideBG=true,bottomOfScreen=true})
		end},
	}
	charSwitch{
		{5, ||do
			dialog("[SABIN]: I have come to experience anew the love of my brother!", {hideBG=true,bottomOfScreen=true})
		end},
	}
	charSwitch{
		{6, ||do
			dialog("[CELES]: I've met someone who can accept me for what I am.", {hideBG=true,bottomOfScreen=true})
		end},
	}
	charSwitch{
		{7, ||do
			dialog("[STRAGO]: I have a special little Granddaughter!", {hideBG=true,bottomOfScreen=true})
		end},
	}
	charSwitch{
		{8, ||do
			dialog("[RELM]: And I have a brave Grandpa who'll stand by me through it all.", {hideBG=true,bottomOfScreen=true})
		end},
	}
	charSwitch{
		{9, ||do
			dialog("[SETZER]: My friend's airship…\nand her love!", {hideBG=true,bottomOfScreen=true})
		end},
	}
	charSwitch{
		{10, ||do
			dialog("[MOG]: I have my friends here!", {hideBG=true,bottomOfScreen=true})
		end},
	}
	charSwitch{
		{11, ||do
			dialog("[GAU]: You my friends!\nMe uwaooo all of you!", {hideBG=true,bottomOfScreen=true})
		end},
	}
	setFixedColorMathAdd(2, 3, 0)
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 5, 7}
	end
	spcInterrupt(0x008082)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(6/15)
		objAction(objIndex, 34, true)
		sleep(6/15)
		objAction(objIndex, 33, false)
		sleep(12/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objAction(objIndex, 32, false)
		sleep(1/15)
		objAction(objIndex, 9, false)
	end}
	sleep(1)
	playSong(22)
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
		sleep(1/15)
		objAction(objIndex, 24, false)
	end}
	dialog("KEFKA: This is sickening…\nYou sound like chapters from a self-help booklet!\nPrepare yourselves!", {hideBG=true,bottomOfScreen=true})
	for i=1,31 do
		changeBackgroundPalette{func=6, color=7, intensity=3, 5, 7}
	end
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 11, false)
		sleep(3/15)
		objAction(objIndex, 22, false)
	end}
	changeBackgroundPalette{func=2, color=7, intensity=3, 5, 7}
	setFixedColorMathAdd(3, 1, 0)
	scrollBackgroundLayer{layer=3, _1scomp=true, hscroll=0, vscroll=48}
	sleep(3/4)
	dialog("KEFKA: Now, for my next trick, I will make you all…disappear!", {hideBG=true,bottomOfScreen=true})
	dialog("Kefka, you don't know what you're doing! Stop!", {hideBG=true,bottomOfScreen=true})
	spcInterrupt(0xff0082)
	playSound(196)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 7)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	sleep(1/2)
	objScript{objIndex=17, cb=|objIndex|do
		objSetPos(objIndex, 14, 10)
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objSetSpeed(objIndex, 3)
		repeat
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 3)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetPos(objIndex, 16, 10)
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objSetSpeed(objIndex, 3)
		repeat
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 0)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetPos(objIndex, 13, 11)
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 11)
		objSetSpeed(objIndex, 3)
		repeat
			objMoveDiag(objIndex, 5)
			objMoveDiag(objIndex, 9)
			objMoveDiag(objIndex, 9)
			objMoveDiag(objIndex, 5)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetPos(objIndex, 17, 11)
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 4)
		objSetSpeed(objIndex, 3)
		repeat
			objMoveDiag(objIndex, 10)
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 10)
		until false
	end}
	sleep(1)
	setFixedColorMathAdd(2, 2, 0)
	changeBackgroundPalette{func=5, color=7, intensity=0, 5, 7}
	changeMapPalette(5, 23)
	objWaitFor(48)
	for i=1,3 do _0a37d4() end
	mapFlagSet(922, true)
	hidePyramidObject()
	mapFlagSet(460, true)
	setMap{mapIndex=1, dir=0, pos={0x1a, 0x37}, vehicle=1}
	vehicleScript{cb=|objIndex|do
		showLightOfJudgment2()
	end}
	setMap{mapIndex=357, zUpper=true, dir=2, pos={0x0f, 0x11}, noFadeIn=true}
	shakeScreen(250)
	changeBackgroundPalette{func=5, color=7, intensity=0, 5, 7}
	partySetMap(1, 357)
	partySetMap(2, 357)
	partySetMap(3, 357)
	_0a3d82()
	_0af290()
	fadeIn()
	playSound(6)
	sleep(6/4)
	shakeScreen(249)
	sleep(4/4)
	shakeScreen(248)
	dialog("KEFKA: I command the greatest\npower in the universe!\nYou are all helpless before me!", {hideBG=true,bottomOfScreen=true})
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 7)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
	end}
	for i=1,2 do _0ad033() end	-- common
	setMapLayer{layer=1, x=13, y=4, w=2, h=4, data={0, 0, 0, 0, 0, 6, 105, 98}}
	setMapLayer{layer=1, x=17, y=2, w=3, h=8, data={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 249, 0, 0, 249, 0, 0, 59, 0, 0, 159, 105, 51}}
	setMapLayer{layer=2, x=13, y=4, w=2, h=5, data={14, 15, 30, 31, 46, 63, 253, 151, 203, 167}}
	setMapLayer{layer=2, x=16, y=2, w=4, h=8, data={0, 14, 15, 0, 0, 30, 31, 0, 0, 93, 47, 0, 0, 253, 47, 0, 14, 166, 61, 94, 30, 182, 135, 63, 46, 179, 151, 47, 62, 191, 167, 61}}
	refreshMapLayerChanges()
	playSound(6)

	-- begin _0a048a
	setMapLayer{layer=1, x=8, y=19, w=15, h=13, data={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}, refresh=true}
	-- end _0a048a

	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=2}
	sleep(1/2)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=-8}
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=2}
	scrollBackgroundLayer{layer=3, _1scomp=true, hscroll=0, vscroll=2}
	sleep(1/2)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=-32}
	sleep(1)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=1}
	scrollBackgroundLayer{layer=3, _1scomp=true, hscroll=0, vscroll=1}
	sleep(1)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=0}
	scrollBackgroundLayer{layer=3, _1scomp=true, hscroll=0, vscroll=0}
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
	sleep(1/60)
	_0a3e3a()
	sleep(1/60)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=-8}
	scrollBackgroundLayer{layer=3, _1scomp=true, hscroll=0, vscroll=-8}
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=120}
	sleep(1/2)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=0}
	scrollBackgroundLayer{layer=3, _1scomp=true, hscroll=0, vscroll=0}
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
	flashScreenColor(224)
	setMapLayer{layer=2, x=8, y=1, w=15, h=13, data={0, 0, 0, 0, 0, 0, 0, 14, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 30, 31, 0, 0, 0, 0, 0, 0, 0, 0, 0, 14, 15, 0, 0, 46, 47, 0, 0, 0, 0, 0, 0, 0, 0, 0, 30, 31, 0, 0, 62, 63, 0, 0, 0, 0, 0, 0, 0, 0, 0, 46, 63, 0, 0, 93, 61, 0, 0, 0, 14, 15, 0, 0, 0, 66, 191, 47, 0, 93, 253, 151, 45, 0, 0, 30, 31, 0, 14, 15, 30, 151, 61, 85, 98, 166, 148, 45, 0, 0, 46, 47, 0, 30, 31, 46, 167, 154, 203, 167, 182, 164, 59, 0, 0, 60, 61, 0, 46, 47, 253, 151, 170, 187, 132, 199, 191, 191, 85, 51, 150, 151, 15, 62, 151, 166, 123, 202, 203, 203, 215, 196, 196, 188, 158, 139, 167, 31, 253, 167, 182, 187, 83, 215, 219, 231, 211, 195, 196, 148, 155, 197, 47, 166, 126, 127, 191, 171, 172, 54, 55, 56, 162, 163, 164, 171, 196, 61, 182, 142, 143, 191, 187, 188, 1, 1, 1, 178, 179, 180, 187, 27, 26}}
	setMapLayer{layer=1, x=8, y=1, w=15, h=24, data={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 6, 15, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 22, 31, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 150, 47, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 14, 166, 63, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 30, 150, 45, 7, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 46, 166, 151, 63, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 62, 166, 162, 47, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 14, 22, 182, 155, 45, 76, 0, 0, 0, 0, 0, 0, 0, 0, 0, 30, 150, 199, 171, 159, 92, 0, 0, 0, 0, 0, 0, 0, 0, 0, 46, 203, 215, 187, 196, 108, 0, 0, 0, 0, 0, 0, 0, 0, 0, 62, 218, 219, 212, 196, 75, 0, 0, 0, 0, 0, 0, 0, 0, 0, 62, 234, 235, 228, 57, 91, 0, 0, 0, 0}}
	setMapLayer{layer=3, x=14, y=15, w=4, h=10, data={0, 0, 1, 0, 0, 131, 4, 0, 0, 3, 2, 0, 0, 1, 5, 67, 0, 4, 0, 0, 2, 67, 66, 67, 69, 2, 0, 65, 3, 5, 67, 4, 3, 0, 2, 0, 0, 3, 5, 67}}
	refreshMapLayerChanges()
	objSetVisible(17, false)
	objSetVisible(18, false)
	objSetVisible(19, false)
	objSetVisible(20, false)
	objSetVisible(0, false)
	objSetVisible(1, false)
	objSetVisible(2, false)
	objSetVisible(3, false)
	objSetVisible(4, false)
	objSetVisible(5, false)
	objSetVisible(6, false)
	objSetVisible(7, false)
	objSetVisible(8, false)
	objSetVisible(9, false)
	objSetVisible(10, false)
	objSetVisible(11, false)
	objSetVisible(12, false)
	objSetVisible(13, false)
	sortObjects()
	playSound(6)
	changeBackgroundPalette{func=5, color=7, intensity=0, 5, 7}
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=-8}
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=32}
	scrollBackgroundLayer{layer=3, _1scomp=true, hscroll=0, vscroll=32}
	sleep(1)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=-16}
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=16}
	scrollBackgroundLayer{layer=3, _1scomp=true, hscroll=0, vscroll=16}
	for i=1,31 do
		changeBackgroundPalette{func=6, color=7, intensity=3, 5, 7}
	end
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=2}
	scrollBackgroundLayer{layer=3, _1scomp=true, hscroll=0, vscroll=2}
	sleep(1)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=0}
	scrollBackgroundLayer{layer=3, _1scomp=true, hscroll=0, vscroll=0}
	sleep(1/2)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=-32}
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=-4}
	scrollBackgroundLayer{layer=3, _1scomp=true, hscroll=0, vscroll=-4}
	sleep(1)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
	sleep(1)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=0}
	scrollBackgroundLayer{layer=3, _1scomp=true, hscroll=0, vscroll=0}
	objScript{objIndex=16, cb=|objIndex|do
		repeat
			objAction(objIndex, 36, false)
			sleep(1/15)
			objAction(objIndex, 37, false)
			sleep(1/15)
		until false
	end}
	dialog("KEFKA: I will destroy everything…\nI will create a monument to non-existence!", {hideBG=true})
	_0a3e3a()
	setMapLayer{layer=2, x=19, y=5, w=4, h=7, data={0, 93, 15, 0, 0, 253, 31, 0, 44, 102, 47, 0, 44, 191, 47, 0, 14, 166, 61, 94, 30, 182, 135, 63, 46, 179, 151, 47}}
	refreshMapLayerChanges()
	charSwitch{
		{0, ||do
			objSetVisible(0, true)
			objScript{objIndex=0, cb=|objIndex|do
				objSetPos(objIndex, 20, 25)
				sleep(8/15)
				objSetDir(objIndex, 3)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 2)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
				objMove(objIndex, 2, 1)
				objEnableAnimation(objIndex)
			end}
		end},
		{4, ||do
			objSetVisible(4, true)
			objScript{objIndex=4, cb=|objIndex|do
				objSetPos(objIndex, 20, 25)
				sleep(8/15)
				objSetDir(objIndex, 3)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 2)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
				objMove(objIndex, 2, 1)
				objEnableAnimation(objIndex)
			end}
		end},
		{5, ||do
			objSetVisible(5, true)
			objScript{objIndex=5, cb=|objIndex|do
				objSetPos(objIndex, 20, 25)
				sleep(8/15)
				objSetDir(objIndex, 3)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 2)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
				objMove(objIndex, 2, 1)
				objEnableAnimation(objIndex)
			end}
		end},
		{3, ||do
			objSetVisible(3, true)
			objScript{objIndex=3, cb=|objIndex|do
				objSetPos(objIndex, 20, 25)
				sleep(8/15)
				objSetDir(objIndex, 3)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 2)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
				objMove(objIndex, 2, 1)
				objEnableAnimation(objIndex)
			end}
		end},
		{8, ||do
			objSetVisible(8, true)
			objScript{objIndex=8, cb=|objIndex|do
				objSetPos(objIndex, 20, 25)
				sleep(8/15)
				objSetDir(objIndex, 3)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 2)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
				objMove(objIndex, 2, 1)
				objEnableAnimation(objIndex)
			end}
		end},
		{10, ||do
			objSetVisible(10, true)
			objScript{objIndex=10, cb=|objIndex|do
				objSetPos(objIndex, 20, 25)
				sleep(8/15)
				objSetDir(objIndex, 3)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 2)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
				objMove(objIndex, 2, 1)
				objEnableAnimation(objIndex)
			end}
		end},
		{12, ||do
			objSetVisible(0, true)
			objScript{objIndex=0, cb=|objIndex|do
				objSetPos(objIndex, 20, 25)
				sleep(8/15)
				objSetDir(objIndex, 3)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 2)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
				objMove(objIndex, 2, 1)
				objEnableAnimation(objIndex)
			end}
		end},
		{13, ||do
			objSetVisible(0, true)
			objScript{objIndex=0, cb=|objIndex|do
				objSetPos(objIndex, 20, 25)
				sleep(8/15)
				objSetDir(objIndex, 3)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 2)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
				objMove(objIndex, 2, 1)
				objEnableAnimation(objIndex)
			end}
		end},
		{11, ||do
			objSetVisible(11, true)
			objScript{objIndex=11, cb=|objIndex|do
				objSetPos(objIndex, 20, 25)
				sleep(8/15)
				objSetDir(objIndex, 3)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 2)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
				objMove(objIndex, 2, 1)
				objEnableAnimation(objIndex)
			end}
		end},
		{9, ||do
			objSetVisible(9, true)
			objScript{objIndex=9, cb=|objIndex|do
				objSetPos(objIndex, 20, 25)
				sleep(8/15)
				objSetDir(objIndex, 3)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 2)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
				objMove(objIndex, 2, 1)
				objEnableAnimation(objIndex)
			end}
		end},
		{7, ||do
			objSetVisible(7, true)
			objScript{objIndex=7, cb=|objIndex|do
				objSetPos(objIndex, 20, 25)
				sleep(8/15)
				objSetDir(objIndex, 3)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 2)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
				objMove(objIndex, 2, 1)
				objEnableAnimation(objIndex)
			end}
		end},
		{2, ||do
			objSetVisible(2, true)
			objScript{objIndex=2, cb=|objIndex|do
				objSetPos(objIndex, 20, 25)
				sleep(8/15)
				objSetDir(objIndex, 3)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 2)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
				objMove(objIndex, 2, 1)
				objEnableAnimation(objIndex)
			end}
		end},
		{6, ||do
			objSetVisible(6, true)
			objScript{objIndex=6, cb=|objIndex|do
				objSetPos(objIndex, 20, 25)
				sleep(8/15)
				objSetDir(objIndex, 3)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 2)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
				objMove(objIndex, 2, 1)
				objEnableAnimation(objIndex)
			end}
		end},
		{1, ||do
			objSetVisible(1, true)
			objScript{objIndex=1, cb=|objIndex|do
				objSetPos(objIndex, 20, 25)
				sleep(8/15)
				objSetDir(objIndex, 3)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 2)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
				objMove(objIndex, 2, 1)
				objEnableAnimation(objIndex)
			end}
		end},
	}
	playSound(6)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=32}
	sleep(6/4)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=16}
	sleep(1/2)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=4}
	sleep(1)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=-4}
	sleep(1/2)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
	setMapLayer{layer=1, x=19, y=17, w=4, h=7, data={0, 6, 15, 0, 0, 22, 31, 0, 248, 150, 47, 0, 248, 159, 47, 0, 14, 166, 45, 7, 30, 182, 135, 63, 46, 179, 151, 47}}
	refreshMapLayerChanges()
	_0a3e3a()
	dialog("Life will go on!\nThere will always be people,\nand dreams!", {hideBG=true})
	objScript{objIndex=16, cb=|objIndex|do
		objDisableAnimation(objIndex)
		repeat
			objJump(objIndex)
			objSetDir(objIndex, 2)
			objAction(objIndex, 24, false)
			sleep(2/15)
		until false
	end}
	dialog("KEFKA: No!\nI will hunt them down.\nI will destroy it all!\nDestroy! Destroy! Destroy!!", {hideBG=true})
	setMapLayer{layer=2, x=10, y=11, w=4, h=5, data={0, 93, 15, 0, 0, 253, 31, 0, 44, 102, 47, 0, 44, 191, 47, 0, 14, 166, 61, 94}}
	refreshMapLayerChanges()
	charSwitch{
		{1, ||do
			objSetVisible(1, true)
			objScript{objIndex=1, cb=|objIndex|do
				objSetPos(objIndex, 11, 25)
				objSetDir(objIndex, 1)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 1)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
			end}
		end},
		{6, ||do
			objSetVisible(6, true)
			objScript{objIndex=6, cb=|objIndex|do
				objSetPos(objIndex, 11, 25)
				objSetDir(objIndex, 1)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 1)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
			end}
		end},
		{2, ||do
			objSetVisible(2, true)
			objScript{objIndex=2, cb=|objIndex|do
				objSetPos(objIndex, 11, 25)
				objSetDir(objIndex, 1)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 1)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
			end}
		end},
		{7, ||do
			objSetVisible(7, true)
			objScript{objIndex=7, cb=|objIndex|do
				objSetPos(objIndex, 11, 25)
				objSetDir(objIndex, 1)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 1)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
			end}
		end},
		{9, ||do
			objSetVisible(9, true)
			objScript{objIndex=9, cb=|objIndex|do
				objSetPos(objIndex, 11, 25)
				objSetDir(objIndex, 1)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 1)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
			end}
		end},
		{11, ||do
			objSetVisible(11, true)
			objScript{objIndex=11, cb=|objIndex|do
				objSetPos(objIndex, 11, 25)
				objSetDir(objIndex, 1)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 1)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
			end}
		end},
		{13, ||do
			objSetVisible(13, true)
			objScript{objIndex=13, cb=|objIndex|do
				objSetPos(objIndex, 11, 25)
				objSetDir(objIndex, 1)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 1)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
			end}
		end},
		{12, ||do
			objSetVisible(12, true)
			objScript{objIndex=12, cb=|objIndex|do
				objSetPos(objIndex, 11, 25)
				objSetDir(objIndex, 1)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 1)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
			end}
		end},
		{10, ||do
			objSetVisible(10, true)
			objScript{objIndex=10, cb=|objIndex|do
				objSetPos(objIndex, 11, 25)
				objSetDir(objIndex, 1)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 1)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
			end}
		end},
		{8, ||do
			objSetVisible(8, true)
			objScript{objIndex=8, cb=|objIndex|do
				objSetPos(objIndex, 11, 25)
				objSetDir(objIndex, 1)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 1)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
			end}
		end},
		{3, ||do
			objSetVisible(3, true)
			objScript{objIndex=3, cb=|objIndex|do
				objSetPos(objIndex, 11, 25)
				objSetDir(objIndex, 1)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 1)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
			end}
		end},
		{5, ||do
			objSetVisible(5, true)
			objScript{objIndex=5, cb=|objIndex|do
				objSetPos(objIndex, 11, 25)
				objSetDir(objIndex, 1)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 1)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
			end}
		end},
		{4, ||do
			objSetVisible(4, true)
			objScript{objIndex=4, cb=|objIndex|do
				objSetPos(objIndex, 11, 25)
				objSetDir(objIndex, 1)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 1)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
			end}
		end},
		{0, ||do
			objSetVisible(0, true)
			objScript{objIndex=0, cb=|objIndex|do
				objSetPos(objIndex, 11, 25)
				objSetDir(objIndex, 1)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 5)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 1)
				objSetSpeed(objIndex, 0)
				objMove(objIndex, 0, 1)
			end}
		end},
	}
	sleep(1/4)
	playSound(6)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=32}
	sleep(1/2)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=4}
	sleep(1)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=-2}
	sleep(1/2)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
	dialog("We will not allow you to harm another living thing.", {hideBG=true})
	sleep(3/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
		sleep(3/15)
		objAction(objIndex, 16, false)
	end}
	dialog("KEFKA: Hee, hee, hee!!\nBut what fun is destruction if no “precious” lives are lost!", {hideBG=true})
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(4/15)
		objAction(objIndex, 22, false)
	end}
	playSound(196)
	for i=1,31 do
		changeBackgroundPalette{func=1, color=7, intensity=3}
		sleep(1/60)
	end
	mapFlagSet(926, true)
	mapFlagSet(1013, false)
	setMap{mapIndex=1, dir=0, pos={0x3f, 0x68}, vehicle=1}
	vehicleScript{cb=|objIndex|do
		showLightOfJudgment1()
	end}
	setMap{mapIndex=356, zUpper=true, dir=2, pos={0x0f, 0x02}, noFadeIn=true}
	_0ac9f3()	-- kefkas-tower
	partySetMap(1, 356)
	partySetMap(2, 356)
	partySetMap(3, 356)
	sortObjects()
	playSound(6)
	_0a3d82()
	changeMapPalette(5, 24)
	changeBackgroundPalette{func=5, color=3, intensity=0, 16, 127}
	changeBackgroundPalette{func=5, color=7, intensity=0, 5, 15}
	shakeScreen(251)
	fadeIn()
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 7)
	end}
	sleep(8/4)
	shakeScreen(249)
	for i=1,31 do
		changeBackgroundPalette{func=6, color=7, intensity=0, 16, 127}
		sleep(2/60)
	end
	sleep(8/4)
	shakeScreen(248)
	playSound(212)
	showPyramidObject(16)
	setFixedColorMathAdd(2, 0, 2)
	for i=1,31 do
		changeBackgroundPalette{func=6, color=7, intensity=0, 5, 15}
		sleep(2/60)
	end
	objWaitFor(48)
	dialog("It's over, Kefka!", {hideBG=true,bottomOfScreen=true})
	changeBackgroundPalette{func=5, color=7, intensity=0, 5, 7}
	if not mapFlagGet(752) then
		mapFlagSet(460, true)
		_0ac97c()	-- kefkas-tower
		fadeOut()
		waitForFade()
		hidePyramidObject()
		disableFixedColorMath()
		setMap{mapIndex=183, zUpper=true, dir=0, pos={0x32, 0x2e}, noFadeIn=true, async=true}
		setMapLayer{layer=1, x=50, y=51, w=1, h=2, data={4, 20}, refresh=true}
		objSetSolid(49, false)
		objSetSolid(16, false)
		objSetVisible(49, false)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
		end}
		fadeIn()
		sleep(2)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		sleep(3/4)
		for i=1,3 do
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 19, false)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
		end
		objScript{objIndex=16, cb=|objIndex|do
			objMove(objIndex, 2, 8)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 5)
		end}
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 8)
		end}
		sleep(1)
		objScript{objIndex=22, cb=|objIndex|do
			objMove(objIndex, 1, 2)
			objMove(objIndex, 2, 1)
		end}
		objWaitFor(16)
		objWaitFor(48)
		dialog"[TERRA]!!!!"
		setMap{mapIndex=184, zUpper=true, dir=0, pos={0x0b, 0x12}}
		setMapLayer{layer=1, x=16, y=15, w=1, h=2, data={4, 20}, refresh=true}
		objSetSolid(16, false)
		changeMapPalette(14, 8)
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 2, 5)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 4)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMove(objIndex, 3, 3)
			objMove(objIndex, 2, 2)
		end}
		dialog"[TERRA]: Everyone's calling me."
		objWaitFor(48)
		sleep(1/2)
		createObj(17)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 9, false)
		end}
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 9, false)
		end}
		for i=1,31 do
			changeSpritePalette{func=1, color=3, intensity=3}
		end
		objSetVisible(17, true)
		deleteObj(16)
		objSetSolid(17, false)
		for i=1,31 do
			changeSpritePalette{func=3, color=3, intensity=3}
		end
		sleep(1)
		playSound(24)
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 4)
			objMove(objIndex, 0, 8)
			objMove(objIndex, 0, 8)
		end}
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objDisableAnimation(objIndex)
			objAction(objIndex, 22, false)
			changeLayerPriority(2)
			objSetSpeed(objIndex, 4)
			objMove(objIndex, 0, 8)
			objMove(objIndex, 0, 8)
			objMove(objIndex, 0, 7)
		end}
		objWaitFor(48)
		setMap{mapIndex=356, zUpper=true, dir=0, pos={0x0f, 0x0f}, noFadeIn=true, useStartEvent=true}
		_0ac90b()	-- kefkas-tower
		_0ac9f3()	-- kefkas-tower
		_0a3d82()	-- above
		showPyramidObject(16)
		setFixedColorMathAdd(3, 0, 3)
		fadeIn()
		sleep(2)
		dialog("KEFKA: Oh!\nBut it hasn't yet begun!\nAnd I'm giving you a front-row seat!", {hideBG=true,bottomOfScreen=true})
	end
	openFinalBattleMenu()
	playSong(0)
	fadeIn()
	showPyramidObject(16)
	setFixedColorMathAdd(3, 0, 3)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(1)
	playSound(196)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	setScreenLocked(true)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 6)
	end}
	for i=1,4 do _0a37d4() end	-- above
	objWaitFor(48)
	hidePyramidObject()
	disableFixedColorMath()
	eventBattle{eventBattleOptionsIndex=101, background=51}
	PostBattle()
	deleteObj(16)
	playSong(0)
	changeMapPalette(14, 8)
	changeMapPalette(15, 26)
	playSound(165)
	spcInterrupt(0x000082)
	spcInterrupt(0x906082)
	shakeScreen(249)
	setCharSwitchFlags(0xe3)
	if mapFlagGet(416) then
		objSetVisible(0, true)
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objSetPos(objIndex, 15, 20)
			objSetDir(objIndex, 2)
			objEnableAnimation(objIndex)
		end}
	end
	if mapFlagGet(417) then
		objSetVisible(1, true)
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objSetPos(objIndex, 13, 21)
			objSetDir(objIndex, 1)
			objEnableAnimation(objIndex)
		end}
	end
	if mapFlagGet(418) then
		objSetVisible(2, true)
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objSetPos(objIndex, 17, 21)
			objSetDir(objIndex, 3)
			objEnableAnimation(objIndex)
		end}
	end
	if mapFlagGet(419) then
		objSetVisible(3, true)
		objScript{objIndex=3, block=true, cb=|objIndex|do
			objSetPos(objIndex, 14, 20)
			objSetDir(objIndex, 1)
			objEnableAnimation(objIndex)
		end}
	end
	if mapFlagGet(420) then
		objSetVisible(4, true)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetPos(objIndex, 16, 20)
			objAction(objIndex, 10, false)
			objEnableAnimation(objIndex)
		end}
	end
	if mapFlagGet(421) then
		objSetVisible(5, true)
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objSetPos(objIndex, 13, 23)
			objAction(objIndex, 10, true)
			objEnableAnimation(objIndex)
		end}
	end
	if mapFlagGet(422) then
		objSetVisible(6, true)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetPos(objIndex, 17, 23)
			objSetDir(objIndex, 3)
			objEnableAnimation(objIndex)
		end}
	end
	if mapFlagGet(423) then
		objSetVisible(7, true)
		objScript{objIndex=7, block=true, cb=|objIndex|do
			objSetPos(objIndex, 12, 20)
			objSetDir(objIndex, 1)
			objEnableAnimation(objIndex)
		end}
	end
	if mapFlagGet(424) then
		objSetVisible(8, true)
		objScript{objIndex=8, block=true, cb=|objIndex|do
			objSetPos(objIndex, 18, 20)
			objAction(objIndex, 9, false)
			objEnableAnimation(objIndex)
		end}
	end
	if mapFlagGet(425) then
		objSetVisible(9, true)
		objScript{objIndex=9, block=true, cb=|objIndex|do
			objSetPos(objIndex, 12, 24)
			objAction(objIndex, 10, true)
			objEnableAnimation(objIndex)
		end}
	end
	if mapFlagGet(426) then
		objSetVisible(10, true)
		objScript{objIndex=10, block=true, cb=|objIndex|do
			objSetPos(objIndex, 18, 24)
			objSetDir(objIndex, 3)
			objEnableAnimation(objIndex)
		end}
	end
	if mapFlagGet(427) then
		objSetVisible(11, true)
		objScript{objIndex=11, block=true, cb=|objIndex|do
			objSetPos(objIndex, 19, 22)
			objAction(objIndex, 9, false)
			objEnableAnimation(objIndex)
		end}
	end
	if mapFlagGet(428) then
		objSetVisible(12, true)
		objScript{objIndex=12, block=true, cb=|objIndex|do
			objSetPos(objIndex, 11, 22)
			objSetDir(objIndex, 1)
			objEnableAnimation(objIndex)
		end}
	end
	if mapFlagGet(429) then
		objSetVisible(13, true)
		objScript{objIndex=13, block=true, cb=|objIndex|do
			objSetPos(objIndex, 10, 20)
			objSetDir(objIndex, 3)
			objEnableAnimation(objIndex)
		end}
	end
	fadeIn()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 1)
	end}
	dialog"It's breaking up!"
	_0ac819()	-- kefkas-tower
	if not mapFlagGet(416) and mapFlagGet(752) then
		createObj(0)
		objSetVisible(0, true)
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objSetPos(objIndex, 15, 27)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 6)
			objSetDir(objIndex, 2)
		end}
		mapFlagSet(496, true)
	end
	if not mapFlagGet(417) and mapFlagGet(753) then
		createObj(1)
		objSetVisible(1, true)
		objScript{objIndex=1, cb=|objIndex|do
			objSetPos(objIndex, 15, 27)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 4)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objAction(objIndex, 10, true)
		end}
		mapFlagSet(496, true)
	end
	if not mapFlagGet(418) and mapFlagGet(754) then
		createObj(2)
		objSetVisible(2, true)
		objScript{objIndex=2, cb=|objIndex|do
			objSetPos(objIndex, 15, 27)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 4)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objSetDir(objIndex, 3)
		end}
		mapFlagSet(496, true)
	end
	if not mapFlagGet(419) and mapFlagGet(755) then
		createObj(3)
		objSetVisible(3, true)
		objScript{objIndex=3, cb=|objIndex|do
			objSetPos(objIndex, 15, 27)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 6)
			objMoveDiag(objIndex, 3)
			objSetDir(objIndex, 1)
		end}
		mapFlagSet(496, true)
	end
	if not mapFlagGet(420) and mapFlagGet(756) then
		createObj(4)
		objSetVisible(4, true)
		objScript{objIndex=4, cb=|objIndex|do
			objSetPos(objIndex, 15, 27)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 6)
			objMoveDiag(objIndex, 0)
			objAction(objIndex, 10, false)
		end}
		mapFlagSet(496, true)
	end
	if not mapFlagGet(421) and mapFlagGet(757) then
		createObj(5)
		objSetVisible(5, true)
		objScript{objIndex=5, cb=|objIndex|do
			objSetPos(objIndex, 15, 27)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 3)
			objMoveDiag(objIndex, 10)
			objAction(objIndex, 10, true)
		end}
		mapFlagSet(496, true)
	end
	if not mapFlagGet(422) and mapFlagGet(758) then
		createObj(6)
		objSetVisible(6, true)
		objScript{objIndex=6, cb=|objIndex|do
			objSetPos(objIndex, 15, 27)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 3)
			objMoveDiag(objIndex, 5)
			objSetDir(objIndex, 3)
		end}
		mapFlagSet(496, true)
	end
	if not mapFlagGet(423) and mapFlagGet(759) then
		createObj(7)
		objSetVisible(7, true)
		objScript{objIndex=7, cb=|objIndex|do
			objSetPos(objIndex, 15, 27)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 7)
			objMove(objIndex, 3, 3)
			objSetDir(objIndex, 1)
		end}
		mapFlagSet(496, true)
	end
	if not mapFlagGet(424) and mapFlagGet(760) then
		createObj(8)
		objSetVisible(8, true)
		objScript{objIndex=8, cb=|objIndex|do
			objSetPos(objIndex, 15, 27)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 7)
			objMove(objIndex, 1, 3)
			objAction(objIndex, 9, false)
		end}
		mapFlagSet(496, true)
	end
	if not mapFlagGet(425) and mapFlagGet(761) then
		createObj(9)
		objSetVisible(9, true)
		objScript{objIndex=9, cb=|objIndex|do
			objSetPos(objIndex, 15, 27)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 3)
			objMove(objIndex, 3, 3)
			objAction(objIndex, 10, true)
		end}
		mapFlagSet(496, true)
	end
	if not mapFlagGet(426) and mapFlagGet(762) then
		createObj(10)
		objSetVisible(10, true)
		objScript{objIndex=10, cb=|objIndex|do
			objSetPos(objIndex, 15, 27)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 3)
			objMove(objIndex, 1, 3)
			objAction(objIndex, 10, false)
		end}
		mapFlagSet(496, true)
	end
	if not mapFlagGet(427) and mapFlagGet(763) then
		createObj(11)
		objSetVisible(11, true)
		objScript{objIndex=11, cb=|objIndex|do
			objSetPos(objIndex, 15, 27)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 5)
			objMove(objIndex, 1, 4)
			objAction(objIndex, 9, false)
		end}
		mapFlagSet(496, true)
	end
	if not mapFlagGet(428) and mapFlagGet(764) then
		createObj(12)
		objSetVisible(12, true)
		objScript{objIndex=12, cb=|objIndex|do
			objSetPos(objIndex, 15, 27)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 5)
			objMove(objIndex, 3, 4)
			objSetDir(objIndex, 1)
		end}
		mapFlagSet(496, true)
	end
	if not mapFlagGet(429) and mapFlagGet(765) then
		createObj(13)
		objSetVisible(13, true)
		objScript{objIndex=13, cb=|objIndex|do
			objSetPos(objIndex, 15, 27)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 5)
			objMove(objIndex, 3, 4)
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 1)
		end}
		mapFlagSet(496, true)
	end
	sleep(6/4)
	if mapFlagGet(496) then
		dialog"There's no time to lose!\nAirship's just ahead."
	end
	createObj(17)
	objSetSolid(17, false)
	if not mapFlagGet(752) then
		sleep(3/4)
		objSetVisible(17, true)
		playSound(24)
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 4)
			objAction(objIndex, 10, false)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 8)
			objAction(objIndex, 9, false)
			objEnableAnimation(objIndex)
		end}
		playSound(181)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
			sleep(4/15)
			objSetDir(objIndex, 3)
		end}
		playSound(165)
		spcInterrupt(0x000082)
		spcInterrupt(0x906082)
		sleep(1/2)
		dialog"[CELES]: [TERRA]!\nYou're back!"
		if not mapFlagGet(295) then goto _0a120e_2 end
	end
	--_0a120e
	if mapFlagGet(416) then
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 1)
		end}
	end
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 15, 21)
		objSetDir(objIndex, 2)
	end}
	for i=1,48 do
		objSetVisible(17, false)
		objSetVisible(0, true)
		sleep(2/60)
		objSetVisible(17, true)
		objSetVisible(0, false)
		sleep(2/60)
	end
	deleteObj(0)
::_0a120e_2::
	sleep(1/2)
	dialog"[CELES]: Come on, everybody!\nWe have to work together!"
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objAction(objIndex, 9, false)
	end}
	dialog"[CELES]: [TERRA]!\nWhat's wrong?"
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 1)
	end}
	createObj(18)
	objSetVisible(18, true)
	_0ac819()	-- kefkas-tower
	objSetSolid(18, false)
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 80, 95}
		changeBackgroundPalette{func=4, color=7, intensity=3, 5, 7}
	end
	playSound(24)
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 3)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 6)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	createObj(19)
	objSetVisible(19, true)
	createObj(20)
	objSetVisible(20, true)
	playSound(24)
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 0, 6)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	sleep(1/4)
	playSound(24)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 5)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetPos(objIndex, 15, 1)
	end}
	playSound(28)
	deleteObj(18)
	sortObjects()
	local _0a129b=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetPos(objIndex, 0, 0)
	end
		objScript{objIndex=21, cb=_0a129b}
	objScript{objIndex=22, cb=|objIndex|do
		sleep(1/15)
		objSetPos(objIndex, 16, 1)
		return _0a129b(objIndex)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		sleep(2/15)
		objSetPos(objIndex, 17, 1)
		return _0a129b(objIndex)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetPos(objIndex, 12, 5)
	end}
	playSound(28)
	deleteObj(19)
	sortObjects()
	local _0a12c1=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetPos(objIndex, 0, 0)
	end
		objScript{objIndex=21, cb=_0a12c1}
	objScript{objIndex=22, cb=|objIndex|do
		sleep(1/15)
		objSetPos(objIndex, 13, 5)
		return _0a12c1(objIndex)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		sleep(2/15)
		objSetPos(objIndex, 14, 5)
		return _0a12c1(objIndex)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetPos(objIndex, 18, 6)
	end}
	playSound(28)
	deleteObj(20)
	sortObjects()
	local _0a12e7=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetPos(objIndex, 0, 0)
	end
		objScript{objIndex=21, cb=_0a12e7}
	objScript{objIndex=22, cb=|objIndex|do
		sleep(1/15)
		objSetPos(objIndex, 19, 6)
		return _0a12e7(objIndex)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		sleep(2/15)
		objSetPos(objIndex, 20, 6)
		return _0a12e7(objIndex)
	end}
	playSound(165)
	spcInterrupt(0x000082)
	spcInterrupt(0x908082)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 6)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	for i=1,31 do
		changeBackgroundPalette{func=6, color=7, intensity=3, 80, 95}
		changeBackgroundPalette{func=6, color=7, intensity=3, 5, 7}
	end
	objWaitFor(48)
	dialog"The Magicite…[CLEAR]Magic is disappearing from this world…"
	dialog"[EDGAR]: The Espers…\nThey no longer exist…"
	sleep(1/2)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	dialog"[CELES]: You mean [TERRA] too?"
	sleep(1)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 9, true)
		sleep(16/15)
		objAction(objIndex, 32, false)
		sleep(8/15)
		objSetDir(objIndex, 2)
	end}
	dialog"[TERRA]: Come with me.\nI can lead you out with my last ounce of strength."
	objScript{objIndex=6, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 2, 6)
		objSetVisible(objIndex, false)
	end}
	spcInterrupt(0xff3082)
	for i=1,31 do
		changeSpritePalette{func=1, color=7, intensity=3}
		changeBackgroundPalette{func=1, color=7, intensity=3}
		sleep(2/60)
	end
	sleep(6/4)
	playSound(196)
	fadeOut()
	sleep(16/4)
	shakeScreen(248)
	partySetActive(3)
	sortObjects()
	_0ac8e1()	-- common
	partySetActive(2)
	sortObjects()
	_0ac8e1()	-- common
	partySetActive(1)
	sortObjects()
	_0ac8e1()	-- common
	return map356_npc0()
end

end	-- setfenv
