return |env|do setfenv(1, env)
-- kefka's tower


-- 354, 355
_0c17b2=||do
	playSound(187)
	_0c9ae0()	-- common
	shakeScreen(246)
	sleep(1/2)
	playSound(187)
	_0c9ae0()	-- common
	for i=1,24 do
		changeSpritePalette{func=4, color=7, intensity=3, 240, 255}
		playSound(10)
		sleep(8/60)
	end
	for i=1,31 do
		changeSpritePalette{func=1, color=7, intensity=3, 240, 255}
	end
	sleep(8/60)
	for i=1,31 do
		changeSpritePalette{func=4, color=7, intensity=3, 240, 255}
	end
	shakeScreen(244)
end

-- 334, 354, 355
_0c17df=||do
	if not mapFlagGet(114) or not mapFlagGet(115) or not mapFlagGet(116) then return end
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,3 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 19, false)
		end}
		sleep(2/60)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		sleep(2/60)
	end
	sleep(1/2)
	dialog"Defeat the Statues, and magical power will not disappear…[CLEAR]Kefka drained the Statues' power, the source of magic…?"
end

-- called by 336 and FinalBattleEnding
_0af290=||do
	objScript{objIndex=17, cb=|objIndex|do
		repeat
			objMove(objIndex, 0, 3)
			objMove(objIndex, 2, 3)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		repeat
			objMove(objIndex, 0, 3)
			objMove(objIndex, 2, 3)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		repeat
			objMove(objIndex, 0, 1)
			objMove(objIndex, 2, 1)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			objMove(objIndex, 0, 1)
			objMove(objIndex, 2, 1)
		until false
	end}
end




-- ending and map17 (aka KefkasTower)
_0ac90b=||do
	if mapFlagGet(752) then
		createObj(0)
	end
	if mapFlagGet(753) then
		createObj(1)
	end
	if mapFlagGet(754) then
		createObj(2)
	end
	if mapFlagGet(755) then
		createObj(3)
	end
	if mapFlagGet(756) then
		createObj(4)
	end
	if mapFlagGet(757) then
		createObj(5)
	end
	if mapFlagGet(758) then
		createObj(6)
	end
	if mapFlagGet(759) then
		createObj(7)
	end
	if mapFlagGet(760) then
		createObj(8)
	end
	if mapFlagGet(761) then
		createObj(9)
	end
	if mapFlagGet(762) then
		createObj(10)
	end
	if mapFlagGet(763) then
		createObj(11)
	end
	if mapFlagGet(764) then
		createObj(12)
	end
	if mapFlagGet(765) then
		createObj(13)
	end
	return
end

-- below, FinalBattleEnding, etc
_0ac9f3=||do
	if mapFlagGet(416) then
		objSetVisible(0, true)
	end
	if mapFlagGet(417) then
		objSetVisible(1, true)
	end
	if mapFlagGet(418) then
		objSetVisible(2, true)
	end
	if mapFlagGet(419) then
		objSetVisible(3, true)
	end
	if mapFlagGet(420) then
		objSetVisible(4, true)
	end
	if mapFlagGet(421) then
		objSetVisible(5, true)
	end
	if mapFlagGet(422) then
		objSetVisible(6, true)
	end
	if mapFlagGet(423) then
		objSetVisible(7, true)
	end
	if mapFlagGet(424) then
		objSetVisible(8, true)
	end
	if mapFlagGet(425) then
		objSetVisible(9, true)
	end
	if mapFlagGet(426) then
		objSetVisible(10, true)
	end
	if mapFlagGet(427) then
		objSetVisible(11, true)
	end
	if mapFlagGet(428) then
		objSetVisible(12, true)
	end
	if mapFlagGet(429) then
		objSetVisible(13, true)
	end
	return
end

-- ending & map17_touch0 == KefkasTower
_0ac9ed=||do
	setCharSwitchFlags(0xe1)
	_0ac9f3()	-- above
end

-- called by FinalBattleEnding, 356, 357
_0ac97c=||do
	if mapFlagGet(752) then
		deleteObj(0)
	end
	if mapFlagGet(753) then
		deleteObj(1)
	end
	if mapFlagGet(754) then
		deleteObj(2)
	end
	if mapFlagGet(755) then
		deleteObj(3)
	end
	if mapFlagGet(756) then
		deleteObj(4)
	end
	if mapFlagGet(757) then
		deleteObj(5)
	end
	if mapFlagGet(758) then
		deleteObj(6)
	end
	if mapFlagGet(759) then
		deleteObj(7)
	end
	if mapFlagGet(760) then
		deleteObj(8)
	end
	if mapFlagGet(761) then
		deleteObj(9)
	end
	if mapFlagGet(762) then
		deleteObj(10)
	end
	if mapFlagGet(763) then
		deleteObj(11)
	end
	if mapFlagGet(764) then
		deleteObj(12)
	end
	if mapFlagGet(765) then
		deleteObj(13)
	end
	return
end

-- called from multiple points...
_0a23ec=||do
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	for i=1,10 do
		objScript{objIndex=8, block=true, cb=|objIndex|do
			objAction(objIndex, 0, false)
		end}
		objScript{objIndex=8, block=true, cb=|objIndex|do
			objAction(objIndex, 1, false)
		end}
	end
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(2/15)
		objAction(objIndex, 40, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 3)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 24, false)
		objEnableAnimation(objIndex)
	end}
end

-- 356
_0ac819=||do
	objSetSolid(0, false)
	objSetSolid(1, false)
	objSetSolid(2, false)
	objSetSolid(3, false)
	objSetSolid(4, false)
	objSetSolid(5, false)
	objSetSolid(6, false)
	objSetSolid(7, false)
	objSetSolid(8, false)
	objSetSolid(9, false)
	objSetSolid(10, false)
	objSetSolid(11, false)
	objSetSolid(12, false)
	objSetSolid(13, false)
end

-- should be 4 calls below to this...
_0a375e=||do
	if mapFlagGet(753) then
		objScript{objIndex=1, cb=|objIndex|do
			objSetPos(objIndex, 19, 9)
			objAction(objIndex, 9, false)
		end}
	end
	if mapFlagGet(754) then
		objScript{objIndex=2, cb=|objIndex|do
			objSetPos(objIndex, 18, 7)
			objAction(objIndex, 10, false)
		end}
	end
	if mapFlagGet(757) then
		objScript{objIndex=5, cb=|objIndex|do
			objSetPos(objIndex, 16, 10)
			objSetDir(objIndex, 3)
		end}
	end
	if mapFlagGet(759) then
		objScript{objIndex=7, cb=|objIndex|do
			objSetPos(objIndex, 21, 9)
			objSetDir(objIndex, 3)
		end}
	end
	if mapFlagGet(760) then
		objScript{objIndex=8, cb=|objIndex|do
			objSetPos(objIndex, 22, 8)
			objAction(objIndex, 9, true)
		end}
	end
	if mapFlagGet(762) then
		objScript{objIndex=10, cb=|objIndex|do
			objSetPos(objIndex, 25, 9)
			objAction(objIndex, 9, false)
		end}
	end
	if mapFlagGet(763) then
		objScript{objIndex=11, cb=|objIndex|do
			objSetPos(objIndex, 24, 6)
			objAction(objIndex, 9, false)
		end}
	end
	if mapFlagGet(764) then
		objScript{objIndex=12, cb=|objIndex|do
			objSetPos(objIndex, 27, 7)
			objSetDir(objIndex, 3)
		end}
	end
	if mapFlagGet(765) then
		objScript{objIndex=13, cb=|objIndex|do
			objSetPos(objIndex, 27, 9)
			objSetDir(objIndex, 3)
		end}
	end
end

-- below
local _0a36fe=||do
	_0ac90b()	-- above
	_0ac9ed()	-- above
	_0a375e()	-- above
	objScript{objIndex=9, cb=|objIndex|do
		objSetPos(objIndex, 15, 8)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objSetPos(objIndex, 17, 7)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetPos(objIndex, 17, 9)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetPos(objIndex, 17, 8)
		objSetDir(objIndex, 3)
	end}
end

-- below
local _0a3727=||do
	objScript{objIndex=18, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
	end}
	sleep(8/60)
	objScript{objIndex=21, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 3)
	end}
	sleep(4/60)
	objScript{objIndex=16, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 3)
	end}
	sleep(10/60)
	objScript{objIndex=17, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 3)
	end}
	sleep(10/60)
	objScript{objIndex=20, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 3)
	end}
	sleep(1/4)
end

-- below
local _0a36ee=||do
	for i=1,6 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
		sleep(4/60)
	end
	sleep(3/4)
	for i=1,6 do
		changeBackgroundPalette{func=6, color=7, intensity=3}
		sleep(4/60)
	end
end

-- only called by map356_npc0, map357_npc0
_0a1afa=||do
	waitForFade()
	objWaitFor(48)
	_0ac97c()	-- above
	syncSPC(6)
	cutscene("ending character 70")
	if mapFlagGet(764) then
		showPortraitForCharacter(12)
		setMap{mapIndex=254, zUpper=true, dir=0, pos={0x55, 0x0e}, noFadeIn=true, async=true}
		changeMapPalette(14, 13)
		tintColors{fixed=7, first=4, last=255}
		setMapLayer{layer=1, x=82, y=13, w=4, h=3, data={196, 197, 196, 197, 212, 213, 212, 213, 66, 64, 66, 96}, refresh=true}
		setMapLayer{layer=1, x=85, y=11, w=1, h=2, data={96, 96}, refresh=true}
		createObj(12)
		objSetVisible(12, true)
		createObj(9)
		objSetVisible(9, true)
		createObj(4)
		objSetVisible(4, true)
		createObj(6)
		objSetVisible(6, true)
		objScript{objIndex=30, cb=|objIndex|do
			objAction(objIndex, 50, false)
		end}
		local _0a1b48=|objIndex|do
			objSetPos(objIndex, 85, 18)
			objSetSpeed(objIndex, 3)
		end
		objScript{objIndex=12, cb=_0a1b48}
		objScript{objIndex=9, cb=_0a1b48}
		objScript{objIndex=6, cb=_0a1b48}
		objScript{objIndex=4, block=true, cb=_0a1b48}
		_0ac819()	-- above
		fadeIn()
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 0, 1)
		end}
		objScript{objIndex=6, cb=|objIndex|do
			objMove(objIndex, 0, 6)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 0, 3)
			objMove(objIndex, 1, 1)
		end}
		sleep(1)
		objScript{objIndex=12, cb=|objIndex|do
			objMove(objIndex, 0, 7)
		end}
		sleep(1/4)
		objScript{objIndex=4, cb=|objIndex|do
			objMove(objIndex, 0, 4)
		end}
		sleep(1/4)
		objScript{objIndex=9, cb=|objIndex|do
			objMove(objIndex, 0, 3)
			objMoveDiag(objIndex, 3)
		end}
		objWaitFor(12)
		objWaitFor(48)
		setMapLayer{layer=1, x=83, y=11, w=4, h=4, data={33, 34, 0, 32, 0, 0, 0, 32, 0, 196, 197, 105, 0, 212, 213, 105}, refresh=true}
		shakeScreen(243)
		objScript{objIndex=12, cb=|objIndex|do
			objAction(objIndex, 31, false)
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 2)
			objJump(objIndex)
			objMoveDiag(objIndex, 3)
			objAction(objIndex, 40, false)
			objEnableAnimation(objIndex)
		end}
		objScript{objIndex=9, cb=|objIndex|do
			objAction(objIndex, 31, false)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
		end}
		sleep(3/4)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
			sleep(8/15)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 2, 1)
		end}
		objScript{objIndex=48, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 2)
		end}
		objScript{objIndex=9, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		sleep(1/2)
		objScript{objIndex=48, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 4)
		end}
		objScript{objIndex=12, block=true, cb=|objIndex|do
			objAction(objIndex, 9, true)
		end}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 2)
		end}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 27, true)
		end}
		sleep(1/4)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 28, true)
		end}
		objScript{objIndex=12, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 3)
		end}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 2)
		end}
		dialog("[CELES]: Both buttons have to be pressed simultaneously… [SLEEP 10][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		objWaitFor(48)
		objScript{objIndex=9, cb=|objIndex|do
			objMove(objIndex, 0, 1)
			repeat
				objJump(objIndex)
				objSetDir(objIndex, 0)
				sleep(6/15)
			until false
		end}
		objScript{objIndex=4, cb=|objIndex|do
			objMove(objIndex, 0, 1)
		end}
		dialog("\n[SETZER]: [GOGO]!\nWatch [CELES] and do exactly what she does! [SLEEP 12][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		objScript{objIndex=48, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 4)
		end}
		objScript{objIndex=9, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		sleep(1/4)
		for i=1,3 do
			objScript{objIndex=6, cb=|objIndex|do
				objAction(objIndex, 19, false)
			end}
			objScript{objIndex=12, block=true, cb=|objIndex|do
				objAction(objIndex, 19, false)
			end}
			objScript{objIndex=6, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=12, block=true, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
		end
		sleep(1/2)
		objScript{objIndex=6, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 2)
			objAction(objIndex, 27, false)
			sleep(1/15)
			objAction(objIndex, 28, false)
			sleep(3/15)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 1)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objSetDir(objIndex, 0)
			sleep(2/15)
			objAction(objIndex, 27, false)
			sleep(1/15)
			objAction(objIndex, 28, false)
			sleep(3/15)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMove(objIndex, 0, 1)
			objAction(objIndex, 23, false)
			sleep(4/15)
		end}
		objScript{objIndex=12, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 2)
			objAction(objIndex, 27, false)
			sleep(1/15)
			objAction(objIndex, 28, false)
			sleep(3/15)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 3, 1)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objSetDir(objIndex, 0)
			sleep(2/15)
			objAction(objIndex, 27, false)
			sleep(1/15)
			objAction(objIndex, 28, false)
			sleep(3/15)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objMove(objIndex, 0, 1)
			objAction(objIndex, 23, false)
			sleep(4/15)
		end}
		objWaitFor(12)
		shakeScreen(241)
		objScript{objIndex=48, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 3)
		end}
		shakeScreen(241)
		setMapLayer{layer=1, x=84, y=13, w=3, h=3, data={0, 196, 197, 0, 212, 213, 0, 96, 66}, refresh=true}
		objScript{objIndex=9, cb=|objIndex|do
			objSetPos(objIndex, 85, 13)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetPos(objIndex, 86, 13)
			objSetDir(objIndex, 0)
		end}
		sleep(1/4)
		shakeScreen(241)
		setMapLayer{layer=1, x=85, y=12, w=2, h=4, data={196, 197, 212, 213, 66, 66, 96, 0}, refresh=true}
		objScript{objIndex=9, cb=|objIndex|do
			objSetPos(objIndex, 85, 12)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetPos(objIndex, 86, 12)
			objSetDir(objIndex, 0)
		end}
		sleep(1/4)
		shakeScreen(241)
		setMapLayer{layer=1, x=85, y=11, w=2, h=4, data={196, 197, 212, 213, 66, 66, 0, 0}, refresh=true}
		objScript{objIndex=9, cb=|objIndex|do
			objSetPos(objIndex, 85, 11)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetPos(objIndex, 86, 11)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=48, cb=|objIndex|do
			objMove(objIndex, 0, 3)
		end}
		local _0a1cbb=|objIndex|do
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 1)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMove(objIndex, 1, 1)
			objSetVisible(objIndex, false)
		end
		objScript{objIndex=4, cb=_0a1cbb}
		sleep(1/4)
		objScript{objIndex=9, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 1)
			return _0a1cbb(objIndex)
		end}
		objScript{objIndex=6, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objSetDir(objIndex, 3)
			sleep(3/15)
			objSetDir(objIndex, 2)
			sleep(8/15)
			objMove(objIndex, 1, 1)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMove(objIndex, 1, 1)
		end}
		objScript{objIndex=12, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 1)
			objSetDir(objIndex, 1)
			sleep(3/15)
			objSetDir(objIndex, 2)
			sleep(8/15)
			objMove(objIndex, 1, 1)
			sleep(1/15)
			objAction(objIndex, 31, false)
			sleep(4/15)
			objSetSpeed(objIndex, 4)
			objMove(objIndex, 2, 1)
			objSetVisible(objIndex, false)
		end}
		objWaitFor(48)
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 7)
		end}
		for i=1,31 do
			changeBackgroundPalette{func=4, color=7, intensity=3}
		end
		objWaitFor(48)
		objScript{objIndex=30, cb=|objIndex|do
			objSetPos(objIndex, 85, 17)
			repeat
				objAction(objIndex, 50, false)
				sleep(1/15)
				objAction(objIndex, 50, true)
				sleep(1/15)
			until false
		end}
		sleep(2/4)
		fadeOut(8)
		if not mapFlagGet(295) then goto _0a1d4e end
	end
	--_0a1d12
	showPortraitForCharacter(12)
	mapFlagSet(454, true)
	setMap{mapIndex=212, zUpper=true, dir=0, pos={0x59, 0x1e}, noFadeIn=true, async=true}

	-- without the wrapping do/end block, the `goto _0a1d4e` jumping over this will complain
	do
		-- error in generation:
		--error'table: 0x7c0044a3dff0'
		-- manually inserted:
		-- technically they are each delayed by one more `goto` than the last, but all run the same loop
		-- TODO I might regret writing it this way if I realize the goto's have yields in them...
		local _0a1d1e = |objIndex|do
			while true do
				objMove(objIndex, 1, 1)
			end
		end
		objScript{objIndex=16, cb=_0a1d1e}
		objScript{objIndex=17, cb=_0a1d1e}
		objScript{objIndex=18, cb=_0a1d1e}
		objScript{objIndex=19, cb=_0a1d1e}
	end

	tintColors{fixed=7, first=4, last=119}
	for i=1,2 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
	end
	fadeIn()
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 1)
	end}
	sleep(88/4)
	for i=1,29 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
	end
	sleep(1)
	fadeOut()
	mapFlagSet(454, false)
