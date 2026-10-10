return |env|do setfenv(1, env)
---------------- map356_ ----------------
-- Kefka's Tower: Top

-- 356 only
local _0a1aa6=||do
	objScript{objIndex=13, block=true, cb=|objIndex|do
		objAction(objIndex, 10, false)
		sleep(2/15)
		objSetSpeed(objIndex, 3)
		objDisableAnimation(objIndex)
		objMove(objIndex, 3, 2)
		objEnableAnimation(objIndex)
	end}
	shakeScreen(243)
end

-- 356 only
local _0a1ab3=||do
	sleep(1/2)
	objScript{objIndex=13, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		sleep(1/15)
		objSetDir(objIndex, 3)
	end}
	sleep(1/4)
end

-- also map357_npc0
map356_npc0=||do
	mapFlagSet(460, true)
	setScreenLocked(true)
	_0af61a()	-- common
	_0ac97c()	-- kefkas-tower
	charSetParty(0, 1)
	playSong(83)
	mapFlagSet(739, true)
	sleep(26/4)
	cutscene("ending character 45")
	setMap{mapIndex=3, zUpper=true, dir=0, pos={0x08, 0x08}, noFadeIn=true, async=true}
	mapFlagSet(704, true)
	mapFlagSet(928, true)
	syncSPC(1)
	cutscene("ending character 50")
	if mapFlagGet(754) then
		showPortraitForCharacter(2)
		setMap{mapIndex=254, zUpper=true, dir=0, pos={0x25, 0x06}, noFadeIn=true, async=true}
		map355_start()
		tintColors{fixed=7, first=4, last=255}
		createObj(2)
		createObj(4)
		createObj(6)
		objScript{objIndex=2, cb=|objIndex|do
			objSetPos(objIndex, 39, 4)
			objSetSpeed(objIndex, 2)
		end}
		objScript{objIndex=4, cb=|objIndex|do
			objSetPos(objIndex, 39, 4)
			objSetSpeed(objIndex, 2)
		end}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetPos(objIndex, 39, 4)
			objSetSpeed(objIndex, 2)
		end}
		fadeIn()
		objSetVisible(6, true)
		objScript{objIndex=6, cb=|objIndex|do
			objMove(objIndex, 2, 8)
			objMove(objIndex, 2, 8)
		end}
		sleep(1)
		objSetVisible(2, true)
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 2)
		end}
		objScript{objIndex=2, cb=|objIndex|do
			objMove(objIndex, 2, 6)
		end}
		sleep(3/4)
		objSetVisible(4, true)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 1)
			sleep(2/15)
			objAction(objIndex, 35, true)
			sleep(4/15)
			objAction(objIndex, 35, false)
		end}
		sleep(1)
		objWaitFor(48)
		shakeScreen(243)
		setMapLayer{layer=1, x=38, y=5, w=3, h=4, data={116, 117, 102, 178, 133, 116, 210, 116, 132, 74, 74, 74}, refresh=true}
		objScript{objIndex=48, cb=|objIndex|do
			objMove(objIndex, 2, 2)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
			sleep(2/15)
			objSetSpeed(objIndex, 4)
			objMove(objIndex, 2, 1)
			objAction(objIndex, 23, false)
		end}
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		dialog("\n[EDGAR]: [CYAN]!\nThink you can handle that switch?! [SLEEP 10][KEYPRESS][CLEAR]\n[CYAN]: Machines…\nI HATE machines! [SLEEP 10][KEYPRESS][END][CYAN]", {hideBG=true,bottomOfScreen=true})
		objWaitFor(48)
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objMoveDiag(objIndex, 3)
			objSetDir(objIndex, 1)
			sleep(5/15)
			objAction(objIndex, 34, true)
			sleep(8/15)
			objAction(objIndex, 9, true)
		end}
		sleep(1)
		for i=1,3 do
			objScript{objIndex=2, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 4)
				objMove(objIndex, 1, 2)
				objAction(objIndex, 9, false)
				sleep(3/15)
				objMoveDiag(objIndex, 2)
				objAction(objIndex, 28, false)
				sleep(3/15)
				objMoveDiag(objIndex, 3)
				objAction(objIndex, 9, true)
			end}
		end
		sleep(6/4)
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objAction(objIndex, 24, false)
			sleep(8/15)
			objAction(objIndex, 35, true)
			sleep(8/15)
			objSetSpeed(objIndex, 2)
			objAction(objIndex, 15, true)
			sleep(4/15)
			objAction(objIndex, 9, true)
			sleep(4/15)
			objAction(objIndex, 15, true)
			objDisableAnimation(objIndex)
			objJump(objIndex)
			objMove(objIndex, 1, 1)
			objAction(objIndex, 9, false)
		end}
		flashScreenColor(224)
		shakeScreen(243)
		map355_start()
		objScript{objIndex=4, cb=|objIndex|do
			objAction(objIndex, 11, false)
			objDisableAnimation(objIndex)
			objAction(objIndex, 40, false)
			objJumpHigh(objIndex)
			objMove(objIndex, 2, 1)
			objEnableAnimation(objIndex)
		end}
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objAction(objIndex, 11, false)
			objJump(objIndex)
			objMove(objIndex, 1, 1)
			objAction(objIndex, 40, false)
			sleep(3/15)
			objSetDir(objIndex, 3)
			objEnableAnimation(objIndex)
		end}
		sleep(1)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objMove(objIndex, 3, 1)
			objMove(objIndex, 2, 1)
			sleep(2/15)
			objAction(objIndex, 22, false)
			sleep(3/15)
			objAction(objIndex, 24, false)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
			objMoveDiag(objIndex, 1)
			objAction(objIndex, 35, false)
		end}
		dialog("[CYAN]: You just have to show technology who's boss!! [SLEEP 10][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		objScript{objIndex=2, cb=|objIndex|do
			repeat
				objAction(objIndex, 29, false)
				sleep(1/15)
				objAction(objIndex, 30, false)
				sleep(1/15)
			until false
		end}
		sleep(4/4)
		fadeOut(8)
		if not mapFlagGet(295) then goto _0a149a_2 end
	end
	--_0a149a
	showPortraitForCharacter(2)
	mapFlagSet(454, true)
	setMap{mapIndex=210, zUpper=true, dir=0, pos={0x12, 0x2b}, noFadeIn=true, async=true}

	do
		local cb=|objIndex, addr|do
			if addr == '_0a14a7' then goto _0a14a7 end
