return |env|do setfenv(1, env)
---------------- map141_ ----------------
-- Phantom Train: Exterior (Front Cars)

-- also map146_touch9, map149_touch0, map149_touch1, map149_touch2, map153_touch5:
map141_touch0=||do
	if mapFlagGet(164) or mapFlagGet(437) then return end
	mapFlagSet(437, true)
	continueSong()
end

map141_touch1=||do
	mapFlagSet(1286, false)
	mapFlagSet(1287, true)
	mapFlagSet(1288, false)
	mapFlagSet(1289, false)
	setMap{mapIndex=149, dir=3, pos={0x1e, 0x07}, useStartEvent=true}
end
map141_touch2=||do
	mapFlagSet(1286, true)
	mapFlagSet(1287, false)
	mapFlagSet(1288, false)
	mapFlagSet(1289, false)
	setMap{mapIndex=151, dir=3, pos={0x19, 0x08}}
end
map141_touch3=||do
	mapFlagSet(1286, true)
	mapFlagSet(1287, false)
	mapFlagSet(1288, false)
	mapFlagSet(1289, false)
	setMap{mapIndex=151, dir=1, pos={0x02, 0x08}}
end
map141_touch4=||do
	mapFlagSet(382, true)
	mapFlagSet(1286, false)
	mapFlagSet(1287, true)
	mapFlagSet(1288, false)
	mapFlagSet(1289, false)
	setMap{mapIndex=151, dir=3, pos={0x19, 0x08}}
end

map141_touch5=||do
	mapFlagSet(382, true)
	mapFlagSet(1286, false)
	mapFlagSet(1287, true)
	mapFlagSet(1288, false)
	mapFlagSet(1289, false)
	setMap{mapIndex=151, dir=1, pos={0x02, 0x08}}
end
map141_touch6=||do
	if not mapFlagGet(432) then return end
	setMap{mapIndex=146, dir=0, pos={0x08, 0x0c}, useStartEvent=true}
	if mapFlagGet(377) then return end
	mapFlagSet(377, true)
	dialog"This is the engineer's room.\nGotta stop this thing…!"
end

