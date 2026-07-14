return |env|do setfenv(1, env)
---------------- map250_ ----------------
-- Vector Indoors & Banquet

map250_touch4=map250_touch5:=map250_touch6:=map250_touch7:=||do
	if not mapFlagGet(436) or mapFlagGet(437) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objJump(objIndex)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 9, false)
	end}
	sleep(2)
	playSound(95)
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objJump(objIndex)
		objMove(objIndex, 2, 1)
	end}
	mapFlagSet(437, true)
end

map250_start=||do
	if not mapFlagGet(314) or mapFlagGet(315) then return end
	if mapFlagGet(438) then return end
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(4/15)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 7)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 1)
	end}
	setMapLayer{layer=1, x=22, y=29, w=3, h=2, data={8, 9, 10, 24, 25, 26}, refresh=true}
	mapFlagSet(315, true)
	mapFlagSet(1581, false)
end
map250_npc4=map250_npc11:=map250_npc12:=||do
	dialog"Emperor Gestahl waits inside."
end
map250_npc7=||do
	if mapFlagGet(124) then return _0c83de() end
	dialog"The power of the Espers…\nPhenomenal…"
end
map250_npc8=||do
	if mapFlagGet(124) then return _0c83de() end
	dialog"Peace at last…"
end
_0c83de=||do
	if mapFlagGet(316) then return map250_npc3() end
	dialog"Dinner preparations underway.\nOne moment, please."
end -- return
map250_touch3=||do
	if mapFlagGet(156) then return end
	if mapFlagGet(157) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 5)
	end}
	sleep(1)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objJump(objIndex)
		objMoveDiag(objIndex, 3)
		objAction(objIndex, 9, false)
	end}
	sleep(6/4)
	dialog("KEFKA: Grrr!\nHow DARE they put me in a place like this!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=26, cb=|objIndex|do
		repeat
			objAction(objIndex, 36, false)
			sleep(1/15)
			objAction(objIndex, 37, false)
			sleep(1/15)
		until false
	end}
	dialog("KEFKA: I don't believe this!", {bottomOfScreen=true})
	sleep(1/2)
	for i=1,3 do
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
			sleep(2/15)
		end}
		playSound(205)
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	for i=1,9 do
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	sleep(1)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objMove(objIndex, 0, 2)
	end}
	sleep(1)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,2 do
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 19, false)
		end}
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	sleep(1/2)
	dialog("KEFKA: What a bore.", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 6)
	end}
	setScreenLocked(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,2 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 19, false)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
