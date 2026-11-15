local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map180_ ----------------
-- Mt. Zozo: Cyan's Cave

local commonEvents = require 'ff6.event.common'
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local CountParty = commonEvents!.CountParty

map.npc[8] = require 'ff6.event.189'.npc![0]

local map196_npc3 = require 'ff6.event.196'.npc![3]
map.npc[0]=map.npc[1]:=map.npc[2]:=map.npc[3]:=map.npc[4]:=map.npc[5]:=map.npc[6]:= map196_npc3

map.touch[0]=||do
	if eventFlagGet(210) then return end
	eventFlagSet(460, true)
	eventFlagSet(1666, true)
	setMap{mapIndex=181, dir=0, pos={0x0e, 0x14}, noFadeIn=true, useStartEvent=true}
	playSong(0)
	fadeIn(8)
	waitForFade()
	setScreenLocked(true)
	createObj(17)
	sortObjects()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 4)
	end}
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 17, false)
	end}
	sleep(1)
	playSound(192)
	sleep(1/4)
	playSound(192)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 0, 1)
	end}
	objSetVisible(17, true)
	objSetVisible(16, false)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/4)
	playSound(192)
	sleep(1/4)
	playSound(192)
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 6)
		repeat
			objMoveDiag(objIndex, 4)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		sleep(2/15)
		objSetDir(objIndex, 0)
		sleep(2/15)
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
	end}
	playSound(192)
	sleep(1/4)
	playSound(192)
	sleep(1)
	playSong(12)
	sleep(10/4)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 6)
	end}
	sleep(1/2)
	dialog("\n  The world before the fall…\nDelightful is the light of dawn…\n  Noble is the heart of man… [SLEEP 28][KEYPRESS][END]", {async=true,hideBG=true,bottomOfScreen=true})
	sleep(32/4)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	dialog("[CYAN]!!", {bottomOfScreen=true})
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(1)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog("[CYAN]: Hey!!\nYou're alive!?", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=49, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 2, 4)
	end}
	SetPartyForCharFlag()
	PartySetNotSolid()
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
		sleep(8/15)
	end}
	sleep(1/2)
	dialog("[CYAN]…", {bottomOfScreen=true})
	sleep(1)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[CYAN]: I shall go with you!\nI shan't leave the world as it is![CLEAR]But how did you find me? [PAUSE]\nW…wait!\nTell me you didn't read my letters…!!"
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(1)
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 6)
	end}
	eventFlagSet(1666, false)
	eventFlagSet(1667, false)
	setMap{mapIndex=180, dir=3, pos={0x28, 0x38}, noFadeIn=true, useStartEvent=true}
	objSetSolid(24, false)
	objSetSolid(16, false)
	objSetSolid(17, false)
	objSetSolid(18, false)
	objSetSolid(19, false)
	objSetSolid(20, false)
	objSetSolid(21, false)
	objSetSolid(22, false)
	objSetSolid(23, false)
	updateParty()
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	sortObjects()
	setScreenLocked(true)
	createObj(24)
	fadeIn(8)
	waitForFade()
	sleep(1)
	objSetVisible(24, true)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 2)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	objSetVisible(21, false)
	sleep(1/2)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	objSetVisible(20, false)
	sleep(1/2)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	objSetVisible(19, false)
	sleep(1/2)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
	end}
	objSetVisible(23, false)
	sleep(1)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	objSetVisible(22, false)
	sleep(1)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	sleep(1)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(1)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(1/4)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objAction(objIndex, 23, false)
		sleep(4/15)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objJump(objIndex)
		objAction(objIndex, 23, false)
		sleep(4/15)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objJump(objIndex)
		objAction(objIndex, 23, false)
		sleep(4/15)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objJump(objIndex)
		objAction(objIndex, 23, false)
		sleep(4/15)
		objEnableAnimation(objIndex)
	end}
	objSetVisible(16, false)
	sleep(1/2)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objAction(objIndex, 23, false)
		sleep(4/15)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objJump(objIndex)
		objAction(objIndex, 23, false)
		sleep(4/15)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objJump(objIndex)
		objAction(objIndex, 23, false)
		sleep(4/15)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objJump(objIndex)
		objAction(objIndex, 23, false)
		sleep(4/15)
		objEnableAnimation(objIndex)
	end}
	objSetVisible(17, false)
	sleep(1/2)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objAction(objIndex, 23, false)
		sleep(4/15)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objJump(objIndex)
		objAction(objIndex, 23, false)
		sleep(4/15)
		objEnableAnimation(objIndex)
	end}
	setScreenLocked(true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 44, 55)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
	end}
	objSetVisible(49, true)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	sleep(1/2)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(1)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objAction(objIndex, 21, true)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objAction(objIndex, 21, true)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	dialog("[CYAN]: These. [PAUSE]\nthey're. [PAUSE]um… [PAUSE]\nMerely a diversion of mine…", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objJump(objIndex)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog("[CYAN].\nThese flowers are gorgeous!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	sleep(1/4)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		sleep(4/15)
		objAction(objIndex, 24, false)
	end}
	sleep(1)
	dialog("[CYAN]: Mm…m…!?\nThis is an outrage…!", {bottomOfScreen=true})
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objJump(objIndex)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 1)
	end}
	sleep(6/4)
	dialog("[CYAN]: Seriously?", {bottomOfScreen=true})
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
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 30, false)
	end}
	sleep(1/2)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	sleep(1)
	for i=1,12 do
		objScript{objIndex=24, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=24, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(2)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(2)
	dialog("[CYAN]: I learned of that poor girl when I passed through Maranda.[CLEAR]When I heard that she sent a letter each day, but never received any replies…\nSomething inside me snapped…", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 3, 1)
	end}
	sleep(1)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	dialog("[CYAN]: As I wrote to that girl, I realized I was very much like her.[CLEAR]I was looking behind…full of despair. My eyes were closed…\nAnd then something changed…", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=24, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
		sleep(8/15)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(4/15)
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(4/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	setCharSwitchFlags(0xe1)
	if not eventFlagGet(427) then
		dialog("I bumped into Sir [GAU] in Maranda. He said he had to become stronger if he was to face Kefka.[CLEAR]He probably returned to the Veldt.", {bottomOfScreen=true})
		sleep(1/2)
	end
	fadeOutSong(160)
	fadeOut(4)
	waitForFade()
	sleep(6/4)
	setScreenLocked(false)
	PartySetSolid()
	eventFlagSet(460, false)
	eventFlagSet(210, true)
	eventFlagSet(900, false)
	eventFlagSet(1665, false)
	eventFlagSet(1669, true)
	CountParty()
	if not eventFlagGet(419) then
		createObj(2)
		charSetParty(2, 1)
		sortObjects()
	end
	objSetFullHPMP(2)
	objIncHP(2, math.huge)
	objIncMP(2, math.huge)
	objStatusAnd(2, 0x0000)
	eventFlagSet(754, true)
	setMap{mapIndex=180, dir=2, pos={0x2a, 0x38}, noFadeIn=true, useStartEvent=true, async=true}
	updateParty()
	fadeIn(8)
	waitForFade()
	setUserControl(true)
end

map.npc[7]=||do
	dialog("Dear Lola,\nI am writing to beg for your forgiveness. I am guilty of perpetuating a terrible lie…[CLEAR]I have only now realized the error of my ways. I hope I can correct a great wrong.[CLEAR]Your boyfriend, who you thought was in Mobliz, passed away some time ago. I have been writing in his stead…[CLEAR]We humans tend to allow the past to destroy our lives.\nI implore you not to let this happen.[CLEAR]It is time to look forward, to rediscover love, and embrace the beauty of life.[CLEAR]You have so much of life left to live.\n[TAB 12][CYAN][END]", {hideBG=true,bottomOfScreen=true})
end

map.npc[9]=||do
	if not eventFlagGet(663) then
		dialog"Locked!"
		return
	end
	--_0c42c9
	MoveToFaceUpAtNPC()
	playSound(166)
	setMapLayer{layer=1, x=42, y=54, w=1, h=1, data={18}, refresh=true}
	sleep(1/2)
	dialog"W…why…\n[PAUSE]A child could use this machine!\nThis is a joke! I'll never be afraid of machines again![CLEAR]Found “Machinery Manual”\n……and…… [PAUSE]\n“Book of Secrets.”"
	setCharSwitchFlags(0xde)
	if eventFlagGet(418) then
		SetPartyForCharFlag()
		PartySetNotSolid()
		partySetChars(2, 255, 255, 255)
		objScript{objIndex=50, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=51, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=52, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objSetDir(objIndex, 0)
			sleep(4/15)
		end}
		sleep(1/2)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=50, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
		sleep(1/2)
		dialog"[CYAN]: No!\nThat's mine!!!"
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 10, true)
		end}
		sleep(1)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 1)
		end}
		objSetVisible(50, false)
		sleep(1/2)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		sleep(6/4)
		for i=1,10 do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 36, false)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 37, false)
			end}
		end
		sleep(6/4)
		objScript{objIndex=51, cb=|objIndex|do
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=52, cb=|objIndex|do
			objMoveDiag(objIndex, 3)
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
			sleep(8/15)
		end}
		PartyHideAllExceptLeaderAndGiveUserControl()
		setUserControl(false)
		PartySetSolid()
	end
	--_0c434c
	eventFlagSet(473, true)
	objSetVisible(25, false)
	sortObjects()
	eventFlagSet(1668, false)
	setUserControl(true)
end

return map