map141_touch9=||do
	setCharSwitchFlags(0xde)
	if mapFlagGet(419) then
		--_0bae77
		_0ac5c1()
		if mapFlagGet(419) then
			--_0bae88
			SetPartyForCharFlag()
			partySetChars(5, 2, 3, 255)
			sortObjects()
			PartySetNotSolid()
			objScript{objIndex=50, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 3, 1)
			end}
			objScript{objIndex=51, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 3, 2)
			end}
			objScript{objIndex=52, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 3)
				objSetDir(objIndex, 3)
			end}
			sleep(1/2)
			objScript{objIndex=51, cb=|objIndex|do
				objSetDir(objIndex, 1)
			end}
			objScript{objIndex=50, cb=|objIndex|do
				objSetDir(objIndex, 1)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 1)
			end}
			sleep(1/2)
			dialog"Shall we be off?"
			sleep(6/4)
			objScript{objIndex=52, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 1)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 0, 4)
				objMove(objIndex, 1, 4)
			end}
			objSetVisible(52, false)
			deleteObj(52)
			charSetParty(7, 0)
			sortObjects()
			sleep(1/2)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 3)
			end}
			sleep(1/2)
			dialog"Guess we're on our own now…"
			objScript{objIndex=50, cb=|objIndex|do
				objMove(objIndex, 1, 1)
			end}
			objScript{objIndex=51, block=true, cb=|objIndex|do
				objMove(objIndex, 1, 2)
			end}
			PartySetSolid()
			PartyHideAllExceptLeaderAndGiveUserControl()
		end
		-- redundant?
		--elseif mapFlagGet(418) then return end
		return
	end
	_0ac5c1()
	if mapFlagGet(419) then
		--_0bad70
		SetPartyForCharFlag()
		partySetChars(5, 2, 255, 255)
		sortObjects()
		PartySetNotSolid()
		objScript{objIndex=50, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
		end}
		objScript{objIndex=52, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 3)
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=51, block=true, cb=|objIndex|do
			sleep(3/15)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 3)
			objSetDir(objIndex, 3)
		end}
		sleep(1/2)
		objScript{objIndex=50, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		sleep(1/2)
		dialog"Shall we be off?"
		sleep(6/4)
		objScript{objIndex=52, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 0, 4)
			objMove(objIndex, 1, 5)
		end}
		objScript{objIndex=51, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 0, 4)
			objMove(objIndex, 1, 4)
		end}
		objSetVisible(51, false)
		objSetVisible(52, false)
		deleteObj(51)
		deleteObj(52)
		charSetParty(7, 0)
		charSetParty(8, 0)
		sleep(1/2)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
		sleep(1/2)
		dialog"Guess we're on our own now…"
		objScript{objIndex=50, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 1)
		end}
		PartySetSolid()
		PartyHideAllExceptLeaderAndGiveUserControl()
	elseif mapFlagGet(418) then
		--_0badd4
		setCharSwitchFlags(0xde)
		sortObjects()

		if mapFlagGet(423) then
			SetPartyForCharFlag()
			PartySetNotSolid()
			partySetChars(5, 2, 255, 255)
			sortObjects()
			objScript{objIndex=50, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 3, 1)
			end}
			objScript{objIndex=51, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 3)
				objSetDir(objIndex, 3)
			end}
			sleep(1/2)
			objScript{objIndex=50, cb=|objIndex|do
				objSetDir(objIndex, 1)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 1)
			end}
			sleep(1/2)
			dialog"Shall we be off?"
			sleep(6/4)
			objScript{objIndex=51, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 1)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 0, 4)
				objMove(objIndex, 1, 4)
			end}
			objSetVisible(51, false)
			deleteObj(51)
			charSetParty(7, 0)
			sleep(1/2)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 3)
			end}
			sleep(1/2)
			dialog"Guess we're on our own now…"
			objScript{objIndex=50, block=true, cb=|objIndex|do
				objMove(objIndex, 1, 1)
			end}
			PartySetSolid()
			PartyHideAllExceptLeaderAndGiveUserControl()
		else
			--_0bae29
			SetPartyForCharFlag()
			partySetChars(5, 2, 255, 255)
			sortObjects()
			PartySetNotSolid()
			objScript{objIndex=50, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 3, 1)
			end}
			objScript{objIndex=51, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 3)
				objSetDir(objIndex, 3)
			end}
			sleep(1/2)
			objScript{objIndex=50, cb=|objIndex|do
				objSetDir(objIndex, 1)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 1)
			end}
			sleep(1/2)
			dialog"Shall we be off?"
			sleep(6/4)
			objScript{objIndex=51, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 1)
				objMove(objIndex, 1, 2)
				objMove(objIndex, 0, 4)
				objMove(objIndex, 1, 4)
			end}
			objSetVisible(51, false)
			deleteObj(51)
			charSetParty(8, 0)
			sortObjects()
			sleep(1/2)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 3)
			end}
			sleep(1/2)
			dialog"Guess we're on our own now…"
			objScript{objIndex=50, block=true, cb=|objIndex|do
				objMove(objIndex, 1, 1)
			end}
			PartySetSolid()
			PartyHideAllExceptLeaderAndGiveUserControl()
		end
	-- redundant?
	--elseif mapFlagGet(417) then return end
	end
end

