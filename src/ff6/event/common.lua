return |env|do setfenv(1, env)
---------------- Generic ----------------

--_0a5eb3
Return=||do end

--_a5eb4
-- not sure how this differs from a typical 'return'...
ReturnWorld=||do
	endScript()
end

-- called by map71_npc1 & map101_npc1
_0a8482=||do
	dialog"Scum!\nYou're Returners!"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		sleep(6/15)
		objSetVehicle(objIndex, 64, true)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objJump(objIndex)
		objMoveDiag(objIndex, 3)
		objSetVisible(objIndex, false)
	end}
	sortObjects()
	objScript{objIndex=16, cb=|objIndex|do
		sleep(6/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 6)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objMove(objIndex, 2, 7)
	end}
	setUserControl(true)
end

-- called by blackjack, map6, map55, etc...
_0ac5c1=||do
	mapFlagSet(292, false)
	mapFlagSet(293, false)
	mapFlagSet(294, false)
	setCharSwitchFlags(0xde)

	local _0ac680=||do
		if not mapFlagGet(292) then
			--_0ac6a9
			mapFlagSet(292, true)
		elseif not mapFlagGet(293) or mapFlagGet(294) then
			--_0ac691
			if mapFlagGet(293) or not mapFlagGet(294) then
				--_0ac69e
				if not mapFlagGet(293) and not mapFlagGet(294) then
					mapFlagSet(294, true)
				end
			else
				mapFlagSet(293, true)
				mapFlagSet(294, false)
			end
		else
			mapFlagSet(294, true)
		end
	end
	if mapFlagGet(416) then _0ac680() end
	if mapFlagGet(417) then _0ac680() end
	if mapFlagGet(418) then _0ac680() end
	if mapFlagGet(419) then _0ac680() end
	if mapFlagGet(420) then _0ac680() end
	if mapFlagGet(421) then _0ac680() end
	if mapFlagGet(422) then _0ac680() end
	if mapFlagGet(423) then _0ac680() end
	if mapFlagGet(424) then _0ac680() end
	if mapFlagGet(425) then _0ac680() end
	if mapFlagGet(426) then _0ac680() end
	if mapFlagGet(427) then _0ac680() end
	if mapFlagGet(428) then _0ac680() end
	if mapFlagGet(429) then _0ac680() end
	mapFlagSet(419, false)
	mapFlagSet(418, false)
	mapFlagSet(417, false)
	mapFlagSet(416, false)
	if not mapFlagGet(293) or not mapFlagGet(294) then
		--_0ac667
		if not mapFlagGet(293) or mapFlagGet(294) then
			--_0ac672
			if mapFlagGet(293) or not mapFlagGet(294) then
				--_0ac67d
				mapFlagSet(416, true)
			else
				mapFlagSet(417, true)
			end
		else
			mapFlagSet(418, true)
		end
	else
		mapFlagSet(419, true)
	end
end

-- also called by lots
_0ac770=||do
	charSwitch{
		{0, ||do partySetChars(0, 255, 255, 255) end},
		{1, ||do partySetChars(1, 255, 255, 255) end},
		{4, ||do partySetChars(4, 255, 255, 255) end},
		{6, ||do partySetChars(6, 255, 255, 255) end},
		{5, ||do partySetChars(5, 255, 255, 255) end},
		{2, ||do partySetChars(2, 255, 255, 255) end},
		{3, ||do partySetChars(3, 255, 255, 255) end},
		{7, ||do partySetChars(7, 255, 255, 255) end},
		{8, ||do partySetChars(8, 255, 255, 255) end},
		{9, ||do partySetChars(9, 255, 255, 255) end},
		{10, ||do partySetChars(10, 255, 255, 255) end},
		{11, ||do partySetChars(11, 255, 255, 255) end},
		{12, ||do partySetChars(12, 255, 255, 255) end},
		{13, ||do partySetChars(13, 255, 255, 255) end},
	}
end

--[[
sets the for-chracacter-flags 416-419
based on the party-direction flags 432-435

This means a subsequent charSwitch() indexes imply...
	0 = up
	1 = right
	2 = down
	3 = left
...instead of the typcial TERRA->UMARO
--]]
--_0aca64:
SetCharFlagForDir=||do
	for i=0,3 do
		mapFlagSet(mapFlagIndex.charSwitchFlags+i, mapFlagGet(mapFlagIndex.partyDir+i))
	end
end

-- "this is a classroom for beginners" calls this ...
-- and celes "grandad you have to eat"
-- and edgar "get ready" "yes sir"
--_0aca8d:
MoveToFaceUpAtNPC=||do
	SetCharFlagForDir()
	charSwitch{
		-- if facing down
		{2, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMoveDiag(objIndex, 2)
				objMove(objIndex, 2, 1)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 0)
			end}
		end},
		-- if facing right
		{1, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 2, 1)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 0)
			end}
		end},
		-- if facing left
		{3, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 2, 1)
				objMove(objIndex, 3, 1)
				objSetDir(objIndex, 0)
			end}
		end},
	}