end
map250_touch0=||do
	if not mapFlagGet(436) or not mapFlagGet(432) or mapFlagGet(124) then return end
	PartySetNotSolid()
	objSetSolid(22, false)
	objSetSolid(21, false)
	dialog("GESTAHL: I've lost my will to fight…", {bottomOfScreen=true})
	sleep(1/2)
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 2)
	end}
	sleep(1/2)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 44, false)
	end}
	sleep(6/4)
	playSound(44)
	setMapLayer{layer=1, x=53, y=9, w=1, h=2, data={4, 20}, refresh=true}
	createObj(22)
	objSetVisible(22, true)
	sortObjects()
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 4)
	end}
	sortObjects()
	dialog("CID: The Emperor's had a change of heart…", {bottomOfScreen=true})
	SetPartyForCharFlag()
	PartySetNotSolid()
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
		sleep(6/15)
	end}
	dialog("Cid!!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	dialog("CID: The Espers came to save their friends. When they learned the others had perished, they went berserk,\n[CLEAR]\nand trashed the town…\nNever will I forget their shrieks of rage.", {bottomOfScreen=true})
	sleep(6/4)
	objScript{objIndex=23, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	dialog("SENTRY: We're hanging up our weapons and armor for good.", {bottomOfScreen=true})
	sleep(1)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	dialog("GESTAHL: The power of those Espers…\nI had no idea…\n[CLEAR]\nThey'll shred the world…!\nWe must get them to understand that we are no longer at war.", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
	end}
	sleep(6/4)
	dialog("CID: No human's going to make them sit down and listen…", {bottomOfScreen=true})
	sleep(1)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 4)
	end}
	sleep(1/2)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog("GESTAHL: But for now my friends…\nLet us feast and rejoice!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	playSound(44)
	setMapLayer{layer=1, x=55, y=9, w=1, h=2, data={4, 20}, refresh=true}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	objSetVisible(21, false)
	sortObjects()
	playSound(44)
	setMapLayer{layer=1, x=55, y=9, w=1, h=2, data={5, 21}, refresh=true}
	sleep(1/2)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog("CID: There're some people here who'd prefer to keep fighting.\n[CLEAR]\nPlease, before we dine, talk to as many soldiers as you can! Make them understand!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 4)
	end}
	objSetVisible(22, false)
	sortObjects()
	playSound(44)
	setMapLayer{layer=1, x=53, y=9, w=1, h=2, data={5, 21}, refresh=true}
	sleep(1/2)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 2)
	end}
	setScreenLocked(false)
	dialog"TROOPER: Please talk to as many soldiers as you can. You have 4 minutes until dinner."
	objScript{objIndex=50, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(8/15)
	end}
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	PartySetSolid()
	sleep(1/2)
	mapFlagSet(1582, false)
	mapFlagSet(1584, false)
	mapFlagSet(1588, true)
	PartySetSolid()
	mapFlagSet(124, true)
	vars[0] = 0
	startTimer{duration=14400, flags=7, cb=||do
		stopTimer(0)
		mapFlagSet(316, true)
		objSetScript(0, Return)
		objSetScript(1, Return)
		objSetScript(4, Return)
		objSetScript(5, Return)
		objSetScript(2, Return)
		objSetScript(11, Return)
		objSetScript(9, Return)
		setMap{mapIndex=5, dir=3, pos={0x08, 0x07}, noFadeIn=true}
		objSetVisible(49, false)
		sortObjects()
		fadeIn()
		waitForFade()
		dialog("\nThat evening, the banquet\nwith the Emperor took place.", {hideBG=true})
		sleep(1/2)
		mapFlagSet(1580, true)
		mapFlagSet(460, true)
		mapFlagSet(700, true)
		playSong(46)
		setMap{mapIndex=251, dir=0, pos={0x50, 0x19}, noFadeIn=true, useStartEvent=true}
		updateParty()
		fadeIn(4)
		waitForFade()
		objScript{objIndex=23, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 2)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objMove(objIndex, 1, 2)
			objMoveDiag(objIndex, 1)
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objSetDir(objIndex, 3)
		end}
		sleep(1/2)
		dialog"TROOPER: This way, please."
		objSetSolid(23, false)
		objScript{objIndex=23, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 4)
			objSetDir(objIndex, 2)
			sleep(2/15)
			objAction(objIndex, 25, true)
		end}
		sleep(1/2)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 3)
			objMoveDiag(objIndex, 0)
			objSetDir(objIndex, 0)
		end}
		SetPartyForCharFlag()
		PartySetNotSolid()
		objScript{objIndex=49, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=50, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
			objMoveDiag(objIndex, 3)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=51, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 1)
			objMoveDiag(objIndex, 0)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=52, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 3)
			objMoveDiag(objIndex, 0)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=23, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 6)
			sleep(6/15)
		end}
		objSetVisible(23, false)
		sortObjects()
		objSetSolid(23, true)
		PartySetSolid()
		sleep(1/2)
		setScreenLocked(true)
		objScript{objIndex=22, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 3)
		end}
		sleep(1/2)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=50, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=51, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=52, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
		sleep(1/2)
		dialog"CID: You can count me in as a Returner!"
		sleep(1/2)
		objScript{objIndex=22, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 2)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=50, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=51, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=52, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		sleep(1/2)
		objScript{objIndex=48, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 0, 5)
		end}
		sleep(1)
		dialog"GESTAHL: Imagine!\nAll of us here together, sharing a meal! First we must have a toast!"
		sleep(1/2)
		dialog"[PROMPT] To the Empire…\n[PROMPT] To the Returners…\n[PROMPT] To our hometowns…"
		callForDialogResult(
			||do
				dialog"GESTAHL: Well then…\nTo the Empire!"
				vars[0] += 2
				_0c8bb7()
				if not mapFlagGet(559) then _0c8be3() end
			end,
			||do
				dialog"GESTAHL: Well then…\nTo the Returners!"
				vars[0] += 1
				_0c8bb7()
				if not mapFlagGet(559) then _0c8be3() end
			end,
			||do
				dialog"GESTAHL: Well then…\nTo our hometowns!"
				vars[0] += 5
				_0c8bb7()
				if not mapFlagGet(559) then _0c8be3() end
			end
		)
	end}
	if mapFlagGet(496) then goto _0c85bc end
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	if mapFlagGet(497) then goto _0c85d5 end
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	setUserControl(true)
	objSetSolid(22, true)
	objSetSolid(21, true)
	setUserControl(true)
	do return end
::_0c85bc::
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 1)
	end}
	mapFlagSet(496, false)
	if mapFlagGet(497) then goto _0c85d5 end
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	setUserControl(true)
	objSetSolid(22, true)
	objSetSolid(21, true)
	setUserControl(true)
	do return end