map141_touch7=map141_touch8:=||do
	if not mapFlagGet(432) or not mapFlagGet(436) then return end
	if mapFlagGet(389) or not mapFlagGet(390) or not mapFlagGet(388) then
		--_0bb9d0
		dialog"Just throw this switch, and…\n[PAUSE]Huh? Nothing's happening!"
		return
	end
	dialog"Press this switch and the train'll stop."
	playSound(150)
	sleep(3/4)
	playSound(137)
	shakeScreen(218)
	sleep(1)
	shakeScreen(216)
	sleep(2)
	dialog"PHANTOM TRAIN: So! You've been slowing my progress!"
	mapFlagSet(58, true)
	mapFlagSet(377, false)
	sleep(3/4)
	playSound(146)
	sleep(2)
	eventBattle{eventBattleOptionsIndex=68, background=33}
	PostBattle()
	fadeIn()
	mapFlagSet(59, true)
	mapFlagSet(1303, false)
	dialog"PHANTOM TRAIN: I will let you go…\n[PAUSE]…but first there is something I must do…"
	fadeOut(4)
	waitForFade()
	fadeOutSong{speed=32}
	waitForSPC{port=3}
	playSong(0)
	objSetVisible(49, false)
	sortObjects()
	setMap{mapIndex=138, dir=0, pos={0x13, 0x09}, noFadeIn=true, async=true}
	setMapAnimationSpeed{tile=0, speed=8}
	setMapAnimationSpeed{tile=1, speed=8}
	setMapAnimationSpeed{tile=2, speed=8}
	setMapAnimationSpeed{tile=3, speed=8}
	setMapAnimationSpeed{tile=4, speed=8}
	sleep(2)
	playSound(146)
	sleep(1)
	fadeIn(8)
	waitForFade()
	playSound(146)
	sleep(5/4)
	playSong(0)
	sleep(5/4)
	playSong(60)
	sleep(3/4)
	mapFlagSet(460, true)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=20, vscroll=0}
	sleep(3/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=19, vscroll=0}
	sleep(1)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=18, vscroll=0}
	sleep(1)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=17, vscroll=0}
	sleep(1)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=16, vscroll=0}
	sleep(1)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=9, vscroll=0}
	sleep(1)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=8, vscroll=0}
	sleep(1)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=7, vscroll=0}
	sleep(1)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=6, vscroll=0}
	sleep(1)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=5, vscroll=0}
	sleep(3/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=4, vscroll=0}
	sleep(3/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=3, vscroll=0}
	sleep(3/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=2, vscroll=0}
	sleep(1)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=1, vscroll=0}
	sleep(1)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=0}
	sleep(2)
	playSound(146)
	sleep(1)
	playSound(146)
	sleep(7/4)
	playSong(0)
	setMap{mapIndex=153, dir=0, pos={0x08, 0x09}, noFadeIn=true}
	SetPartyForCharFlag()
	PartySetNotSolid()
	setScreenLocked(true)
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=3, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	fadeIn(2)
	sleep(5/4)
	shakeScreen(58)
	sleep(1)
	shakeScreen(56)
	sleep(1)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog("[CYAN]: Gulp…where are we?", {bottomOfScreen=true})
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		sleep(8/15)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=3, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		sleep(15/15)
		objMove(objIndex, 2, 4)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 3)
		sleep(2/15)
	end}
	fadeOut()
	waitForFade()
	sleep(7/4)
	PartySetSolid()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	setMap{mapIndex=139, dir=0, pos={0x31, 0x08}, noFadeIn=true, async=true}
	setMapLayer{layer=1, x=46, y=7, w=1, h=2, data={184, 200}}
	setMapLayer{layer=1, x=50, y=7, w=1, h=2, data={184, 201}}
	setMapLayer{layer=1, x=59, y=7, w=1, h=2, data={184, 200}}
	setMapLayer{layer=1, x=66, y=7, w=1, h=2, data={184, 201}}
	setMapLayer{layer=1, x=75, y=7, w=1, h=2, data={184, 200}}
	setMapLayer{layer=1, x=82, y=7, w=1, h=2, data={184, 201}}
	setMapLayer{layer=1, x=91, y=7, w=1, h=2, data={184, 200}}
	setMapLayer{layer=1, x=100, y=7, w=1, h=2, data={184, 201}}
	setMapLayer{layer=1, x=109, y=7, w=1, h=2, data={184, 200}}
	setMapLayer{layer=1, x=116, y=7, w=1, h=2, data={184, 190}}
	refreshMapLayerChanges()
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=16, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=2, _1scomp=true, hscroll=0, vscroll=0}
	objSetVisible(49, false)
	sortObjects()
	setMapLayer{layer=2, x=26, y=5, w=1, h=5, data={0, 0, 0, 0, 196}, refresh=true}
	for i=1,2 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
	end
	setMapAnimationSpeed{tile=0, speed=6}
	setMapAnimationSpeed{tile=1, speed=6}
	setMapAnimationSpeed{tile=2, speed=6}
	setMapAnimationSpeed{tile=3, speed=6}
	setMapAnimationSpeed{tile=4, speed=6}
	fadeIn()
	waitForFade()
	mapFlagSet(1527, true)
	sleep(3/4)
	setMapLayer{layer=1, x=48, y=7, w=1, h=2, data={6, 22}, refresh=true}
	playSound(44)
	createObj(32)
	sortObjects()
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(32, true)
	sortObjects()
	objScript{objIndex=32, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	sleep(1/2)
	dialog("[SABIN]: Hoo, boy!\nFinally got off…", {async=true})
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		sleep(5/15)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objAction(objIndex, 9, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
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
	waitForDialogWindow()
	createObj(33)
	sortObjects()
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(33, true)
	sortObjects()
	objScript{objIndex=33, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	charSwitch{
		{3, ||do
			createObj(34)
			sortObjects()
			objScript{objIndex=34, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 2)
			end}
			objSetVisible(34, true)
			sortObjects()
			objScript{objIndex=34, block=true, cb=|objIndex|do
				changeLayerPriority(2)
			end}
			objScript{objIndex=34, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 1)
				objSetDir(objIndex, 2)
			end}
		end},
	}
	sleep(6/4)
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	dialog"[SABIN]: We shouldn't be here. Let's go NOW!"
	objScript{objIndex=34, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	sleep(7/4)
	playSound(44)
	sleep(6/4)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(3/4)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(6/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=32, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=34, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=30, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 4)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 5)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 6)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 7)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		sleep(3/15)
		objMove(objIndex, 0, 7)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		sleep(6/15)
		objMove(objIndex, 0, 7)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		sleep(9/15)
		objMove(objIndex, 0, 7)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		sleep(12/15)
		objMove(objIndex, 0, 7)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		sleep(14/15)
		objMove(objIndex, 0, 7)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		sleep(16/15)
		objMove(objIndex, 0, 7)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 4)
	end}
	fadeInSong{song=23, speed=127, altStart=true}
	objWaitFor(48)
	sleep(15/4)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 4)
	end}
	sleep(3/4)
	objSetVisible(17, false)
	objSetVisible(18, false)
	objSetVisible(19, false)
	objSetVisible(20, false)
	objSetVisible(21, false)
	objSetVisible(22, false)
	objSetVisible(23, false)
	objSetVisible(24, false)
	objSetVisible(25, false)
	objSetVisible(26, false)
	objSetVisible(27, false)
	objSetVisible(28, false)
	objSetVisible(29, false)
	objSetVisible(30, false)
	objSetVisible(31, false)
	sortObjects()
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objAction(objIndex, 10, true)
	end}
	dialog"[CYAN]: No!!!\n[PAUSE]Elayne! [PAUSE]Owain!!"
	objScript{objIndex=32, cb=|objIndex|do
		objAction(objIndex, 11, true)
	end}
	objScript{objIndex=34, cb=|objIndex|do
		objAction(objIndex, 11, true)
	end}
	sleep(3/4)
	objScript{objIndex=34, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=34, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=32, cb=|objIndex|do
		repeat
			objAction(objIndex, 15, false)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(1/15)
		until false
	end}
	dialog"[SABIN]: [CYAN]!\nIs that your wife and child?"
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	playSound(146)
	sleep(1)
	objScript{objIndex=33, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=34, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(3/4)
	objScript{objIndex=32, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=34, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"Departing?!"
	spcInterrupt(0x802010)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=1, vscroll=0}
	sleep(1/2)
	objScript{objIndex=32, cb=|objIndex|do
		sleep(1/15)
		objAction(objIndex, 40, false)
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objJumpHigh(objIndex)
		sleep(2/15)
		objSetSpeed(objIndex, 3)
		objAction(objIndex, 31, false)
		objMove(objIndex, 2, 5)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=33, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 8)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=34, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		sleep(6/15)
		objSetDir(objIndex, 1)
		sleep(13/15)
		objAction(objIndex, 9, true)
		sleep(10/15)
		objSetSpeed(objIndex, 3)
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objMove(objIndex, 2, 5)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 8)
		objMove(objIndex, 1, 8)
	end}
	sleep(3/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=2, vscroll=0}
	objWaitFor(33)
	objScript{objIndex=33, cb=|objIndex|do
		repeat
			objAction(objIndex, 27, false)
			sleep(2/15)
			objSetDir(objIndex, 0)
			sleep(3/15)
		until false
	end}
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=3, vscroll=0}
	sleep(1)
	objSetVisible(32, false)
	objSetVisible(34, false)
	dialog("[CYAN]: Please, wait! [SLEEP 2][KEYPRESS][END]", {async=true})
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=4, vscroll=0}
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=5, vscroll=0}
	sleep(6/4)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 0)
	end}
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=6, vscroll=0}
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		changeLayerPriority(3)
	end}
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=7, vscroll=0}
	objSetSolid(17, false)
	objSetVisible(17, true)
	sleep(3/4)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	dialog("[CYAN]: Elayne! [SLEEP 2][KEYPRESS][END]", {async=true})
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		changeLayerPriority(3)
	end}
	objSetSolid(18, false)
	objSetVisible(18, true)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=8, vscroll=0}
	sleep(1/4)
	dialog("[CYAN]: Owain… [SLEEP 2][KEYPRESS][END]", {async=true})
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 4)
	end}
	sleep(1/4)
	objScript{objIndex=33, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=9, vscroll=0}
	sleep(1/4)
	objScript{objIndex=33, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 6)
		objMoveDiag(objIndex, 2)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 5)
	end}
	setMapAnimationSpeed{tile=0, speed=10}
	setMapAnimationSpeed{tile=1, speed=10}
	setMapAnimationSpeed{tile=2, speed=10}
	setMapAnimationSpeed{tile=3, speed=10}
	setMapAnimationSpeed{tile=4, speed=10}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=10, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=11, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=12, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=13, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=14, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=15, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=16, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=17, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=18, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=19, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=20, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=21, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=22, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=23, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=24, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=25, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=26, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=27, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=28, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=28, vscroll=0}
	sleep(3/4)
	dialog("My love.\nYou made me so happy.\nDon't forget me. [SLEEP 8][KEYPRESS][END]", {hideBG=true})
	sleep(1/4)
	dialog("Dad!\nI'll make sure Mom's all right! [SLEEP 8][KEYPRESS][END]", {hideBG=true})
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=29, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=30, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=31, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=32, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=33, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=34, vscroll=0}
	sleep(1/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=35, vscroll=0}
	sleep(1/4)
	fadeOutSong{speed=48}
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=0}
	sleep(2)
	playSound(146)
	sleep(3/4)
	scrollBackgroundLayer{layer=1, _1scomp=true, hscroll=0, vscroll=0}
	sleep(1)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		sleep(5/15)
		objAction(objIndex, 34, false)
	end}
	sleep(5/4)
	fadeOut(2)
	waitForFade()
	setScreenLocked(false)
	sleep(1)
	battleFlagSet(75, false)
	mapFlagSet(460, false)
	mapFlagSet(1286, false)
	mapFlagSet(1287, false)
	mapFlagSet(1288, false)
	mapFlagSet(1289, false)
	mapFlagSet(1527, false)
	mapFlagSet(388, false)
	mapFlagSet(389, false)
	mapFlagSet(390, false)
	objSetVisible(49, true)
	charSetParty(2, 0)
	charSwitch{
		{3, ||do
			mapFlagSet(1527, true)
			charSetParty(3, 0)
			mapFlagSet(397, true)
		end},
	}
	updateParty()

	setMap{mapIndex=137, dir=2, pos={0x0c, 0x0a}, noFadeIn=true, useStartEvent=true, async=true}
