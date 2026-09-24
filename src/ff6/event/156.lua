return |env|do setfenv(1, env)
---------------- map156_ ----------------
-- Baren Falls: Exterior

-- called by map156
local _0bbfa5=||do
	mapFlagSet(60, true)
	setScreenLocked(true)
	SetPartyForCharFlag()
	objScript{objIndex=3, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objAction(objIndex, 28, false)
	end}
	dialog("[SABIN]: This must be Baren Falls.", {bottomOfScreen=true})
	dialog("[CYAN]: To the south is the Veldt. Dangerous creatures there.[CLEAR][SABIN]: And the Empire's right on our tails.[CLEAR][CYAN]: If we can slip through the Veldt, we can reach the town of Mobliz, to the east…", {async=true,bottomOfScreen=true})
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(8/15)
		objSetDir(objIndex, 1)
	end}
	waitForDialogWindow()
	charSwitch{
		{3, ||do
			sleep(10/4)
			dialog("[SHADOW]: I have served my purpose…", {bottomOfScreen=true})
			objScript{objIndex=3, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 3)
			end}
			dialog("[SABIN]: [SHADOW]!", {async=true})
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 1)
			end}
			objScript{objIndex=2, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
			waitForDialogWindow()
			objScript{objIndex=3, block=true, cb=|objIndex|do
				sleep(8/15)
				objSetDir(objIndex, 0)
				sleep(5/15)
			end}
			dialog"[SABIN]: Thanks for your help!\nLet's join ranks again some time!"
			sleep(6/4)
			objScript{objIndex=3, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 4)
				changeLayerPriority(0)
			end}
			charSetParty(3, 0)
			mapFlagSet(755, false)
			objSetVisible(3, false)
			deleteObj(3)
			sortObjects()
			sleep(10/60)
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 1)
			end}
		end},
	}
	objSetSolid(2, false)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	objSetSolid(2, true)
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	setUserControl(true)
	setScreenLocked(false)
end

map156_touch4=map156_touch5:=map156_touch6:=||do
	if mapFlagGet(60) then return end
	if mapFlagGet(496) then return end
	mapFlagSet(496, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
	end}
	_0bbfa5()
end
map156_touch7=||do
	if mapFlagGet(60) then return end
	if mapFlagGet(496) then return end
	mapFlagSet(496, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 1)
	end}
	_0bbfa5()
end

map156_touch8=||do
	if mapFlagGet(60) then return end
	if mapFlagGet(496) then return end
	mapFlagSet(496, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 0, 1)
	end}
	_0bbfa5()
end
map156_touch9=||do
	if mapFlagGet(60) then return end
	if mapFlagGet(496) then return end
	mapFlagSet(496, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 1)
	end}
	_0bbfa5()
end
map156_touch10=||do
	if mapFlagGet(60) then return end
	if mapFlagGet(496) then return end
	mapFlagSet(496, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 1)
	end}
	_0bbfa5()
end
map156_touch11=||do
	if mapFlagGet(60) then return end
	if mapFlagGet(496) then return end
	mapFlagSet(496, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 4)
		objMove(objIndex, 0, 1)
	end}
	_0bbfa5()
