local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map349_ ----------------
-- Thamasa: Strago & Relm's House

local commonEvents = require 'ff6.event.common'
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local _0ad015 = commonEvents!._0ad015
local _0ad00f = commonEvents!._0ad00f
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local DogBark = commonEvents!.DogBark

map.start = require 'ff6.event.thamasa'!.Start

map.npc[4] = DogBark
map.npc[7] = DogBark
map.npc[22] = DogBark

local _0b7d34=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=38, block=true, cb=|objIndex|do
		sleep(4/15)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=38, cb=|objIndex|do
		repeat
			objJump(objIndex)
			sleep(3/15)
		until false
	end}
	for i=1,2 do DogBark() end
	objScript{objIndex=38, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(3/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
end

map.npc[11]=||do
	dialog("GUNGHO: Oooh…cough, cough…", {bottomOfScreen=true})
end

map.npc[20]=||do
	dialog"Are you okay?"
	objScript{objIndex=36, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	dialog"[SHADOW]: No need to worry. It's just a scratch.\n[PAUSE]Also, he's gonna stand guard,\nso you just relax."
	objScript{objIndex=36, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	_0b7d34()
end

map.npc[21]=||do
	if eventFlagGet(496) or not eventFlagGet(409) then
		dialog"……"
		return
	end
	dialog"Are you okay?"
	sleep(1)
	dialog"[RELM]: I'm still a bit groggy…\n[PAUSE]But I'm okay. Interceptor always makes me happy!"
	objScript{objIndex=37, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	_0b7d34()
end

map.npc[0]=||do
	if not eventFlagGet(125) then
		dialog("And who might YOU be?", {bottomOfScreen=true})
		return
	end
	eventFlagSet(1283, true)
	MoveToFaceUpAtNPC()
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	playSong(8)
	SetPartyForCharFlag()
	partySetChars(0, 1, 3, 255)
	sortObjects()
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=3, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	createObj(20)
	objSetVisible(20, true)
	sortObjects()
	objSetSolid(20, false)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	dialog("Whatcha want with me?", {bottomOfScreen=true})
	sleep(1/2)
	eventFlagSet(460, true)
	eventFlagSet(141, true)		-- Thamasa_StragoAndRelmNamed

	local gameState = require 'ff6.gamestate'
	gameState.unlockJob'BlueMage'
	-- before the Ultros battle, unlock Sketch for Relm
	gameState.client.ents[9].skillsUnlocked[require 'skills'.Sketch.index] = true

	objSetVisible(0, false)
	objSetVisible(1, false)
	objSetVisible(3, false)
	objSetVisible(20, false)
	sortObjects()
	_0ad00f()
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	dialog("An elderly gentleman, pure of heart, and learned in the ways of monsters…", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	objSetSprite(7, 7)
	objSetPal(7, 3)
	charSetName(7, 7)
	charNameChange(7)
	changeBackgroundPalette{func=5, color=7, intensity=0}
	fadeIn(16)
	sleep(2)
	_0ad015()
	objSetVisible(0, true)
	objSetVisible(1, true)
	objSetVisible(3, true)
	objSetVisible(20, true)
	sortObjects()
	sleep(3/4)
	dialog("[STRAGO]: Espers?\nEspers…Hmm…\nNot really familiar with that word.[CLEAR][LOCKE]: But you've heard it before?", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(5/15)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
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
	sleep(1/2)
	dialog("[STRAGO]: Nope, uhn uhn…\nCan't say I have.\n[PAUSE]Honestly [PAUSE]can't say [PAUSE]I have! [PAUSE]", {bottomOfScreen=true})
	sleep(5/4)
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=3, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	objScript{objIndex=3, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	dialog"That's odd…"
	sleep(3/4)
	fadeOutSong(8)
	waitForSPC(3)
	playSong(15)
	sleep(1)
	dialog("Grandpa!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=3, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 3)
	end}
	playSound(44)
	setMapLayer{layer=1, x=37, y=16, w=1, h=2, data={4, 20}, refresh=true}
	sleep(1/2)
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		sleep(3/15)
		objAction(objIndex, 11, false)
		objDisableAnimation(objIndex)
		objMove(objIndex, 1, 1)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 3)
	end}
	objWaitFor(17)
	sleep(2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
		sleep(7/15)
		objAction(objIndex, 35, true)
		sleep(3/15)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 2)
		sleep(7/15)
		objAction(objIndex, 35, false)
		sleep(3/15)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 10, false)
		sleep(2/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
		objMove(objIndex, 3, 1)
	end}
	sleep(1/2)
	dialog("[STRAGO]: Hey…HEY!", {async=true,bottomOfScreen=true})
	for i=1,3 do
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 13, false)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
		end}
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 12, false)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
	end
	waitForDialogWindow()
	sleep(1/2)
	dialog("[STRAGO]: What in blazes…\nWhat're you doing?", {async=true,bottomOfScreen=true})
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	waitForDialogWindow()
	sleep(1/2)
	objSetVisible(0, false)
	objSetVisible(1, false)
	objSetVisible(3, false)
	objSetVisible(20, false)
	objSetVisible(16, false)
	sortObjects()
	_0ad00f()
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	setScreenLocked(true)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 9)
	end}
	sleep(6/4)
	dialog("In her pictures she captures everything:\nforests, water, light…\nthe very essence of life…", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	eventFlagSet(459, true)
	objSetSprite(8, 8)
	objSetPal(8, 3)
	charSetName(8, 8)
	charNameChange(8)
	changeBackgroundPalette{func=5, color=7, intensity=0}
	fadeIn(16)
	sleep(1)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 5)
		objEnableAnimation(objIndex)
	end}
	sleep(1)
	setMapLayer{layer=1, x=37, y=16, w=1, h=2, data={4, 20}, refresh=true}
	_0ad015()
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objSetVisible(0, true)
	objSetVisible(1, true)
	objSetVisible(3, true)
	objSetVisible(20, true)
	objSetVisible(16, true)
	sortObjects()
	sleep(1)
	objScript{objIndex=16, cb=|objIndex|do
		sleep(11/15)
		repeat
			objAction(objIndex, 31, false)
			sleep(3/15)
			objSetDir(objIndex, 1)
			sleep(3/15)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	dialog("[RELM]: Grandpa.\nWho are these people? Friends? Can they use magic, too?\n[STRAGO]: Yaa! Hush!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(4/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 4)
		objSetDir(objIndex, 3)
		objMove(objIndex, 3, 1)
		objAction(objIndex, 9, false)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=3, cb=|objIndex|do
		sleep(3/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	dialog"[RELM]: What a cute doggy!\n[SHADOW]: Get away.\nHe bites."
	sleep(1)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		sleep(3/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	dialog"[STRAGO]: Go to your room!\n[RELM]: I will not!\nWhat a fussy old man!"
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	dialog"[STRAGO]: Please…leave us!\n[RELM]: Well…all right…"
	sleep(1/4)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(3/4)
	objSetSolid(20, false)
	objSetSolid(17, false)
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 2)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		sleep(6/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		sleep(4/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 2)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	dialog("[STRAGO]: Hoo boy…\nSeems to like your dog…", {bottomOfScreen=true})
	sleep(1)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 3)
	end}
	sleep(1/2)
	dialog("[RELM]: What a sweet puppy!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 3)
	end}
	sleep(1/4)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
	end}
	sleep(1/2)
	setMapLayer{layer=1, x=37, y=16, w=1, h=2, data={5, 21}, refresh=true}
	playSound(44)
	fadeOutSong(6)
	waitForSPC(3)
	sleep(1)
	playSong(8)
	sleep(1)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objAction(objIndex, 34, false)
	end}
	dialog("[STRAGO]: This is terrible…", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=3, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 1)
	end}
	dialog("[STRAGO]: Sorry.\n[SHADOW]: No problem.\nThe dog usually doesn't like people, though…", {bottomOfScreen=true})
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 3)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	dialog"[STRAGO]: Please excuse her.\nShe's just young.\n[LOCKE]: Hmmm…[CLEAR][STRAGO]: This is just a back-water village. We can tell you nothing about your Espers…"
	sleep(3/4)
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	sleep(3/4)
	dialog"[LOCKE]: I see.\n[PAUSE]There's something wrong here…\n[TERRA]: Let's have a look around."
	sleep(1/4)
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=3, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objAction(objIndex, 34, true)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(2/15)
		objSetDir(objIndex, 0)
		sleep(2/15)
		objAction(objIndex, 33, false)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	sleep(3/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	dialog("[LOCKE]: Thanks for your time!\n[STRAGO]: Sorry I couldn't have been more helpful!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=3, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog("[SHADOW]: Interceptor!\nCome!", {bottomOfScreen=true})
	sleep(1/2)
	DogBark()
	playSound(44)
	setMapLayer{layer=1, x=37, y=16, w=1, h=2, data={4, 20}, refresh=true}
	sleep(1/2)
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 1)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 4)
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	dialog("[RELM]: Oh, all right…", {bottomOfScreen=true})
	sleep(1/2)
	for i=1,2 do DogBark() end
	PartySetNotSolid()
	sortObjects()
	objScript{objIndex=0, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=3, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objSetVisible(20, false)
	sortObjects()
	eventFlagSet(459, false)
	eventFlagSet(460, false)
	eventFlagSet(1302, false)
	eventFlagSet(1379, true)
	eventFlagSet(1283, false)
	setScreenLocked(false)
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	PartySetSolid()
	objSetSolid(20, true)
	objSetSolid(17, true)
	sortObjects()
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 4)
	end}
	setMap{mapIndex=343, dir=2, pos={0x1d, 0x0f}, noFadeIn=true, useStartEvent=true}
	fadeIn()