::_0a14a6::
			objMove(objIndex, 1, 1)
::_0a14a7::
			yield()
			goto _0a14a6
		end
		objScript{objIndex=16, cb=cb}
		local _0a14ac=|objIndex|do
			cb(objIndex, '_0a14a7')
		end
		objScript{objIndex=17, cb=_0a14ac}
		local _0a14b1=|objIndex|do
			_0a14ac(objIndex)
		end
		objScript{objIndex=18, cb=_0a14b1}
		objScript{objIndex=19, cb=|objIndex|do
			_0a14b1(objIndex)
		end}
	end

	tintColors{fixed=7, first=4, last=119}
	for i=1,6 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
	end
	fadeIn()
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 4)
	end}
	sleep(103/4)
	for i=1,25 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
	end
	sleep(2)
	fadeOut()
	mapFlagSet(454, false)
::_0a149a_2::
	waitForFade()
	objWaitFor(48)
	_0ac97c()	-- kefkas-tower
	syncSPC(2)
	cutscene("ending character 130")
	setMap{mapIndex=255, zUpper=true, dir=0, pos={0x0c, 0x0f}, noFadeIn=true, async=true}
	tintColors{fixed=7, first=4, last=255}
	createObj(9)
	objSetVisible(9, true)
	createObj(6)
	objSetVisible(6, true)
	createObj(4)
	objSetVisible(4, true)
	_0ac819()	-- kefkas-tower
	objScript{objIndex=4, cb=|objIndex|do
		objSetPos(objIndex, 12, 17)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objSetPos(objIndex, 12, 17)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetPos(objIndex, 12, 17)
		objSetSpeed(objIndex, 3)
	end}
	fadeIn()
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		sleep(5/15)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 6)
	end}
	objWaitFor(48)
	shakeScreen(242)
	setMapLayer{layer=1, x=12, y=5, w=1, h=6, data={65, 82, 98, 114, 98, 114}, refresh=true}
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objAction(objIndex, 40, false)
		objEnableAnimation(objIndex)
	end}
	sleep(1/2)
	shakeScreen(241)
	setMapLayer{layer=1, x=8, y=12, w=3, h=2, data={86, 87, 86, 81, 81, 81}, refresh=true}
	sleep(1/4)
	shakeScreen(241)
	setMapLayer{layer=1, x=14, y=12, w=3, h=2, data={86, 86, 87, 81, 81, 81}, refresh=true}
	sleep(1/2)
	objScript{objIndex=9, cb=|objIndex|do
		objAction(objIndex, 9, true)
		sleep(5/15)
		objAction(objIndex, 9, false)
	end}
	sleep(1/2)
	for i=1,3 do
		objScript{objIndex=9, block=true, cb=|objIndex|do
			objAction(objIndex, 19, false)
		end}
		objScript{objIndex=9, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	sleep(1/2)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objAction(objIndex, 32, false)
		sleep(8/15)
		objAction(objIndex, 25, false)
	end}
	createObj(16)
	sortObjects()
	objSetVisible(16, true)
	objSetSolid(16, false)
	objScript{objIndex=16, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 3, 1)
	end}
	sleep(1/4)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objAction(objIndex, 15, true)
		sleep(2/15)
		objAction(objIndex, 27, false)
	end}
	sleep(3/4)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		objMove(objIndex, 3, 3)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 5)
		objMove(objIndex, 3, 2)
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		objSetDir(objIndex, 3)
		objAction(objIndex, 31, false)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	dialog("[SETZER]: Wait! [SLEEP 8][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	deleteObj(16)
	objScript{objIndex=4, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
		sleep(4/15)
		objAction(objIndex, 25, false)
		sleep(3/15)
		objAction(objIndex, 26, false)
	end}
	sleep(3/4)
	objScript{objIndex=9, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objMove(objIndex, 1, 8)
		objMove(objIndex, 0, 1)
	end}
	sleep(1/2)
	objScript{objIndex=6, cb=|objIndex|do
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 0)
	end}
	objWaitFor(4)
	setMapLayer{layer=1, x=17, y=9, w=3, h=2, data={8, 9, 10, 24, 25, 26}, refresh=true}
	sleep(1/2)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
	end}
	shakeScreen(243)
	createObj(17)
	createObj(18)
	createObj(19)
	createObj(20)
	sortObjects()
	objSetVisible(17, true)
	objSetVisible(18, true)
	objSetVisible(19, true)
	objSetVisible(20, true)
	flashScreenColor(224)
	setMapLayer{layer=1, x=5, y=9, w=3, h=2, data={8, 9, 10, 24, 25, 26}, refresh=true}
	objScript{objIndex=6, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(8/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		repeat
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objSetPos(objIndex, 6, 10)
			objMoveDiag(objIndex, 5)
			objMoveDiag(objIndex, 5)
			objSetPos(objIndex, 6, 10)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		repeat
			objMoveDiag(objIndex, 7)
			objMoveDiag(objIndex, 7)
			objSetPos(objIndex, 6, 10)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		repeat
			objMoveDiag(objIndex, 10)
			objSetPos(objIndex, 6, 10)
			objMove(objIndex, 1, 2)
			objSetPos(objIndex, 6, 10)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			objMove(objIndex, 3, 2)
			objSetPos(objIndex, 6, 10)
		until false
	end}
	shakeScreen(247)
	sleep(8/4)
	shakeScreen(248)
	deleteObj(17)
	deleteObj(18)
	deleteObj(19)
	deleteObj(20)
	objScript{objIndex=9, cb=|objIndex|do
		repeat
			objAction(objIndex, 36, false)
			sleep(1/15)
			objAction(objIndex, 37, false)
			sleep(1/15)
		until false
	end}
	dialog("[SETZER]: Let's go that way!! [SLEEP 12][KEYPRESS][CLEAR]\nSometimes in life you just have to FEEL your way through a situation! [SLEEP 12][KEYPRESS][END]\n", {hideBG=true,bottomOfScreen=true})
	objScript{objIndex=4, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 4)
		objMove(objIndex, 0, 3)
		objSetVisible(objIndex, false)
	end}
	sleep(1/2)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 24, false)
	end}
	dialog("\n[SETZER]: Daryl…I'm starting to sound just like you! [SLEEP 10][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	sleep(6/4)
	fadeOut(8)
	waitForFade()
	_0ac97c()	-- kefkas-tower
	syncSPC(3)
	cutscene("ending character 64")
	setMap{mapIndex=258, zUpper=true, dir=0, pos={0x04, 0x09}, noFadeIn=true, async=true}
	tintColors{fixed=7, first=4, last=255}
	fadeIn()
	createObj(4)
	objSetVisible(4, true)
	createObj(6)
	objSetVisible(6, true)
	createObj(9)
	objSetVisible(9, true)
	_0ac819()	-- kefkas-tower
	objScript{objIndex=4, cb=|objIndex|do
		objSetPos(objIndex, 7, 13)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objSetPos(objIndex, 7, 13)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetPos(objIndex, 7, 13)
		objSetSpeed(objIndex, 3)
	end}
	if mapFlagGet(757) then
		createObj(5)
		objSetVisible(5, true)
		objScript{objIndex=5, cb=|objIndex|do
			objSetPos(objIndex, 7, 14)
			objSetSpeed(objIndex, 3)
			sleep(15/15)
			objMove(objIndex, 0, 3)
		end}
	end
	objScript{objIndex=4, cb=|objIndex|do
		objMove(objIndex, 0, 7)
		repeat
			objAction(objIndex, 27, false)
			sleep(1/15)
			objAction(objIndex, 28, false)
			sleep(1/15)
		until false
	end}
	sleep(1/2)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 4)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objMoveDiag(objIndex, 11)
		objSetDir(objIndex, 1)
	end}
	sleep(3/4)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	if mapFlagGet(757) then
		objScript{objIndex=5, cb=|objIndex|do
			objAction(objIndex, 31, false)
			sleep(10/15)
			objMove(objIndex, 0, 3)
			objMoveDiag(objIndex, 3)
			objMove(objIndex, 0, 1)
			objAction(objIndex, 22, false)
		end}
	end
	--_0a16ea
	for i=1,2 do
		shakeScreen(243)
		sleep(1/2)
	end
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=-26}
	if mapFlagGet(757) then
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		sleep(1)
		scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
		shakeScreen(241)
		scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=8}
		sleep(1/2)
		scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 9, false)
		end}
		sleep(1/2)
		objScript{objIndex=4, cb=|objIndex|do
			repeat
				objAction(objIndex, 27, false)
				sleep(1/15)
				objAction(objIndex, 28, false)
				sleep(1/15)
			until false
		end}
		sleep(1/2)
		dialog("[SABIN]: I didn't turn my back on the kingdom, big brother… [SLEEP 6][KEYPRESS][CLEAR]I knew you'd be a better king.\nI trained hard knowing I might have to help you one day… [SLEEP 10][KEYPRESS][CLEAR]Now I know why I have these stupid muscles! [SLEEP 6][KEYPRESS][END]\n[EDGAR]", {hideBG=true,bottomOfScreen=true})
		shakeScreen(241)
		setMapLayer{layer=1, x=6, y=5, w=3, h=1, data={24, 25, 26}, refresh=true}
		sleep(1/4)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 1)
			objAction(objIndex, 15, true)
			sleep(1/15)
			objAction(objIndex, 27, false)
		end}
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objJump(objIndex)
			objSetDir(objIndex, 2)
			objAction(objIndex, 10, true)
		end}
		objScript{objIndex=6, cb=|objIndex|do
			objAction(objIndex, 9, false)
		end}
		objScript{objIndex=9, block=true, cb=|objIndex|do
			objAction(objIndex, 9, false)
		end}
		setMapLayer{layer=1, x=6, y=4, w=3, h=1, data={8, 9, 10}, refresh=true}
		scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=24, vscroll=-40}
		sleep(1)
		scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
		sleep(1/2)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 1)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=9, block=true, cb=|objIndex|do
			objMoveDiag(objIndex, 0)
			objMove(objIndex, 0, 3)
			objSetVisible(objIndex, false)
		end}
		objScript{objIndex=5, cb=|objIndex|do
			objMove(objIndex, 1, 1)
			objMove(objIndex, 0, 1)
			objSetVisible(objIndex, false)
		end}
		sleep(1/4)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objMoveDiag(objIndex, 3)
			objMove(objIndex, 0, 4)
			objSetVisible(objIndex, false)
		end}
		sleep(1/2)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objMove(objIndex, 3, 1)
			objAction(objIndex, 36, false)
		end}
		sleep(1/2)
		if not mapFlagGet(295) then goto _0a1775_2 end
	end
	--_0a1775
	objScript{objIndex=4, cb=|objIndex|do
		objAction(objIndex, 9, true)
		sleep(5/15)
		changeLayerPriority(2)
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objEnableAnimation(objIndex)
	end}
	sleep(5/4)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
	shakeScreen(242)
	sleep(1/2)

	do
		local _0a178f=|objIndex|do
			objAction(objIndex, 23, false)
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 0)
		end
		local _0a178c=|objIndex|do
			changeLayerPriority(2)
			objMove(objIndex, 0, 1)
			return _0a178f(objIndex)
		end
		objScript{objIndex=9, block=true, cb=_0a178c}
		objScript{objIndex=4, cb=_0a178f}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 1)
			return _0a178c(objIndex)
		end}
	end

	sleep(1/4)
	dialog("[EDGAR]: Where's [SABIN] when you need him…? [SLEEP 16][KEYPRESS][END]", {async=true,hideBG=true,bottomOfScreen=true})
	for i=1,3 do
		scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=4, vscroll=0}
		objScript{objIndex=9, cb=|objIndex|do
			objMove(objIndex, 3, 1)
		end}
		objScript{objIndex=6, cb=|objIndex|do
			objMove(objIndex, 3, 1)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objMove(objIndex, 3, 1)
		end}
		scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
		local _0a17b8=|objIndex|do
			objSetSpeed(objIndex, 3)
			objEnableAnimation(objIndex)
			objMove(objIndex, 1, 1)
			objAction(objIndex, 23, false)
			objSetSpeed(objIndex, 0)
			objDisableAnimation(objIndex)
		end
		objScript{objIndex=9, cb=_0a17b8}
		objScript{objIndex=6, cb=_0a17b8}
		objScript{objIndex=4, block=true, cb=_0a17b8}
	end
	waitForDialogWindow()

	do
		local _0a17cd=|objIndex|do
			objAction(objIndex, 10, false)
			objEnableAnimation(objIndex)
			changeLayerPriority(0)
			objSetSpeed(objIndex, 2)
		end
		objScript{objIndex=9, cb=_0a17cd}
		objScript{objIndex=6, cb=_0a17cd}
		objScript{objIndex=4, block=true, cb=_0a17cd}
	end

	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=32, vscroll=0}
	sleep(1/2)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=8, vscroll=-48}
	sleep(1)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
	sleep(1/2)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objAction(objIndex, 27, false)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/4)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 28, false)
	end}
	shakeScreen(242)
	setMapLayer{layer=1, x=6, y=4, w=3, h=2, data={8, 9, 10, 24, 25, 26}, refresh=true}
	sleep(1/4)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 1)
	end}
	sleep(1/4)
	objScript{objIndex=4, cb=|objIndex|do
		objAction(objIndex, 9, true)
		repeat
			sleep(1/15)
			objAction(objIndex, 36, true)
			sleep(1/15)
			objAction(objIndex, 37, true)
		until false
	end}
	sleep(1/2)
	dialog("\n[EDGAR]: Ladies first! [SLEEP 8][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objAction(objIndex, 36, true)
	end}
	sleep(1/2)
	objScript{objIndex=9, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 3)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 2)
		objSetVisible(objIndex, false)
	end}
	sleep(1/2)