::_0c85d5::
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 1)
	end}
	mapFlagSet(497, false)
	setUserControl(true)
	objSetSolid(22, true)
	objSetSolid(21, true)
	setUserControl(true)
end
_0c8bb7=||do
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 42, false)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
	end}
	objScript{objIndex=50, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
	end}
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
	end}
	objScript{objIndex=52, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
	end}
	sleep(2)
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
end
_0c8be3=||do
	dialog"GESTAHL: As you know, Kefka's in jail for war crimes.\nWhat shall we do with him?"
	sleep(1/2)
	dialog"[PROMPT] Leave him in jail…\n[PROMPT] Pardon him…\n[PROMPT] Execute him…"
	callForDialogResult(
		||do
			vars[0] += 5
			if not mapFlagGet(559) then _0c8c16() end
		end,
		||do
			vars[0] += 1
			if not mapFlagGet(559) then _0c8c16() end
		end,
		||do
			vars[0] += 3
			if not mapFlagGet(559) then _0c8c16() end
		end
	)
end -- return
_0c8c16=||do
	sleep(1/2)
	dialog"GESTAHL: Hmm…\nWell, let's let him stew in his cell for a while. Then we'll decide what to do."
	sleep(1)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 44, false)
	end}
	sleep(6/4)
	dialog"GESTAHL: I truly apologize about the poisoning of Doma.\nNo one dreamed Kefka would use poison."
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[PROMPT] What's done is done…\n[PROMPT] That was inexcusable.\n[PROMPT] Apologize again!!"
	callForDialogResult(
		||do
			vars[0] += 1
			if not mapFlagGet(559) then _0c8c58() end
		end,
		||do
			vars[0] += 5
			if not mapFlagGet(559) then _0c8c58() end
		end,
		||do
			vars[0] += 3
			if not mapFlagGet(559) then _0c8c58() end
		end
	)
end
_0c8c58=||do
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 44, false)
	end}
	sleep(1)
	dialog"GESTAHL: I'm so terribly sorry! Kefka's being severely punished, and we're cleaning up the poison."
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"GESTAHL: By the way…\nWith regard to General [CELES]…"
	sleep(3/4)
	dialog"[PROMPT] Was she an Imperial spy?\n[PROMPT] [CELES] is one of us!\n[PROMPT] We trust [CELES]!"
	callForDialogResult(
		||do
			vars[0] += 1
			if not mapFlagGet(559) then _0c8c99() end
		end,
		||do
			vars[0] += 5
			if not mapFlagGet(559) then _0c8c99() end
		end,
		||do
			vars[0] += 3
			if not mapFlagGet(559) then _0c8c99() end
		end
	)
end
_0c8c99=||do
	dialog"GESTAHL: Kefka was lying.\nGeneral [CELES] realized the war was stupid before anyone else.\n[CLEAR]\nThat's why she joined the returners. Any other questions for me?"
	sleep(3/4)
	dialog"[PROMPT] Why'd you start the war?\n[PROMPT] Why do you want peace now?\n[PROMPT] Why'd we have to talk to \n[TAB 6]your men?[END]"
	callForDialogResult(
		||do
			dialog"GESTAHL: My desire for power got the best of me.\nNow I've come to my senses."
			mapFlagSet(564, true)
			vars[0] += 2
			if not mapFlagGet(560) then
				mapFlagSet(560, true)
				mapFlagSet(561, true)
			end
			if not mapFlagGet(559) then _0c8cf9() end
		end,
		||do
			dialog"GESTAHL: I feel we need each other's help at this time…"
			mapFlagSet(565, true)
			vars[0] += 2
			if not mapFlagGet(560) then
				mapFlagSet(560, true)
				mapFlagSet(562, true)
			end
			if not mapFlagGet(559) then _0c8cf9() end
		end,
		||do
			dialog"GESTAHL: Some of my men refuse to embrace peace. I felt they'd understand if they actually met you face to face."
			mapFlagSet(566, true)
			vars[0] += 2
			if not mapFlagGet(560) then
				mapFlagSet(560, true)
				mapFlagSet(563, true)
			end
			if not mapFlagGet(559) then _0c8cf9() end
		end
	)
end
_0c8cf9=||do
	sleep(1)
	dialog"GESTAHL: With your permission, I'd like to talk about the Espers…"
	sleep(1/2)
	dialog"[PROMPT] One more question please!\n[PROMPT] Okay."
	callForDialogResult(_0c8d09, _0c8d7d)