::_0a1d4e::
	waitForFade()
	objWaitFor(48)
	_0ac97c()	-- above
	syncSPC(7)
	cutscene("ending character 80")
	if mapFlagGet(763) then
		showPortraitForCharacter(11)
		setMap{mapIndex=261, zUpper=true, dir=0, pos={0x0c, 0x1d}, noFadeIn=true, async=true}
		changeMapPalette(14, 19)
		tintColors{fixed=7, first=4, last=255}
		createObj(11)
		objSetVisible(11, true)
		createObj(6)
		objSetVisible(6, true)
		createObj(4)
		objSetVisible(4, true)
		objScript{objIndex=6, cb=|objIndex|do
			objSetPos(objIndex, 19, 20)
			objSetSpeed(objIndex, 3)
		end}
		objScript{objIndex=4, cb=|objIndex|do
			objSetPos(objIndex, 19, 20)
			objSetSpeed(objIndex, 3)
		end}
		objScript{objIndex=11, block=true, cb=|objIndex|do
			objSetPos(objIndex, 19, 20)
			objSetSpeed(objIndex, 3)
		end}
		_0ac819()	-- above
		fadeIn()
		objScript{objIndex=6, cb=|objIndex|do
			objMove(objIndex, 2, 3)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMove(objIndex, 3, 6)
			sleep(8/15)
			objAction(objIndex, 35, true)
		end}
		sleep(1/2)
		objScript{objIndex=11, cb=|objIndex|do
			objMove(objIndex, 2, 3)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 2, 1)
			sleep(10/15)
			objAction(objIndex, 35, true)
		end}
		sleep(1/2)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 3)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMove(objIndex, 3, 4)
			objAction(objIndex, 31, false)
			sleep(3/15)
			objSetDir(objIndex, 3)
			sleep(6/15)
			objSetDir(objIndex, 1)
		end}
		sleep(3/4)
		objWaitFor(11)
		objScript{objIndex=11, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
			sleep(4/15)
			objSetDir(objIndex, 0)
		end}
		dialog("[GAU]: [GAU] find short cut! [SLEEP 8][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		objScript{objIndex=11, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 1)
			objAction(objIndex, 9, true)
			sleep(8/15)
			objDisableAnimation(objIndex)
			changeLayerPriority(2)
			objJump(objIndex)
			objMove(objIndex, 1, 1)
			objAction(objIndex, 9, true)
			sleep(8/15)
			objAction(objIndex, 9, false)
		end}
		shakeScreen(242)
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 8)
			objMove(objIndex, 2, 8)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 8)
			objSetSpeed(objIndex, 1)
			objMoveDiag(objIndex, 7)
		end}
		objScript{objIndex=17, cb=|objIndex|do
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 8)
			objJumpHigh(objIndex)
			objMove(objIndex, 2, 4)
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 8)
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 7)
			objMoveDiag(objIndex, 7)
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 7)
			objMoveDiag(objIndex, 7)
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 8)
			objJump(objIndex)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
		end}
		objScript{objIndex=18, cb=|objIndex|do
			objJumpHigh(objIndex)
			objMove(objIndex, 2, 4)
			objSetSpeed(objIndex, 2)
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 7)
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 7)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 2)
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 6)
			objJumpHigh(objIndex)
			objMove(objIndex, 2, 5)
			objMoveDiag(objIndex, 7)
			objMoveDiag(objIndex, 7)
			objMoveDiag(objIndex, 7)
			objJumpHigh(objIndex)
			objMove(objIndex, 3, 2)
		end}
		objScript{objIndex=19, cb=|objIndex|do
			objJump(objIndex)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 9)
			objMoveDiag(objIndex, 9)
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 7)
			objMoveDiag(objIndex, 7)
			objJumpHigh(objIndex)
			objMove(objIndex, 2, 4)
			objJump(objIndex)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 7)
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 8)
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 7)
			objMoveDiag(objIndex, 7)
			objMove(objIndex, 2, 1)
		end}
		local _0a1e32=|objIndex|do
			objJumpHigh(objIndex)
			objMove(objIndex, 2, 4)
			objJump(objIndex)
			objMoveDiag(objIndex, 8)
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 7)
			objMoveDiag(objIndex, 7)
			objJump(objIndex)
			objMoveDiag(objIndex, 8)
			objJumpHigh(objIndex)
			objMove(objIndex, 2, 8)
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 7)
			objMoveDiag(objIndex, 7)
			objJumpHigh(objIndex)
			objMove(objIndex, 2, 4)
			objJump(objIndex)
			objMoveDiag(objIndex, 3)
		end
		objScript{objIndex=16, cb=_0a1e32}
		objScript{objIndex=11, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			return _0a1e32(objIndex)
		end}
		objWaitFor(48)
		sleep(1)
		local _0a1e53=|objIndex|do
			objMove(objIndex, 2, 3)
			objAction(objIndex, 31, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
		end
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetPos(objIndex, 18, 49)
			return _0a1e53(objIndex)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetPos(objIndex, 17, 48)
			return _0a1e53(objIndex)
		end}
		objScript{objIndex=11, block=true, cb=|objIndex|do
			objAction(objIndex, 23, false)
			sleep(6/15)
			objJumpHigh(objIndex)
			objSetDir(objIndex, 0)
			objAction(objIndex, 23, false)
			sleep(8/15)
			objJumpHigh(objIndex)
			objSetDir(objIndex, 0)
			objAction(objIndex, 23, false)
			sleep(8/15)
		end}
		dialog("[GAU]: [GAU] find short cut! [SLEEP 8][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		sleep(1)
		objScript{objIndex=11, block=true, cb=|objIndex|do
			objEnableAnimation(objIndex)
			objMoveDiag(objIndex, 5)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
			changeLayerPriority(2)
		end}
		objScript{objIndex=11, block=true, cb=|objIndex|do
			objAction(objIndex, 9, false)
			sleep(2/15)
			objAction(objIndex, 22, false)
		end}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objDisableAnimation(objIndex)
			objAction(objIndex, 31, false)
			objJump(objIndex)
			objMove(objIndex, 2, 1)
		end}
		local _0a1e94=|objIndex|do
			objJumpHigh(objIndex)
			objMove(objIndex, 2, 2)
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 7)
			objJumpHigh(objIndex)
			objMove(objIndex, 2, 2)
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 8)
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 8)
		end
		objScript{objIndex=6, cb=_0a1e94}
		objScript{objIndex=19, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			return _0a1e94(objIndex)
		end}
		sleep(2)
		objScript{objIndex=11, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 2)
			objAction(objIndex, 9, false)
			sleep(4/15)
			objAction(objIndex, 15, false)
			objJump(objIndex)
			objMoveDiag(objIndex, 2)
			objAction(objIndex, 9, false)
		end}
		local _0a1eb3=|objIndex|do
			objJump(objIndex)
			objMove(objIndex, 2, 2)
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 9)
			objMoveDiag(objIndex, 9)
			objJump(objIndex)
			objMoveDiag(objIndex, 9)
		end
		objScript{objIndex=11, cb=_0a1eb3}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			return _0a1eb3(objIndex)
		end}
		sleep(1/4)
		fadeOut(8)
		waitForFade()
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objEnableAnimation(objIndex)
			changeLayerPriority(0)
		end}
		objScript{objIndex=11, block=true, cb=|objIndex|do
			objEnableAnimation(objIndex)
		end}
		if not mapFlagGet(295) then goto _0a1f0b end
	end
	--_0a1ed5
	showPortraitForCharacter(11)
	mapFlagSet(454, true)
	setMap{mapIndex=213, zUpper=true, dir=0, pos={0x1a, 0x14}, noFadeIn=true, async=true}

	-- without the wrapping do/end block, the `goto _0a1f0b ` jumping over this will complain
	do
		--error'table: 0x7c0044ab8bf8'
		local _0a1ee1 = |objIndex|do
			while true do
				objMove(objIndex, 3, 1)
			end
		end
		objScript{objIndex=16, cb=_0a1ee1}
		objScript{objIndex=17, cb=_0a1ee1}
		objScript{objIndex=18, cb=_0a1ee1}
		objScript{objIndex=19, cb=_0a1ee1}
	end

	tintColors{fixed=7, first=4, last=119}
	for i=1,2 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
	end
	fadeIn()
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 1)
	end}
	sleep(104/4)
	fadeOut()
	mapFlagSet(454, false)
