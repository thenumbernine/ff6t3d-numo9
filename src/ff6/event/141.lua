local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map141_ ----------------
-- Phantom Train: Exterior (Front Cars)

local commonEvents = require 'ff6.event.common'
local _0b6a37 = commonEvents!._0b6a37
local PostBattle = commonEvents!.PostBattle
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local CountParty = commonEvents!.CountParty

timerAddrs[0x0bbea3]=||do
	fadeOut(4)
	waitForFade()
	setUserControl(false)
	charSetParty(2, 1)
	if eventFlagGet(397) then
		--_0bbee5
		eventFlagSet(1527, false)
		charSetParty(3, 1)
		eventFlagSet(397, false)
	end

	--_0bbeb0
	_0b6a37()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	setMap{mapIndex=0, dir=2, pos={0xb2, 0x5d}, async=true}
	endScript()
end

-- also map146_touch9, map149_touch0, map149_touch1, map149_touch2, map153_touch5:
map.touch[0]=||do
	if eventFlagGet(164) or eventFlagGet(437) then return end
	eventFlagSet(437, true)
	continueSong()
end

map.touch[1]=||do
	eventFlagSet(1286, false)
	eventFlagSet(1287, true)
	eventFlagSet(1288, false)
	eventFlagSet(1289, false)
	setMap{mapIndex=149, dir=3, pos={0x1e, 0x07}, useStartEvent=true}
end
map.touch[2]=||do
	eventFlagSet(1286, true)
	eventFlagSet(1287, false)
	eventFlagSet(1288, false)
	eventFlagSet(1289, false)
	setMap{mapIndex=151, dir=3, pos={0x19, 0x08}}
end
map.touch[3]=||do
	eventFlagSet(1286, true)
	eventFlagSet(1287, false)
	eventFlagSet(1288, false)
	eventFlagSet(1289, false)
	setMap{mapIndex=151, dir=1, pos={0x02, 0x08}}
end
map.touch[4]=||do
	eventFlagSet(382, true)
	eventFlagSet(1286, false)
	eventFlagSet(1287, true)
	eventFlagSet(1288, false)
	eventFlagSet(1289, false)
	setMap{mapIndex=151, dir=3, pos={0x19, 0x08}}
end

map.touch[5]=||do
	eventFlagSet(382, true)
	eventFlagSet(1286, false)
	eventFlagSet(1287, true)
	eventFlagSet(1288, false)
	eventFlagSet(1289, false)
	setMap{mapIndex=151, dir=1, pos={0x02, 0x08}}
end
map.touch[6]=||do
	if not eventFlagGet(432) then return end
	setMap{mapIndex=146, dir=0, pos={0x08, 0x0c}, useStartEvent=true}
	if eventFlagGet(377) then return end
	eventFlagSet(377, true)
	dialog"This is the engineer's room.\nGotta stop this thing…!"
end

map.touch[9]=||do
	setCharSwitchFlags(0xde)
	if eventFlagGet(419) then
		--_0bae77
		CountParty()
		if eventFlagGet(419) then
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
		--elseif eventFlagGet(418) then return end
		return
	end
	CountParty()
	if eventFlagGet(419) then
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
	elseif eventFlagGet(418) then
		--_0badd4
		setCharSwitchFlags(0xde)
		sortObjects()

		if eventFlagGet(423) then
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
	--elseif eventFlagGet(417) then return end
	end
end