end
_0c8d09=||do
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 42, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	dialog"[PROMPT] Why'd you start the war?\n[PROMPT] Why do you want peace now?\n[PROMPT] Why'd we have to talk to \n[TAB 6]your men?[END]"
	callForDialogResult(
		||do
			if mapFlagGet(564) then return _0c8d61() end
			dialog"GESTAHL: My desire for power got the best of me.\nNow I've come to my senses."
			vars[0] += 2
			mapFlagSet(564, true)
			if not mapFlagGet(559) then _0c8d71() end
		end,
		||do
			if mapFlagGet(565) then return _0c8d61() end
			dialog"GESTAHL: I feel we need each other's help at this time…"
			vars[0] += 2
			mapFlagSet(565, true)
			if not mapFlagGet(559) then _0c8d71() end
		end,
		||do
			if mapFlagGet(566) then return _0c8d61() end
			dialog"GESTAHL: Some of my men refuse to embrace peace. I felt they'd understand if they actually met you face to face."
			vars[0] += 2
			mapFlagSet(566, true)
			if not mapFlagGet(559) then _0c8d71() end
		end
	)
end
_0c8d61=||do
	sleep(1/2)
	dialog"GESTAHL: I assure you, I have answered your questions truthfully."
	sleep(1/2)
	vars[0] -= 10
	if not mapFlagGet(559) then _0c8d71() end
end -- return
_0c8d71=||do
	sleep(1/2)
	dialog"[PROMPT] One more question please!\n[PROMPT] Let's talk about Espers…"
	callForDialogResult(_0c8d09, _0c8d7d)
end
_0c8d7d=||do
	sleep(1/2)
	dialog"GESTAHL: My Empire's been decimated by the Espers that emerged from the sealed gate.\n[CLEAR]\nThey're acting spiteful. Unless they're stopped, they'll rip the world asunder!"
	sleep(1/2)
	dialog"[PROMPT] Yes, the Espers have gone\n[TAB 5]too far.\n[PROMPT] But you unleashed their\n[TAB 5]power!![END]G"
	callForDialogResult(
		||do
			vars[0] += 5
			if not mapFlagGet(559) then _0c8da3() end
		end,
		||do
			vars[0] += 2
			if not mapFlagGet(559) then _0c8da3() end
		end
	)
end
_0c8da3=||do
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 44, false)
		sleep(12/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"GESTAHL: After the Espers went on their rampage, I knew I couldn't go on with my war.\n[CLEAR]\nI asked myself why I had started it in the first place.\nBy the way…\n[CLEAR]\nAbout those questions you asked me…\nwhich did you ask first?"
	dialog"[PROMPT] Why'd you start the war?\n[PROMPT] Why do you want peace now?\n[PROMPT] Why'd we have to talk to \n[TAB 6]your men?[END]"
	callForDialogResult(
		||do
			if not mapFlagGet(561) then return _0c8def() end
			vars[0] = vars[0] + 5
			if not mapFlagGet(559) then return _0c8def() end
		end,
		||do
			if not mapFlagGet(562) then return _0c8def() end
			vars[0] = vars[0] + 5
			if not mapFlagGet(559) then return _0c8def() end
		end,
		||do
			if not mapFlagGet(563) then return _0c8def() end
			vars[0] = vars[0] + 5
			if not mapFlagGet(559) then return _0c8def() end
		end
	)
end -- return
_0c8def=||do
	sleep(1/2)
	dialog"GESTAHL: Right. Anyway, more than anything I want peace. That's my true dream. I want you to understand that!"
	sleep(1/2)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog"CID: You seem a bit tired.\nCare for a rest break?"
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	dialog"[PROMPT] Yes, let's take a break.\n[PROMPT] Let's keep talking."
	callForDialogResult(
		||do
			objScript{objIndex=22, block=true, cb=|objIndex|do
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			PartySetNotSolid()
			objScript{objIndex=51, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 3, 2)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=50, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 2)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=52, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 3, 4)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
				sleep(16/15)
			end}
			objSetVisible(50, false)
			objSetVisible(51, false)
			objSetVisible(52, false)
			sortObjects()
			updateParty()
			objScript{objIndex=48, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 5)
			end}
			sleep(1/2)
			setScreenLocked(false)
			setUserControl(true)
			PartySetSolid()
			mapFlagSet(437, true)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 2)
			end}
			setUserControl(true)
		end,
		||do
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=50, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=51, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=52, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=22, block=true, cb=|objIndex|do
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 0)
			end}
			_0c8ece()
		end
	)
end

