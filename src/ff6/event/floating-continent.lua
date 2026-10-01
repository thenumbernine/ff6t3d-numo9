return |env|do setfenv(1, env)
-- floating continent

-- called from map394 (floating continent) & _0a583a ("find the floating continent?")
_0a5abe=||do
	objScript{objIndex=49, cb=|objIndex|do
		changeLayerPriority(2)
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 9, false)
		sleep(2/15)
		objAction(objIndex, 22, false)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 2)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 5)
		changeLayerPriority(0)
	end}
	sleep(1)
	fadeOut()
	objWaitFor(49)
	waitForFade()
end

-- called from map10 & "find the floating continent"
_0a5a42=||do
	setMap{mapIndex=394, zUpper=true, dir=2, pos={0x04, 0x08}, noFadeIn=true, useStartEvent=true, async=true}
	objSetVisible(49, true)
	setScreenLocked(true)
	objScript{objIndex=49, cb=|objIndex|do
		objSetPos(objIndex, 4, 0)
		objAction(objIndex, 22, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 4)
		objAction(objIndex, 9, false)
	end}
	fadeIn()
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 4)
	end}
	objWaitFor(48)
	objWaitFor(49)
	setScreenLocked(false)
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 10, true)
		objEnableAnimation(objIndex)
	end}
	dialog"Kefka, Gestahl…and the Statues are just ahead."
end

-- called from _0af579 ("find the floating continent?")
_0a583a=||do
	if mapFlagGet(160) then
		--_0a597f
		fadeIn()
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 2)
		end}
		setScreenLocked(true)
		_0a5abe()
		_0a5a42()
		return
	end
	playSong(26)
	mapFlagSet(460, true)
	fadeIn()
	waitForFade()
	sleep(1)
	fadeOut()
	waitForFade()
	setScreenLocked(false)
	setMap{mapIndex=0, dir=0, pos={0xb4, 0xd8}, vehicle=1, async=true}
	vehicleScript{cb=|objIndex|do
		vehicleMove(36, 96)
	end}
	setMap{mapIndex=10, zUpper=true, dir=3, pos={0x0e, 0x06}}
	objSetSolid(49, false)
	objSetSolid(16, false)
	objSetSolid(17, false)
	objSetSolid(18, false)
	objSetSolid(19, false)
	objSetSolid(20, false)
	objSetSolid(21, false)
	objSetSolid(22, false)
	objSetSolid(23, false)
	objSetSolid(24, false)
	objSetSolid(25, false)
	objSetSolid(26, false)
	objSetSolid(27, false)
	objSetSolid(28, false)
	objScript{objIndex=16, cb=|objIndex|do
		repeat
			objSetPos(objIndex, 31, 10)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 2)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 1, 3)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 1)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 10)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 11)
			objMove(objIndex, 0, 4)
			objMoveDiag(objIndex, 4)
			sleep(64/15)
		until false
	end}
	objScript{objIndex=17, cb=|objIndex|do
		repeat
			objSetPos(objIndex, 30, 11)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 2)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 1, 3)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 2)
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 10)
			objMoveDiag(objIndex, 3)
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 11)
			objMove(objIndex, 0, 1)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 5)
			objMoveDiag(objIndex, 5)
			objMoveDiag(objIndex, 4)
			sleep(64/15)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		repeat
			objSetPos(objIndex, 29, 12)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 2)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 1, 3)
			sleep(1/15)
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 9)
			objSetSpeed(objIndex, 4)
			objMoveDiag(objIndex, 8)
			sleep(64/15)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		repeat
			objSetPos(objIndex, 31, 13)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 2)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 1, 2)
			sleep(2/15)
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 9)
			objSetSpeed(objIndex, 4)
			objMoveDiag(objIndex, 8)
			sleep(64/15)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			objSetPos(objIndex, 33, 14)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 2)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 1, 1)
			sleep(4/15)
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 9)
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 8)
			sleep(64/15)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		repeat
			objSetPos(objIndex, 0, 4)
			sleep(56/15)
			objMove(objIndex, 1, 8)
			objMoveDiag(objIndex, 5)
			objMove(objIndex, 1, 8)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 1, 6)
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 7)
			objMove(objIndex, 2, 2)
			objSetSpeed(objIndex, 1)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 9)
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		repeat
			objSetPos(objIndex, 0, 3)
			sleep(32/15)
			objMove(objIndex, 1, 8)
			objMoveDiag(objIndex, 5)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 1, 8)
			objMove(objIndex, 1, 3)
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 7)
			objMoveDiag(objIndex, 7)
			objMoveDiag(objIndex, 7)
			objMove(objIndex, 2, 2)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
		until false
	end}
	setUserControl(true)
	sleep(32/4)
	dialog"Uh, oh!!!\nThe Imperial Airforce (IAF)![CLEAR]We're surrounded!\nLet's give 'em a bloody lip!"
	eventBattle{eventBattleOptionsIndex=126, background=37}
	PostBattle()
	fadeIn()
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		repeat
			sleep(16/15)
			objSetPos(objIndex, 15, 4)
			objMove(objIndex, 1, 2)
			objSetPos(objIndex, 0, 0)
		until false
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		repeat
			sleep(8/15)
			objSetPos(objIndex, 12, 9)
			objMove(objIndex, 1, 2)
			objSetPos(objIndex, 0, 0)
		until false
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		repeat
			sleep(20/15)
			objSetPos(objIndex, 18, 11)
			objMove(objIndex, 1, 2)
			objSetPos(objIndex, 0, 0)
		until false
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		repeat
			sleep(12/15)
			objSetPos(objIndex, 11, 2)
			objMove(objIndex, 1, 2)
			objSetPos(objIndex, 0, 0)
		until false
	end}
	mapFlagSet(160, true)
	startTimer{duration=256, timerIndex=0, pauseInMenu=true, cb=||do
		stopTimer(0)
		eventBattle{eventBattleOptionsIndex=126, background=37}
		PostBattle()
		fadeIn()
		startTimer{duration=384, timerIndex=0, pauseInMenu=true, cb=||do
			stopTimer(0)
			eventBattle{eventBattleOptionsIndex=126, background=37}
			PostBattle()
			fadeIn()
			startTimer{duration=320, timerIndex=0, pauseInMenu=true, cb=||do
				stopTimer(0)
				eventBattle{eventBattleOptionsIndex=126, background=37}
				PostBattle()
				fadeIn()
				sleep(3/4)
				dialog"Something…\ncurious…approaches!!"
				objScript{objIndex=23, cb=|objIndex|do
					objDisableAnimation(objIndex)
					objMoveDiag(objIndex, 6)
					objSetSpeed(objIndex, 0)
					objMoveDiag(objIndex, 6)
					objMove(objIndex, 2, 2)
					objMoveDiag(objIndex, 2)
					sleep(16/15)
					objMoveDiag(objIndex, 6)
					objSetSpeed(objIndex, 1)
					objMoveDiag(objIndex, 6)
					objMoveDiag(objIndex, 1)
					objMove(objIndex, 1, 8)
					objSetSpeed(objIndex, 4)
					objMove(objIndex, 1, 2)
					objSetSpeed(objIndex, 1)
					objMoveDiag(objIndex, 5)
					objMoveDiag(objIndex, 6)
					objMoveDiag(objIndex, 5)
					objMoveDiag(objIndex, 5)
					objSetSpeed(objIndex, 3)
					objMoveDiag(objIndex, 0)
					objSetSpeed(objIndex, 2)
					objMoveDiag(objIndex, 0)
					objMove(objIndex, 0, 1)
				end}
				objScript{objIndex=24, cb=|objIndex|do
					sleep(240/15)
					sleep(72/15)
					objSetPos(objIndex, 28, 6)
					objJumpHigh(objIndex)
					objMove(objIndex, 3, 2)
					sleep(3/15)
					objJumpHigh(objIndex)
					objMoveDiag(objIndex, 10)
					objJumpHigh(objIndex)
					objMoveDiag(objIndex, 8)
					sleep(8/15)
					objMove(objIndex, 0, 1)
					objSetDir(objIndex, 3)
					mapFlagSet(496, true)
				end}
				startTimer{duration=416, timerIndex=0, pauseInMenu=true, cb=||do
					stopTimer(0)
					eventBattle{eventBattleOptionsIndex=126, background=37}
					PostBattle()
					fadeIn()
					startTimer{duration=512, timerIndex=0, pauseInMenu=true, cb=||do
						stopTimer(0)
						-- 175: spit fire, sky armor x2 -or- 176: spit fire, sky armor
						eventBattle{eventBattleOptionsIndex=126, background=37}
						PostBattle()
						fadeIn()
					end}
				end}
			end}
		end}
	end}