print('HERE\n'..traceback())
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
print('HERE\n'..traceback())
	fadeIn(4)
print('HERE\n'..traceback())
	waitForFade()
print('HERE\n'..traceback())
	startTimer{duration=1200, timerIndex=0, cb=||do
print('HERE\n'..traceback())
		fadeOut(4)
print('HERE\n'..traceback())
		-- TODO this is blocking forever
		--  until you manually set fadeThread to nil..
		waitForFade()
print('HERE\n'..traceback())
		setUserControl(false)
print('HERE\n'..traceback())
		charSetParty(2, 1)
print('HERE\n'..traceback())
		if mapFlagGet(397) then
			--_0bbee5
print('HERE\n'..traceback())
			mapFlagSet(1527, false)
print('HERE\n'..traceback())
			charSetParty(3, 1)
print('HERE\n'..traceback())
			mapFlagSet(397, false)
print('HERE\n'..traceback())
		end

		--_0bbeb0
print('HERE\n'..traceback())
		_0b6a37()
print('HERE\n'..traceback())
		PartyHideAllExceptLeaderAndGiveUserControl()
print('HERE\n'..traceback())
		setUserControl(false)
print('HERE\n'..traceback())
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
print('HERE\n'..traceback())
		setMap{mapIndex=0, dir=2, pos={0xb2, 0x5d}, async=true}
print('HERE\n'..traceback())
		endScript()
print('HERE\n'..traceback())
	end}
print('HERE\n'..traceback())
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
print('HERE\n'..traceback())
	setUserControl(true)
print('HERE\n'..traceback())
end

end	-- setfenv