-- called by banquet's "yes take a break"
--  and map251_touch0
_0c8ece=||do
	sleep(1/2)
	dialog"GESTAHL: Is there anything you wish to hear me say?"
	sleep(1/2)
	dialog"[PROMPT] That all you really want\n[TAB 5]is peace.\n[PROMPT] That your war's truly over.\n[PROMPT] That you're sorry…[END]"
	callForDialogResult(
		||do
			dialog"GESTAHL: I understand.\nMy only dream in life is…peace! Now I must ask for a favor…"
			vars[0] += 3
			if not mapFlagGet(559) then _0c8f0b() end
		end,
		||do
			dialog"GESTAHL: I understand.\nI've ordered this war to be over! Now I must ask for a favor…"
			vars[0] += 5
			if not mapFlagGet(559) then _0c8f0b() end
		end,
		||do
			dialog"GESTAHL: I understand.\nI'm truly sorry for what I've done! Now I must ask for a favor…"
			vars[0] += 1
			if not mapFlagGet(559) then _0c8f0b() end
		end
	)
end
_0c8f0b=||do
	sleep(1)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	dialog"GESTAHL: After they devastated my Empire, the Espers headed northward, toward Crescent Island.\n[CLEAR]\nThey must be found…!\nWe must tell them we're no longer their enemy.\n[CLEAR]\nAfter all that I have put them through, it is up to me to set things right.\n[CLEAR]\nThat is why… [PAUSE]\nI need to borrow [TERRA]'s power."
	sleep(1/2)
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"Only [TERRA] can bridge the gap between Esper and human."
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	dialog"GESTAHL: We must make for Crescent Island aboard the freighter from Albrook.\n[CLEAR]\nWill you accompany me?\n[PROMPT] Yes\n[PROMPT] No"
	callForDialogResult(
		||do
			vars[0] += 3
			_0c8f62()
		end,
		_0c8f53
	)
end -- return
_0c8f53=||do
	dialog"GESTAHL: We cannot simply ignore the Espers!!\n[CLEAR]\nPlease…come with me!\n[PROMPT] Yes\n[PROMPT] No"
	callForDialogResult(
		_0c8f62,
		_0c8f53
	)
