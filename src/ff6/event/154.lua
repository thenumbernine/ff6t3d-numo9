local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map154_ ----------------
-- Mobliz: Cave 1

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

local _0c4b37=||do
	dialog"Katarin's gone…"
end

map.touch[0]=||do
	if eventFlagGet(655) then return end
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"You're gonna have to fight your way in here, chumps!!"
	sleep(1)
	dialog("\n[TAB 15]Wait![END]", {hideBG=true})
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 7)
	end}
	setMapLayer{layer=1, x=50, y=51, w=1, h=2, data={4, 20}, refresh=true}
	playSound(44)
	sleep(1/4)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	sleep(1/2)
	dialog("[TERRA]!!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 2)
	end}
	sleep(1/2)
	dialog("Mama!\nAre these your friends?!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
	end}
	sleep(1/2)
	PartySetNotSolid()
	SetPartyForCharFlag()
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
		sleep(6/15)
	end}
	sleep(1/2)
	dialog("[TERRA]: Oh! I'm so glad to see that you're safe!\nI've missed you!", {bottomOfScreen=true})
	sleep(1)
	dialog("“[TERRA]…come one, let's go! Unless we stop Kefka, all's lost…”\n[TERRA]: I…", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(12/4)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
		sleep(6/15)
	end}
	PartyHideAllExceptLeaderAndGiveUserControl()
	PartySetSolid()
	eventFlagSet(655, true)
end

map.npc[0]=||do
	if eventFlagGet(191) then
		dialog"I wanna see Katarin's baby!"
	elseif eventFlagGet(190) then
		return _0c4b37()
	else
		dialog"Our papas and mamas are gone…"
	end
end
map.npc[6]=||do
	if eventFlagGet(190) then return _0c4b37() end
	dialog"But we'll be happy,\nif [TERRA]'ll come back to us!"
end
map.npc[7]=||do
	if eventFlagGet(190) then
		dialog"Katarin's belly's growing bigger!"
	else
		dialog"A badly wounded soldier passed away here in Mobliz."
	end
end
map.npc[8]=||do
	if eventFlagGet(190) then
		dialog"Duane was being mean to her, so Katarin took off!"
	else
		dialog"Everyone here calls [TERRA], “Mama.”"
	end
end
map.npc[9]=||do
	if eventFlagGet(191) then
		dialog"We'll be okay 'till mama comes back!"
	elseif eventFlagGet(190) then
		dialog"I know! Katarin's gonna have a baby! My Mom looked like that before my brother appeared!"
	else
		dialog"Duane and Katarin are the oldest ones here."
	end
end
map.npc[10]=||do
	if eventFlagGet(191) then
		dialog"Mama…\nDon't feel sad.\nWe'll be okay."
	else
		dialog"I saw Duane kissing Katarin!"
	end
end
map.npc[11]=||do
	if eventFlagGet(191) then
		dialog"Duane and Katarin'll take good care of us."
	else
		dialog"You're not gonna take [TERRA] away, are you?"
	end
end
map.npc[12]=||do
	if eventFlagGet(191) then
		dialog"I'm not gonna cry.\nIf I do, [TERRA]'ll feel sad…"
	elseif eventFlagGet(190) then
		return _0c4b37()
	else
		dialog"The light took everyone.\n…everyone. [PAUSE]… [PAUSE]\nDad…Mom…"
	end
end
map.npc[13]=||do
	dialog"DUANE: This is our village.\nYou can't just waltz in here and start barking out orders!"
end
map.npc[14]=||do
	dialog"KATARIN: [TERRA]'s helped us all to survive. Ever since she's been here, we've felt hopeful for the future."