end

-- called by map393_touch15, map394_touch19
_0a5806=||do
	setScreenLocked(true)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 9, true)
		sleep(4/15)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 8)
		objEnableAnimation(objIndex)
	end}
	sleep(1)
end

-- called by map393, map394
_0ae46f=||do
	playSound(5)
	for i=1,31 do
		changeSpritePalette{func=1, color=7, intensity=3, 112, 127}
	end
	for i=1,31 do
		changeSpritePalette{func=3, color=7, intensity=3, 112, 127}
	end
end

-- "solitary island set random fish"
-- called by 393, 394 (floating island), 397 (solitary island)
_0a534a=||do
	mapFlagSet(873, false)
	mapFlagSet(874, false)
	mapFlagSet(875, false)
	mapFlagSet(876, false)
	if math.random() < .5 then
		mapFlagSet(873, true)
	end
	if math.random() < .5 then
		mapFlagSet(874, true)
	end
	if math.random() < .5 then
		mapFlagSet(875, true)
	end
	if math.random() < .5 then
		mapFlagSet(876, true)
	end
end

-- called by 393, 394
_0a48d6=||do
	mapFlagSet(700, false)
	fadeOut(8)
	waitForFade()
	objWaitFor(49)
	setMap{mapIndex=10, zUpper=true, dir=3, pos={0x0e, 0x06}, noFadeIn=true, async=true}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 14, 0)
		objAction(objIndex, 11, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		changeLayerPriority(2)
	end}
	fadeIn()
	objScript{objIndex=49, cb=|objIndex|do
		objMove(objIndex, 2, 6)
		objAction(objIndex, 31, false)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objAction(objIndex, 40, false)
		sleep(8/15)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 2)
		changeLayerPriority(0)
	end}
	sleep(2)
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 96, 111}
	end
	objWaitFor(49)
	sleep(1/4)
	dialog"Can't you diffuse the statues?!"
	fadeOut()
	waitForFade()
	objSetVisible(49, false)
	setMap{mapIndex=376, zUpper=true, dir=3, pos={0x3c, 0x06}, async=true}
	changeMapPalette(15, 16)
	createObj(25)
	createObj(26)
	objSetVisible(25, true)
	objSetVisible(26, true)
	_0ae46f()
	playSound(24)
	objScript{objIndex=25, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		sleep(4/15)
		objSetSpeed(objIndex, 5)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
	end}
	sleep(1/2)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
	end}
	sleep(1/2)
	playSound(24)
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 5)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 8)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 5)
		objMoveDiag(objIndex, 9)
		objMove(objIndex, 3, 8)
		objMoveDiag(objIndex, 10)
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 3)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 11)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 0)
		objSetSpeed(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 5)
	end}
	sleep(2)
	createObj(27)
	objSetVisible(27, true)
	objScript{objIndex=27, cb=|objIndex|do
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
	end}
	sleep(20/4)
	fadeOut()
	waitForFade()
	objWaitFor(48)
	setMap{mapIndex=390, zUpper=true, dir=3, pos={0x09, 0x0f}, async=true}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
	end}
	sleep(6/4)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		repeat
			objSetPos(objIndex, 13, 16)
			objMoveDiag(objIndex, 5)
			objMoveDiag(objIndex, 5)
			objSetPos(objIndex, 0, 0)
		until false
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		repeat
			sleep(3/15)
			objSetPos(objIndex, 13, 16)
			objMoveDiag(objIndex, 4)
			objMoveDiag(objIndex, 4)
			objSetPos(objIndex, 0, 0)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		repeat
			sleep(4/15)
			objSetPos(objIndex, 11, 15)
			objMoveDiag(objIndex, 5)
			objMoveDiag(objIndex, 5)
			objSetPos(objIndex, 0, 0)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		repeat
			sleep(6/15)
			objSetPos(objIndex, 9, 15)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objSetPos(objIndex, 0, 0)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		repeat
			sleep(8/15)
			objSetPos(objIndex, 10, 15)
			objMove(objIndex, 0, 2)
			objMoveDiag(objIndex, 4)
			objMoveDiag(objIndex, 4)
			objSetPos(objIndex, 0, 0)
		until false
	end}
	sleep(1/4)
	objWaitFor(48)
	playSound(18)
	flashScreenColor(32)
	shakeScreen(249)
	setMapLayer{layer=1, x=9, y=15, w=2, h=2, data={0, 0, 3, 4}}
	setMapLayer{layer=1, x=6, y=10, w=2, h=4, data={8, 0, 24, 0, 8, 0, 24, 0}}
	refreshMapLayerChanges()
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=16}
	flashScreenColor(32)
	sleep(1/2)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=10}
	sleep(1/4)
	playSound(18)
	flashScreenColor(224)
	objScript{objIndex=16, cb=|objIndex|do
		objSetPos(objIndex, 11, 10)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetPos(objIndex, 10, 9)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 5)
		objMove(objIndex, 1, 3)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetPos(objIndex, 10, 8)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetPos(objIndex, 10, 7)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetPos(objIndex, 10, 6)
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 5)
		objSetPos(objIndex, 0, 0)
	end}
	setMapLayer{layer=1, x=7, y=7, w=10, h=10, data={103, 136, 152, 9, 9, 9, 9, 25, 9, 25, 119, 152, 136, 5, 9, 9, 9, 9, 25, 9, 119, 136, 152, 136, 9, 9, 9, 9, 9, 25, 103, 152, 136, 152, 9, 9, 9, 9, 9, 9, 216, 136, 152, 136, 5, 9, 9, 9, 9, 25, 184, 82, 217, 218, 219, 0, 0, 0, 0, 0, 200, 184, 185, 186, 187, 0, 0, 0, 0, 2, 130, 200, 201, 202, 203, 0, 0, 0, 2, 152, 136, 130, 131, 132, 133, 3, 5, 2, 152, 136, 136, 136, 152, 136, 136, 136, 152, 136, 152, 152}}
	setMapLayer{layer=2, x=7, y=7, w=5, h=14, data={0, 0, 0, 2, 3, 0, 0, 0, 103, 136, 0, 0, 0, 119, 136, 0, 0, 0, 176, 152, 0, 0, 0, 200, 103, 0, 0, 0, 184, 119, 0, 0, 0, 200, 176, 0, 0, 0, 0, 200, 0, 0, 0, 0, 184, 0, 0, 0, 0, 200, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}}
	refreshMapLayerChanges()
	flashScreenColor(224)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=10}
	sleep(1/4)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 3)
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 1)
	end}
	sleep(1/2)
	playSound(6)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=2}
	sleep(1/2)
	for i=1,2 do _0ad033() end
	objWaitFor(48)
	playSound(18)
	setMapLayer{layer=1, x=10, y=2, w=7, h=13, data={9, 9, 9, 25, 9, 25, 9, 103, 136, 136, 136, 9, 9, 25, 119, 136, 152, 136, 136, 9, 9, 176, 152, 136, 152, 136, 152, 25, 200, 103, 152, 136, 152, 21, 9, 184, 119, 136, 152, 21, 38, 25, 130, 176, 217, 21, 38, 54, 9, 136, 200, 185, 37, 54, 54, 25, 152, 184, 201, 53, 54, 38, 18, 136, 130, 201, 53, 38, 102, 34, 84, 219, 185, 37, 102, 54, 50, 186, 187, 201, 101, 54, 58, 2, 202, 203, 179, 91, 58, 2, 152}}
	setMapLayer{layer=2, x=10, y=7, w=7, h=14, data={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 5, 0, 0, 0, 0, 0, 2, 104, 0, 0, 0, 0, 2, 152, 219, 0, 0, 0, 2, 152, 219, 188, 0, 0, 0, 216, 219, 188, 204, 0, 0, 0, 184, 187, 204, 188, 0, 0, 0, 200, 203, 188, 188, 0, 0, 0, 184, 187, 188, 204, 0, 0, 0, 200, 203, 204, 204, 0, 0, 0, 200, 203, 204, 0, 0, 0, 0, 200, 203, 0, 0}}
	refreshMapLayerChanges()
	objScript{objIndex=16, cb=|objIndex|do
		repeat
			objSetPos(objIndex, 16, 13)
			objMoveDiag(objIndex, 5)
			objMoveDiag(objIndex, 5)
			objSetPos(objIndex, 0, 0)
		until false
	end}
	objScript{objIndex=17, cb=|objIndex|do
		repeat
			sleep(1/15)
			objSetPos(objIndex, 15, 14)
			objMoveDiag(objIndex, 4)
			objMoveDiag(objIndex, 4)
			objSetPos(objIndex, 0, 0)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		repeat
			sleep(3/15)
			objSetPos(objIndex, 15, 14)
			objMoveDiag(objIndex, 5)
			objMoveDiag(objIndex, 5)
			objSetPos(objIndex, 0, 0)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		repeat
			sleep(4/15)
			objSetPos(objIndex, 13, 15)
			objMoveDiag(objIndex, 4)
			objMoveDiag(objIndex, 4)
			objSetPos(objIndex, 0, 0)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			sleep(6/15)
			objSetPos(objIndex, 14, 15)
			objMove(objIndex, 0, 3)
			objMoveDiag(objIndex, 4)
			objMoveDiag(objIndex, 4)
			objSetPos(objIndex, 0, 0)
		until false
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 2, 4)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 2)
	end}
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=-16}
	sleep(1/2)
	playSound(6)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=-27}
	sleep(1)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
	sleep(1/4)
	objWaitFor(48)
	sleep(1/4)
	playSound(18)
	setMapLayer{layer=1, x=10, y=8, w=10, h=15, data={5, 0, 0, 0, 0, 0, 0, 0, 0, 0, 120, 0, 0, 0, 0, 0, 0, 0, 0, 0, 120, 0, 0, 0, 0, 0, 0, 0, 0, 0, 136, 5, 0, 0, 0, 0, 0, 0, 0, 0, 218, 219, 0, 0, 0, 0, 0, 0, 0, 0, 186, 187, 0, 0, 0, 0, 0, 0, 0, 0, 202, 203, 0, 0, 0, 0, 0, 0, 0, 0, 132, 133, 3, 5, 0, 0, 0, 0, 0, 0, 136, 136, 136, 120, 0, 0, 0, 0, 0, 0, 217, 217, 152, 120, 0, 0, 0, 0, 0, 0, 131, 131, 176, 220, 0, 0, 0, 0, 0, 0, 136, 152, 130, 187, 0, 0, 0, 0, 0, 0, 152, 136, 177, 37, 0, 0, 0, 0, 0, 0, 136, 104, 37, 53, 0, 0, 0, 0, 0, 0, 217, 177, 37, 53, 0, 0, 0, 0, 0, 0}}
	setMapLayer{layer=2, x=9, y=5, w=11, h=15, data={1, 1, 176, 217, 21, 38, 54, 9, 25, 9, 25, 1, 1, 200, 185, 37, 54, 54, 25, 9, 25, 9, 1, 1, 184, 201, 53, 54, 38, 18, 25, 9, 25, 1, 1, 184, 201, 53, 38, 102, 34, 9, 25, 9, 1, 1, 200, 185, 37, 102, 54, 50, 25, 9, 25, 1, 1, 12, 201, 101, 54, 54, 181, 9, 25, 9, 1, 1, 28, 179, 53, 54, 181, 152, 25, 9, 25, 1, 1, 1, 28, 108, 181, 152, 136, 9, 25, 9, 1, 1, 1, 1, 28, 103, 152, 152, 25, 9, 25, 1, 1, 1, 1, 1, 216, 217, 217, 9, 25, 9, 1, 1, 1, 1, 123, 232, 131, 131, 146, 9, 25, 1, 1, 1, 1, 1, 132, 119, 136, 178, 179, 146, 0, 0, 0, 0, 2, 152, 176, 217, 9, 9, 178, 0, 0, 0, 2, 152, 152, 130, 131, 179, 146, 9, 0, 0, 2, 152, 152, 152, 152, 9, 9, 178, 9}}
	refreshMapLayerChanges()
	objScript{objIndex=16, cb=|objIndex|do
		objSetPos(objIndex, 13, 21)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objSetPos(objIndex, 12, 12)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 5)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		sleep(1/15)
		objSetPos(objIndex, 11, 21)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objSetPos(objIndex, 11, 10)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 5)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		sleep(3/15)
		objSetPos(objIndex, 13, 19)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 5)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		sleep(2/15)
		objSetPos(objIndex, 14, 16)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		sleep(3/15)
		objSetPos(objIndex, 12, 14)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 4)
		objSetPos(objIndex, 0, 0)
	end}
	playSound(6)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 1)
	end}
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=-12, vscroll=0}
	sleep(1/4)
	playSound(6)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=-4, vscroll=0}
	sleep(8/4)
	fadeOut()
	waitForFade()
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
	objWaitFor(48)
	setMap{mapIndex=389, zUpper=true, dir=3, pos={0x08, 0x09}, noFadeIn=true, async=true}
	changeBackgroundPalette{func=5, color=7, intensity=0, 5, 7}
	for i=1,4 do
		changeBackgroundPalette{func=6, color=7, intensity=0, 5, 7}
	end
	setMapLayer{layer=2, x=5, y=0, w=2, h=5, data={226, 226, 242, 242, 210, 210, 226, 226, 242, 242}, refresh=true}
	fadeIn()
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 1, 3)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objAction(objIndex, 25, false)
		sleep(4/15)
		objAction(objIndex, 26, false)
		sleep(4/15)
		objMove(objIndex, 1, 3)
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 1, 3)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(6/15)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 1, 3)
		objMoveDiag(objIndex, 0)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objMoveDiag(objIndex, 9)
		sleep(3/15)
		objAction(objIndex, 9, false)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		sleep(4/15)
		objAction(objIndex, 22, false)
		sleep(2/15)
		objAction(objIndex, 10, false)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objMoveDiag(objIndex, 9)
		objAction(objIndex, 24, false)
	end}
	waitForFade()
	sleep(1)
	flashScreenColor(224)
	objScript{objIndex=16, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 31, false)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objJumpHigh(objIndex)
		objSetDir(objIndex, 2)
		objAction(objIndex, 15, true)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objAction(objIndex, 11, false)
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 3)
		objAction(objIndex, 31, false)
		sleep(3/15)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 31, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objAction(objIndex, 23, false)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(6/15)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objAction(objIndex, 9, false)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		repeat
			objAction(objIndex, 31, false)
			sleep(1/15)
			objAction(objIndex, 22, false)
			sleep(1/15)
		until false
	end}
	playSound(18)
	_0a5dcc()
	_0a5de7()
	_0a5e01()
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=-8, vscroll=0}
	playSound(6)
	sleep(1)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=-4, vscroll=0}
	objScript{objIndex=22, cb=|objIndex|do
		objAction(objIndex, 15, false)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 3)
		objSetVisible(objIndex, false)
	end}
	sleep(1/4)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
	objScript{objIndex=22, cb=|objIndex|do
		objAction(objIndex, 23, false)
		sleep(1/15)
		objAction(objIndex, 9, true)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objAction(objIndex, 9, true)
		objMoveDiag(objIndex, 7)
		objAction(objIndex, 40, false)
	end}
	sleep(1/4)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=32, vscroll=0}
	objSetVisible(20, false)
	sleep(1/4)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
	objScript{objIndex=21, cb=|objIndex|do
		objAction(objIndex, 40, false)
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
	end}
	playSound(187)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=-3, vscroll=0}
	sleep(2)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
	setMap{mapIndex=381, zUpper=true, dir=3, pos={0x28, 0x1a}, noFadeIn=true}
	playSound(165)
	objScript{objIndex=16, cb=|objIndex|do
		repeat
			objMove(objIndex, 1, 1)
			objMove(objIndex, 3, 1)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		repeat
			sleep(3/15)
			objSetPos(objIndex, 44, 23)
			objMoveDiag(objIndex, 11)
			objMoveDiag(objIndex, 11)
			objMoveDiag(objIndex, 11)
			objSetPos(objIndex, 0, 0)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		repeat
			sleep(5/15)
			objSetPos(objIndex, 45, 20)
			objMoveDiag(objIndex, 10)
			objMoveDiag(objIndex, 10)
			objSetPos(objIndex, 0, 0)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			sleep(6/15)
			objSetPos(objIndex, 45, 21)
			objMoveDiag(objIndex, 11)
			objMoveDiag(objIndex, 11)
			objMoveDiag(objIndex, 11)
			objSetPos(objIndex, 0, 0)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		repeat
			sleep(4/15)
			objSetPos(objIndex, 46, 19)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objSetPos(objIndex, 0, 0)
		until false
	end}
	fadeIn()
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=4, vscroll=-6}
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=4, vscroll=2}
	sleep(1/2)
	objScript{objIndex=17, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 8)
		objMove(objIndex, 2, 2)
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 31, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objSetSpeed(objIndex, 4)
		objAction(objIndex, 10, false)
		objMove(objIndex, 2, 8)
	end}
	sleep(16/4)
	fadeOut()
	waitForFade()
	setMap{mapIndex=13, zUpper=true, dir=3, pos={0x0f, 0x07}, noFadeIn=true, async=true}
	charSetParty(6, 0)
	createObj(0)
	objSetVisible(0, true)
	charSetParty(0, 1)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetPos(objIndex, 15, 6)
		objSetDir(objIndex, 3)
	end}
	objUnequipAll(0)
	objUnequipAll(1)
	objUnequipAll(2)
	objUnequipAll(4)
	objUnequipAll(5)
	objUnequipAll(6)
	objUnequipAll(7)
	objUnequipAll(8)
	objUnequipAll(9)
	objUnequipAll(10)
	objUnequipAll(11)
	objUnequipAll(12)
	objUnequipAll(13)
	charSetParty(1, 0)
	charSetParty(2, 0)
	charSetParty(3, 0)
	charSetParty(4, 0)
	charSetParty(5, 0)
	charSetParty(6, 0)
	charSetParty(7, 0)
	charSetParty(8, 0)
	charSetParty(9, 0)
	charSetParty(10, 0)
	charSetParty(11, 0)
	charSetParty(12, 0)
	charSetParty(13, 0)
	deleteObj(6)
	deleteObj(1)
	deleteObj(2)
	deleteObj(3)
	deleteObj(4)
	deleteObj(5)
	deleteObj(6)
	deleteObj(7)
	deleteObj(8)
	deleteObj(9)
	deleteObj(10)
	deleteObj(11)
	deleteObj(12)
	deleteObj(13)
	fadeIn()
	setScreenLocked(false)
	dialog("[SETZER]: Hang on!", {bottomOfScreen=true})
	flashScreenColor(128)
	createObj(18)
	createObj(26)
	createObj(22)
	objSetVisible(18, true)
	objSetVisible(26, true)
	objSetVisible(22, true)
	deleteObj(17)
	deleteObj(21)
	deleteObj(25)
	if mapFlagGet(893) then
		createObj(20)
		objSetVisible(20, true)
		deleteObj(19)
		objScript{objIndex=20, cb=|objIndex|do
			objAction(objIndex, 9, false)
		end}
	end
	playSound(18)
	shakeScreen(251)
	setMapLayer{layer=1, x=15, y=3, w=13, h=10, data={110, 110, 209, 0, 0, 0, 0, 0, 0, 179, 0, 0, 39, 126, 126, 225, 0, 0, 0, 0, 0, 0, 0, 0, 38, 40, 139, 154, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 139, 139, 210, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 139, 210, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 242, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 230, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 246, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}}
	setMapLayer{layer=2, x=15, y=2, w=13, h=11, data={0, 0, 0, 0, 58, 208, 0, 0, 0, 0, 0, 0, 0, 0, 0, 224, 111, 180, 182, 0, 0, 0, 179, 0, 0, 39, 0, 0, 240, 127, 90, 57, 142, 143, 0, 165, 134, 38, 40, 0, 226, 251, 13, 13, 13, 158, 159, 45, 46, 47, 95, 145, 0, 0, 96, 139, 13, 252, 139, 60, 44, 62, 63, 160, 161, 0, 112, 236, 139, 42, 43, 60, 76, 77, 78, 79, 176, 177, 0, 241, 71, 72, 180, 181, 76, 82, 83, 133, 134, 192, 193, 0, 227, 88, 85, 90, 91, 92, 98, 99, 149, 150, 0, 0, 0, 103, 104, 105, 106, 107, 108, 114, 115, 0, 166, 167, 0, 118, 119, 120, 121, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 135, 136, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}}
	refreshMapLayerChanges()
	objScript{objIndex=18, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 1)
		repeat
			objAction(objIndex, 35, false)
			sleep(3/15)
			objAction(objIndex, 35, true)
			sleep(3/15)
		until false
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objAction(objIndex, 40, false)
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objMove(objIndex, 2, 1)
		sleep(8/15)
		objAction(objIndex, 10, false)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(3/15)
		objAction(objIndex, 35, true)
	end}
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=2, vscroll=-12}
	sleep(1/2)
	objScript{objIndex=27, cb=|objIndex|do
		objAction(objIndex, 9, true)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 7)
		objAction(objIndex, 9, true)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 4)
		objAction(objIndex, 23, false)
		objMove(objIndex, 2, 1)
	end}
	sleep(5/4)
	objScript{objIndex=24, cb=|objIndex|do
		objAction(objIndex, 11, false)
		objMove(objIndex, 2, 4)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 9)
		objAction(objIndex, 40, false)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 8)
		objSetVisible(objIndex, false)
	end}
	sleep(1/2)
	setScreenLocked(true)
	playSound(18)
	for i=1,2 do _0ad033() end
	objScript{objIndex=23, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 1, 4)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 2, 4)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 23, false)
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 2, 5)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 4)
		objAction(objIndex, 23, false)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMoveDiag(objIndex, 6)
		objAction(objIndex, 40, false)
	end}
	sleep(1/4)
	playSound(18)
	_0ad033()
	if mapFlagGet(893) then
		deleteObj(20)
	end
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 1, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 2, 3)
		objSetVisible(objIndex, false)
	end}
	sleep(1/2)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
	playSound(18)
	for i=1,3 do _0ad033() end
	objScript{objIndex=49, cb=|objIndex|do
		objMove(objIndex, 2, 8)
		objEnableAnimation(objIndex)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 11, false)
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 1)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 7)
		objSetVisible(objIndex, false)
	end}
	sleep(1/4)
	setMap{mapIndex=0, dir=0, pos={0x60, 0x77}, vehicle=1}
	vehicleScript{cb=|objIndex|do
		showLightOfJudgment3()
		setMap{mapIndex=3, zUpper=true, dir=2, pos={0x08, 0x10}}
		shakeScreen(248)
		fadeOutSong(240)
		cutscene'world of ruin'
		setMap{mapIndex=3, zUpper=true, dir=2, pos={0x08, 0x10}, noFadeIn=true, async=true}
		dialog("\n[TAB 5]On that day, [PAUSE]the world\n[TAB 5]was changed forever… [SLEEP 32][KEYPRESS][END]CI", {async=true,hideBG=true})
		sleep(8/4)
		fadeIn(8)
		sleep(32/4)
		fadeOut(8)
		waitForFade()
		playSong(57, 8)
		spcInterrupt(0x80ff81)
		sleep(64/4)
		createObj(6)
		charSetParty(6, 1)
		charSetParty(0, 0)
		deleteObj(0)
		setMap{mapIndex=1, dir=0, pos={0x4a, 0x16}, vehicle=1, async=true}
		objSetVisible(objIndex, false)
		miniMapVisible = true
		airshipSetAlt(32256)
		changeMoveDir(30)
		airshipMoveFwd(150)
		sleep(255/60)
		sleep(48/60)
	end}
	setMap{mapIndex=398, zUpper=true, dir=2, pos={0x07, 0x07}, noFadeIn=true}
	fadeOutSong(32)
	fadeIn(4)
	sleep(2)
	playSong(58)
	mapFlagSet(460, false)
	sleep(24/4)
	setMap{mapIndex=396, zUpper=true, dir=2, pos={0x07, 0x08}}
	sleep(32/4)
	setMap{mapIndex=397, zUpper=true, dir=2, pos={0x64, 0x26}, noFadeIn=true}
	PartyHideAllExceptLeaderAndGiveUserControl()
	objScript{objIndex=6, cb=|objIndex|do
		objSetPos(objIndex, 100, 38)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 100, 46)
		changeLayerPriority(0)
	end}
	setScreenLocked(false)
	fadeIn(4)
	sleep(48/4)
	playSound(44)
	sleep(1)
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 0, 5)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 3, 3)
		objSetDir(objIndex, 0)
		sleep(16/15)
		objSetDir(objIndex, 1)
		sleep(16/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 3)
		sleep(26/15)
		objSetDir(objIndex, 2)
		sleep(8/15)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 3)
		changeLayerPriority(1)
		objMove(objIndex, 2, 1)
	end}
	objWaitFor(16)
	sleep(2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(16/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(16/4)
	for i=1,2 do _0ac7fe() end
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(10/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(16/4)
	dialog"CID: [CELES]…at last…!"
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		changeLayerPriority(0)
		objMove(objIndex, 1, 2)
	end}
	dialog"CID: [CELES]…at last…!"
	sleep(1)
	for i=1,2 do _0ac807() end
	dialog"CID: You're finally awake!\n[CELES]: I…feel like I've been sleeping for ever…[CLEAR]CID: For one year, actually…\nI thought you were out for good.[CLEAR][CELES]: A whole year…\n[PAUSE]You've watched over me the whole time?"
	sleep(1/2)
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 2)
	end}
	dialog"CID: Yes, and I'm about out of energy."
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(6/15)
		objSetDir(objIndex, 0)
	end}
	sleep(10/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	dialog"CID: We're on a tiny, deserted island. After the world crumbled, I awoke to find us here together with…[CLEAR]…a few strangers.\n[CELES]: The world…!\nSo, it wasn't just a dream."
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[CELES]: Where are my friends? Where's [LOCKE]…?[CLEAR]CID: I don't know.\nI only know we're here…\nMaybe we're the only people left alive…[CLEAR]CID: Since that day, the world's continued its slide into ruin. Animals and plants are dying…[CLEAR]The few others who washed up here with us passed away of boredom and despair."
	sleep(3/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(1)
	dialog"[CELES]: My friends…\nthey're probably all gone."
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	dialog"CID: [CELES]…you're the closest thing to family that I have.we could just live out our lives here peacefully…[CLEAR][CELES]: I suppose so, Cid…\n[PAUSE]Or should I say, Granddad?!\nMay I call you that?[CLEAR]CID: Gramps, eh?\nI'm overwhelmed! All of a sudden I have a granddaughter!\n[PAUSE]Cough… [PAUSE]Wheeze…[CLEAR][CELES]: My long-lost Granddad…"
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"CID: Ha, ha…hack…cough!\n[CELES]: Hey, are you hungry?[CLEAR]CID: I…haven't eaten in 3 or so days, ever since I became ill.[CLEAR][CELES]: What would you like?[CLEAR]CID: Well, unless I ask for fish,\nI won't get anything!\nThat's all there is here!\n[CELES]: I'll go catch some."
	objSetSolid(49, false)
	objSetSolid(16, false)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objDisableAnimation(objIndex)
		objSetDir(objIndex, 1)
		objMove(objIndex, 3, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		sleep(6/15)
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	objScript{objIndex=16, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		sleep(32/15)
		objSetDir(objIndex, 2)
	end}
	mapFlagSet(164, true)
	setParentMap{mapIndex=1, dir=2, pos={76, 240}}
	eventVars[7] = 120
	_0a534a()	-- "solitary island set random fish"
	objSetFullHPMP(6)
	objIncHP(6, math.huge)
	objIncMP(6, math.huge)
	objStatusAnd(6, 0x0000)
	mapFlagSet(752, false)
	mapFlagSet(753, false)
	mapFlagSet(754, false)
	mapFlagSet(755, false)
	mapFlagSet(756, false)
	mapFlagSet(757, false)
	mapFlagSet(759, false)
	mapFlagSet(760, false)
	mapFlagSet(761, false)
	mapFlagSet(762, false)
	mapFlagSet(763, false)
	mapFlagSet(764, false)
	mapFlagSet(765, false)
	mapFlagSet(441, false)

	--_0ce4d9
	eventVars[6] = 8
	objSetScript(0, assert(Return))
	objSetScript(1, assert(Return))
	objSetScript(6, assert(Return))
	objSetScript(4, assert(Return))
	objSetScript(5, assert(Return))
	objSetScript(2, assert(Return))
	objSetScript(11, assert(Return))
	objSetScript(9, assert(Return))
	objSetScript(7, assert(Return))
	objSetScript(8, assert(Return))
	objSetScript(3, assert(Return))
	objSetScript(13, assert(Return))
	objSetScript(12, assert(Return))
	objSetScript(10, assert(Return))
	mapFlagSet(1690, true)
	mapFlagSet(1590, false)
	mapFlagSet(1591, false)
	mapFlagSet(1592, false)
	mapFlagSet(1618, false)
	mapFlagSet(1633, false)
	mapFlagSet(1639, false)
	mapFlagSet(1619, false)
	mapFlagSet(1620, false)
	mapFlagSet(1658, false)
	mapFlagSet(1659, true)
	mapFlagSet(1660, true)
	mapFlagSet(1617, false)
	mapFlagSet(1663, true)
	mapFlagSet(1662, true)
	mapFlagSet(1536, false)
	mapFlagSet(1542, false)
	mapFlagSet(1672, false)
	mapFlagSet(1538, false)
	mapFlagSet(1539, false)
	mapFlagSet(1543, false)
	mapFlagSet(1557, false)
	mapFlagSet(1558, false)
	mapFlagSet(1562, false)
	mapFlagSet(1559, false)
	mapFlagSet(1560, false)
	mapFlagSet(1561, false)
	mapFlagSet(1597, false)
	mapFlagSet(1598, false)
	mapFlagSet(1614, false)
	mapFlagSet(1675, true)
	mapFlagSet(1709, true)
	mapFlagSet(1620, false)

	--_0b69b5
	mapFlagSet(1281, false)
	mapFlagSet(1282, false)
	mapFlagSet(1286, false)
	mapFlagSet(1287, false)
	mapFlagSet(1288, false)
	mapFlagSet(1289, false)
	mapFlagSet(1298, false)
	mapFlagSet(1304, false)
	mapFlagSet(1370, false)
	mapFlagSet(1380, true)
	mapFlagSet(1384, false)
	mapFlagSet(376, false)
	mapFlagSet(391, false)
	mapFlagSet(394, false)
	mapFlagSet(399, false)
	mapFlagSet(382, false)
	mapFlagSet(384, false)

	--_0b4b4b
	mapFlagSet(1266, false)
	mapFlagSet(1170, true)

	-- this function is cutscene from floating continent to solitary island.
	-- if timer is only set here then does that mean timers are saved in save file?
	local _0a533f
	_0a533f=||do
		eventVars[7] -= 1
		startTimer{duration=64, timerIndex=0, pauseInMenu=true, cb=assert(_0a533f)}
	end
	startTimer{duration=64, timerIndex=0, pauseInMenu=true, cb=assert(_0a533f)}
end

-- 394, 358
_0ad97a=||do
	setMapLayer{layer=1, x=90, y=43, w=1, h=2, data={190, 191}, refresh=true}
	sleep(8/60)
	setMapLayer{layer=1, x=89, y=42, w=3, h=4, data={205, 206, 207, 221, 222, 223, 237, 234, 239, 72, 78, 74}, refresh=true}
end

-- 394, 358
_0ad995=||do
	setMapLayer{layer=1, x=89, y=42, w=3, h=4, data={8, 9, 10, 40, 251, 42, 56, 57, 58, 72, 73, 74}, refresh=true}
end

end	-- setfenv