end
_0c8f62=||do
	dialog"GESTAHL: I'll have my finest warrior accompany us!\nGeneral Leo!"
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	createObj(17)
	objSetVisible(17, true)
	sortObjects()
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 3)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 4)
	end}
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(7/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"LEO: I'm General Leo\nNice to meet you."
	setCharSwitchFlags(0xde)
	if mapFlagGet(421) then
		sleep(1)
		dialog("[SABIN]: Didn't I see you at Doma?\n…I'm SURE I did…\nSo that was General Leo…", {bottomOfScreen=true})
	end
	setCharSwitchFlags(0xde)
	if mapFlagGet(418) then
		sleep(6/4)
		dialog"LEO: You! You're [CYAN], liege to the king of Doma!\nPlease forgive me for not being there to stop Kefka…\n[CLEAR]\n[CYAN]: ……\nThat wasn't your fault."
	end
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 5)
		objMove(objIndex, 2, 5)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=50, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=52, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	dialog"LEO: I'll be waiting for you in Albrook."
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
	end}
	objSetVisible(17, false)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=50, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"GESTAHL: We must find the Espers and come to terms with them! You are our last hope!"
	sleep(1)
	fadeOut(4)
	waitForFade()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 5)
	end}
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	sortObjects()
	objSetVisible(16, false)
	objSetVisible(18, false)
	objSetVisible(19, false)
	objSetVisible(20, false)
	objSetVisible(21, false)
	objSetVisible(22, false)
	sortObjects()
	setCharSwitchFlags(0xe1)
	if mapFlagGet(427) then
		createObj(11)
		sortObjects()
		objScript{objIndex=11, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objSetPos(objIndex, 77, 23)
			objSetDir(objIndex, 1)
		end}
		objSetVisible(11, true)
		objUnequipAll(11)
	end
	setCharSwitchFlags(0xe1)
	if mapFlagGet(426) then
		createObj(10)
		sortObjects()
		objScript{objIndex=10, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objSetPos(objIndex, 77, 21)
			objSetDir(objIndex, 1)
		end}
		objSetVisible(10, true)
		objUnequipAll(10)
	end
	mapFlagSet(752, true)
	mapFlagSet(753, true)
	mapFlagSet(754, true)
	mapFlagSet(756, true)
	mapFlagSet(757, true)
	mapFlagSet(761, true)
	mapFlagSet(758, false)
	mapFlagSet(755, false)
	mapFlagSet(759, false)
	mapFlagSet(760, false)
	objSetFullHPMP(1)
	objSetFullHPMP(0)
	createObj(0)
	createObj(1)
	createObj(4)
	createObj(5)
	createObj(2)
	createObj(9)
	sortObjects()
	objUnequipAll(2)
	objUnequipAll(4)
	objUnequipAll(5)
	objUnequipAll(9)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetPos(objIndex, 81, 23)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetPos(objIndex, 79, 22)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetPos(objIndex, 79, 23)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetPos(objIndex, 80, 25)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetPos(objIndex, 80, 21)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetPos(objIndex, 78, 24)
		objSetDir(objIndex, 1)
	end}
	objSetVisible(0, true)
	objSetVisible(1, true)
	objSetVisible(4, true)
	objSetVisible(5, true)
	objSetVisible(2, true)
	objSetVisible(9, true)
	fadeIn(8)
	waitForFade()
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[LOCKE]: If [TERRA] goes, I'll go."
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog"[TERRA]: [LOCKE]…\nThank you…"
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"[LOCKE]: The rest of you wait here. I smell a rat…"
	sleep(1/2)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(4/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog"[EDGAR]: Agreed…\nIt's hard to trust the Emperor just like that…"
	sleep(1/2)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	sleep(1/2)
	dialog"[CYAN]: We'll stay here and investigate."
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[LOCKE]: Please do.\nLeave no stone unturned!"
	objScript{objIndex=9, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"[EDGAR]: Right.\nAnd you be careful!"
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(4/15)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	fadeOut(8)
	waitForFade()
	_0acb25()
	charSetParty(0, 1)
	charSetParty(4, 0)
	charSetParty(5, 0)
	charSetParty(2, 0)
	charSetParty(6, 0)
	charSetParty(9, 0)
	charSetParty(3, 0)
	sortObjects()
	setCharSwitchFlags(0xe1)
	if mapFlagGet(427) then
		charSetParty(11, 0)
		objSetVisible(11, false)
		deleteObj(11)
		sortObjects()
	end
	setCharSwitchFlags(0xe1)
	if mapFlagGet(426) then
		charSetParty(10, 0)
		objSetVisible(10, false)
		deleteObj(10)
		sortObjects()
	end
	charSetParty(1, 1)
	sortObjects()
	deleteObj(4)
	deleteObj(5)
	deleteObj(2)
	deleteObj(9)
	sortObjects()
	objSetVisible(0, false)
	objSetVisible(1, false)
	objSetVisible(4, false)
	objSetVisible(5, false)
	objSetVisible(2, false)
	objSetVisible(9, false)
	updateParty()
	RestoreParty()
	mapFlagSet(1580, false)
	mapFlagSet(1588, false)
	mapFlagSet(1590, true)
	mapFlagSet(1596, true)
	mapFlagSet(1614, false)
	setCharSwitchFlags(0xe1)
	if mapFlagGet(427) then
		mapFlagSet(1591, true)
		charSetParty(11, 0)
		objSetVisible(11, false)
		deleteObj(11)
		sortObjects()
	end
	setCharSwitchFlags(0xe1)
	if mapFlagGet(426) then
		mapFlagSet(1592, true)
	end
	mapFlagSet(125, true)
	mapFlagSet(460, false)
	mapFlagSet(700, false)
	mapFlagSet(1300, false)
	mapFlagSet(1301, true)
	mapFlagSet(1628, false)
	mapFlagSet(1629, true)
	mapFlagSet(1633, false)
	mapFlagSet(1635, false)
	setMap{mapIndex=251, dir=2, pos={0x50, 0x19}, useStartEvent=true, async=true}
	setScreenLocked(false)
	setUserControl(true)
end

-- common function? called from banquet and others
_0acb25=||do
	_0ac5c1()
	if not mapFlagGet(419) then return end
	setCharSwitchFlags(0xde)
	charSwitch{
		{0, ||do
			charSetParty(0, 0)
		end},
		{1, ||do
			charSetParty(1, 0)
		end},
		{4, ||do
			charSetParty(4, 0)
		end},
		{6, ||do
			charSetParty(6, 0)
		end},
		{5, ||do
			charSetParty(5, 0)
		end},
		{2, ||do
			charSetParty(2, 0)
		end},
		{3, ||do
			charSetParty(3, 0)
		end},
		{7, ||do
			charSetParty(7, 0)
		end},
		{8, ||do
			charSetParty(8, 0)
		end},
		{9, ||do
			charSetParty(9, 0)
		end},
		{10, ||do
			charSetParty(10, 0)
		end},
		{11, ||do
			charSetParty(11, 0)
		end},
		{12, ||do
			charSetParty(12, 0)
		end},
		{13, ||do
			charSetParty(13, 0)
		end},
	}
end

-- another common function...
_0ac5c1=||do
	mapFlagSet(292, false)
	mapFlagSet(293, false)
	mapFlagSet(294, false)
	setCharSwitchFlags(0xde)
	if mapFlagGet(416) then
		_0ac680()
	end
	if mapFlagGet(417) then
		_0ac680()
	end
	if mapFlagGet(418) then
		_0ac680()
	end
	if mapFlagGet(419) then
		_0ac680()
	end
	if mapFlagGet(420) then
		_0ac680()
	end
	if mapFlagGet(421) then
		_0ac680()
	end
	if mapFlagGet(422) then
		_0ac680()
	end
	if mapFlagGet(423) then
		_0ac680()
	end
	if mapFlagGet(424) then
		_0ac680()
	end
	if mapFlagGet(425) then
		_0ac680()
	end
	if mapFlagGet(426) then
		_0ac680()
	end
	if mapFlagGet(427) then
		_0ac680()
	end
	if mapFlagGet(428) then
		_0ac680()
	end
	if mapFlagGet(429) then
		_0ac680()
	end
	mapFlagSet(419, false)
	mapFlagSet(418, false)
	mapFlagSet(417, false)
	mapFlagSet(416, false)
	if not mapFlagGet(293) or not mapFlagGet(294) then
--_0ac667:
		if not mapFlagGet(293) or mapFlagGet(294) then
--_0ac672:
			if mapFlagGet(293) or not mapFlagGet(294) then
--_0ac67d:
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
_0ac680=||do
	if not mapFlagGet(292) then
--_0ac6a9:
		mapFlagSet(292, true)
	elseif not mapFlagGet(293) or mapFlagGet(294) then
--_0ac691:
		if mapFlagGet(293) or not mapFlagGet(294) then
--_0ac69e:
			if not (
				mapFlagGet(293)
				or mapFlagGet(294)
			) then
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

map250_touch1=||do
	if mapFlagGet(316) or mapFlagGet(496) then return end
	objSetSolid(23, false)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=49, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 1, 1)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	objSetSolid(23, true)
	mapFlagSet(496, true)
end
map250_touch2=||do
	if mapFlagGet(316) or mapFlagGet(497) then return end
	objSetSolid(24, false)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=49, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 3, 1)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	objSetSolid(24, true)
	mapFlagSet(497, true)