map.touch[7]=map.touch[8]:=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	if eventFlagGet(389) or not eventFlagGet(390) or not eventFlagGet(388) then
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
	eventFlagSet(58, true)
	eventFlagSet(377, false)
	sleep(3/4)
	playSound(146)
	sleep(2)
	eventBattle{eventBattleOptionsIndex=68, background=33}
	PostBattle()
	fadeIn()
	eventFlagSet(59, true)
	eventFlagSet(1303, false)
	dialog"PHANTOM TRAIN: I will let you go…\n[PAUSE]…but first there is something I must do…"
	fadeOut(4)
	waitForFade()
	fadeOutSong(32)
	waitForSPC(3)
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
	eventFlagSet(460, true)
	setLayerVel(1, 20, 0, true)
	sleep(3/4)
	setLayerVel(1, 19, 0, true)
	sleep(1)
	setLayerVel(1, 18, 0, true)
	sleep(1)
	setLayerVel(1, 17, 0, true)
	sleep(1)
	setLayerVel(1, 16, 0, true)
	sleep(1)
	setLayerVel(1, 9, 0, true)
	sleep(1)
	setLayerVel(1, 8, 0, true)
	sleep(1)
	setLayerVel(1, 7, 0, true)
	sleep(1)
	setLayerVel(1, 6, 0, true)
	sleep(1)
	setLayerVel(1, 5, 0, true)
	sleep(3/4)
	setLayerVel(1, 4, 0, true)
	sleep(3/4)
	setLayerVel(1, 3, 0, true)
	sleep(3/4)
	setLayerVel(1, 2, 0, true)
	sleep(1)
	setLayerVel(1, 1, 0, true)
	sleep(1)
	setLayerVel(1, 0, 0, true)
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
	setLayerVel(2, 16, 0, true)
	sleep(1/4)
	setLayerVel(2, 0, 0, true)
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
	eventFlagSet(1527, true)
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
	fadeInSong(23, 127, true)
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
	setLayerVel(1, 1, 0, true)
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
	setLayerVel(1, 2, 0, true)
	objWaitFor(33)
	objScript{objIndex=33, cb=|objIndex|do
		repeat
			objAction(objIndex, 27, false)
			sleep(2/15)
			objSetDir(objIndex, 0)
			sleep(3/15)
		until false
	end}
	setLayerVel(1, 3, 0, true)
	sleep(1)
	objSetVisible(32, false)
	objSetVisible(34, false)
	dialog("[CYAN]: Please, wait! [SLEEP 2][KEYPRESS][END]", {async=true})
	setLayerVel(1, 4, 0, true)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	setLayerVel(1, 5, 0, true)
	sleep(6/4)
	objScript{objIndex=33, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 0)
	end}
	setLayerVel(1, 6, 0, true)
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		changeLayerPriority(3)
	end}
	setLayerVel(1, 7, 0, true)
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
	setLayerVel(1, 8, 0, true)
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
	setLayerVel(1, 9, 0, true)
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
	setLayerVel(1, 10, 0, true)
	sleep(1/4)
	setLayerVel(1, 11, 0, true)
	sleep(1/4)
	setLayerVel(1, 12, 0, true)
	sleep(1/4)
	setLayerVel(1, 13, 0, true)
	sleep(1/4)
	setLayerVel(1, 14, 0, true)
	sleep(1/4)
	setLayerVel(1, 15, 0, true)
	sleep(1/4)
	setLayerVel(1, 16, 0, true)
	sleep(1/4)
	setLayerVel(1, 17, 0, true)
	sleep(1/4)
	setLayerVel(1, 18, 0, true)
	sleep(1/4)
	setLayerVel(1, 19, 0, true)
	sleep(1/4)
	setLayerVel(1, 20, 0, true)
	sleep(1/4)
	setLayerVel(1, 21, 0, true)
	sleep(1/4)
	setLayerVel(1, 22, 0, true)
	sleep(1/4)
	setLayerVel(1, 23, 0, true)
	sleep(1/4)
	setLayerVel(1, 24, 0, true)
	sleep(1/4)
	setLayerVel(1, 25, 0, true)
	sleep(1/4)
	setLayerVel(1, 26, 0, true)
	sleep(1/4)
	setLayerVel(1, 27, 0, true)
	sleep(1/4)
	setLayerVel(1, 28, 0, true)
	sleep(1/4)
	setLayerVel(1, 28, 0, true)
	sleep(3/4)
	dialog("My love.\nYou made me so happy.\nDon't forget me. [SLEEP 8][KEYPRESS][END]", {hideBG=true})
	sleep(1/4)
	dialog("Dad!\nI'll make sure Mom's all right! [SLEEP 8][KEYPRESS][END]", {hideBG=true})
	setLayerVel(1, 29, 0, true)
	sleep(1/4)
	setLayerVel(1, 30, 0, true)
	sleep(1/4)
	setLayerVel(1, 31, 0, true)
	sleep(1/4)
	setLayerVel(1, 32, 0, true)
	sleep(1/4)
	setLayerVel(1, 33, 0, true)
	sleep(1/4)
	setLayerVel(1, 34, 0, true)
	sleep(1/4)
	setLayerVel(1, 35, 0, true)
	sleep(1/4)
	fadeOutSong(48)
	setLayerVel(1, 0, 0, true)
	sleep(2)
	playSound(146)
	sleep(3/4)
	setLayerVel(1, 0, 0, true)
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
	eventFlagSet(460, false)
	eventFlagSet(1286, false)
	eventFlagSet(1287, false)
	eventFlagSet(1288, false)
	eventFlagSet(1289, false)
	eventFlagSet(1527, false)
	eventFlagSet(388, false)
	eventFlagSet(389, false)
	eventFlagSet(390, false)
	objSetVisible(49, true)
	charSetParty(2, 0)
	charSwitch{
		{3, ||do
			eventFlagSet(1527, true)
			charSetParty(3, 0)
			eventFlagSet(397, true)
		end},
	}
	updateParty()

	setMap{mapIndex=137, dir=2, pos={0x0c, 0x0a}, noFadeIn=true, useStartEvent=true, async=true}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	fadeIn(4)
	waitForFade()
	startTimer{duration=1200, timerIndex=0, cb=0x0bbea3}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	setUserControl(true)
end

return map