end
map.npc[1]=||do
	if eventFlagGet(656) then
		dialog"[TERRA]: I can honestly say I don't know what's going on inside of me…[CLEAR]And the more I try to understand it, the less inclined I am to fight."
		return
	end
	MoveToFaceUpAtNPC()
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[TERRA]: That is [PAUSE]I… [PAUSE]um…\nI can't fight any longer…"
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	fadeOutSong(160)
	sleep(2)
	dialog"[TERRA]: The very day the world fell, Kefka turned some kind of beam on this town.[CLEAR]Almost all of the adults perished trying to save their children…"
	eventFlagSet(460, true)
	playSong(0)
	pixelateScreen(4)
	fadeOut(4)
	waitForFade()
	sleep(2)
	setMap{mapIndex=148, dir=0, pos={0x16, 0x28}, noFadeIn=true, useStartEvent=true, async=true}
	tintColors(3, 4, 119)
	tintColors(3, 120, 127)
	tintColors(3, 128, 255)
	playSong(0)
	shakeScreen(246)
	objSetVisible(49, false)
	setScreenLocked(true)
	fadeIn(4)
	waitForFade()
	sleep(1)
	flashScreenColor(224)
	sleep(2)
	flashScreenColor(224)
	sleep(1/2)
	flashScreenColor(224)
	objSetSolid(17, false)
	objSetSolid(16, false)
	objSetSolid(18, false)
	objSetSolid(19, false)
	objSetSolid(20, false)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
		sleep(2/15)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
	end}
	flashScreenColor(224)
	sleep(1/2)
	flashScreenColor(224)
	sleep(1/4)
	flashScreenColor(224)
	sleep(1/2)
	flashScreenColor(224)
	sleep(1/4)
	flashScreenColor(224)
	objWaitFor(16)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objMove(objIndex, 3, 2)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog("It's heading this way!\nProtect the kids!!!", {hideBG=true})
	sleep(1/2)
	flashScreenColor(224)
	sleep(1/2)
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		sleep(2/15)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		sleep(2/15)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		sleep(2/15)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 1)
		sleep(8/15)
	end}
	sleep(1)
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	flashScreenColor(224)
	sleep(1/4)
	flashScreenColor(224)
	sleep(1/4)
	flashScreenColor(224)
	setMapLayer{layer=1, x=16, y=47, w=6, h=6, data={240, 240, 240, 240, 109, 204, 240, 240, 240, 109, 204, 239, 240, 240, 109, 204, 207, 219, 240, 109, 204, 207, 223, 207, 109, 204, 239, 207, 190, 252, 204, 207, 207, 223, 253, 49}}
	setMapLayer{layer=2, x=16, y=47, w=7, h=6, data={0, 0, 0, 0, 0, 115, 112, 0, 0, 0, 0, 115, 112, 34, 0, 0, 0, 115, 112, 34, 34, 0, 0, 115, 112, 34, 34, 34, 0, 115, 112, 34, 34, 34, 34, 115, 112, 34, 34, 34, 34, 34}}
	setMapLayer{layer=1, x=21, y=46, w=1, h=1, data={109}}
	refreshMapLayerChanges()
	sleep(1/4)
	flashScreenColor(224)
	setMapLayer{layer=1, x=22, y=41, w=10, h=6, data={240, 240, 240, 240, 109, 204, 219, 239, 252, 49, 240, 240, 240, 109, 204, 239, 239, 220, 49, 49, 240, 240, 109, 204, 207, 223, 239, 253, 49, 49, 240, 109, 204, 239, 219, 239, 207, 158, 49, 49, 109, 204, 219, 223, 239, 255, 252, 49, 49, 49, 204, 207, 207, 255, 252, 49, 49, 49, 49, 49}}
	setMapLayer{layer=2, x=22, y=41, w=10, h=6, data={0, 0, 0, 0, 0, 115, 112, 34, 34, 34, 0, 0, 0, 0, 115, 112, 34, 34, 34, 34, 0, 0, 0, 115, 112, 34, 34, 34, 34, 34, 0, 0, 115, 112, 34, 34, 34, 34, 34, 34, 0, 115, 112, 34, 34, 34, 34, 34, 34, 34, 115, 112, 34, 34, 34, 34, 34, 34, 34, 34}}
	refreshMapLayerChanges()
	sleep(1/4)
	flashScreenColor(224)
	setMapLayer{layer=1, x=27, y=35, w=5, h=6, data={203, 203, 108, 240, 109, 219, 219, 202, 203, 204, 235, 235, 218, 219, 207, 240, 240, 217, 104, 223, 240, 109, 204, 120, 239, 109, 204, 223, 220, 255}}
	setMapLayer{layer=2, x=28, y=36, w=4, h=5, data={0, 0, 0, 115, 0, 0, 16, 112, 0, 130, 222, 223, 0, 221, 82, 83, 115, 253, 254, 255}}
	setMapLayer{layer=2, x=16, y=25, w=16, h=9, data={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}}
	refreshMapLayerChanges()
	objScript{objIndex=17, cb=|objIndex|do
		changeLayerPriority(3)
		objSetSpeed(objIndex, 4)
		objSetDir(objIndex, 0)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		changeLayerPriority(3)
		objSetSpeed(objIndex, 4)
		objSetDir(objIndex, 0)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
	end}
	setLayerVel(2, 0, -10, true)
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMoveDiag(objIndex, 0)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMoveDiag(objIndex, 3)
	end}
	sleep(3/4)
	setLayerVel(2, 0, 0, true)
	sleep(1/2)
	setLayerVel(2, 0, -3, true)
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objEnableAnimation(objIndex)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objEnableAnimation(objIndex)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objEnableAnimation(objIndex)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	sleep(3/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 5)
	end}
	sleep(1/2)
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objSetDir(objIndex, 2)
		sleep(4/15)
	end}
	sleep(1)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	setLayerVel(2, 0, -2, true)
	sleep(1)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 6)
	end}
	dialog("[TAB 6]Papa!!\n[TAB 6]Mama!!![END]I'", {async=true,hideBG=true})
	sleep(6/4)
	fadeOutSong(128)
	fadeOut(4)
	waitForFade()
	setLayerVel(2, 0, 0, true)
	shakeScreen(240)
	setScreenLocked(false)
	setMap{mapIndex=154, dir=0, pos={0x32, 0x2d}, noFadeIn=true, useStartEvent=true, async=true}
	objSetVisible(49, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(2)
	fadeInSong(5, 32, true)
	fadeIn(2)
	waitForFade()
	sleep(1/2)
	dialog"[TERRA]: There were only children here. [PAUSE]\nThe moment I arrived, I felt needed…"
	setScreenLocked(true)
	objScript{objIndex=29, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 3)
	end}
	objSetSolid(29, false)
	objSetSolid(30, false)
	objScript{objIndex=30, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
		sleep(6/15)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 5)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(1/4)
	setMapLayer{layer=1, x=50, y=51, w=1, h=2, data={4, 20}, refresh=true}
	playSound(44)
	sleep(1/4)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 7)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 3)
		sleep(6/15)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog"DUANE: You can't take [TERRA] away!"
	sleep(1/2)
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetPos(objIndex, 50, 48)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=30, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 2)
	end}
	objSetVisible(29, false)
	sleep(1)
	dialog"KATARIN: Duane… [PAUSE][CLEAR]Please excuse him. It's just that if [TERRA] goes, she takes with her the very spirit of our survival…"
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 21, true)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	dialog"[TERRA]: I don't know why these kids need me.[CLEAR]But they've made me feel things I've never felt before.[CLEAR]The moment I sensed this, I lost my will to fight."
	sleep(6/4)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	fadeOutSong(240)
	sleep(2)
	dialog"[TERRA]: I can honestly say I don't know what's going on inside of me…[CLEAR]And the more I try to understand it, the less inclined I am to fight."
	playSong(0)
	eventFlagSet(656, true)
	setScreenLocked(false)
	setUserControl(true)