::_0a1f0b::
	waitForFade()
	objWaitFor(48)
	_0ac97c()	-- above
	syncSPC(8)
	cutscene("ending character 100")
	setMap{mapIndex=260, zUpper=true, dir=0, pos={0x08, 0x0a}, noFadeIn=true, async=true}
	changeMapPalette(14, 8)
	tintColors{fixed=7, first=4, last=255}
	createObj(6)
	objSetVisible(6, true)
	createObj(9)
	objSetVisible(9, true)
	createObj(4)
	objSetVisible(4, true)
	objScript{objIndex=4, cb=|objIndex|do
		objSetPos(objIndex, 0, 8)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=9, cb=|objIndex|do
		objSetPos(objIndex, 0, 8)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetPos(objIndex, 0, 8)
		objSetSpeed(objIndex, 3)
	end}
	if mapFlagGet(753) then
		createObj(1)
		objSetVisible(1, true)
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objSetPos(objIndex, 0, 8)
			objSetSpeed(objIndex, 3)
		end}
		objScript{objIndex=1, cb=|objIndex|do
			sleep(48/15)
			objMove(objIndex, 1, 5)
			objJump(objIndex)
			objMoveDiag(objIndex, 5)
			objMove(objIndex, 1, 4)
			sleep(1/15)
			objAction(objIndex, 35, false)
		end}
	end
	--_0a1f61
	_0ac819()	-- above
	fadeIn()
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 1, 5)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 6)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 8)
	end}
	sleep(8/4)
	objScript{objIndex=4, cb=|objIndex|do
		objMove(objIndex, 1, 5)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 6)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 2)
	end}
	sleep(10/4)
	objScript{objIndex=9, cb=|objIndex|do
		objMove(objIndex, 1, 5)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 6)
		objMove(objIndex, 1, 3)
		sleep(5/15)
		objAction(objIndex, 9, false)
	end}
	sleep(10/4)
	objScript{objIndex=6, cb=|objIndex|do
		objMove(objIndex, 1, 5)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 31, false)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	sleep(3/4)
	createObj(16)
	sortObjects()
	objSetVisible(16, true)
	objWaitFor(6)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 15, false)
		sleep(3/15)
		objAction(objIndex, 10, false)
	end}
	sleep(1/2)
	dialog("\nCome on!\nThis floor's about to break apart! [SLEEP 10][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	for i=1,3 do
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 21, true)
		end}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
	end
	sleep(1/4)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 3)
		sleep(4/15)
		objAction(objIndex, 9, false)
	end}
	sleep(1/2)
	deleteObj(16)
	sleep(3/4)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(4/15)
		objAction(objIndex, 35, true)
	end}
	sleep(3/4)
	objScript{objIndex=6, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objSetDir(objIndex, 2)
		objAction(objIndex, 31, false)
	end}
	shakeScreen(242)
	setMapLayer{layer=1, x=0, y=7, w=2, h=3, data={0, 0, 0, 0, 0, 0}}
	setMapLayer{layer=2, x=0, y=7, w=2, h=3, data={162, 163, 178, 179, 23, 24}}
	refreshMapLayerChanges()
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=-8}
	sleep(1/2)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
	shakeScreen(242)
	setMapLayer{layer=1, x=2, y=7, w=2, h=4, data={0, 0, 0, 0, 0, 0, 0, 0}}
	setMapLayer{layer=2, x=2, y=6, w=2, h=4, data={0, 178, 162, 163, 178, 179, 23, 24}}
	refreshMapLayerChanges()
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=-8}
	sleep(1/2)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(3/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 32, false)
	end}
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
	shakeScreen(242)
	setMapLayer{layer=1, x=4, y=7, w=2, h=3, data={0, 0, 0, 0, 0, 0}}
	setMapLayer{layer=2, x=4, y=4, w=2, h=3, data={162, 163, 178, 179, 23, 24}}
	refreshMapLayerChanges()
	objScript{objIndex=6, cb=|objIndex|do
		objAction(objIndex, 9, true)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 2)
		objAction(objIndex, 15, true)
		objJump(objIndex)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objAction(objIndex, 23, false)
	end}
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=-8}
	sleep(1)
	if mapFlagGet(753) then
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
			sleep(6/15)
			objMove(objIndex, 3, 4)
			objDisableAnimation(objIndex)
			objAction(objIndex, 40, false)
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 2)
		end}
		sleep(6/4)
		scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
		dialog("\n[CELES]: [LOCKE]!! [SLEEP 10][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		sleep(1/4)
		dialog("\n[LOCKE]: I will not let go…\n[PAUSE]…I promise! [SLEEP 10][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		sleep(1)
		local _0a206a=|objIndex|do
			objMoveDiag(objIndex, 0)
			objSetSpeed(objIndex, 1)
			objAction(objIndex, 9, false)
			objMove(objIndex, 1, 1)
			objEnableAnimation(objIndex)
			sleep(8/15)
			objSetDir(objIndex, 3)
		end
		objScript{objIndex=1, cb=|objIndex|do
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 3)
			objAction(objIndex, 15, false)
			return _0a206a(objIndex)
		end}
		if not mapFlagGet(295) then goto _0a2092 end
	end
	--_0a2079
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(6/15)
		objMove(objIndex, 3, 4)
		objDisableAnimation(objIndex)
		objAction(objIndex, 40, false)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	sleep(6/4)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
	dialog("[SETZER]: Don't fall!\nRemember, you promised me you'd do your “Maria” act again! [SLEEP 8][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	sleep(1)
	objScript{objIndex=9, cb=_0a206a}
::_0a2092::
	objScript{objIndex=6, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objAction(objIndex, 40, false)
	end}
	sleep(1)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 9, true)
	end}
	sleep(1/2)
	local _0a20a8=|objIndex|do
		sleep(4/15)
		objAction(objIndex, 15, false)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objAction(objIndex, 34, false)
	end
	if mapFlagGet(753) then
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
			return _0a20a8(objIndex)
		end}
		dialog("\nYou almost ate it trying to pick up that silly trinket! [SLEEP 12][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		if not mapFlagGet(295) then goto _0a20c3 end
	end
	--_0a20bb
	objScript{objIndex=9, block=true, cb=_0a20a8}
	dialog("\n[SETZER]: What a woman!\nYour life is hanging by a bandana! [SLEEP 10][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
::_0a20c3::
	sleep(1)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 4)
	end}
	if mapFlagGet(753) then
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
			sleep(6/15)
			objAction(objIndex, 32, false)
		end}
		sleep(1/2)
		shakeScreen(243)
		objScript{objIndex=9, cb=|objIndex|do
			sleep(4/15)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 3)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 8)
		end}
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
			sleep(10/15)
			objSetDir(objIndex, 3)
			sleep(4/15)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 3, 1)
			objAction(objIndex, 32, false)
			sleep(4/15)
			objAction(objIndex, 35, true)
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 3)
		end}
		objScript{objIndex=1, cb=|objIndex|do
			objMoveDiag(objIndex, 1)
			objMove(objIndex, 1, 4)
			objAction(objIndex, 9, true)
			sleep(2/15)
			objAction(objIndex, 25, false)
			objSetSpeed(objIndex, 2)
			objJumpHigh(objIndex)
			objMove(objIndex, 1, 2)
			objEnableAnimation(objIndex)
			objAction(objIndex, 9, true)
			sleep(3/15)
			objSetSpeed(objIndex, 3)
			objSetDir(objIndex, 1)
			sleep(12/15)
			objMove(objIndex, 1, 6)
		end}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objAction(objIndex, 11, false)
			objMoveDiag(objIndex, 1)
			objMove(objIndex, 1, 4)
			objAction(objIndex, 9, false)
			sleep(2/15)
			objAction(objIndex, 11, false)
			objSetSpeed(objIndex, 2)
			objJumpHigh(objIndex)
			objMove(objIndex, 1, 2)
			objEnableAnimation(objIndex)
			objAction(objIndex, 9, true)
			sleep(3/15)
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 0)
			objSetDir(objIndex, 3)
			sleep(4/15)
			objMove(objIndex, 1, 6)
		end}
		sleep(3/4)
		if not mapFlagGet(295) then goto _0a2154 end
	end
	--_0a2127
	shakeScreen(243)
	sleep(1/4)
	objScript{objIndex=9, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 5)
	end}
	sleep(1)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(8/15)
		objAction(objIndex, 34, true)
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
	end}
	dialog("[CELES]: This is my good luck charm… [PAUSE]When I found this, my life took a turn for the better… [SLEEP 12][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 3)
		objAction(objIndex, 35, false)
	end}
	dialog("[CELES]: [LOCKE]…\nPromise me someday you'll look after me again?! [SLEEP 12][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=6, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 5)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 3)
	end}
	sleep(1)