end

--_0ac766:
UpdateAndShowParty=||do
	updateParty()
	objSetVisible(49, true)
	objSetVisible(50, true)
	objSetVisible(51, true)
	objSetVisible(52, true)
end

-- set party to the character whose flag is set
-- I guess this is proof charSwitch is just one and not all
-- now is it sync or async?
--_0ac6ac:
SetPartyForCharFlag=||do
	setCharSwitchFlags(0xde)
	for i=0,13 do
		if mapFlagGet(mapFlagIndex.charSwitchFlags + i) then
			UpdateAndShowParty()
			partySetChars(i)
			return
		end
	end
end

-- called by map58, map209, etc...
_0ac7fe=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
end

-- used by lots
_0acad9=||do
	SetCharFlagForDir()
	charSwitch{
		{2, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 3, 1)
				objMove(objIndex, 2, 1)
				objSetDir(objIndex, 1)
			end}
		end},
		{0, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 3, 1)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 1)
			end}
		end},
		{3, ||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 0, 1)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 2, 1)
				objSetDir(objIndex, 1)
			end}
		end},
	}
end

--_0acb95:
PartyHideAllExceptLeaderAndGiveUserControl=||do
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	sortObjects()
	updateParty()
	setUserControl(true)
end

--_0acd31
InnNoDream=||do
	InnFadeOut()
	playSong(184)
	InnFadeIn()
end

--_0acd3c
InnNormal=||do
	InnFadeOut()
	setCharSwitchFlags(0xde)
	if mapFlagGet(419) and math.random() < .5 then
		InnDream1()
		objSetVisible(49, true)
		objSetVisible(50, true)
		objSetVisible(51, true)
		objSetVisible(52, true)
	end
	--_0acd57
	playSong(184)
	waitForSPC{port=3}
end

--_0acf67
InnFadeOut=||do
	fadeOutSong{speed=96}
	SetPartyForCharFlag()
	PartySetNotSolid()
	setScreenLocked(true)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 4)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 11)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 8)
		objMove(objIndex, 3, 1)
	end}
	sleep(1)
	fadeOut(8)
	waitForFade()
	sleep(1)
	_0acfbd()
	mapFlagSet(460, true)
end

--_0acf96
InnFadeIn=||do
	mapFlagSet(460, false)
	_0acf98()
end

-- called from map76_npc3 & InnFadeIn
_0acf98=||do
	waitForSPC{port=3}
	fadeInPrevSong{speed=32}
	fadeIn(8)
	sleep(2)
	objScript{objIndex=49, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 8)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 7)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 11)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 4)
	end}
	sleep(1)
	PartySetSolid()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setScreenLocked(false)
end

-- "RestorePartyAndClearMagitek" ?
_0acfbd=||do
	objStatusAnd(49, 0x4008)
	objStatusAnd(50, 0x4008)
	objStatusAnd(51, 0x4008)
	objStatusAnd(52, 0x4008)
	objIncHP(49, math.huge)
	objIncHP(50, math.huge)
	objIncHP(51, math.huge)
	objIncHP(52, math.huge)
	objIncMP(49, math.huge)
	objIncMP(50, math.huge)
	objIncMP(51, math.huge)
	objIncMP(52, math.huge)
end

-- "RevivePartyWith1HPAndClearMagitek" ?
_0acfe6=||do
	objStatusAnd(49, 0x4008)
	objStatusAnd(50, 0x4008)
	objStatusAnd(51, 0x4008)
	objStatusAnd(52, 0x4008)
	objIncHP(49, 1)
	objIncHP(50, 1)
	objIncHP(51, 1)
	objIncHP(52, 1)
	objIncMP(49, 1)
	objIncMP(50, 1)
	objIncMP(51, 1)
	objIncMP(52, 1)
end

-- fade background before introducing character and adding them to the party
-- called by map23, map57, map115, map209, etc
_0ad00f=||do
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
	end
end

-- called by map23, map57
_0ad015=||do
	for i=1,31 do
		changeBackgroundPalette{func=6, color=7, intensity=3}
	end
end

--_0b2e2b:
PartySetSolid=||do
	objSetSolid(49, true)
	objSetSolid(50, true)
	objSetSolid(51, true)
	objSetSolid(52, true)
end

--_0b2e34:
PartySetNotSolid=||do
	objSetSolid(49, false)
	objSetSolid(50, false)
	objSetSolid(51, false)
	objSetSolid(52, false)
end

--_0ce499:
RestoreParty=||do
	-- why not use objSetFullHPMP?
	objIncHP(49, math.huge)
	objIncHP(50, math.huge)
	objIncHP(51, math.huge)
	objIncHP(52, math.huge)
	objIncMP(49, math.huge)
	objIncMP(50, math.huge)
	objIncMP(51, math.huge)
	objIncMP(52, math.huge)
	objStatusAnd(49, 0x4000)	-- save only the "interceptor" flag
	objStatusAnd(50, 0x4000)
	objStatusAnd(51, 0x4000)
	objStatusAnd(52, 0x4000)