end
map250_npc0=||do
	dialog"The Espers that emerged from the gate are terrifying the Empire!"
	if mapFlagGet(535) or not mapFlagGet(124) or mapFlagGet(316) then return end
	_0c88bf()
	mapFlagSet(535, true)
end
map250_npc1=||do
	dialog"We've lost our will to fight."
	if mapFlagGet(536) or not mapFlagGet(124) or mapFlagGet(316) then return end
	_0c88bf()
	mapFlagSet(536, true)
end
map250_npc2=||do
	dialog"Kefka's been imprisoned for unspeakable war crimes.\nHe's on his last legs…"
	if mapFlagGet(537) or not mapFlagGet(124) or mapFlagGet(316) then return end
	_0c88bf()
	mapFlagSet(537, true)
end
map250_npc3=||do
	dialog"The war's over…"
	if mapFlagGet(538) or not mapFlagGet(124) or mapFlagGet(316) then return end
	_0c88bf()
	mapFlagSet(538, true)
end

map250_npc9=||do
	dialog"Kefka! Using poison…\nhow low can you get?!\nI've always hated you!"
	if mapFlagGet(543) or not mapFlagGet(124) or mapFlagGet(316) then return end
	_0c88bf()
	mapFlagSet(543, true)
end

map250_npc14=||do
	dialog"I oppose peace!"
	if mapFlagGet(550) then return end
	eventBattle{eventBattleOptionsIndex=27, background=63}
	if not battleFlagGet(64) then
		flashScreenColor(32)
		if not mapFlagGet(559) then goto _0c87ed end
	end
--_0c87cf:
	if not battleFlagGet(69) then
		flashScreenColor(128)
		if not mapFlagGet(559) then goto _0c87ed end
	end
--_0c87dc:
	if not battleFlagGet(68) then
		flashScreenColor(64)
		if not mapFlagGet(559) then goto _0c87ed end
	end
--_0c87e9:
	vars[0] += 5
::_0c87ed::
	fadeIn()
	waitForFade()
	dialog"Some people fight harder after they're cast down!"
	_0c88bf()
	mapFlagSet(550, true)