::_0a2154::
	fadeOut(4)
	waitForFade()
	_0ac97c()	-- above
	syncSPC(9)
	cutscene("ending character 90")
	showPortraitForCharacter(0)
	setMap{mapIndex=268, zUpper=true, dir=0, pos={0x1c, 0x20}, noFadeIn=true, async=true}
	changeMapPalette(14, 8)
	tintColors{fixed=7, first=4, last=255}
	createObj(6)
	createObj(9)
	createObj(4)
	objSetVisible(4, true)
	objSetVisible(9, true)
	objSetVisible(6, true)
	objScript{objIndex=4, cb=|objIndex|do
		objSetPos(objIndex, 0, 0)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=9, cb=|objIndex|do
		objSetPos(objIndex, 0, 0)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetPos(objIndex, 0, 0)
		objSetSpeed(objIndex, 3)
	end}
	_0ac819()	-- above
	objSetSolid(16, false)
	fadeIn()
	createObj(16)
	objSetVisible(16, true)
	sortObjects()
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 5)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 5)
		objAction(objIndex, 31, false)
		sleep(6/15)
		objSetDir(objIndex, 2)
		sleep(6/15)
		objAction(objIndex, 32, false)
	end}
	sleep(1/2)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 7)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetPos(objIndex, 31, 27)
		objMove(objIndex, 2, 5)
		objMove(objIndex, 3, 5)
		objMoveDiag(objIndex, 9)
		objMove(objIndex, 3, 8)
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	objScript{objIndex=6, cb=|objIndex|do
		objSetPos(objIndex, 31, 27)
		objMove(objIndex, 2, 5)
		objMove(objIndex, 3, 8)
		objMoveDiag(objIndex, 9)
		objMove(objIndex, 3, 4)
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetPos(objIndex, 31, 27)
		objMove(objIndex, 2, 5)
		objMove(objIndex, 3, 8)
		objMoveDiag(objIndex, 9)
		objMove(objIndex, 3, 1)
	end}
	objWaitFor(48)
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	sleep(1/2)
	createObj(17)
	objSetVisible(17, true)
	sortObjects()
	objSetSolid(17, false)
	sleep(1/2)
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 2, 1)
		sleep(3/15)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 4)
		objSetSpeed(objIndex, 0)
		repeat
			objMove(objIndex, 0, 1)
			objMove(objIndex, 2, 1)
		until false
	end}
	sleep(2)
	objWaitFor(48)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=9, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	dialog("\n[TERRA]: Father……? [SLEEP 10][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	dialog("MADUIN: [TERRA]…we must part now. We Espers will disappear from this world…\nforever. [SLEEP 16][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	dialog("MADUIN: But if the human part of you is very strongly attached to something or someone… [SLEEP 16][KEYPRESS][CLEAR]\nYou will probably be able to remain in this world as a human being… [SLEEP 16][KEYPRESS][END]\n", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	deleteObj(17)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 18, 28)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetPos(objIndex, 18, 27)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetPos(objIndex, 18, 26)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 2)
	end}
	sleep(1/2)
	objScript{objIndex=4, cb=|objIndex|do
		objMove(objIndex, 3, 8)
	end}
	sleep(1/4)
	objScript{objIndex=9, cb=|objIndex|do
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 8)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objMove(objIndex, 3, 8)
	end}
	sleep(8/4)
	for i=1,3 do
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 21, false)
		end}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
	end
	sleep(8/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(16/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 2)
	end}
	fadeOut(8)
	waitForFade()
	-- redundant?
	--if not mapFlagGet(295) then goto _0a226f end
	--::_0a226f::
	_0ac97c()	-- above
	syncSPC(10)
	cutscene("ending character 110")
	if not mapFlagGet(760) then
		--_0a240e
		showPortraitForCharacter(8)
		mapFlagSet(454, true)
		setMap{mapIndex=182, zUpper=true, dir=0, pos={0x26, 0x1b}, noFadeIn=true, async=true}
		deleteObj(21)

		--error'table: 0x7c0044b58520'
		local _0a241c = |objIndex|do
			while true do
				objMove(objIndex, 3, 1)
			end
		end
		objScript{objIndex=16, cb=_0a241c}
		objScript{objIndex=17, cb=_0a241c}
		objScript{objIndex=18, cb=_0a241c}
		objScript{objIndex=19, cb=_0a241c}

		tintColors{fixed=7, first=4, last=119}
		for i=1,4 do
			changeBackgroundPalette{func=4, color=7, intensity=3}
		end
		fadeIn()
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 0)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 4)
		end}
		sleep(110/4)
		fadeOut()
		mapFlagSet(454, false)
		return _0a2446()	-- next func
	end

	showPortraitForCharacter(8)
	setMap{mapIndex=410, zUpper=true, dir=0, pos={0x24, 0x2b}, noFadeIn=true, async=true}
	tintColors{fixed=7, first=4, last=255}
	createObj(8)
	objSetVisible(8, true)
	_0ac819()	-- above
	if mapFlagGet(759) then
		createObj(7)
		objSetVisible(7, true)
		objScript{objIndex=7, cb=|objIndex|do
			objSetPos(objIndex, 36, 38)
			objSetDir(objIndex, 2)
			objSetSpeed(objIndex, 1)
		end}
		objScript{objIndex=8, block=true, cb=|objIndex|do
			objSetPos(objIndex, 36, 39)
			objSetDir(objIndex, 2)
			objSetSpeed(objIndex, 1)
		end}
		fadeIn()
		objScript{objIndex=8, cb=|objIndex|do
			objMove(objIndex, 2, 4)
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=7, cb=|objIndex|do
			objMove(objIndex, 2, 3)
			objSetSpeed(objIndex, 0)
			objMove(objIndex, 2, 1)
			repeat
				objAction(objIndex, 0, false)
				sleep(1/15)
				objAction(objIndex, 1, false)
				sleep(1/15)
			until false
		end}
		sleep(2)
		objScript{objIndex=7, block=true, cb=|objIndex|do
			objAction(objIndex, 9, false)
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 0, 3)
			objEnableAnimation(objIndex)
		end}
		objScript{objIndex=8, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
			sleep(2/15)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 3)
			objAction(objIndex, 23, false)
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 1)
		end}
		objScript{objIndex=7, block=true, cb=|objIndex|do
			objAction(objIndex, 9, true)
		end}
		dialog("\n[RELM]: Grandpa!\nStop goofing around!! [SLEEP 10][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		objScript{objIndex=8, block=true, cb=|objIndex|do
			objEnableAnimation(objIndex)
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 1)
			sleep(3/15)
			objAction(objIndex, 9, true)
		end}
		sleep(3/4)
		objScript{objIndex=7, block=true, cb=|objIndex|do
			objJump(objIndex)
			objSetDir(objIndex, 2)
			objAction(objIndex, 22, false)
			objAction(objIndex, 32, false)
		end}
		objScript{objIndex=8, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
		end}
		dialog("[STRAGO]: Sorry, dear…\n[RELM]: If I hear even a peep out of you, I'm gonna draw your portrait! [SLEEP 10][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		objScript{objIndex=7, cb=|objIndex|do
			objJump(objIndex)
			objAction(objIndex, 31, false)
			objMove(objIndex, 0, 1)
			repeat
				objSetDir(objIndex, 2)
				sleep(1/15)
				objAction(objIndex, 31, false)
				sleep(1/15)
			until false
		end}
		dialog("\n[STRAGO]: No!\nAnything but that! [SLEEP 8][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		objScript{objIndex=8, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 1)
			objAction(objIndex, 9, true)
			sleep(8/15)
			objAction(objIndex, 32, false)
		end}
		objScript{objIndex=7, block=true, cb=|objIndex|do
			objJump(objIndex)
			objSetDir(objIndex, 2)
		end}
		local _0a2312=|objIndex|do
			sleep(13/15)
			objSetSpeed(objIndex, 1)
			repeat
				objMove(objIndex, 2, 1)
				sleep(10/15)
			until false
		end
		objScript{objIndex=8, cb=_0a2312}
		objScript{objIndex=7, cb=_0a2312}
		dialog("[RELM]: … [PAUSE] …but you know…\nJust once I'd really like to do a portrait of you…on canvas, of course! [SLEEP 10][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		sleep(1/4)
		dialog("\n[STRAGO]: [RELM]!\nHow can you be thinking about pictures at a time like this?! [SLEEP 8][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		sleep(1/2)
		if not mapFlagGet(295) then goto _0a23e5 end
	end
	--_0a232e
	createObj(9)
	objSetVisible(9, true)
	createObj(6)
	objSetVisible(6, true)
	createObj(4)
	objSetVisible(4, true)
	objScript{objIndex=6, cb=|objIndex|do
		objSetPos(objIndex, 36, 36)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=9, cb=|objIndex|do
		objSetPos(objIndex, 36, 36)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetPos(objIndex, 36, 36)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetPos(objIndex, 36, 36)
	end}
	fadeIn()
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
	end}

	-- without the wrapping do/end block, the `goto _0a1f0b ` jumping over this will complain
	do
		local _0a235d=|objIndex|do
			sleep(36/15)
			objMove(objIndex, 2, 3)
			objSetSpeed(objIndex, 2)
			objJump(objIndex)
			objMoveDiag(objIndex, 1)
			objMove(objIndex, 2, 1)
			objJump(objIndex)
			objMoveDiag(objIndex, 2)
			objSetSpeed(objIndex, 3)
			objAction(objIndex, 35, true)
			sleep(40/15)
			objMove(objIndex, 2, 3)
			objSetVisible(objIndex, false)
		end
		objScript{objIndex=6, cb=_0a235d}
		_0a23ec()	-- above
		dialog("\n[RELM]: I won't be done in by an older woman! [SLEEP 8][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		sleep(1/2)
		objScript{objIndex=4, cb=_0a235d}
		_0a23ec()	-- above
		dialog("\n[RELM]: Wait a minute,\nlover boy! [SLEEP 8][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		sleep(1/2)
		objScript{objIndex=9, cb=_0a235d}
	end

	_0a23ec()	-- above
	dialog("\n[RELM]: You can't just throw me aside! [SLEEP 8][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=8, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		changeLayerPriority(2)
		repeat
			objJump(objIndex)
			objSetDir(objIndex, 2)
			objAction(objIndex, 25, false)
			sleep(8/15)
		until false
	end}
	dialog("\n[RELM]: How about a nice portrait for you, hmm?! [SLEEP 8][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	objSetVisible(6, true)
	objScript{objIndex=6, cb=|objIndex|do
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 5)
	end}
	sleep(1/2)
	objSetVisible(4, true)
	objScript{objIndex=4, cb=|objIndex|do
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 4)
	end}
	sleep(1/2)
	objSetVisible(9, true)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		changeLayerPriority(0)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 6)
		objSetVisible(objIndex, false)
	end}
	sleep(6/60)

	-- without the wrapping do/end block, the `goto _0a1f0b ` jumping over this will complain
	do
		local _0a23cc=|objIndex|do
			sleep(1/15)
			objMove(objIndex, 2, 1)
			objAction(objIndex, 40, false)
			objEnableAnimation(objIndex)
		end
		local _0a23c9=|objIndex|do
			objSetSpeed(objIndex, 3)
			objAction(objIndex, 11, false)
			objMoveDiag(objIndex, 0)
			return _0a23cc(objIndex)
		end
		objScript{objIndex=6, cb=_0a23c9}
		sleep(6/60)
		objScript{objIndex=4, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objAction(objIndex, 11, false)
			objMoveDiag(objIndex, 3)
			return _0a23cc(objIndex)
		end}
		sleep(6/60)
		objScript{objIndex=9, cb=_0a23c9}
	end

	objWaitFor(8)
::_0a23e5::
	fadeOut()
	if mapFlagGet(295) then
		return _0a23ec()	-- above
	end
	return _0a2446()	-- next func
end

_0a2446=||do
	waitForFade()
	objWaitFor(48)
	_0ac97c()	-- above
	syncSPC(11)
	cutscene("ending character 40")
	if mapFlagGet(755) then
		showPortraitForCharacter(3)
		setMap{mapIndex=261, zUpper=true, dir=0, pos={0x35, 0x2a}, noFadeIn=true, async=true}
		tintColors{fixed=7, first=4, last=255}
		createObj(3)
		objSetVisible(3, true)
		createObj(6)
		objSetVisible(6, true)
		createObj(4)
		objSetVisible(4, true)
		createObj(9)
		objSetVisible(9, true)
		_0ac819()	-- above
		objSetSolid(20, false)
		local _0a247b=|objIndex|do
			objSetPos(objIndex, 57, 45)
			objSetSpeed(objIndex, 3)
		end
		objScript{objIndex=6, cb=_0a247b}
		objScript{objIndex=4, cb=_0a247b}
		objScript{objIndex=9, cb=_0a247b}
		objScript{objIndex=3, block=true, cb=_0a247b}
		fadeIn()
		local _0a2492=|objIndex|do
			objMove(objIndex, 0, 1)
			objMoveDiag(objIndex, 11)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMove(objIndex, 3, 6)
			objMove(objIndex, 0, 4)
			objSetVisible(objIndex, false)
		end
		objScript{objIndex=6, cb=_0a2492}
		sleep(1/4)
		objScript{objIndex=4, cb=_0a2492}
		sleep(1/4)
		objScript{objIndex=9, cb=_0a2492}
		sleep(3/4)
		setMapLayer{layer=1, x=47, y=36, w=3, h=2, data={8, 9, 10, 24, 25, 26}, refresh=true}
		objScript{objIndex=20, cb=|objIndex|do
			objMove(objIndex, 0, 1)
			objMoveDiag(objIndex, 11)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMove(objIndex, 3, 5)
		end}
		sleep(1/4)
		objScript{objIndex=3, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 1)
			objMoveDiag(objIndex, 11)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMove(objIndex, 3, 1)
			objAction(objIndex, 34, false)
			sleep(10/15)
			objMove(objIndex, 0, 7)
			objMove(objIndex, 1, 1)
		end}
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 5)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 0, 1)
		end}
		objScript{objIndex=20, cb=|objIndex|do
			objMove(objIndex, 1, 1)
			sleep(4/15)
			objMove(objIndex, 1, 3)
			objMove(objIndex, 0, 7)
			objSetDir(objIndex, 1)
			repeat
				objAction(objIndex, 6, true)
				sleep(1/15)
				objAction(objIndex, 7, true)
				sleep(1/15)
			until false
		end}
		sleep(4/4)
		objScript{objIndex=3, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
			sleep(8/15)
			objAction(objIndex, 34, false)
			sleep(4/15)
			objSetDir(objIndex, 2)
		end}
		for i=1,3 do
			objScript{objIndex=3, block=true, cb=|objIndex|do
				objAction(objIndex, 35, true)
			end}
			sleep(1/4)
			objScript{objIndex=3, block=true, cb=|objIndex|do
				objAction(objIndex, 35, false)
			end}
			sleep(1/4)
		end
		objWaitFor(48)
		objScript{objIndex=3, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 0)
		end}
		sleep(1/4)
		objScript{objIndex=3, block=true, cb=|objIndex|do
			objAction(objIndex, 9, false)
			sleep(2/15)
			objAction(objIndex, 22, false)
		end}
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 1)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 2, 1)
		end}
		sleep(1/4)
		objScript{objIndex=3, block=true, cb=|objIndex|do
			objAction(objIndex, 26, false)
			sleep(4/15)
			objAction(objIndex, 25, false)
		end}
		dialog("\n[SHADOW]: Interceptor!\nGet going! [SLEEP 8][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		objScript{objIndex=3, block=true, cb=|objIndex|do
			objAction(objIndex, 34, true)
		end}
		sleep(1/4)
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objEnableAnimation(objIndex)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
			sleep(10/15)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 2)
		end}
		sleep(1)
		objScript{objIndex=3, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(8/15)
			objAction(objIndex, 9, true)
		end}
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 0)
			objMove(objIndex, 0, 1)
		end}
		sleep(1/2)
		dialog("\n[SHADOW]: Stay well… [SLEEP 8][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		sleep(1)
		objScript{objIndex=3, cb=|objIndex|do
			objSetDir(objIndex, 2)
			sleep(10/15)
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMove(objIndex, 0, 8)
			objSetDir(objIndex, 3)
			sleep(12/15)
			objAction(objIndex, 34, false)
			objDisableAnimation(objIndex)
			sleep(13/15)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 1, 1)
			objAction(objIndex, 9, false)
			objEnableAnimation(objIndex)
		end}
		objScript{objIndex=48, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 8)
			objMove(objIndex, 0, 2)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 0, 1)
		end}
		objWaitFor(3)
		dialog("[SHADOW]: Baram!\nI'm going to stop running.\nI'm going to begin all over again… [SLEEP 12][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		shakeScreen(249)
		sleep(3/4)
		shakeScreen(250)
		sleep(3/4)
		shakeScreen(251)
		sleep(1/2)
		fadeOut(8)
		waitForFade()
		shakeScreen(248)
		if not mapFlagGet(295) then goto _0a25b8 end
	end
	--_0a257a
	showPortraitForCharacter(3)
	mapFlagSet(454, true)
	setMap{mapIndex=182, zUpper=true, dir=0, pos={0x26, 0x1b}, noFadeIn=true, async=true}
	deleteObj(21)

	do
		local _0a2588 = |objIndex|do
			while true do
				objMove(objIndex, 3, 1)
			end
		end
		objScript{objIndex=16, cb=_0a2588}
		objScript{objIndex=17, cb=_0a2588}
		objScript{objIndex=18, cb=_0a2588}
		objScript{objIndex=19, cb=_0a2588}
	end

	tintColors{fixed=7, first=4, last=119}
	for i=1,4 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
	end
	fadeIn()
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 6)
	end}
	sleep(116/4)
	for i=1,29 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
	end
	sleep(2)
	fadeOut()
	mapFlagSet(454, false)
