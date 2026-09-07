return |env|do setfenv(1, env)
---------------- Generic ----------------

--_a5eb4
-- not sure how this differs from a typical 'return'...
ReturnWorld=||do
	endScript()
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

--_0acb95:
PartyHideAllExceptLeaderAndGiveUserControl=||do
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	sortObjects()
	updateParty()
	setUserControl(true)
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

--_0c9aeb:
SavePoint=map9_touch0:=map34_touch0:=map84_touch2:=map88_touch0:=map103_touch0:=map110_touch1:=map114_touch0:=map114_touch1:=map126_touch0:=map146_touch10:=map149_touch6:=map153_touch4:=map179_touch1:=map207_touch5:=map240_touch3:=map270_touch0:=map272_touch0:=map279_touch0:=map291_touch1:=map300_touch6:=map315_touch63:=map317_touch8:=map322_touch0:=map331_touch1:=map353_touch0:=map354_touch3:=map355_touch7:=map358_touch0:=map375_touch2:=map386_touch0:=map394_touch20:=map402_touch0:=map405_touch4:=map410_touch3:=map412_touch1:=||do
	if mapFlagGet(mapFlagIndex.somethingAboutSavePoints_437) then return end
	if mapFlagGet(mapFlagIndex.somethingAboutSavePoints_307) then
		playSound(209)
		flashScreenColor(128)
		mapFlagSet(mapFlagIndex.somethingAboutSavePoints_437, true)
		mapFlagSet(mapFlagIndex.partyIsOnASavePoint, true)
		setUserControl(true)
		return
	end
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
		||do end
	)
	setUserControl(true)
end

--_0c36a6:
MagiciteGhost=map221_npc18:=||do
	dialog"Seems you have a piece of Magicite.[CLEAR]Want to learn more about Espers?\n[PROMPT] Yes\n[PROMPT] No"
	callForDialogResult(
		||do
			dialog"To use an Esper it must be equipped. Choose “Skills” from the menu, then select “Espers.”[CLEAR]During battle, select Magic, and press up on the Control Pad. Press the A Button to use the Esper.[CLEAR]Remember, an Esper can only be used once per battle.[CLEAR]\n[TAB 9]Learning Magic[CLEAR]Learn new spells by equipping Espers. Switch Espers to learn different sets of spells.[CLEAR]The higher the “Learning Speed” the faster a spell is learned.[CLEAR]When equipped, some Espers will raise qualities (Strength, HP, MP etc.) to their maximum limits at the next “level up.”[END]"
		end,
		||do end
	)
end

-- fade background before introducing character and adding them to the party
_0ad00f=||do
	for i=1,31 do
		changeBackgroundPalette{func=2, color=7, intensity=3}
	end
end

end	-- setfenv