end
map250_npc15=||do
	dialog"The Empire'll never die!"
	if mapFlagGet(551) then return end
	_0c88bf()
	mapFlagSet(551, true)
end
map250_npc16=||do
	dialog"You deserve a thrashing!"
	if mapFlagGet(552) then return end
	eventBattle{eventBattleOptionsIndex=27, background=63}
	if not battleFlagGet(64) then
		flashScreenColor(32)
		if not mapFlagGet(559) then goto _0c8840 end
	end
--_0c8822:
	if not battleFlagGet(69) then
		flashScreenColor(128)
		if not mapFlagGet(559) then goto _0c8840 end
	end
--_0c882f:
	if not battleFlagGet(68) then
		flashScreenColor(64)
		if not mapFlagGet(559) then goto _0c8840 end
	end
--_0c883c:
	vars[0] += 5
::_0c8840::
	fadeIn()
	waitForFade()
	dialog"You're strong…\nMaybe you really CAN defeat the Espers…"
	_0c88bf()
	mapFlagSet(552, true)
end
map250_npc17=||do
	dialog"Espers…\nWho'd have dreamed they were that powerful…"
	if mapFlagGet(553) then return end
	_0c88bf()
	mapFlagSet(553, true)
end
map250_npc18=||do
	dialog"We'll never knuckle under…"
	if mapFlagGet(554) then return end
	_0c88bf()
	mapFlagSet(554, true)
end

map250_touch8=||do
	if not mapFlagGet(125) or mapFlagGet(568) then return end
	setCharSwitchFlags(0xe1)
	if mapFlagGet(427) then
		mapFlagSet(1591, true)
		charSetParty(11, 0)
		objSetVisible(11, false)
		deleteObj(11)
		sortObjects()
	end
	createObj(20)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetPos(objIndex, 23, 20)
		objSetDir(objIndex, 0)
	end}
	objSetVisible(20, true)
	sortObjects()
	objSetSolid(20, false)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 7)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"A message from the Emperor…\nBecause you were able to talk to so many soldiers, you are to be rewarded as follows."
	sleep(1/2)
	dialog"Imperial troops have withdrawn from South Figaro."
	_0ac7f1()
	mapFlagSet(630, true)
	vars[0] = vars[0] < 50 and 1 or 0
	charSwitch{
		{2, _0c926e},
		{0, _0c9223},
		{1, _0c9223},
	}
end
_0c9223=||do
	dialog"In addition, our troops have also pulled out of Doma."
	mapFlagSet(1298, false)
	mapFlagSet(631, true)
	vars[0] = vars[0] < 67 and 1 or 0
	charSwitch{
		{2, _0c926e},
		{0, _0c923b},
		{1, _0c923b},
	}
end
_0c923b=||do
	dialog"We hereby give you the right to take any weapons you desire from the Imperial base to the east, near the sealed gate."
	_0b2566()
	mapFlagSet(632, true)
	vars[0] = vars[0] < 77 and 1 or 0
	charSwitch{
		{2, _0c926e},
		{0, _0c9254},
		{1, _0c9254},
	}
end
_0c9254=||do
	dialog"And this is from the Emperor himself…\n[CLEAR]\n\n[TAB 5]Received “Tintinabar.”[END]"
	giveItem(229)
	vars[0] = vars[0] < 90 and 1 or 0
	charSwitch{
		{2, _0c926e},
		{0, _0c9269},
		{1, _0c9269},
	}
end
_0c9269=||do
	dialog"Your behavior at the banquet was impeccable. Please take this as well!\n[CLEAR]\n\n[TAB 5]Received “Charm Bangle.”[END]"
	giveItem(223)
	_0c926e()
end
_0c926e=||do
	sleep(1/2)
	dialog"Well…"
	sleep(1/2)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 7)
	end}
	objSetVisible(20, false)
	sortObjects()
	objSetSolid(20, true)
	vars[0] = 0
	mapFlagSet(568, true)
	setUserControl(true)
end
map250_npc19=||do
	dialog"[EDGAR]: Albrook's a port to the south of the Empire.\nA Magitek Armor hauling ship plies the waters between……\n[CLEAR]\n……there and Crescent Island…\nWe'll penetrate the Imperial base. You deal with the Espers!"
	deleteObj(4)
	sortObjects()
	objSetVisible(4, false)
end
map250_npc20=||do
	dialog"[CYAN]: Never will I be able to forgive Kefka…"
	deleteObj(2)
	sortObjects()
	objSetVisible(2, false)
end

end	-- setfenv