end

--_0ce566:
GameOver=||do
	setMap{mapIndex=5, dir=3, pos={0x08, 0x07}, noFadeIn=true, async=true}
	fadeOutSong{speed=160}
	objSetVehicle(49, 0, false)
	objSetVehicle(50, 0, false)
	objSetVehicle(51, 0, false)
	objSetVehicle(52, 0, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	objScript{objIndex=50, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	objScript{objIndex=52, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	objSetVisible(49, true)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	clearOverlay()
	shakeScreen(244)
	if not (
		mapFlagGet(mapFlagIndex.timer1)
		or mapFlagGet(mapFlagIndex.timer2)
		or mapFlagGet(mapFlagIndex.timer3)
		or mapFlagGet(mapFlagIndex.timer4)
	) then
		stopTimer(0)
		stopTimer(1)
		stopTimer(2)
		stopTimer(3)
	end

	fadeIn(4)
	waitForFade()
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 21, false)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(1/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(1)
	playSong(62)
	sleep(1)
	dialog("[KEYPRESS 96][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	fadeOutSong{speed=128}
	fadeOut(4)
	waitForFade()
	sleep(6/4)
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	sortObjects()
	setScreenLocked(false)
	reloadSavedGame()
end

--_0a5ea9:
PostBattle=||do
	if not battleFlagGet(64) then
		GameOver()
	end
end

--_0b69ff
NotEnoughGP=||do
	dialog("……Not enough money.", {bottomOfScreen=true})
end

-- recovery spring...
-- used by map70_touch2, map73_touch0, map133_touch0, map133_touch5
_0ba3ec=||do
	playSound(233)
	flashScreenColor(224)
	sleep(1/2)
	_0acfbd()
	dialog"Recovery spring"
end

--_0c9aeb:
SavePoint=||do
	if mapFlagGet(mapFlagIndex.somethingAboutSavePoints_437) then
		return
	elseif mapFlagGet(mapFlagIndex.somethingAboutSavePoints_307) then
		playSound(209)
		flashScreenColor(128)
		mapFlagSet(mapFlagIndex.somethingAboutSavePoints_437, true)
		mapFlagSet(mapFlagIndex.partyIsOnASavePoint, true)
		setUserControl(true)
	else
		--_0c9b01:
		playSound(209)
		flashScreenColor(128)
		sleep(1)
		mapFlagSet(mapFlagIndex.somethingAboutSavePoints_437, true)
		mapFlagSet(mapFlagIndex.somethingAboutSavePoints_307, true)
		mapFlagSet(mapFlagIndex.partyIsOnASavePoint, true)
		dialog"An eerie glow surrounds you.[CLEAR]Want info about Save Points?\n [PROMPT] Yes\n [PROMPT] No"
		callForDialogResult(
			||do
				dialog"At Save Points you can use a “Sleeping Bag” or “Tent”, and also save a game.[CLEAR]If you should perish, you'll automatically be able to play from your last save.[CLEAR]Though any GP, treasures, etc. you found will have to be found again, your Level and Exp. data will be retained.[CLEAR]You can save a game anywhere on the world map."
				setUserControl(true)
				-- wait does this's "return" return from this lambda or return to SavePoint()
				-- i.e. is this call-for-dialog-result
				-- or is it goto-for-dialog-result?
			end,
			assert(Return)
		)
		-- unreachable if 'callForDialogResult' branches instead of calls...
		--setUserControl(true)
	end
end

--_0c36a6:
MagiciteGhost=||do
	dialog"Seems you have a piece of Magicite.[CLEAR]Want to learn more about Espers?\n[PROMPT] Yes\n[PROMPT] No"
	callForDialogResult(
		||do
			dialog"To use an Esper it must be equipped. Choose “Skills” from the menu, then select “Espers.”[CLEAR]During battle, select Magic, and press up on the Control Pad. Press the A Button to use the Esper.[CLEAR]Remember, an Esper can only be used once per battle.[CLEAR]\n[TAB 9]Learning Magic[CLEAR]Learn new spells by equipping Espers. Switch Espers to learn different sets of spells.[CLEAR]The higher the “Learning Speed” the faster a spell is learned.[CLEAR]When equipped, some Espers will raise qualities (Strength, HP, MP etc.) to their maximum limits at the next “level up.”[END]"
		end,
		assert(Return)
	)
end

_0cd2e4=||do
	dialog"Wanna know how to ride a chocobo?"
	sleep(1/2)
	dialog"Press the A Button, or up on the Control Pad, to go forward.\nSteer with the Control Pad.[CLEAR]Press the B Button to dismount. Careful! Once you get off, the bird'll return to its pen!"
	mapFlagSet(308, true)
end

end	-- setfenv