::_0a25b8::
	waitForFade()
	objWaitFor(48)
	_0ac97c()	-- above
	syncSPC(12)
	cutscene("ending character 120")
	if mapFlagGet(759) then
		showPortraitForCharacter(7)
		setMap{mapIndex=261, zUpper=true, dir=0, pos={0x0b, 0x13}, noFadeIn=true, async=true}
		changeMapPalette(14, 12)
		tintColors{fixed=7, first=4, last=255}
		createObj(7)
		objSetVisible(7, true)
		createObj(8)
		objSetVisible(8, true)
		local _0a25e2=|objIndex|do
			objSetPos(objIndex, 7, 23)
			objSetSpeed(objIndex, 3)
		end
		objScript{objIndex=8, cb=_0a25e2}
		objScript{objIndex=7, block=true, cb=_0a25e2}
		objSetSolid(7, false)
		objSetSolid(8, false)
		objSetSolid(26, false)
		objSetSolid(27, false)
		fadeIn()
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 0, 2)
		end}
		objScript{objIndex=7, cb=|objIndex|do
			objMove(objIndex, 0, 6)
			objMove(objIndex, 1, 7)
			objMove(objIndex, 0, 1)
			objAction(objIndex, 27, false)
		end}
		sleep(1/2)
		objScript{objIndex=8, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 6)
			objMove(objIndex, 1, 3)
		end}
		sleep(3/4)
		objScript{objIndex=7, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
			sleep(8/15)
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 2)
		end}
		for i=1,4 do
			objScript{objIndex=7, block=true, cb=|objIndex|do
				objJumpHigh(objIndex)
				objSetDir(objIndex, 0)
				objAction(objIndex, 27, false)
			end}
			sleep(1/2)
		end
		objScript{objIndex=21, cb=|objIndex|do
			objMoveDiag(objIndex, 11)
			objMoveDiag(objIndex, 11)
			objMoveDiag(objIndex, 3)
		end}
		sleep(1/2)
		objScript{objIndex=7, block=true, cb=|objIndex|do
			objAction(objIndex, 24, false)
		end}
		objWaitFor(48)
		dialog("\n[STRAGO]: No…NO!!!!\nA “kid” like me doesn't know the meaning of defeat! [SLEEP 10][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		sleep(1)
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 7)
		end}
		objScript{objIndex=7, block=true, cb=|objIndex|do
			objAction(objIndex, 9, false)
			sleep(4/15)
			objAction(objIndex, 23, false)
			objJump(objIndex)
			objMove(objIndex, 0, 1)
			objAction(objIndex, 9, false)
			sleep(3/15)
			objAction(objIndex, 23, false)
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 11)
			objAction(objIndex, 23, false)
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 11)
			objJump(objIndex)
			objMoveDiag(objIndex, 3)
			objAction(objIndex, 9, false)
			sleep(6/15)
			objAction(objIndex, 9, true)
		end}
		objScript{objIndex=8, block=true, cb=|objIndex|do
			changeLayerPriority(2)
			objSetSpeed(objIndex, 2)
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 4)
			objJumpHigh(objIndex)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 0, 2)
		end}
		for i=1,2 do
			objScript{objIndex=7, block=true, cb=|objIndex|do
				objJumpHigh(objIndex)
				objSetDir(objIndex, 0)
				objAction(objIndex, 27, false)
			end}
			sleep(1/2)
		end
		objWaitFor(48)
		objScript{objIndex=7, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 3)
			objAction(objIndex, 25, false)
		end}
		dialog("\n[STRAGO]: Gotcha!! [SLEEP 8][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		objScript{objIndex=7, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 2, 3)
			objEnableAnimation(objIndex)
		end}
		objScript{objIndex=21, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 3)
		end}
		sleep(1)
		fadeOut()
		objScript{objIndex=8, block=true, cb=|objIndex|do
			changeLayerPriority(0)
		end}
		if not mapFlagGet(295) then goto _0a26b6 end
	end
	--_0a267f
	showPortraitForCharacter(7)
	mapFlagSet(454, true)
	setMap{mapIndex=182, zUpper=true, dir=0, pos={0x26, 0x1b}, noFadeIn=true, async=true}
	deleteObj(21)

	-- without the wrapping do/end block, the `goto _0a26b6` jumping over this will complain
	do
		--error'table: 0x7c0044b9e318'
		local _0a268d = |objIndex|do
			while true do
				objMove(objIndex, 3, 1)
			end
		end
		objScript{objIndex=16, cb=_0a268d}
		objScript{objIndex=17, cb=_0a268d}
		objScript{objIndex=18, cb=_0a268d}
		objScript{objIndex=19, cb=_0a268d}
	end

	tintColors{fixed=7, first=4, last=119}
	for i=1,6 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
	end
	fadeIn()
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 1)
	end}
	sleep(72/4)
	fadeOut()
	mapFlagSet(454, false)