::_0a1775_2::
	fadeOut(8)
	waitForFade()
	_0ac97c()	-- kefkas-tower
	syncSPC(4)
	cutscene("ending character 60")
	if mapFlagGet(762) then
		showPortraitForCharacter(10)
		setMap{mapIndex=254, zUpper=true, dir=0, pos={0x40, 0x0b}, noFadeIn=true, async=true}
		changeMapPalette(14, 12)
		tintColors{fixed=7, first=4, last=255}
		createObj(10)
		createObj(4)
		objSetVisible(10, true)
		objSetVisible(4, true)
		_0ac819()	-- kefkas-tower
		objScript{objIndex=10, cb=|objIndex|do
			objSetPos(objIndex, 64, 7)
			objSetSpeed(objIndex, 2)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetPos(objIndex, 64, 7)
			objSetSpeed(objIndex, 2)
		end}
		fadeIn()
		sleep(1)
		objScript{objIndex=10, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 3)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 1)
		end}
		sleep(1/4)
		shakeScreen(243)
		setMapLayer{layer=1, x=63, y=10, w=3, h=4, data={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}, refresh=true}
		setMapLayer{layer=2, x=63, y=12, w=3, h=5, data={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}, refresh=true}
		objScript{objIndex=10, cb=|objIndex|do
			objAction(objIndex, 31, false)
			objDisableAnimation(objIndex)
			objJump(objIndex)
			objMove(objIndex, 3, 1)
			objAction(objIndex, 15, false)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 1)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 1)
			objAction(objIndex, 23, false)
			objEnableAnimation(objIndex)
		end}
		sleep(6/4)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			changeLayerPriority(2)
			objJumpHigh(objIndex)
			objMove(objIndex, 0, 2)
			objAction(objIndex, 9, false)
			sleep(8/15)
			objSetDir(objIndex, 2)
		end}
		sleep(1)
		dialog("\n[MOG]: Heeeeelp! Save me! [SLEEP 12][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		local _0a18e1=|objIndex|do
			sleep(3/15)
			objSetDir(objIndex, 0)
			sleep(2/15)
			objAction(objIndex, 27, false)
			sleep(4/15)
			objAction(objIndex, 28, false)
		end
		objScript{objIndex=4, cb=|objIndex|do
			objAction(objIndex, 9, false)
			sleep(3/15)
			objAction(objIndex, 36, false)
			sleep(4/15)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 1, 1)
			objAction(objIndex, 9, true)
			sleep(4/15)
			objEnableAnimation(objIndex)
			objAction(objIndex, 15, true)
			objSetSpeed(objIndex, 3)
			objJumpHigh(objIndex)
			objMove(objIndex, 1, 2)
			changeLayerPriority(3)
			objMoveDiag(objIndex, 6)
			objMove(objIndex, 1, 1)
			sleep(1/15)
			objMove(objIndex, 3, 1)
			objEnableAnimation(objIndex)
			changeLayerPriority(0)
			return _0a18e1(objIndex)
		end}
		objWaitFor(4)
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objMove(objIndex, 3, 4)
		end}
		sleep(1/4)
			objScript{objIndex=4, block=true, cb=_0a18e1}
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 4)
		end}
		objScript{objIndex=17, cb=|objIndex|do
			objMove(objIndex, 0, 3)
			sleep(2/15)
			objMove(objIndex, 1, 7)
		end}
		objScript{objIndex=10, block=true, cb=|objIndex|do
			changeLayerPriority(2)
			objAction(objIndex, 31, false)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 0, 3)
			sleep(2/15)
			objMove(objIndex, 1, 7)
		end}
		objScript{objIndex=10, cb=|objIndex|do
			repeat
				objAction(objIndex, 31, false)
				sleep(1/15)
				objSetDir(objIndex, 2)
				sleep(1/15)
			until false
		end}
		sleep(1/4)
		dialog("\n[MOG]: The hair!!\nWatch the hair!!! [SLEEP 12][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		sleep(1/2)
		objScript{objIndex=10, block=true, cb=|objIndex|do
			changeLayerPriority(0)
			objAction(objIndex, 22, false)
			sleep(3/15)
			objAction(objIndex, 24, false)
			objEnableAnimation(objIndex)
		end}
		sleep(1/2)
		objScript{objIndex=4, cb=|objIndex|do
			repeat
				objAction(objIndex, 29, false)
				sleep(1/15)
				objAction(objIndex, 30, false)
				sleep(1/15)
			until false
		end}
		sleep(4/4)
		fadeOut(8)
		if not mapFlagGet(295) then goto _0a193d_2 end
	end
	--_0a193d
	showPortraitForCharacter(10)
	mapFlagSet(454, true)
	setMap{mapIndex=211, zUpper=true, dir=0, pos={0x0c, 0x07}, noFadeIn=true, async=true}

	do
		local cb=|objIndex, addr|do
			if addr == '_0a194a' then goto _0a194a end
::_0a1949::
			objMove(objIndex, 2, 1)
::_0a194a::
			yield()
			goto _0a1949
		end
		objScript{objIndex=16, cb=cb}
		local _0a194f=|objIndex|do
			cb(objIndex, '_0a194a')
		end
		objScript{objIndex=17, cb=_0a194f}
		local _0a1954=|objIndex|do
			_0a194f(objIndex)
		end
		objScript{objIndex=18, cb=_0a1954}
		objScript{objIndex=19, cb=|objIndex|do
			_0a1954(objIndex)
		end}
	end

	tintColors{fixed=7, first=4, last=119}
	for i=1,6 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
	end
	fadeIn()
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 4)
	end}
	sleep(96/4)
	for i=1,25 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
	end
	sleep(18/4)
	fadeOut()
	mapFlagSet(454, false)