end

map.npc[2] = require 'ff6.event.346'.npc![1]

map.npc[3]=||do
	dialog"[RELM]: Interceptor, please come back again and play!"
end
map.npc[1]=||do
	dialog"[RELM]: What a fuddy duddy…"
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
end
map.npc[5]=||do
	dialog"[RELM]: What a fuddy duddy…"
end

map.touch[0]=||do
	if eventFlagGet(153) then
		if eventFlagGet(164) then
			setMap{mapIndex=344, dir=2, pos={0x1d, 0x0f}, useStartEvent=true}
		elseif eventFlagGet(156) then
			setMap{mapIndex=340, dir=2, pos={0x1d, 0x0f}, useStartEvent=true}
		else
			setMap{mapIndex=341, dir=2, pos={0x1d, 0x0f}, useStartEvent=true}
		end
	elseif not eventFlagGet(146) and eventFlagGet(145) then
		fadeOut()
		waitForFade()
		setMap{mapIndex=343, dir=2, pos={0x1d, 0x0f}, noFadeIn=true, async=true}
		playSong(7)
		objUnequipAll(3)
		objScript{objIndex=40, block=true, cb=|objIndex|do
			objSetPos(objIndex, 25, 18)
			objSetDir(objIndex, 2)
		end}
		sleep(2)
		fadeIn(4)
		waitForFade()
		setScreenLocked(true)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 1)
		end}
		SetPartyForCharFlag()
		partySetChars(1, 0, 7, 255)
		objSetSolid(39, false)
		objSetSolid(40, false)
		PartySetNotSolid()
		objScript{objIndex=7, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=1, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 2)
		end}
		waitForFade()
		sleep(1/2)
		objScript{objIndex=48, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
		end}
		sleep(3/4)
		objScript{objIndex=7, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 3)
			objSetDir(objIndex, 3)
			sleep(2/15)
			objAction(objIndex, 15, false)
			sleep(4/15)
			objSetDir(objIndex, 3)
		end}
		sleep(3/4)
		objScript{objIndex=39, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		sleep(5/4)
		objScript{objIndex=7, block=true, cb=|objIndex|do
			objAction(objIndex, 34, false)
			sleep(6/15)
			objSetDir(objIndex, 3)
		end}
		sleep(5/4)
		objScript{objIndex=39, block=true, cb=|objIndex|do
			objAction(objIndex, 36, false)
			sleep(2/15)
			objAction(objIndex, 37, false)
			sleep(2/15)
			objAction(objIndex, 36, false)
			sleep(2/15)
			objAction(objIndex, 37, false)
			sleep(2/15)
		end}
		objScript{objIndex=40, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=39, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 0, 1)
			objAction(objIndex, 9, true)
		end}
		sleep(5/4)
		dialog"[SHADOW]: Don't misunderstand me. I just wanted my dog back."
		sleep(3/4)
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 2)
			objSetDir(objIndex, 2)
		end}
		sleep(1/4)
		objScript{objIndex=0, cb=|objIndex|do
			sleep(8/15)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 1)
		end}
		objScript{objIndex=39, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
			sleep(2/15)
			objSetDir(objIndex, 1)
			objSetDir(objIndex, 0)
		end}
		sleep(1/2)
		objScript{objIndex=1, cb=|objIndex|do
			objAction(objIndex, 32, false)
		end}
		sleep(2)
		objScript{objIndex=1, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		dialog"[LOCKE]: Going somewhere?\n[SHADOW]: I'll search for the Espers in my own way."
		sleep(3/4)
		playSound(44)
		setMapLayer{layer=1, x=29, y=12, w=1, h=2, data={4, 20}, refresh=true}
		sleep(1/4)
		eventFlagSet(1527, true)
		createObj(41)
		objSetVisible(41, true)
		objSetSolid(41, false)
		sortObjects()
		objScript{objIndex=40, cb=|objIndex|do
			sleep(10/15)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=1, cb=|objIndex|do
			sleep(11/15)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=41, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 2)
			sleep(2/15)
			objAction(objIndex, 31, false)
			sleep(4/15)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 3, 4)
			objMove(objIndex, 2, 2)
			objAction(objIndex, 9, false)
		end}
		sleep(1/4)
		objScript{objIndex=39, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
		sleep(2)
		objScript{objIndex=1, cb=|objIndex|do
			sleep(6/15)
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=39, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
			sleep(7/15)
			objAction(objIndex, 34, true)
			sleep(2/15)
			objSetDir(objIndex, 1)
		end}
		sleep(6/4)
		objScript{objIndex=0, cb=|objIndex|do
			objAction(objIndex, 34, false)
			sleep(2/15)
			objSetDir(objIndex, 3)
			sleep(2/15)
			objAction(objIndex, 34, false)
			sleep(2/15)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=7, cb=|objIndex|do
			objAction(objIndex, 34, false)
			sleep(2/15)
			objSetDir(objIndex, 3)
			sleep(2/15)
			objAction(objIndex, 34, false)
			sleep(2/15)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objAction(objIndex, 32, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
			sleep(2/15)
			objAction(objIndex, 32, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
		end}
		sleep(6/4)
		objScript{objIndex=7, cb=|objIndex|do
			sleep(5/15)
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=0, cb=|objIndex|do
			sleep(2/15)
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=39, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 3)
			sleep(3/15)
			objAction(objIndex, 35, false)
		end}
		dialog"[SHADOW]: Interceptor!\nCome!"
		sleep(3/4)
		objScript{objIndex=41, cb=|objIndex|do
			sleep(4/15)
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=40, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		sleep(5/4)
		objScript{objIndex=41, cb=|objIndex|do
			objAction(objIndex, 32, false)
		end}
		objScript{objIndex=40, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
			objMoveDiag(objIndex, 1)
			objMove(objIndex, 2, 2)
		end}
		objScript{objIndex=39, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 4)
			objSetVisible(objIndex, false)
		end}
		sleep(3/4)
		objScript{objIndex=40, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 2)
		end}
		sleep(1/2)
		playSound(151)
		sleep(5/4)
		objScript{objIndex=40, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 4)
			objSetVisible(objIndex, false)
		end}
		sleep(5/4)
		objScript{objIndex=1, cb=|objIndex|do
			sleep(3/15)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=7, cb=|objIndex|do
			sleep(1/15)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=0, cb=|objIndex|do
			sleep(5/15)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=41, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 1, 4)
			objMove(objIndex, 0, 2)
		end}
		setMapLayer{layer=1, x=29, y=12, w=1, h=2, data={5, 21}, refresh=true}
		playSound(44)
		objSetVisible(41, false)
		sortObjects()
		sleep(5/4)
		objWaitFor(1)
		objWaitFor(0)
		objWaitFor(7)
		sleep(3/4)
		objScript{objIndex=0, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 10)
		end}
		objScript{objIndex=7, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 11)
		end}
		objScript{objIndex=1, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
		end}
		objWaitFor(0)
		objWaitFor(1)
		objWaitFor(7)
		PartyHideAllExceptLeaderAndGiveUserControl()
		setUserControl(false)
		eventFlagSet(146, true)
		eventFlagSet(1306, false)
		eventFlagSet(1527, false)
		objSetSolid(39, true)
		objSetSolid(40, true)
		objSetSolid(41, true)
		PartySetSolid()
		setScreenLocked(false)
		playSong(8)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		setUserControl(true)
	end
end

return map