end
map156_touch3=||do
	if mapFlagGet(60) then return end
	if mapFlagGet(496) then return end
	mapFlagSet(496, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	_0bbfa5()
end

map156_touch0=map156_touch1:=map156_touch2:=||do
	if mapFlagGet(497) then return end
	mapFlagSet(497, true)
	objScript{objIndex=51, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
end
map156_touch12=map156_touch13:=map156_touch14:=map156_touch15:=map156_touch16:=map156_touch17:=map156_touch18:=||do
	if not mapFlagGet(432) then return end
	if mapFlagGet(437) then return end
	mapFlagSet(437, true)
	dialog("Jump?\n[PROMPT](Why not?)\n[PROMPT](You crazy?)", {bottomOfScreen=true})
	return callForDialogResult(
		||do
			mapFlagSet(443, true)
			sleep(3/4)
			objScript{objIndex=49, cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objMove(objIndex, 2, 2)
				objSetDir(objIndex, 0)
			end}
			scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=-6}
			scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=4}
			scrollBackgroundLayer{layer=3, _1scomp=true, hscroll=0, vscroll=4}
			spcInterrupt(0xff0881)
			objWaitFor(49)
			sleep(2)
			scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=0}
			scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
			scrollBackgroundLayer{layer=3, _1scomp=true, hscroll=0, vscroll=0}
			sleep(6/4)
			setScreenLocked(true)
			scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=-6}
			scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=4}
			scrollBackgroundLayer{layer=3, _1scomp=true, hscroll=0, vscroll=4}
			objScript{objIndex=49, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 2)
				objAction(objIndex, 23, false)
				objDisableAnimation(objIndex)
				objMove(objIndex, 0, 4)
				sleep(8/15)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 2, 3)
			end}
			sleep(6/4)
			fadeOut(16)
			waitForFade()
			scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=0}
			scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
			scrollBackgroundLayer{layer=3, _1scomp=true, hscroll=0, vscroll=0}
			objWaitFor(49)
			setScreenLocked(false)
			fadeOutSong{speed=15}
			waitForSPC{port=3}
			sleep(6/4)
			if mapFlagGet(63) then
				--_0bc1fb
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objEnableAnimation(objIndex)
				end}
				_0b6a37()
				setMap{mapIndex=0, dir=2, pos={0xc0, 0x6a}, async=true}
				return
			end
			playSong(0)
			mapFlagSet(460, true)
			_0acfbd()
			eventBattle{eventBattleOptionsIndex=18, background=63}
			PostBattle()
			mapFlagSet(1292, true)
			setMap{mapIndex=159, dir=2, pos={0x0f, 0x00}, noFadeIn=true, async=true}
			mapFlagSet(460, false)
			_0b6a37()
			sleep(10/4)
			playSong(58)
			sleep(10/4)
			fadeIn(1)
			waitForFade()
			setScreenLocked(true)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objAction(objIndex, 40, false)
				sleep(32/15)
				objDisableAnimation(objIndex)
				objMove(objIndex, 2, 2)
				sleep(2/15)
				objMove(objIndex, 3, 1)
				sleep(4/15)
				objMoveDiag(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 2)
				objSetSpeed(objIndex, 2)
				objMoveDiag(objIndex, 1)
				objSetSpeed(objIndex, 1)
				sleep(3/15)
				objMoveDiag(objIndex, 2)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 0)
				objMoveDiag(objIndex, 2)
				objMove(objIndex, 2, 1)
				objMoveDiag(objIndex, 2)
				objEnableAnimation(objIndex)
				sleep(16/15)
			end}
			fadeOutSong{speed=31}
			sleep(2)
			createObj(16)
			objSetVisible(16, true)
			sortObjects()
			playSong(9)
			sleep(2)
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 3)
				sleep(2/15)
				objSetDir(objIndex, 3)
				sleep(3/15)
				objSetDir(objIndex, 0)
				sleep(5/15)
				objAction(objIndex, 22, false)
			end}
			sleep(5/4)
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 32, false)
				sleep(1/15)
				objSetDir(objIndex, 2)
				objAction(objIndex, 32, false)
				sleep(1/15)
				objSetDir(objIndex, 2)
				sleep(8/15)
				objSetDir(objIndex, 1)
				sleep(3/15)
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 31, false)
				sleep(6/15)
				objSetDir(objIndex, 1)
				sleep(5/15)
				objAction(objIndex, 31, false)
				sleep(4/15)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 1, 5)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 1)
			end}
			sleep(1)
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 9, true)
				sleep(10/15)
				objSetDir(objIndex, 2)
				sleep(2/15)
				objAction(objIndex, 35, false)
				sleep(6/15)
				objMove(objIndex, 2, 1)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 3)
			end}
			sleep(1)
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 13, false)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 12, false)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 13, false)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 12, false)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 13, false)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 12, false)
			end}
			mapFlagSet(460, true)
			sleep(6/4)
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 34, false)
			end}
			sleep(1/2)
			objSetVisible(49, false)
			sortObjects()
			_0ad00f()
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objDisableAnimation(objIndex)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 2)
			end}
			sleep(1)
			dialog("Draped in monster hides, eyes shining with intelligence. A youth surviving against all odds…", {hideBG=true,bottomOfScreen=true})
			sleep(1/2)
			charResetStats(11, 11)
			createObj(11)
			objSetSprite(11, 11)
			objSetPal(11, 3)
			charSetParty(11, 0)
			mapFlagSet(747, true)
			charSetName(11, 11)
			charNameChange(11)
			objStatusAnd(11, 0x4008)
			objIncHP(11, math.huge)
			objIncMP(11, math.huge)
			changeBackgroundPalette{func=5, color=7, intensity=0}
			fadeIn(16)
			sleep(1/2)
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 1)
				objMoveDiag(objIndex, 1)
				objMoveDiag(objIndex, 1)
				objMoveDiag(objIndex, 1)
				objMoveDiag(objIndex, 1)
				objEnableAnimation(objIndex)
			end}
			_0ad015()
			objSetVisible(49, true)
			sortObjects()
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 34, false)
			end}
			sleep(5/4)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 9, true)
				sleep(16/15)
				objAction(objIndex, 32, false)
				sleep(6/15)
			end}
			sleep(3/4)
			objScript{objIndex=16, cb=|objIndex|do
				objSetDir(objIndex, 3)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 35, false)
				sleep(1/15)
				objAction(objIndex, 35, true)
				sleep(1/15)
				objAction(objIndex, 35, false)
				sleep(1/15)
				objAction(objIndex, 35, true)
				sleep(1/15)
				objAction(objIndex, 35, false)
				sleep(1/15)
				objAction(objIndex, 35, true)
				sleep(1/15)
				objSetDir(objIndex, 2)
			end}
			sleep(6/4)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 1)
			end}
			sleep(3/4)
			dialog"And you are?"
			sleep(3/4)
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 31, false)
				sleep(5/15)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 2, 4)
			end}
			objSetVisible(16, false)
			sortObjects()
			mapFlagSet(460, false)
			mapFlagSet(63, true)
			setScreenLocked(false)
			setUserControl(true)
			mapFlagSet(1292, false)
		end,
		assert(Return)
	)
end

map156_start=||do
	spcInterrupt(0xbb1e10)
end
-- also map168_touch2, map168_touch3
map156_touch19=map156_touch20:=map156_touch21:=map156_touch22:=map156_touch23:=map156_touch24:=map156_touch25:=map156_touch26:=map156_touch27:=map156_touch28:=||do
	spcInterrupt(0x800881)
end

end	-- setfenv