::_0a193d_2::
	waitForFade()
	objWaitFor(48)
	_0ac97c()	-- kefkas-tower
	syncSPC(5)
	cutscene("ending character 135")
	if mapFlagGet(765) then
		showPortraitForCharacter(13)
		setMap{mapIndex=256, zUpper=true, dir=0, pos={0x24, 0x31}, noFadeIn=true, async=true}
		tintColors{fixed=7, first=4, last=255}
		createObj(13)
		createObj(6)
		createObj(9)
		objSetVisible(13, true)
		objSetVisible(6, true)
		objSetVisible(9, true)
		_0ac819()	-- kefkas-tower
		objScript{objIndex=13, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objSetPos(objIndex, 37, 54)
		end}
		objScript{objIndex=6, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objSetPos(objIndex, 37, 54)
		end}
		objScript{objIndex=9, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objSetPos(objIndex, 37, 54)
		end}
		fadeIn()
		objScript{objIndex=6, cb=|objIndex|do
			objMove(objIndex, 0, 8)
			sleep(8/15)
			repeat
				objAction(objIndex, 27, false)
				sleep(1/15)
				objAction(objIndex, 28, false)
				sleep(1/15)
			until false
		end}
		sleep(3/4)
		objScript{objIndex=9, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 7)
			sleep(6/15)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=13, cb=|objIndex|do
			objMove(objIndex, 0, 4)
			sleep(4/15)
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 2)
			objSetDir(objIndex, 0)
			objDisableAnimation(objIndex)
			objAction(objIndex, 11, false)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 2)
		end}
		shakeScreen(242)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 2, 1)
			objAction(objIndex, 9, false)
			objEnableAnimation(objIndex)
		end}
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 2, 1)
		end}
		sleep(1/4)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
			objEnableAnimation(objIndex)
		end}
		sleep(1/4)
		objWaitFor(48)
		dialog("\n[CELES]: It won't open! [SLEEP 12][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		sleep(1/2)
		objScript{objIndex=9, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=13, cb=|objIndex|do
			repeat
				objAction(objIndex, 22, false)
				sleep(2/15)
				objAction(objIndex, 9, false)
				sleep(2/15)
			until false
		end}
		dialog("\n[UMARO]: U'ghaaaa! [SLEEP 10][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		sleep(1/2)
		_0a1aa6()	-- above
		setMapLayer{layer=1, x=35, y=47, w=2, h=4, data={188, 220, 204, 112, 220, 32, 251, 251}, refresh=true}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
		end}
		objScript{objIndex=9, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
		end}
		_0a1ab3()	-- above
		_0a1aa6()	-- above
		setMapLayer{layer=1, x=32, y=48, w=3, h=3, data={172, 204, 194, 188, 220, 210, 195, 251, 251}, refresh=true}
		_0a1ab3()	-- above
		_0a1aa6()	-- above
		setMapLayer{layer=1, x=30, y=48, w=3, h=4, data={210, 194, 218, 251, 210, 234, 251, 251, 251, 251, 251, 50}, refresh=true}
		sleep(4/4)
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 4)
		end}
		objScript{objIndex=13, block=true, cb=|objIndex|do
			objMove(objIndex, 3, 5)
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=9, cb=|objIndex|do
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 7)
			objMove(objIndex, 0, 3)
		end}
		sleep(1/2)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 8)
		end}
		objWaitFor(48)
		setMapLayer{layer=1, x=28, y=45, w=3, h=2, data={8, 9, 10, 24, 25, 26}, refresh=true}
		sleep(1/2)
		objScript{objIndex=9, cb=|objIndex|do
			objMove(objIndex, 0, 2)
			objSetVisible(objIndex, false)
		end}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 6)
			objSetVisible(objIndex, false)
		end}
		objScript{objIndex=13, cb=|objIndex|do
			repeat
				objAction(objIndex, 22, false)
				sleep(1/15)
				objAction(objIndex, 9, false)
				sleep(1/15)
			until false
		end}
		dialog("\n[UMARO]: U'ghaaaa! [SLEEP 10][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		sleep(1)
		fadeOut(8)
		if mapFlagGet(295) then
			return _0a1aa6()	-- above
		end
	else
		--_0a1abd
		showPortraitForCharacter(13)
		mapFlagSet(454, true)
		setMap{mapIndex=211, zUpper=true, dir=0, pos={0x0c, 0x07}, noFadeIn=true, async=true}

		do
			local cb=|objIndex, addr|do
				if addr == '_0a1aca' then goto _0a1aca end
::_0a1ac9::
				objMove(objIndex, 2, 1)
::_0a1aca::
				yield()
				goto _0a1ac9
			end
			objScript{objIndex=16, cb=cb}
			local _0a1acf=|objIndex|do
				cb(objIndex, '_0a1aca')
			end
			objScript{objIndex=17, cb=_0a1acf}
			local _0a1ad4=|objIndex|do
				_0a1acf(objIndex)
			end
			objScript{objIndex=18, cb=_0a1ad4}
			objScript{objIndex=19, cb=|objIndex|do
				_0a1ad4(objIndex)
			end}
		end

		tintColors{fixed=7, first=4, last=119}
		for i=1,6 do
			changeBackgroundPalette{func=4, color=7, intensity=3}
		end
		fadeIn()
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 0)
			objMove(objIndex, 2, 8)
			objMove(objIndex, 2, 8)
			objMove(objIndex, 2, 8)
			objMove(objIndex, 2, 4)
		end}
		sleep(96/4)
		for i=1,25 do
			changeBackgroundPalette{func=4, color=7, intensity=3}
		end
		sleep(14/4)
		fadeOut()
		mapFlagSet(454, false)
	end
	return _0a1afa()	-- kefkas-tower
end

map356_start=||do
	changeMapPalette(5, 24)
end

end	-- setfenv
