local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map195_ ----------------
-- Kohlingen: Crazy Man's House

local commonEvents = require 'ff6.event.common'
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

map.npc[14]=||do
	dialog"Have you heard of something called the Exp. Egg?\nHuh? Have ya?[CLEAR]Long ago it was buried in a tomb to the west."
end

map.touch[0]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=189, dir=2, pos={0x1a, 0x09}, useStartEvent=true}
end
map.touch[1]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=189, dir=2, pos={0x1a, 0x03}, useStartEvent=true}
end

map.start=||do
	objScript{objIndex=19, cb=|objIndex|do
		objAction(objIndex, 45, false)
	end}
end

map.touch[2]=||do
	if eventFlagGet(215) then return end
	if not eventFlagGet(435) or eventFlagGet(437) then return end
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 3)
	end}
	if eventFlagGet(164) then
		--_0c6d6b
		dialog"Huh?!\n[LOCKE]?\nHe must be searching the world over for that fabled treasure…[CLEAR]Find the treasure, and you'll find [LOCKE]!"
		eventFlagSet(437, true)
		setUserControl(true)
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objMove(objIndex, 3, 3)
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 2)
		end}
		return
	end
	setCharSwitchFlags(0xde)
	if not eventFlagGet(417) then
		--_0c6d5e
		dialog"That?\nOh, that's [LOCKE]'s…\nDear, me! Almost spilled the beans! Kwa, ha!"
		eventFlagSet(437, true)
		setUserControl(true)
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objMove(objIndex, 3, 3)
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 2)
		end}
		return
	end
	dialog"Oh! Is that you, [LOCKE]?\nIt's been a while![CLEAR]Uh? Oh, that?! Worry not!\nYour treasure's quite safe!\nUwa, ha, ha!"
	eventFlagSet(437, true)
	setUserControl(true)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 3)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
end

-- also map197_npc2
map.npc[2]=||do
	if not eventFlagGet(164) then
		dialog"Are we through here?\nAll done? Finished?\nMwa, ha, ha!"
		return
	end
	--_0c6d82
	setCharSwitchFlags(0xde)
	if not eventFlagGet(417) then
		dialog"Huh?!\n[LOCKE]?\nHe must be searching the world over for that fabled treasure…[CLEAR]Find the treasure, and you'll find [LOCKE]!"
		return
	end
	--_0c6d8d
	dialog"Are we through here?\nAll done? Finished?\nMwa, ha, ha!"
end

-- only called by map.npc[3]=map197_npc3
local _0c6e5c=||do
	PartySetNotSolid()
	objScript{objIndex=50, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=52, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 34, false)
	end}
	fadeIn(8)
	waitForFade()
	sleep(6/4)
	dialog"I… [PAUSE]\nfailed her…"
	sleep(2)
	setScreenLocked(true)
	objScript{objIndex=51, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 3)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objMove(objIndex, 1, 3)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objSetVisible(objIndex, false)
		sleep(10/15)
	end}
	sleep(2)
	setCharSwitchFlags(0xde)
	if eventFlagGet(422) then
		sleep(1)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetPos(objIndex, 15, 55)
			objSetDir(objIndex, 3)
			objSetSpeed(objIndex, 2)
		end}
		objSetVisible(6, true)
		sortObjects()
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMove(objIndex, 3, 3)
		end}
		sleep(1)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objMove(objIndex, 3, 1)
		end}
		sleep(1)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 34, false)
		end}
		sleep(2)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
		sleep(1)
		dialog"[CELES]: [LOCKE]…"
		sleep(1)
	end
	--_0c6eee
	fadeOut(4)
	waitForFade()
	setMap{mapIndex=195, dir=1, pos={0x22, 0x39}, noFadeIn=true, useStartEvent=true, async=true}
	PartyHideAllExceptLeaderAndGiveUserControl()
	setScreenLocked(false)
	fadeIn()
	waitForFade()
	eventFlagSet(460, false)
	playSong(43)
	PartySetSolid()
end

-- also called by map197_npc3
map.npc[3]=||do
	setCharSwitchFlags(0xde)
	if not eventFlagGet(417) then return end
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 2)
		sleep(6/15)
	end}
	dialog("I used some herbs to put her into suspended animation.\nShe won't age a day! Uwaa, ha![CLEAR]That's what you wanted, right?\nHad to use my herbs, I did!", {bottomOfScreen=true})
	if eventFlagGet(79) then return end	-- Kohlingen_CrazyManFlashbackDone
	fadeOutSong(160)
	sleep(6/4)
	pixelateScreen(2)
	sleep(6/4)
	fadeOut(4)
	waitForFade()
	playSong(0)
	eventFlagSet(460, true)
	setMap{mapIndex=195, dir=2, pos={0x09, 0x39}, noFadeIn=true, useStartEvent=true, async=true}
	updateParty()
	objSetVisible(49, false)
	partySetChars(1, 255, 255, 255)
	objSetVisible(1, true)
	objSetVisible(18, false)
	sortObjects()
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		objSetSpeed(objIndex, 2)
	end}
	tintColors(3, 4, 119)
	tintColors(3, 128, 255)
	fadeIn(8)
	waitForFade()
	sleep(1)
	dialog"[LOCKE]: Rachel…"
	createObj(18)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 15, 55)
		objSetDir(objIndex, 3)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(18, true)
	sortObjects()
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 4)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"[LOCKE]: You mean those herbs have actually saved her?"
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog"Of course!\nThe love of your life will sleep here like this forever.\nKwa, ha, ha!"
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(2)
	dialog"[LOCKE]: What if there were some way to…call her back?"
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog"If you could call her back…\n…she'd come back!\nWah, ha, ha![CLEAR]I'm sure you'll find something that'll bring her around!\nKuha, ha, ha!!"
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	eventFlagSet(79, true)	-- Kohlingen_CrazyManFlashbackDone
	fadeOut(8)
	waitForFade()
	setMap{mapIndex=195, dir=2, pos={0x09, 0x39}, noFadeIn=true, useStartEvent=true, async=true}
	updateParty()
	SetPartyForCharFlag()
	setCharSwitchFlags(0xde)
	if not eventFlagGet(422) then return _0c6e5c() end
	partySetChars(1, 6, 15, 15)
	if not eventFlagGet(559) then return _0c6e5c() end
end

return map