::_0a26b6::
	waitForFade()
	objWaitFor(48)
	mapFlagSet(928, false)
	cutscene("ending character 74")
	setMap{mapIndex=3, zUpper=true, dir=0, pos={0x08, 0x08}, noFadeIn=true, async=true}
	mapFlagSet(704, false)
	playSong(84)
	mapFlagSet(460, true)
	sleep(2)
	_0af61a()	-- common
	charSetParty(0, 1)
	partySetActive(1)
	sortObjects()
	mapFlagSet(755, false)
	setMap{mapIndex=17, zUpper=true, dir=0, pos={0x0b, 0x08}, noFadeIn=true, async=true}
	setScreenLocked(true)
	changeMapPalette(14, 8)
	changeMapPalette(15, 26)
	changeBackgroundPalette{func=5, color=7, intensity=0, 96, 111}
	for i=1,7 do
		changeBackgroundPalette{func=1, color=7, intensity=3, 99, 99}
	end
	_0ac90b()	-- above
	createObj(19)
	objSetVisible(19, true)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
	_0ac9ed()	-- above
	objSetVisible(0, false)
	_0ac819()	-- above
	_0a375e()	-- above
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 3, 4)
		objMoveDiag(objIndex, 9)
		objMove(objIndex, 3, 2)
		sleep(10/15)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	if mapFlagGet(753) then
		objScript{objIndex=1, cb=|objIndex|do
			objSetPos(objIndex, 21, 7)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 3, 4)
		end}
	end
	--_0a2721
	if mapFlagGet(754) then
		objScript{objIndex=2, cb=|objIndex|do
			objSetPos(objIndex, 25, 7)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 3, 6)
		end}
	end
	--_0a272f
	objScript{objIndex=4, cb=|objIndex|do
		objSetPos(objIndex, 23, 9)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 8)
	end}
	if mapFlagGet(757) then
		objScript{objIndex=5, cb=|objIndex|do
			objSetPos(objIndex, 23, 8)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 3, 4)
			objMoveDiag(objIndex, 3)
		end}
	end
	--_0a2746
	objScript{objIndex=6, cb=|objIndex|do
		objSetPos(objIndex, 23, 8)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 7)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=9, cb=|objIndex|do
		objSetPos(objIndex, 24, 9)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 8)
		objMoveDiag(objIndex, 3)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 5)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	fadeIn()
	objWaitFor(19)
	objWaitFor(48)
	createObj(16)
	objSetVisible(16, true)
	createObj(17)
	objSetVisible(17, true)
	sortObjects()
	dialog"[TERRA]: Come with me! [SLEEP 3][KEYPRESS][END]"
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 3, 8)
	end}
	sleep(1/2)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(1/2)
	objSetVisible(19, false)
	sortObjects()
	objScript{objIndex=16, cb=|objIndex|do
		objSetPos(objIndex, 12, 9)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetPos(objIndex, 13, 9)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
	end}
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objAction(objIndex, 15, false)
		sleep(6/15)
		objAction(objIndex, 10, false)
	end}
	objWaitFor(48)
	sleep(1/4)
	shakeScreen(243)
	sleep(1/2)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=-64, vscroll=0}
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 6)
	end}
	sleep(1/4)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 2)
	end}
	createObj(18)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 13, 8)
	end}
	objSetVisible(18, true)
	sortObjects()
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	dialog("[EDGAR]: The last piece of Magicite! [SLEEP 4][KEYPRESS][END]", {bottomOfScreen=true})
	createObj(28)
	objSetVisible(28, true)
	objSetVisible(18, false)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objSetVisible(objIndex, false)
	end}
	sleep(1)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(8/15)
		objSetDir(objIndex, 3)
		sleep(6/15)
		objMove(objIndex, 3, 4)
	end}
	dialog("[CELES]: [TERRA]!\nIt's okay!\nYour power! It's fading… [SLEEP 6][KEYPRESS][END]", {bottomOfScreen=true})
	sleep(1)
	fadeOut()
	waitForFade()
	_0ac97c()	-- above
	setMap{mapIndex=259, zUpper=true, dir=0, pos={0x07, 0x07}, async=true}
	changeMapPalette(15, 20)
	objSetSolid(16, false)
	objSetSolid(17, false)
	objSetSolid(18, false)
	objSetSolid(49, false)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=-58, vscroll=0}
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=-106, vscroll=0}
	changeBackgroundPalette{func=5, color=7, intensity=0, 9, 9}
	local _0a280b=|objIndex|do
		objSetSpeed(objIndex, 4)
		repeat
			objMove(objIndex, 3, 1)
		until false
	end
	objScript{objIndex=16, cb=_0a280b}
	objScript{objIndex=17, cb=_0a280b}
	objScript{objIndex=18, cb=_0a280b}
	sleep(2)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=-48, vscroll=0}
	sleep(1)
	local _0a2821=|objIndex|do
		objSetSpeed(objIndex, 4)
		repeat
			objMoveDiag(objIndex, 10)
		until false
	end
	objScript{objIndex=16, cb=_0a2821}
	objScript{objIndex=17, cb=_0a2821}
	objScript{objIndex=18, cb=_0a2821}
	sleep(1)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 2)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 5)
		objMove(objIndex, 3, 1)
		repeat
			objMoveDiag(objIndex, 10)
		until false
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 2)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 5)
		objMove(objIndex, 3, 1)
		repeat
			objMoveDiag(objIndex, 10)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 2)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 5)
		objMove(objIndex, 3, 1)
		repeat
			objMoveDiag(objIndex, 10)
		until false
	end}
	sleep(1/2)
	fadeOut()
	waitForFade()
	cutscene("ending character 2")
	setMap{mapIndex=17, zUpper=true, dir=0, pos={0x08, 0x08}, noFadeIn=true, async=true}
	changeMapPalette(6, 29)
	changeMapPalette(14, 8)
	createObj(16)
	objSetVisible(16, true)
	createObj(17)
	objSetVisible(17, true)
	_0ac90b()	-- above
	_0ac9ed()	-- above
	objSetVisible(0, false)
	objScript{objIndex=6, cb=|objIndex|do
		objSetPos(objIndex, 16, 9)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetPos(objIndex, 16, 9)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetPos(objIndex, 16, 7)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
	end}
	_0a375e()	-- above
	fadeIn()
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objMove(objIndex, 3, 7)
		objMoveDiag(objIndex, 3)
		objAction(objIndex, 15, false)
		sleep(2/15)
		objAction(objIndex, 9, false)
	end}
	sleep(3/4)
	objScript{objIndex=4, cb=|objIndex|do
		objMove(objIndex, 3, 6)
	end}
	sleep(1/4)
	objScript{objIndex=9, cb=|objIndex|do
		objMove(objIndex, 3, 5)
		objAction(objIndex, 10, false)
	end}
	for i=1,13 do
		changeSpritePalette{func=4, color=7, intensity=3, 96, 111}
	end
	for i=1,13 do
		changeSpritePalette{func=6, color=7, intensity=3, 96, 111}
	end
	for i=1,10 do
		changeSpritePalette{func=4, color=7, intensity=3, 96, 111}
	end
	objWaitFor(9)
	objWaitFor(16)
	objScript{objIndex=16, cb=|objIndex|do
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 1)
	end}
	dialog"[CELES]: [TERRA],\nyour strength is going! [SLEEP 8][KEYPRESS][END]"
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
	end}
	sleep(1/2)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objAction(objIndex, 32, false)
	end}
	sleep(1/4)
	objWaitFor(16)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(2/15)
		objAction(objIndex, 15, false)
		sleep(1/15)
		objAction(objIndex, 27, false)
	end}
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 4)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	sleep(1/4)
	shakeScreen(242)
	sleep(1/4)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 1, 7)
	end}
	sleep(1/4)
	fadeOut()
	waitForFade()
	objWaitFor(48)
	setMap{mapIndex=3, zUpper=true, dir=0, pos={0x08, 0x08}, async=true}
	cutscene("ending character 4")
	_0ac97c()	-- above
	createObj(0)
	mapFlagSet(1022, true)
	setMap{mapIndex=156, zUpper=true, dir=0, pos={0x0c, 0x07}, noFadeIn=true, async=true}
	mapFlagSet(1022, false)
	fadeIn()
	objScript{objIndex=16, cb=|objIndex|do
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
	end}
	sleep(3/4)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(6/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 6)
		objJump(objIndex)
		objSetDir(objIndex, 0)
		sleep(4/15)
		objJump(objIndex)
		objSetDir(objIndex, 0)
		sleep(4/15)
		objJump(objIndex)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 6)
	end}
	sleep(1)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(3/4)
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
	end}
	sleep(3/4)
	objScript{objIndex=17, cb=|objIndex|do
		objJumpHigh(objIndex)
		objSetDir(objIndex, 2)
		sleep(4/15)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 4)
	end}
	fadeOut(8)
	objWaitFor(48)
	objWaitFor(17)
	objWaitFor(19)
	waitForFade()
	mapFlagSet(1022, true)
	setMap{mapIndex=184, zUpper=true, dir=0, pos={0x0d, 0x14}, noFadeIn=true, async=true}
	setMapLayer{layer=1, x=6, y=19, w=1, h=2, data={4, 20}, refresh=true}
	mapFlagSet(1022, false)
	objSetSolid(49, false)
	objSetSolid(18, false)
	objSetSolid(21, false)
	objSetSolid(19, false)
	objSetSolid(20, false)
	fadeIn()
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 3)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(4/15)
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(4/15)
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(4/15)
	end}
	local _0a29b4=|objIndex|do
		objMove(objIndex, 3, 3)
		objMove(objIndex, 0, 4)
		objSetVisible(objIndex, false)
	end
	local _0a29b1=|objIndex|do
		objMove(objIndex, 3, 8)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
		return _0a29b4(objIndex)
	end
	objScript{objIndex=19, cb=_0a29b1}
	sleep(1/2)
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 3, 7)
		objMoveDiag(objIndex, 9)
		objMove(objIndex, 3, 4)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=21, cb=|objIndex|do
		objMove(objIndex, 3, 2)
		return _0a29b1(objIndex)
	end}
	objWaitFor(20)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	local _0a29db=|objIndex|do
		objMove(objIndex, 2, 1)
		return _0a29b4(objIndex)
	end
	objScript{objIndex=20, cb=_0a29db}
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		return _0a29db(objIndex)
	end}
	sleep(1)
	fadeOut(8)
	waitForFade()
	objWaitFor(48)
	mapFlagSet(924, true)
	setMap{mapIndex=183, zUpper=true, dir=0, pos={0x31, 0x36}, noFadeIn=true, async=true}
	objSetSolid(49, false)
	objSetSolid(18, false)
	objSetSolid(19, false)
	objSetSolid(17, false)
	deleteObj(16)
	local _0a29ff=|objIndex|do
		objSetPos(objIndex, 52, 60)
		objSetSpeed(objIndex, 3)
	end
	objScript{objIndex=18, cb=_0a29ff}
	objScript{objIndex=19, cb=_0a29ff}
	objScript{objIndex=17, block=true, cb=_0a29ff}
	fadeIn()
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 0, 4)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 3, 4)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 0, 4)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 3, 3)
		objSetDir(objIndex, 0)
	end}
	sleep(1/4)
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 0, 4)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 6)
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	objScript{objIndex=23, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 4)
		objMove(objIndex, 0, 4)
		objSetDir(objIndex, 3)
	end}
	objWaitFor(48)
	sleep(12/4)
	dialog("\n\n[TAB 5]Do it right, Katarin…! [SLEEP 10][KEYPRESS][END]\n", {hideBG=true})
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(4/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(3/15)
		objSetDir(objIndex, 0)
		sleep(5/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	objScript{objIndex=21, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(3/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 0)
		sleep(4/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog("\n\n[TAB 5]Gotta hang in there. [SLEEP 8][KEYPRESS][END]\n", {hideBG=true})
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(4/60)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(4/60)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(5/60)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 8)
	end}
	sleep(12/4)
	fadeOut(8)
	objWaitFor(48)
	waitForFade()
	setMap{mapIndex=17, zUpper=true, dir=0, pos={0x13, 0x08}, noFadeIn=true, async=true}
	changeMapPalette(6, 29)
	mapFlagSet(752, true)
	changeBackgroundPalette{func=2, color=7, intensity=3}
	changeSpritePalette{func=2, color=7, intensity=3}
	_0ac90b()	-- above
	_0ac9ed()	-- above
	_0a375e()	-- above
	objScript{objIndex=0, cb=|objIndex|do
		objSetPos(objIndex, 11, 7)
		objAction(objIndex, 40, false)
	end}
	if mapFlagGet(753) then
		objScript{objIndex=1, cb=|objIndex|do
			objAction(objIndex, 40, false)
			sleep(255/15)
			objAction(objIndex, 9, false)
			sleep(255/15)
			objSetDir(objIndex, 3)
		end}
	end
	--_0a2af0
	if mapFlagGet(754) then
		objScript{objIndex=2, cb=|objIndex|do
			objAction(objIndex, 40, false)
			sleep(255/15)
			sleep(48/15)
			objAction(objIndex, 9, false)
			sleep(168/15)
			objSetDir(objIndex, 3)
		end}
	end
	--_0a2b02
	objScript{objIndex=4, cb=|objIndex|do
		objSetPos(objIndex, 17, 9)
		objAction(objIndex, 40, false)
	end}
	if mapFlagGet(757) then
		objScript{objIndex=5, cb=|objIndex|do
			objAction(objIndex, 40, false)
			sleep(255/15)
			sleep(32/15)
			objAction(objIndex, 9, false)
			sleep(160/15)
			objSetDir(objIndex, 3)
			sleep(8/15)
			objSetDir(objIndex, 0)
		end}
	end
	--_0a2b1e
	objScript{objIndex=6, cb=|objIndex|do
		objSetPos(objIndex, 14, 9)
		objAction(objIndex, 40, false)
	end}
	if mapFlagGet(759) then
		objScript{objIndex=7, cb=|objIndex|do
			objAction(objIndex, 40, false)
			sleep(255/15)
			sleep(40/15)
			objAction(objIndex, 9, false)
			sleep(160/15)
			objSetDir(objIndex, 3)
		end}
	end
	--_0a2b37
	if mapFlagGet(760) then
		objScript{objIndex=8, cb=|objIndex|do
			objAction(objIndex, 40, false)
			sleep(255/15)
			sleep(32/15)
			objAction(objIndex, 9, false)
			sleep(64/15)
			objSetDir(objIndex, 3)
		end}
	end
	--_0a2b49
	objScript{objIndex=9, cb=|objIndex|do
		objSetPos(objIndex, 15, 8)
		objAction(objIndex, 40, false)
	end}
	if mapFlagGet(762) then
		objScript{objIndex=10, cb=|objIndex|do
			objAction(objIndex, 40, false)
			sleep(255/15)
			sleep(28/15)
			objSetDir(objIndex, 3)
		end}
	end
	--_0a2b5f
	if mapFlagGet(763) then
		objScript{objIndex=11, cb=|objIndex|do
			objAction(objIndex, 40, false)
			sleep(255/15)
			sleep(24/15)
			objAction(objIndex, 9, false)
		end}
	end
	--_0a2b6e
	if mapFlagGet(764) then
		objScript{objIndex=12, cb=|objIndex|do
			objAction(objIndex, 40, false)
			sleep(255/15)
			sleep(40/15)
			objAction(objIndex, 9, false)
			sleep(160/15)
			objSetDir(objIndex, 3)
		end}
	end
	--_0a2b80
	if mapFlagGet(765) then
		objScript{objIndex=13, cb=|objIndex|do
			objAction(objIndex, 40, false)
			sleep(255/15)
			sleep(64/15)
			objAction(objIndex, 9, false)
		end}
	end
	--_0a2b8f
	fadeIn()
	for i=1,31 do
		changeBackgroundPalette{func=3, color=7, intensity=3}
		changeSpritePalette{func=3, color=7, intensity=3}
		sleep(1/4)
	end
	sleep(2)
	dialog("\n[TAB 5]…for a while longer… [SLEEP 8][KEYPRESS][END]J", {hideBG=true})
	sleep(2)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 9, true)
	end}
	sleep(1/2)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(1)
	dialog"Just a little longer… [SLEEP 8][KEYPRESS][END]"
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	sleep(6/4)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	for i=1,4 do
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 21, true)
		end}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
	end
	objScript{objIndex=9, cb=|objIndex|do
		objAction(objIndex, 9, true)
	end}
	dialog"Where's [TERRA]!? [SLEEP 4][KEYPRESS][END]"
	objScript{objIndex=6, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
		sleep(4/15)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
		sleep(6/15)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
		sleep(3/15)
		objAction(objIndex, 9, true)
		sleep(4/15)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 1)
		sleep(6/15)
		objAction(objIndex, 35, false)
		sleep(3/15)
		objAction(objIndex, 35, true)
		sleep(6/15)
		objAction(objIndex, 35, false)
		sleep(10/15)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objSetDir(objIndex, 2)
		objAction(objIndex, 31, false)
		sleep(10/15)
		objSetDir(objIndex, 3)
		objEnableAnimation(objIndex)
	end}
	objWaitFor(6)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 3)
	end}
	dialog"[CELES]: [TERRA]! [SLEEP 4][KEYPRESS][END]"
	objScript{objIndex=9, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 4)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 5)
		objAction(objIndex, 9, false)
	end}
	objWaitFor(48)
	objSetSolid(0, false)
	objSetSolid(6, false)
	objScript{objIndex=0, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 5)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 5)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 9, true)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(10/15)
		objAction(objIndex, 32, false)
		sleep(6/15)
		objSetDir(objIndex, 2)
		sleep(8/15)
		objAction(objIndex, 35, false)
	end}
	dialog"[TERRA]: Thank you, \n[SETZER]! [SLEEP 6][KEYPRESS][END]"
	sleep(1/4)
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(8/15)
		objAction(objIndex, 34, true)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(4/15)
		objAction(objIndex, 34, true)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(6/15)
		objAction(objIndex, 10, true)
	end}
	dialog"[SETZER]: Didn't I say it before?! This is the world's fastest ship! [SLEEP 8][KEYPRESS][END]"
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(3/4)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	fadeOut()
	waitForFade()
	_0ac97c()	-- above
	cutscene("ending character 5")
	cutscene("ending character 9")
	cutscene("ending character 12")
	cutscene("ending character 16")
	cutscene("ending character 20")
	cutscene("ending character 24")
	cutscene("ending character 28")
	setMap{mapIndex=17, zUpper=true, dir=0, pos={0x13, 0x08}, noFadeIn=true, async=true}
	changeMapPalette(6, 29)
	_0a36fe()	-- above
	fadeIn()
	sleep(1/2)
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 2)
		objAction(objIndex, 33, false)
		sleep(12/15)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 1)
		sleep(8/15)
		objAction(objIndex, 32, false)
	end}
	sleep(1)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 4)
	end}
	sleep(26/4)
	fadeOut(8)
	waitForFade()
	objWaitFor(48)
	_0ac97c()	-- above
	setMap{mapIndex=183, zUpper=true, dir=0, pos={0x34, 0x2d}, noFadeIn=true, async=true}
	setMapLayer{layer=1, x=50, y=51, w=1, h=2, data={4, 20}, refresh=true}
	objSetVisible(0, false)
	deleteObj(16)
	createObj(25)
	objSetVisible(25, true)
	objScript{objIndex=23, cb=|objIndex|do
		objSetPos(objIndex, 52, 45)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetPos(objIndex, 50, 48)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetPos(objIndex, 46, 53)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetPos(objIndex, 47, 51)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetPos(objIndex, 45, 51)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetPos(objIndex, 45, 50)
		objSetDir(objIndex, 1)
	end}
	fadeIn()
	sleep(2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 3)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 3)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
	end}
	sleep(2)
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objWaitFor(48)
	objWaitFor(23)
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
	end}
	sleep(4/60)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 1)
	end}
	for i=1,3 do _0a3727() end	-- above
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=21, cb=|objIndex|do
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objSetSolid(25, false)
	objSetSolid(23, false)
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	sleep(1)
	objScript{objIndex=23, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetPos(objIndex, 46, 53)
	end}
	sleep(1/2)
	for i=1,3 do _0a3727() end	-- above
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 5)
		objMove(objIndex, 3, 3)
		objJump(objIndex)
		objSetDir(objIndex, 3)
		sleep(4/15)
		objJump(objIndex)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(8/60)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	local _0a2d9b=|objIndex|do
		objMove(objIndex, 1, 3)
		objMove(objIndex, 2, 5)
		objSetVisible(objIndex, false)
	end
	objScript{objIndex=26, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 2)
		sleep(3/15)
		objSetSpeed(objIndex, 3)
		return _0a2d9b(objIndex)
	end}
	sleep(3/4)
	objScript{objIndex=17, cb=|objIndex|do
		objMoveDiag(objIndex, 7)
		objJump(objIndex)
		objMove(objIndex, 1, 4)
		objMove(objIndex, 2, 5)
		objSetVisible(objIndex, false)
	end}
	local _0a2daa=|objIndex|do
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 3)
		return _0a2d9b(objIndex)
	end
	objScript{objIndex=22, cb=_0a2daa}
	sleep(1/2)
	objScript{objIndex=20, cb=|objIndex|do
		changeLayerPriority(2)
		objMove(objIndex, 2, 2)
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 3)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		return _0a2daa(objIndex)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
	end}
	sleep(3/4)
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		while true do end
	end}
	sleep(3/4)
	fadeOut(8)
	waitForFade()
	objWaitFor(48)
	mapFlagSet(1022, true)
	setMap{mapIndex=184, zUpper=true, dir=0, pos={0x09, 0x12}, noFadeIn=true, async=true}
	setMapLayer{layer=1, x=6, y=19, w=1, h=2, data={4, 20}, refresh=true}
	mapFlagSet(1022, false)
	objScript{objIndex=18, cb=|objIndex|do
		objSetPos(objIndex, 6, 19)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetPos(objIndex, 6, 19)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetPos(objIndex, 6, 19)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetPos(objIndex, 6, 19)
	end}
	fadeIn()
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objMove(objIndex, 1, 4)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 2)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 2)
	end}
	sleep(8/60)
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objMove(objIndex, 1, 4)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 4)
		objSetDir(objIndex, 2)
	end}
	sleep(8/60)
	objScript{objIndex=21, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objMove(objIndex, 1, 4)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 4)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(8/60)
	objScript{objIndex=48, cb=|objIndex|do
		sleep(6/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 7)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objMove(objIndex, 1, 4)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 2)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objSetDir(objIndex, 2)
	end}
	_0a36ee()	-- above
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(4/60)
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(10/60)
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=21, cb=|objIndex|do
		objJumpHigh(objIndex)
		objSetDir(objIndex, 1)
		sleep(6/15)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 2, 6)
		objMove(objIndex, 1, 8)
	end}
	sleep(1/2)
	objScript{objIndex=19, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(6/15)
		objMove(objIndex, 1, 3)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 6)
		objMoveDiag(objIndex, 6)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 3)
		objMoveDiag(objIndex, 5)
	end}
	sleep(3/4)
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 1, 4)
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 1)
		sleep(2/15)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 8)
	end}
	sleep(3/4)
	objScript{objIndex=18, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(6/15)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 6)
		objMove(objIndex, 2, 7)
	end}
	sleep(6/4)
	fadeOut(8)
	waitForFade()
	objWaitFor(48)
	setMap{mapIndex=17, zUpper=true, dir=0, pos={0x0f, 0x08}, noFadeIn=true, async=true}
	changeMapPalette(6, 29)
	_0a36fe()	-- above
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetPos(objIndex, 15, 10)
		objSetDir(objIndex, 2)
	end}
	fadeIn()
	sleep(1)
	for i=1,4 do
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objAction(objIndex, 25, false)
			sleep(1/15)
			objAction(objIndex, 26, false)
			sleep(1/15)
		end}
	end
	sleep(3/4)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 4)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		repeat
			objAction(objIndex, 29, false)
			sleep(2/15)
			objAction(objIndex, 30, false)
			sleep(2/15)
		until false
	end}
	if mapFlagGet(759) then
		objScript{objIndex=7, cb=|objIndex|do
			objSetDir(objIndex, 2)
			sleep(6/15)
			objAction(objIndex, 35, true)
		end}
		sleep(3/4)
	end
	--_0a2ecd
	if mapFlagGet(760) then
		objScript{objIndex=8, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 2, 1)
			sleep(8/15)
			objJumpHigh(objIndex)
			objSetDir(objIndex, 2)
			sleep(6/15)
			objAction(objIndex, 30, false)
		end}
	end
	--_0a2edf
	objWaitFor(48)
	sleep(2)
	fadeOut()
	waitForFade()
	_0ac97c()	-- above
	setMap{mapIndex=302, zUpper=true, dir=0, pos={0x14, 0x1e}, async=true}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 0)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 4)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 1, 5)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		sleep(8/15)
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 1, 2)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 2, 5)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 2)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 8)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		repeat
			objMove(objIndex, 2, 1)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 0, 1)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		sleep(24/15)
		objJump(objIndex)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		repeat
			objMove(objIndex, 3, 2)
			objJumpHigh(objIndex)
			objMove(objIndex, 3, 4)
			objMove(objIndex, 1, 1)
			objJumpHigh(objIndex)
			objMove(objIndex, 1, 5)
		until false
	end}
	objScript{objIndex=28, cb=|objIndex|do
		repeat
			objAction(objIndex, 27, false)
			sleep(1/15)
			objAction(objIndex, 28, false)
			sleep(1/15)
		until false
	end}
	objScript{objIndex=26, cb=|objIndex|do
		repeat
			objAction(objIndex, 27, true)
			sleep(1/15)
			objAction(objIndex, 28, true)
			sleep(1/15)
			objAction(objIndex, 27, true)
			sleep(1/15)
			objAction(objIndex, 28, true)
			sleep(1/15)
			objMove(objIndex, 1, 2)
			objAction(objIndex, 27, true)
			sleep(1/15)
			objAction(objIndex, 28, true)
			sleep(1/15)
			objAction(objIndex, 27, true)
			sleep(1/15)
			objAction(objIndex, 28, true)
			sleep(1/15)
			objMove(objIndex, 3, 2)
		until false
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(10/4)
	_0a36ee()	-- above
	objWaitFor(48)
	setMapLayer{layer=1, x=40, y=18, w=1, h=2, data={55, 55}, refresh=true}
	sleep(10/60)
	setMapLayer{layer=1, x=37, y=21, w=2, h=1, data={53, 54}, refresh=true}
	setMapLayer{layer=2, x=40, y=16, w=2, h=1, data={20, 20}, refresh=true}
	sleep(1/4)
	setMapLayer{layer=2, x=36, y=14, w=1, h=4, data={39, 39, 39, 39}, refresh=true}
	sleep(8/60)
	setMapLayer{layer=2, x=44, y=15, w=1, h=1, data={39}, refresh=true}
	setMapLayer{layer=2, x=37, y=17, w=1, h=1, data={40}, refresh=true}
	sleep(1/4)
	setMapLayer{layer=1, x=36, y=18, w=3, h=1, data={66, 67, 68}, refresh=true}
	setMapLayer{layer=1, x=42, y=18, w=2, h=2, data={193, 71, 121, 121}, refresh=true}
	sleep(8/60)
	setMapLayer{layer=2, x=37, y=14, w=2, h=2, data={24, 9, 24, 41}, refresh=true}
	setMapLayer{layer=2, x=39, y=14, w=1, h=3, data={11, 217, 20}, refresh=true}
	setMapLayer{layer=2, x=45, y=13, w=2, h=4, data={24, 195, 24, 41, 24, 41, 24, 41}, refresh=true}
	sleep(8/60)
	setMapLayer{layer=1, x=36, y=19, w=1, h=2, data={71, 55}, refresh=true}
	setMapLayer{layer=1, x=39, y=18, w=1, h=1, data={72}, refresh=true}
	setMapLayer{layer=1, x=44, y=18, w=3, h=3, data={66, 67, 68, 71, 71, 71, 136, 152, 55}, refresh=true}
	setMapLayer{layer=2, x=45, y=17, w=1, h=1, data={40}, refresh=true}
	sleep(8/60)
	setMapLayer{layer=2, x=39, y=17, w=1, h=1, data={12}, refresh=true}
	setMapLayer{layer=2, x=43, y=17, w=1, h=1, data={12}, refresh=true}
	setMapLayer{layer=2, x=40, y=13, w=4, h=2, data={20, 20, 20, 20, 12, 11, 11, 11}, refresh=true}
	setMapLayer{layer=1, x=41, y=15, w=2, h=1, data={71, 71}, refresh=true}
	sleep(1)
	fadeOut(8)
	waitForFade()
	setMap{mapIndex=17, zUpper=true, dir=0, pos={0x0f, 0x08}, noFadeIn=true, async=true}
	changeMapPalette(6, 29)
	_0a36fe()	-- above
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetPos(objIndex, 15, 10)
		objSetDir(objIndex, 2)
	end}
	fadeIn()
	sleep(10/4)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	sleep(1)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(10/15)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 2)
		sleep(8/15)
		objAction(objIndex, 33, false)
		sleep(10/15)
		objAction(objIndex, 16, false)
	end}
	sleep(1)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	for i=1,3 do
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 21, false)
		end}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
	end
	sleep(6/4)
	objScript{objIndex=6, cb=|objIndex|do
		objMove(objIndex, 2, 4)
	end}
	if mapFlagGet(753) then
		objScript{objIndex=1, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			sleep(8/15)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 2, 1)
			sleep(10/15)
			objAction(objIndex, 35, false)
		end}
	end
	--_0a3078
	if mapFlagGet(757) then
		objScript{objIndex=5, cb=|objIndex|do
			sleep(16/15)
			objSetDir(objIndex, 1)
		end}
	end
	--_0a3084
	if mapFlagGet(760) then
		objScript{objIndex=8, cb=|objIndex|do
			objSetDir(objIndex, 3)
			sleep(4/15)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 5)
			objMove(objIndex, 0, 2)
			sleep(5/15)
			repeat
				objAction(objIndex, 36, false)
				sleep(1/15)
				objAction(objIndex, 37, false)
				sleep(1/15)
			until false
		end}
	end
	--_0a309d
	sleep(6/4)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(22/15)
		objSetDir(objIndex, 1)
		sleep(6/15)
		objAction(objIndex, 31, false)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	for i=1,5 do
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 21, true)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
	end
	sleep(2)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	if mapFlagGet(753) then
		objScript{objIndex=1, cb=|objIndex|do
			sleep(3/15)
			objAction(objIndex, 22, false)
			sleep(3/15)
			objAction(objIndex, 36, false)
		end}
	end
	--_0a30cc
	sleep(2)
	fadeOut(8)
	waitForFade()
	_0ac97c()	-- above
	mapFlagSet(925, true)
	setMap{mapIndex=189, zUpper=true, dir=0, pos={0x04, 0x06}, async=true}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 5)
	end}
	sleep(1/4)
	_0a36ee()	-- above
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	for i=1,6 do
		changeBackgroundPalette{func=1, color=7, intensity=3, 118, 118}
		sleep(2/60)
	end
	for i=1,11 do
		changeBackgroundPalette{func=1, color=3, intensity=3, 118, 118}
		sleep(2/60)
	end
	for i=1,8 do
		changeBackgroundPalette{func=1, color=1, intensity=3, 118, 118}
		sleep(2/60)
	end
	changeBackgroundPalette{func=4, color=4, intensity=3, 119, 119}
	changeBackgroundPalette{func=1, color=2, intensity=3, 119, 119}
	for i=1,18 do
		changeBackgroundPalette{func=1, color=1, intensity=3, 119, 119}
		sleep(2/60)
	end
	sleep(1)
	fadeOut(8)
	waitForFade()
	objWaitFor(48)
	setMap{mapIndex=17, zUpper=true, dir=0, pos={0x0f, 0x08}, noFadeIn=true, async=true}
	changeMapPalette(6, 29)
	_0a36fe()	-- above
	if mapFlagGet(753) then
		objScript{objIndex=1, cb=|objIndex|do
			objSetPos(objIndex, 18, 10)
			objAction(objIndex, 35, false)
		end}
	end
	--_0a313b
	objScript{objIndex=4, cb=|objIndex|do
		objSetPos(objIndex, 16, 6)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objSetPos(objIndex, 17, 10)
		objSetDir(objIndex, 2)
	end}
	if mapFlagGet(760) then
		objScript{objIndex=8, cb=|objIndex|do
			objSetPos(objIndex, 17, 6)
			objAction(objIndex, 29, false)
		end}
	end
	--_0a3156
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetPos(objIndex, 15, 10)
		objSetDir(objIndex, 2)
	end}
	fadeIn()
	if mapFlagGet(757) then
		objScript{objIndex=5, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 3)
			objAction(objIndex, 27, false)
		end}
	end
	--_0a316a
	sleep(1)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(4/15)
		objAction(objIndex, 22, false)
		sleep(3/15)
		objAction(objIndex, 24, false)
	end}
	sleep(2/4)
	if mapFlagGet(760) then
		for i=1,2 do
			objScript{objIndex=8, block=true, cb=|objIndex|do
				objAction(objIndex, 21, false)
			end}
			objScript{objIndex=8, block=true, cb=|objIndex|do
				objSetDir(objIndex, 3)
			end}
		end
		objScript{objIndex=8, cb=|objIndex|do
			sleep(4/15)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 1, 2)
			objSetDir(objIndex, 0)
			sleep(3/15)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 1)
		end}
	end
	--_0a3196
	objScript{objIndex=5, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 27, false)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(4/15)
		objSetDir(objIndex, 0)
	end}
	sleep(10/4)
	fadeOut()
	waitForFade()
	_0ac97c()	-- above
	setMap{mapIndex=55, zUpper=true, dir=0, pos={0x28, 0x2e}, noFadeIn=true, async=true}
	objSetSolid(49, false)
	objSetSolid(33, false)
	objSetSolid(34, false)
	objSetSolid(35, false)
	objSetSolid(36, false)
	deleteObj(19)
	createObj(23)
	createObj(24)
	objSetVisible(23, true)
	objSetVisible(24, true)
	objScript{objIndex=33, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objSetPos(objIndex, 26, 44)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=34, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objSetPos(objIndex, 28, 45)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=35, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objSetPos(objIndex, 25, 46)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=36, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objSetPos(objIndex, 23, 47)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objSetPos(objIndex, 27, 17)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objSetPos(objIndex, 29, 17)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objSetPos(objIndex, 27, 16)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objSetPos(objIndex, 29, 16)
		objSetDir(objIndex, 2)
	end}
	createObj(28)
	objSetVisible(28, true)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetPos(objIndex, 28, 15)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 1)
	end}
	fadeIn()
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
	end}
	objScript{objIndex=33, cb=|objIndex|do
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 8)
		sleep(58/15)
		objSetPos(objIndex, 23, 6)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=34, cb=|objIndex|do
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 8)
		sleep(58/15)
		objSetPos(objIndex, 21, 5)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 6)
	end}
	objScript{objIndex=35, cb=|objIndex|do
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 8)
	end}
	objScript{objIndex=36, cb=|objIndex|do
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 8)
	end}
	sleep(2)
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 2, 6)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 2, 6)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objMove(objIndex, 2, 6)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objMove(objIndex, 2, 6)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 2, 8)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(4/15)
		objSetDir(objIndex, 0)
	end}
	sleep(2)
	_0a36ee()	-- above
	sleep(11/4)
	fadeOut(8)
	waitForFade()
	objWaitFor(48)
	setMap{mapIndex=17, zUpper=true, dir=0, pos={0x0f, 0x08}, noFadeIn=true, async=true}
	changeMapPalette(6, 29)
	_0a36fe()	-- above
	if mapFlagGet(753) then
		objScript{objIndex=1, cb=|objIndex|do
			objSetPos(objIndex, 18, 10)
			objAction(objIndex, 35, false)
		end}
	end
	--_0a3299
	if mapFlagGet(757) then
		objScript{objIndex=5, cb=|objIndex|do
			objSetPos(objIndex, 15, 6)
			objSetDir(objIndex, 0)
			repeat
				objAction(objIndex, 27, false)
				sleep(1/15)
				objAction(objIndex, 28, false)
				sleep(1/15)
			until false
		end}
	end
	--_0a32ae
	objScript{objIndex=4, cb=|objIndex|do
		objSetPos(objIndex, 16, 6)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objSetPos(objIndex, 17, 10)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetPos(objIndex, 15, 10)
		objSetDir(objIndex, 2)
	end}
	fadeIn()
	sleep(2)
	objScript{objIndex=6, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
		sleep(8/15)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 5)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 6)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 5)
	end}
	sleep(16/4)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(10/15)
		objSetDir(objIndex, 3)
	end}
	sleep(2)
	for i=1,3 do
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objAction(objIndex, 21, false)
		end}
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
	end
	sleep(2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 15, false)
	end}
	sleep(1)
	objWaitFor(48)
	createObj(20)
	createObj(21)
	createObj(22)
	objSetVisible(20, true)
	objSetVisible(21, true)
	objSetVisible(22, true)
	objSetVisible(0, false)
	sortObjects()
	createObj(23)
	createObj(24)
	createObj(25)
	createObj(26)
	createObj(27)
	sortObjects()
	objSetVisible(23, true)
	objSetVisible(24, true)
	objSetVisible(25, true)
	objSetVisible(26, true)
	objSetVisible(27, true)
	_0ac819()	-- above
	objSetSolid(23, false)
	objSetSolid(24, false)
	objSetSolid(25, false)
	objSetSolid(26, false)
	objSetSolid(27, false)
	sleep(16/4)
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		repeat
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			sleep(4/15)
			objSetPos(objIndex, 20, 13)
		until false
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		repeat
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			sleep(2/15)
			objSetPos(objIndex, 20, 15)
		until false
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		repeat
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			sleep(1/15)
			objSetPos(objIndex, 25, 10)
		until false
	end}
	objScript{objIndex=26, cb=|objIndex|do
		repeat
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			sleep(2/15)
			objSetPos(objIndex, 21, 5)
			objSetSpeed(objIndex, 1)
		until false
	end}
	objScript{objIndex=27, cb=|objIndex|do
		repeat
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			objMove(objIndex, 3, 8)
			sleep(6/15)
			objSetPos(objIndex, 22, 4)
			objSetSpeed(objIndex, 4)
		until false
	end}
	sleep(12/4)
	fadeOut(8)
	waitForFade()
	setMap{mapIndex=129, zUpper=true, dir=0, pos={0x0e, 0x0e}, noFadeIn=true, async=true}
	_0ac97c()	-- above
	fadeIn()
	setScreenLocked(true)
	objSetSolid(21, false)
	objSetSolid(22, false)
	objSetSolid(23, false)
	objSetSolid(24, false)
	objSetSolid(25, false)
	local _0a3396=|objIndex|do
		objSetSpeed(objIndex, 4)
		repeat
			objMoveDiag(objIndex, 11)
		until false
	end
	objScript{objIndex=16, cb=_0a3396}
	objScript{objIndex=17, cb=_0a3396}
	objScript{objIndex=18, cb=_0a3396}
	objScript{objIndex=19, cb=_0a3396}
	objScript{objIndex=20, cb=_0a3396}
	objScript{objIndex=21, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=-32}
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=-10}
	sleep(6/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=-16}
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=-6}
	sleep(1/2)
	deleteObj(16)
	deleteObj(17)
	deleteObj(18)
	deleteObj(19)
	deleteObj(20)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=0}
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=1, vscroll=-4}
	sleep(1/4)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=2, vscroll=-2}
	sleep(1/4)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=3, vscroll=-1}
	changeSpritePalette{func=5, color=7, intensity=0, 64, 79}
	objScript{objIndex=21, cb=|objIndex|do
		objMoveDiag(objIndex, 7)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 7)
		objSetSpeed(objIndex, 1)
		repeat
			objMoveDiag(objIndex, 7)
		until false
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 7)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objSetSpeed(objIndex, 1)
		repeat
			objMoveDiag(objIndex, 1)
		until false
	end}
	sleep(1/4)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=1, vscroll=1}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 7)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 7)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 7)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objSetSpeed(objIndex, 0)
		repeat
			objMoveDiag(objIndex, 1)
		until false
	end}
	sleep(1/4)
	objScript{objIndex=24, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 7)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objSetSpeed(objIndex, 0)
		repeat
			objMoveDiag(objIndex, 6)
		until false
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 7)
		objSetSpeed(objIndex, 1)
		repeat
			objMoveDiag(objIndex, 7)
		until false
	end}
	sleep(1/4)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=2, vscroll=4}
	sleep(10/4)
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 3)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objSetSpeed(objIndex, 0)
		repeat
			objMoveDiag(objIndex, 3)
		until false
	end}
	for i=1,31 do
		changeSpritePalette{func=6, color=7, intensity=3, 64, 79}
		sleep(1/60)
	end
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=1, vscroll=2}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 3)
		repeat
			objMoveDiag(objIndex, 11)
		until false
	end}
	sleep(3/4)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=-2}
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 10)
		repeat
			objMoveDiag(objIndex, 3)
		until false
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 3)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 3)
		objSetSpeed(objIndex, 0)
		repeat
			objMoveDiag(objIndex, 3)
		until false
	end}
	sleep(1)
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 3)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objSetSpeed(objIndex, 0)
		repeat
			objMoveDiag(objIndex, 10)
		until false
	end}
	sleep(22/4)
	setMap{mapIndex=136, zUpper=true, dir=0, pos={0x2d, 0x07}, noFadeIn=true}
	setMapLayer{layer=1, x=41, y=10, w=5, h=2, data={215, 215, 215, 215, 215, 231, 231, 231, 231, 231}, refresh=true}
	fadeIn()
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 5)
		repeat
			objMoveDiag(objIndex, 2)
		until false
	end}
	objScript{objIndex=17, cb=|objIndex|do
		sleep(4/15)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 5)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		repeat
			objMoveDiag(objIndex, 9)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		sleep(3/15)
		objMove(objIndex, 2, 2)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 5)
		repeat
			objMoveDiag(objIndex, 9)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		sleep(7/15)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 5)
		repeat
			objMoveDiag(objIndex, 9)
		until false
	end}
	sleep(20/4)
	fadeOut()
	waitForFade()
	objWaitFor(48)
	setMap{mapIndex=190, zUpper=true, dir=0, pos={0x34, 0x24}, async=true}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		repeat
			objMoveDiag(objIndex, 11)
		until false
	end}
	sleep(2)
	objScript{objIndex=16, cb=|objIndex|do
		objSetPos(objIndex, 41, 37)
		repeat
			objMoveDiag(objIndex, 11)
		until false
	end}
	sleep(6/4)
	objScript{objIndex=16, cb=|objIndex|do
		objSetPos(objIndex, 30, 32)
		repeat
			objMoveDiag(objIndex, 3)
		until false
	end}
	sleep(6/4)
	fadeOut()
	waitForFade()
	objWaitFor(48)
	setMap{mapIndex=130, zUpper=true, dir=0, pos={0x10, 0x07}, async=true}
	objSetSolid(49, false)
	objSetSolid(16, false)
	objSetSolid(17, false)
	objSetSolid(18, false)
	objSetSolid(19, false)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 6)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objSetPos(objIndex, 17, 5)
		objMove(objIndex, 3, 4)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 4)
		objSetPos(objIndex, 23, 6)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 4)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 4)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		sleep(24/15)
		objSetPos(objIndex, 16, 7)
		objMove(objIndex, 3, 5)
		repeat
			objMoveDiag(objIndex, 10)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 6)
		objMoveDiag(objIndex, 10)
		objMoveDiag(objIndex, 10)
		objMove(objIndex, 3, 7)
		sleep(28/15)
		objSetPos(objIndex, 17, 6)
		repeat
			objMove(objIndex, 3, 8)
		until false
	end}
	local _0a359b=|objIndex|do
		repeat
			objMoveDiag(objIndex, 4)
		until false
	end
	objScript{objIndex=20, cb=_0a359b}
	objScript{objIndex=21, cb=_0a359b}
	objScript{objIndex=22, cb=_0a359b}
	sleep(3/4)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 5)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 2)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
	end}
	sleep(2)
	objScript{objIndex=23, cb=|objIndex|do
		objSetPos(objIndex, 8, 7)
		objMoveDiag(objIndex, 10)
		objSetPos(objIndex, 0, 0)
	end}
	sleep(1/4)
	objScript{objIndex=24, cb=|objIndex|do
		objSetPos(objIndex, 7, 8)
		objMoveDiag(objIndex, 10)
		objSetPos(objIndex, 0, 0)
	end}
	sleep(9/4)
	objWaitFor(48)
	setMap{mapIndex=215, zUpper=true, dir=0, pos={0x08, 0x07}, noFadeIn=true}
	changeMapPalette(15, 20)
	objSetSolid(19, false)
	objSetSolid(20, false)
	objSetSolid(21, false)
	objSetSolid(22, false)
	fadeIn()
	objScript{objIndex=16, cb=|objIndex|do
		repeat
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=17, cb=|objIndex|do
		repeat
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		repeat
			objMove(objIndex, 1, 1)
		until false
	end}
	objScript{objIndex=23, cb=|objIndex|do
		repeat
			objMoveDiag(objIndex, 5)
		until false
	end}
	objScript{objIndex=24, cb=|objIndex|do
		repeat
			objMoveDiag(objIndex, 5)
		until false
	end}
	objScript{objIndex=25, cb=|objIndex|do
		repeat
			objMoveDiag(objIndex, 5)
		until false
	end}
	objScript{objIndex=26, cb=|objIndex|do
		repeat
			objMove(objIndex, 3, 1)
		until false
	end}
	objScript{objIndex=27, cb=|objIndex|do
		repeat
			objMove(objIndex, 3, 1)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 5)
	end}
	sleep(1/4)
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 5)
	end}
	sleep(6/60)
	objScript{objIndex=21, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 5)
	end}
	sleep(1/4)
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 5)
	end}
	local _0a3635=|objIndex|do
		objMoveDiag(objIndex, 9)
		objSetSpeed(objIndex, 0)
		objMoveDiag(objIndex, 9)
		repeat
			objMove(objIndex, 3, 1)
		until false
	end
	objScript{objIndex=28, cb=_0a3635}
	objScript{objIndex=29, cb=_0a3635}
	sleep(22/4)
	fadeOut()
	waitForFade()
	mapFlagSet(927, true)
	setMap{mapIndex=17, zUpper=true, dir=0, pos={0x0c, 0x08}, noFadeIn=true, async=true}
	changeMapPalette(6, 29)
	_0a36fe()	-- above
	createObj(20)
	createObj(21)
	createObj(22)
	objSetVisible(20, true)
	objSetVisible(21, true)
	objSetVisible(22, true)
	if mapFlagGet(753) then
		objScript{objIndex=1, cb=|objIndex|do
			objSetPos(objIndex, 18, 10)
			objAction(objIndex, 35, false)
		end}
	end
	--_0a366d
	if mapFlagGet(757) then
		objScript{objIndex=5, cb=|objIndex|do
			objSetPos(objIndex, 15, 6)
			objSetDir(objIndex, 0)
		end}
	end
	--_0a367a
	objScript{objIndex=4, cb=|objIndex|do
		objSetPos(objIndex, 16, 6)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetPos(objIndex, 17, 9)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 5)
		objSetSpeed(objIndex, 0)
		repeat
			objMoveDiag(objIndex, 9)
		until false
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 4)
		objSetSpeed(objIndex, 0)
		repeat
			objMove(objIndex, 3, 1)
		until false
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 2)
		objSetSpeed(objIndex, 0)
		repeat
			objMove(objIndex, 3, 1)
		until false
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 8)
		objSetSpeed(objIndex, 0)
		repeat
			objMoveDiag(objIndex, 10)
		until false
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 6)
		objSetSpeed(objIndex, 0)
		repeat
			objMove(objIndex, 3, 1)
		until false
	end}
	objSetVisible(0, false)
	_0ac819()	-- above
	objSetSolid(23, false)
	objSetSolid(24, false)
	objSetSolid(25, false)
	objSetSolid(26, false)
	objSetSolid(27, false)
	fadeIn()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 3)
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 1)
	end}
	sleep(1/2)
	objScript{objIndex=9, cb=|objIndex|do
		objAction(objIndex, 15, false)
		sleep(6/15)
		objAction(objIndex, 10, false)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 2)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 1, 7)
	end}
	sleep(12/4)
	fadeOut()
	waitForFade()
	objWaitFor(48)
	cutscene'airship ending'
	cutscene("ending character 32")
	cutscene'end'
end

end	-- setfenv
