local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map377_ ----------------
-- Imperial Base: Exterior

local commonEvents = require 'ff6.event.common'
local _0b0e1c = commonEvents!._0b0e1c
local PostBattle = commonEvents!.PostBattle
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local CountParty = commonEvents!.CountParty

-- only called by map377
local _0b2627=||do
	setCharSwitchFlags(0xde)
	if not eventFlagGet(417) then
		createObj(1)
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objSetPos(objIndex, 6, 17)
			objSetDir(objIndex, 1)
		end}
		objSetVisible(1, true)
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objAction(objIndex, 34, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
		end}
		dialog"What happened?"
		eventFlagSet(496, true)
	end
	if eventFlagGet(496) then return end
	if not eventFlagGet(418) then
		createObj(2)
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objSetPos(objIndex, 6, 17)
			objSetDir(objIndex, 1)
		end}
		objSetVisible(2, true)
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objAction(objIndex, 34, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
		end}
		dialog"What happened?"
		eventFlagSet(496, true)
	end
	if eventFlagGet(496) then return end
	if not eventFlagGet(420) then
		createObj(4)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetPos(objIndex, 6, 17)
			objSetDir(objIndex, 1)
		end}
		objSetVisible(4, true)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 34, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
		end}
		dialog"What happened?"
		eventFlagSet(496, true)
	end
	if eventFlagGet(496) then return end
	if not eventFlagGet(421) then
		createObj(5)
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objSetPos(objIndex, 6, 17)
			objSetDir(objIndex, 1)
		end}
		objSetVisible(5, true)
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objAction(objIndex, 34, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
		end}
		dialog"What happened?"
		eventFlagSet(496, true)
	end
	if eventFlagGet(496) then return end
	if not eventFlagGet(425) then
		createObj(9)
		objScript{objIndex=9, block=true, cb=|objIndex|do
			objSetPos(objIndex, 6, 17)
			objSetDir(objIndex, 1)
		end}
		objSetVisible(9, true)
		objScript{objIndex=9, block=true, cb=|objIndex|do
			objAction(objIndex, 34, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
		end}
		dialog"What happened?"
	end
end

-- only called by map377
local _0b26d4=||do
	setCharSwitchFlags(0xde)
	if not eventFlagGet(417) then
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objAction(objIndex, 34, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
		end}
		dialog"Then, the Empire's citizens ran off, as though they were terrified."
		eventFlagSet(498, true)
	end
	if eventFlagGet(498) then return end
	if not eventFlagGet(418) then
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objAction(objIndex, 34, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
		end}
		dialog"Then, the Empire's citizens ran off, as though they were terrified."
		eventFlagSet(498, true)
	end
	if eventFlagGet(498) then return end
	if not eventFlagGet(420) then
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 34, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
		end}
		dialog"Then, the Empire's citizens ran off, as though they were terrified."
		eventFlagSet(498, true)
	end
	if eventFlagGet(498) then return end
	if not eventFlagGet(421) then
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objAction(objIndex, 34, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
		end}
		dialog"Then, the Empire's citizens ran off, as though they were terrified."
		eventFlagSet(498, true)
	end
	if eventFlagGet(498) then return end
	if not eventFlagGet(425) then
		objScript{objIndex=9, block=true, cb=|objIndex|do
			objAction(objIndex, 34, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
		end}
		dialog"Then, the Empire's citizens ran off, as though they were terrified."
	end
end

-- only called by map377
local _0b274a=||do
	setCharSwitchFlags(0xde)
	if not eventFlagGet(417) then
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objAction(objIndex, 34, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
		end}
		dialog"Toward the capital…"
		eventFlagSet(500, true)
	end
	if eventFlagGet(500) then return end
	if not eventFlagGet(418) then
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objAction(objIndex, 34, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
		end}
		dialog"Toward the capital…"
		eventFlagSet(500, true)
	end
	if eventFlagGet(500) then return end
	if not eventFlagGet(420) then
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 34, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
		end}
		dialog"Toward the capital…"
		eventFlagSet(500, true)
	end
	if eventFlagGet(500) then return end
	if not eventFlagGet(421) then
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objAction(objIndex, 34, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
		end}
		dialog"Toward the capital…"
		eventFlagSet(500, true)
	end
	if eventFlagGet(500) then return end
	if not eventFlagGet(425) then
		objScript{objIndex=9, block=true, cb=|objIndex|do
			objAction(objIndex, 34, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
		end}
		dialog"Toward the capital…"
	end
end

-- only called by map377
local _0b27c0=||do
	setCharSwitchFlags(0xde)
	if not eventFlagGet(417) then
		deleteObj(1)
		sortObjects()
		eventFlagSet(502, true)
	end
	if eventFlagGet(502) then return end
	if not eventFlagGet(418) then
		deleteObj(2)
		sortObjects()
		eventFlagSet(502, true)
	end
	if eventFlagGet(502) then return end
	if not eventFlagGet(420) then
		deleteObj(4)
		sortObjects()
		eventFlagSet(502, true)
	end
	if eventFlagGet(502) then return end
	if not eventFlagGet(421) then
		deleteObj(5)
		sortObjects()
		eventFlagSet(502, true)
	end
	if eventFlagGet(502) then return end
	if not eventFlagGet(425) then
		deleteObj(9)
		sortObjects()
	end
end

-- only called by map377
local _0b2569=||do
	_0b0e1c()
	eventBattle{eventBattleOptionsIndex=39, background=63}
	PostBattle()
	updateParty()
	setMap{mapIndex=377, dir=3, pos={0x06, 0x11}, async=true}
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	dialog"\n[TAB 6]Chucked out…![END]"
end

map.npc[1]=map.npc[3]:=map.npc[5]:=map.npc[7]:=map.npc[8]:=||do
	_0b2569()
	setMap{mapIndex=0, dir=3, pos={0xa4, 0xc2}}
	endScript()
end
map.npc[2]=map.npc[4]:=map.npc[6]:=map.npc[9]:=||do
	_0b2569()
	setMap{mapIndex=0, dir=3, pos={0xa4, 0xc2}}
	endScript()
end
map.npc[0]=||do
	_0b0e1c()
	eventBattle{eventBattleOptionsIndex=40, background=63}
	PostBattle()
	updateParty()
	setMap{mapIndex=377, dir=3, pos={0x06, 0x11}, async=true}
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	dialog"\n[TAB 6]Chucked out…![END]"
	setMap{mapIndex=0, dir=3, pos={0xa4, 0xc2}}
	endScript()
end

map.touch[0]=map.touch[1]:=map.touch[2]:=||do
	if eventFlagGet(578) then return end
	if eventFlagGet(121) then
		--_0b280f
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objAction(objIndex, 31, false)
			objAction(objIndex, 2, false)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 3)
		end}
		SetPartyForCharFlag()
		PartySetNotSolid()
		objScript{objIndex=50, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 0)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=51, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 1)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=52, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
			sleep(4/15)
		end}
		_0b2627()
		sleep(1/2)

		--_0b26d0
		dialog"The Espers flew off together…"

		sleep(1/2)
		_0b26d4()
		sleep(1/2)

		--_0b2746
		dialog"Which way did the Espers go?"

		sleep(1/2)
		_0b274a()
		sleep(1/2)

		--_0b27bc
		dialog"Vector…"

		sleep(1/2)
		fadeOutSong(64)
		fadeOut()
		waitForFade()
		objScript{objIndex=50, cb=|objIndex|do
			objMoveDiag(objIndex, 2)
		end}
		objScript{objIndex=51, cb=|objIndex|do
			objMoveDiag(objIndex, 3)
		end}
		objScript{objIndex=52, cb=|objIndex|do
			objMove(objIndex, 3, 1)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			sleep(4/15)
		end}
		_0b27c0()
		sleep(1)
		PartyHideAllExceptLeaderAndGiveUserControl()
		setUserControl(false)
		PartySetSolid()
		sleep(1/2)
		eventFlagSet(578, true)
		setMap{mapIndex=6, dir=3, pos={0x0f, 0x06}, noFadeIn=true, async=true}
		playSong(0)
		eventFlagSet(460, true)
		setCharSwitchFlags(0xde)
		if eventFlagGet(425) then
			PartySetNotSolid()
			SetPartyForCharFlag()
			partySetChars(9, 255, 255, 255)
			setScreenLocked(true)
			objScript{objIndex=50, cb=|objIndex|do
				objSetPos(objIndex, 13, 4)
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=51, cb=|objIndex|do
				objSetPos(objIndex, 16, 7)
				objSetDir(objIndex, 3)
			end}
			objScript{objIndex=52, cb=|objIndex|do
				objSetPos(objIndex, 12, 7)
				objSetDir(objIndex, 1)
			end}
			objScript{objIndex=9, block=true, cb=|objIndex|do
				objSetPos(objIndex, 14, 6)
				objSetDir(objIndex, 3)
			end}
			sleep(6/4)
			fadeIn(8)
			waitForFade()
			dialog("[SETZER]: We're almost at Vector.", {bottomOfScreen=true})
			sleep(6/4)
			objScript{objIndex=51, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
			dialog("There! What's that?", {bottomOfScreen=true})
			sleep(1/2)
			eventBattle{eventBattleOptionsIndex=123, background=37, noSound=true, noBlur=true}
			spcInterrupt(0x960081)
			objScript{objIndex=9, block=true, cb=|objIndex|do
				objSetPos(objIndex, 16, 6)
			end}
			PartyHideAllExceptLeaderAndGiveUserControl()
			setUserControl(false)
			PartySetSolid()
			setScreenLocked(false)
			partySetChars(0, 9, 255, 255)
			if not eventFlagGet(374) then goto _0b2948 end
		end
		--_0b28ea
		setCharSwitchFlags(0xde)
		if not eventFlagGet(425) then
			eventFlagSet(1113, true)
			createObj(16)
			sortObjects()
			objSetVisible(16, true)
			PartySetNotSolid()
			SetPartyForCharFlag()
			setScreenLocked(true)
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objSetPos(objIndex, 14, 6)
				objSetDir(objIndex, 3)
			end}
			objScript{objIndex=52, cb=|objIndex|do
				objSetPos(objIndex, 12, 7)
				objSetDir(objIndex, 1)
			end}
			objScript{objIndex=51, cb=|objIndex|do
				objSetPos(objIndex, 13, 4)
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=50, cb=|objIndex|do
				objSetPos(objIndex, 15, 5)
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetPos(objIndex, 16, 7)
				objSetDir(objIndex, 3)
			end}
			sleep(1)
			fadeIn(8)
			waitForFade()
			dialog("[SETZER]: We're almost at Vector.", {bottomOfScreen=true})
			sleep(6/4)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
			dialog("There! What's that?", {bottomOfScreen=true})
			sleep(1/2)
			eventBattle{eventBattleOptionsIndex=123, background=37, noSound=true, noBlur=true}
			spcInterrupt(0x960081)
			eventFlagSet(1113, false)
			PartyHideAllExceptLeaderAndGiveUserControl()
			setUserControl(false)
			PartySetSolid()
			setScreenLocked(false)
		end
		::_0b2948::
		fadeInSong(50, 32)
		eventFlagSet(122, true)	-- CaveToSealedGate_AirshipCrashed
		eventFlagSet(442, true)	-- airshipIsOnGround
		eventFlagSet(123, true)	-- Vector_AfterEsperAttack
		eventFlagSet(582, false)
		setMap{mapIndex=0, dir=3, pos={0xa0, 0xbc}, vehicle=1, async=true}
		vehicleScript{cb=|objIndex|do
			miniMapVisible = true
			airshipShowSmoking()
			changeCameraDir(270)
			unknown_c0(16)
			changeDirC4(175)
			airshipSetAlt(32256)
			airshipMoveFwd(208)
			vehicleMove(8, 16)
			vehicleMove(80, 64)
			vehicleMove(80, 64)
			vehicleMove(48, 64)
			vehicleMove(80, 64)
			vehicleMove(80, 64)
			vehicleMove(73, 24)
			vehicleMove(48, 16)
			vehicleMove(72, 32)
			vehicleMove(81, 8)
			vehicleMove(72, 16)
			vehicleMove(12, 4)
			vehicleMove(80, 16)
			vehicleMove(40, 2)
			vehicleMove(16, 12)
			sleep(16/60)
			vehicleMove(80, 2)
			vehicleMove(40, 16)
			sleep(16/60)
			vehicleMove(41, 16)
			vehicleMove(8, 24)
			vehicleMove(12, 96)
			vehicleMove(16, 12)
			fadeOut()
			objSetVisible(objIndex, false)
			sleep(8/60)
			airshipShowCrashing()
			setMap{mapIndex=0, dir=2, pos={0x53, 0xef}, async=true}
		end}
		worldScript{cb=|objIndex|do
			airshipSetPos(83, 238)
			miniMapVisible = false
			setMap{mapIndex=6, dir=2, pos={0x10, 0x06}, noFadeIn=true, async=true}
		end}
		playSong(72)
		spcInterrupt(0xff0082)
		playSound(165)
		sleep(6/4)
		for i=1,2 do
			spcInterrupt(0x1e0083)
			playSound(137)
			nop()
			sleep(1/2)
			spcInterrupt(0xdc0083)
			playSound(137)
			nop()
		end
		spcInterrupt(0x800083)
		spcInterrupt(0xff0081)
		sleep(1)
		playSound(137)
		sleep(2)
		eventFlagSet(460, false)
		fadeOutSong(96)
		waitForSPC(3)
		setParentMap{mapIndex=0, dir=2, pos={83, 239}}
		setMap{mapIndex=6, dir=2, pos={0x10, 0x06}, noFadeIn=true, useStartEvent=true, async=true}
		playSong(0)
		sleep(24/4)
		updateParty()
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 40, false)
		end}
		fadeIn(2)
		waitForFade()
		setUserControl(true)
		return
	end
	if not eventFlagGet(118) then
		--_0b25b9
		if eventFlagGet(437) then return end
		eventFlagSet(458, true)
		objEnableCollisionEvent(16, true)
		objEnableCollisionEvent(17, true)
		objEnableCollisionEvent(18, true)
		objEnableCollisionEvent(19, true)
		objEnableCollisionEvent(20, true)
		objEnableCollisionEvent(21, true)
		objEnableCollisionEvent(22, true)
		objEnableCollisionEvent(23, true)
		objEnableCollisionEvent(24, true)
		eventFlagSet(437, true)
		return
	end
	CountParty()
	if eventFlagGet(416) then
		--_0b2606
		setCharSwitchFlags(0xde)
		if eventFlagGet(416) then
			dialog"[TERRA]: I can do it…\nBut why do I feel so wretched?"
			sleep(1/2)
			fadeOut()
			waitForFade()
			setMap{mapIndex=0, dir=3, pos={0xa4, 0xc2}, async=true}
			return
		end
		--_0b261a
		dialog"The Espers wouldn't give us the time of day without…\n[TERRA]…"
		sleep(1/2)
		fadeOut()
		waitForFade()
		setMap{mapIndex=0, dir=3, pos={0xa4, 0xc2}, async=true}
		endScript()
		return
	end
	setCharSwitchFlags(0xde)
	if eventFlagGet(416) then
		--_0b2a5b
		if eventFlagGet(370) then return end
		SetPartyForCharFlag()
		PartySetNotSolid()
		objScript{objIndex=49, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=50, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 0)
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=51, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=52, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 2)
			objSetDir(objIndex, 3)
		end}
		sleep(1)
		dialog("That's odd…[CLEAR]No Imperial soldiers…", {bottomOfScreen=true})
		dialog("[TERRA]: Let's get this over with.", {bottomOfScreen=true})
		objScript{objIndex=50, cb=|objIndex|do
			objMoveDiag(objIndex, 2)
		end}
		objScript{objIndex=51, cb=|objIndex|do
			objMoveDiag(objIndex, 3)
		end}
		objScript{objIndex=52, cb=|objIndex|do
			objMove(objIndex, 3, 2)
		end}
		sleep(1)
		PartySetSolid()
		eventFlagSet(370, true)
		PartyHideAllExceptLeaderAndGiveUserControl()
		return
	end
	dialog"The Espers wouldn't give us the time of day without…\n[TERRA]…"
	sleep(1/2)
	fadeOut()
	waitForFade()
	setMap{mapIndex=0, dir=3, pos={0xa4, 0xc2}, async=true}
	endScript()
end

return map