end
map.touch[1]=||do
	if not eventFlagGet(656) or eventFlagGet(657) then return end
	setScreenLocked(true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
	end}
	objSetVisible(49, false)
	sortObjects()
	sleep(1)
	objScript{objIndex=17, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 5)
	end}
	sleep(2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 50, 48)
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	dialog("Help!!! Run!!!\nPhunbaba's coming!!", {bottomOfScreen=true})
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	playSong(50)
	sleep(1)
	fadeOut()
	waitForFade()
	createObj(0)
	charSetParty(0, 2)
	sortObjects()
	partySetActive(2)
	sortObjects()
	objUnequipAll(0)
	for i=1,10 do
		objIncHP(0, 1)
	end
	objStatusAnd(0, 0x0000)
	setMap{mapIndex=158, dir=0, pos={0x10, 0x14}, noFadeIn=true, useStartEvent=true, async=true}
	updateParty()
	setScreenLocked(true)
	objSetVisible(49, false)
	fadeIn()
	waitForFade()
	for i=1,4 do
		shakeScreen(243)
		playSound(232)
		sleep(1)
	end
	setMapLayer{layer=1, x=16, y=15, w=1, h=2, data={4, 20}, refresh=true}
	createObj(0)
	sortObjects()
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetPos(objIndex, 16, 16)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(0, true)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 4)
		objAction(objIndex, 24, false)
	end}
	sleep(1)
	shakeScreen(243)
	playSound(232)
	sleep(1)
	shakeScreen(243)
	playSound(232)
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	sleep(1)
	dialog"[TERRA]: Phunbaba's an ancient demon who was released when the world was undone."
	sleep(1/2)
	eventBattle{eventBattleOptionsIndex=128, background=63}
	charSetParty(0, 0)
	sortObjects()
	partySetActive(1)
	setMap{mapIndex=158, dir=0, pos={0x10, 0x14}, noFadeIn=true, useStartEvent=true, async=true}
	updateParty()
	createObj(0)
	sortObjects()
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetPos(objIndex, 16, 20)
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 40, false)
	end}
	objSetVisible(0, true)
	sortObjects()
	setScreenLocked(true)
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 24, 16)
		objSetDir(objIndex, 3)
		objSetSpeed(objIndex, 3)
		objEnableAnimation(objIndex)
	end}
	fadeIn()
	waitForFade()
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 2, 4)
		objMove(objIndex, 3, 5)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(1/2)
	dialog"[TERRA]!!\nWake up!\nUh, oh…here it comes!!"
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	eventBattle{eventBattleOptionsIndex=129, background=63}
	PostBattle()
	playSong(0)
	eventFlagSet(1648, true)
	eventFlagSet(1649, false)
	eventFlagSet(1653, false)
	objSetVisible(0, false)
	deleteObj(0)
	sortObjects()
	sleep(1/4)
	setMap{mapIndex=154, dir=0, pos={0x36, 0x2b}, noFadeIn=true, useStartEvent=true, async=true}
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	fadeIn(2)
	waitForFade()
	sleep(2)
	dialog"[TERRA]: I've really lost it…\nMy fighting edge…"
	sleep(1/2)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 3)
		sleep(2/15)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 0)
		sleep(2/15)
	end}
	sleep(1/2)
	dialog"Mama!\nAre you okay?!"
	sleep(1/2)
	dialog"[TERRA]: I'm staying here.\nAs you can see, I can't be of any help to you.[CLEAR]And besides, the children really need me.\n“But [TERRA]…!”"
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(4/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	dialog"[TERRA]: Maybe after a little more time passes…\nI need to understand what's happening to me."
	eventFlagSet(460, false)
	fadeInSong(52, 112, true)
	eventFlagSet(657, true)
	setScreenLocked(false)
	setUserControl(true)
end
map.touch[2]=||do
	if not eventFlagGet(657) or eventFlagGet(727) then return end
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog"Thanks for scaring Phunbaba away! In his haste, he dropped this. Here![CLEAR]\n[TAB 5]Received the Magicite\n[TAB 14]“Fenrir.”[END]M"
	playSound(141)
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	giveEsper(78)
	eventFlagSet(727, true)
	setUserControl(true)
end
map.npc[5]=||do
	dialog"Mama…are you all right?"
end
map.npc[4]=||do
	dialog"You can't take Mama away!"
end
map.npc[3]=||do
	dialog"I'll have you if something happens to Mama!!"
end
map.npc[2]=||do
	dialog"[TERRA]: I'm sorry…\nI'm staying!\nThe children need me."
end

map.npc[17]=||do
	dialog"The baby in Katarin's belly is kicking!"
end
map.npc[19]=||do
	dialog"See!\nIt just did it again!"
end
map.npc[18]=||do
	dialog"Say, Katarin.\nWhat're you gonna name the baby?"
end
map.npc[15]=||do
	dialog"DUANE: A new life.\nI've got to do my best to help make the world a safer place."
end
map.npc[16]=||do
	dialog"KATARIN: We'll be okay.\nJust make sure these kids'll have a world to grow up in!"
end

map.start = require 'ff6.event.150'!.start

return map
