local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map126_ ----------------
-- Doma Castle: Interior (Cyan's Dream)

local commonEvents = require 'ff6.event.common'
local _0b6a4c = commonEvents!._0b6a4c
local _0b6a55 = commonEvents!._0b6a55
local PostBattle = commonEvents!.PostBattle
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local _0acfbd = commonEvents!._0acfbd
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local _0b6a4c = commonEvents!._0b6a4c
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

map.touch[0] = commonEvents!.SavePoint

map.touch[1]=||do
	if eventFlagGet(404) then return end
	setUserControl(true)
	eventFlagSet(1350, true)
	createObj(20)
	createObj(21)
	createObj(22)
	sortObjects()
	changeMapPalette(14, 4)
	changeMapPalette(15, 0)
	_0b6a4c()
	objSetVisible(20, true)
	objSetVisible(21, true)
	objSetSolid(20, false)
	objSetSolid(21, false)
	sleep(3/4)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	dialog("Sweetheart……\n[PAUSE]Do you love me? [SLEEP 6][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 31, false)
		sleep(3/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	dialog("What do you want from me?\n[PAUSE]A soldier doesn't say things like that! [SLEEP 9][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	objSetVisible(22, true)
	objSetSolid(22, false)
	sleep(3/4)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
		sleep(3/15)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		sleep(15/15)
		objAction(objIndex, 27, false)
		sleep(2/15)
		objAction(objIndex, 28, false)
		sleep(3/15)
		objAction(objIndex, 27, false)
		sleep(2/15)
		objAction(objIndex, 28, false)
		sleep(3/15)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		sleep(5/15)
		objAction(objIndex, 35, true)
	end}
	dialog("I……I…loveth [PAUSE]you.\n[PAUSE]…More than anything… [SLEEP 6][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	sleep(5/4)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		sleep(4/15)
		objSetDir(objIndex, 1)
		sleep(21/15)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		repeat
			objJump(objIndex)
			sleep(3/15)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			objAction(objIndex, 31, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		repeat
			objSetDir(objIndex, 2)
			sleep(2/15)
			objSetDir(objIndex, 3)
			sleep(2/15)
		until false
	end}
	dialog("I heard that! Yipee!\n[PAUSE]“I loveth you…I loveth you…”\n[PAUSE]Papa loves Mama! [SLEEP 6][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(5/15)
		objMove(objIndex, 2, 1)
	end}
	dialog("Owain!! Hush!! [SLEEP 5][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	sleep(1)
	dialog("I heard that! [SLEEP 5][KEYPRESS][END]", {async=true,hideBG=true,bottomOfScreen=true})
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(4/15)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(19/15)
	end}
	objSetVisible(20, false)
	objSetVisible(21, false)
	pixelateScreen(13)
	eventFlagSet(404, true)
	objSetSolid(20, true)
	objSetSolid(21, true)
	objSetSolid(22, true)
	eventFlagSet(1350, false)
end

map.start=||do
	objScript{objIndex=23, cb=|objIndex|do
		objAction(objIndex, 40, true)
	end}
	_0b6a55()		-- common
end

map.touch[3]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 0)
	end}
end

map.touch[4]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
end

map.touch[5]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
end

map.touch[6]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
end

map.touch[7]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
end

map.touch[8]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 0)
	end}
end

map.touch[2]=||do
	changeMapPalette(15, 8)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	dialog("You must be Wrexsoul!\n[PAUSE]We want [CYAN] back!!", {bottomOfScreen=true})
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
	end}
	dialog("You're too late! [PAUSE]\nHis pain has reached critical mass! Nothing can stop his feelings of rage and despair![CLEAR]I grow stronger now, with his anger, [PAUSE]hatred [PAUSE]and guilt!\nAnd I hunger for… [PAUSE]you!", {bottomOfScreen=true})
	eventBattle{eventBattleOptionsIndex=92, background=63}
	playSong(0)
	PostBattle()
	eventFlagSet(460, true)
	eventFlagSet(1352, false)
	setMap{mapIndex=126, dir=2, pos={0x19, 0x0d}, noFadeIn=true, useStartEvent=true, async=true}
	createObj(2)
	charSetParty(2, 1)
	_0acfbd()		-- common
	SetPartyForCharFlag()
	PartySetNotSolid()
	partySetChars(2, 255, 255, 255)
	setScreenLocked(true)
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 3)
	end}
	fadeIn(4)
	waitForFade()
	dialog"[CYAN]: Thanks be to you."
	sleep(2)
	objScript{objIndex=2, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	dialog"[CYAN]: I heard my wife and children calling out to me![CLEAR]Their voices finally gave me the strength and courage to come to grips with my own suffering."
	sleep(10/4)
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 3, 3)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		sleep(6/15)
		objMove(objIndex, 3, 2)
	end}
	objScript{objIndex=50, block=true, cb=|objIndex|do
		sleep(3/15)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 0)
	end}
	sleep(2)
	eventFlagSet(1350, true)
	createObj(25)
	createObj(26)
	sortObjects()
	changeMapPalette(15, 0)
	_0b6a55()		-- common
	pixelateScreen(14)
	flashScreenColor(32)
	playSound(2)
	objScript{objIndex=50, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 31, false)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 31, false)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 31, false)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
	end}
	fadeInSong(23, 80)
	sleep(3/4)
	pixelateScreen(14)
	flashScreenColor(32)
	playSound(2)
	objSetVisible(25, true)
	objSetVisible(26, true)
	sleep(3/4)
	objScript{objIndex=2, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(3/4)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(4/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 1)
	end}
	dialog("[CYAN]: Elayne! [SLEEP 2][KEYPRESS][END]", {bottomOfScreen=true})
	dialog("[CYAN]: Owain… [SLEEP 2][KEYPRESS][END]", {async=true,bottomOfScreen=true})
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	waitForDialogWindow()
	sleep(5/4)
	dialog("\nThank you, my love… [SLEEP 9][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	sleep(3/4)
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		repeat
			objJump(objIndex)
			sleep(4/15)
		until false
	end}
	dialog("\nPapa's strong!!! [SLEEP 9][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(2)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(6/15)
	end}
	dialog("[CYAN]: No…\n[PAUSE]I didn't do anything…\n[PAUSE]then… [PAUSE]and I can't now… [PAUSE]\n[PAUSE]I'm a man with no honor…", {bottomOfScreen=true})
	sleep(1)
	dialog("\nNo!\n[PAUSE]You have entirely too much… [SLEEP 8][KEYPRESS][END]", {async=true,hideBG=true,bottomOfScreen=true})
	objScript{objIndex=25, block=true, cb=|objIndex|do
		sleep(8/15)
		objMove(objIndex, 2, 1)
	end}
	waitForDialogWindow()
	sleep(1)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
		sleep(4/15)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(15/15)
		objAction(objIndex, 34, true)
		sleep(10/15)
	end}
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 1)
		sleep(8/15)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(32/15)
		objSetDir(objIndex, 2)
		sleep(16/15)
		objAction(objIndex, 32, false)
		sleep(48/15)
	end}
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 1)
	end}
	sleep(3/4)
	objScript{objIndex=25, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 1)
	end}
	sleep(3/4)
	objScript{objIndex=25, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	sleep(3/4)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	sleep(3/4)
	dialog("\nMy beloved…\n[PAUSE]We'll always be together… [SLEEP 8][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	dialog("\nPapa…\n[PAUSE]We love you! [SLEEP 8][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	sleep(5/4)
	pixelateScreen(14)
	flashScreenColor(224)
	playSound(2)
	dialog("[CYAN]: Please, wait! [SLEEP 2][KEYPRESS][END]", {async=true,bottomOfScreen=true})
	sleep(5/4)
	pixelateScreen(14)
	flashScreenColor(224)
	playSound(2)
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	objSetVisible(25, false)
	objSetVisible(26, false)
	sleep(1/4)
	flashScreenColor(224)
	playSound(2)
	createObj(28)
	createObj(29)
	sortObjects()
	objSetVisible(28, true)
	objSetVisible(29, true)
	sleep(5/4)
	objScript{objIndex=28, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
	end}
	objScript{objIndex=29, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
	end}
	objWaitFor(28)
	objWaitFor(29)
	for i=1,2 do
		flashScreenColor(224)
		playSound(109)
		sleep(1/4)
	end
	fadeOutSong(240)
	sleep(16/4)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(15/4)
	eventFlagSet(1353, true)
	createObj(31)
	sortObjects()
	objSetVisible(31, true)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetPos(objIndex, 25, 3)
	end}
	objSetSolid(29, false)
	createObj(30)
	sortObjects()
	objSetVisible(30, true)
	sleep(3/4)
	objScript{objIndex=30, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 3)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 4)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 2)
	end}
	sleep(1)
	flashScreenColor(224)
	createObj(27)
	sortObjects()
	objSetVisible(30, false)
	objSetVisible(29, false)
	objSetVisible(27, true)
	sleep(2)
	objScript{objIndex=2, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	sleep(2)
	dialog("\nWe'll always be [PAUSE]at your side… [SLEEP 5][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
	sleep(2)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(21/15)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objAction(objIndex, 27, false)
	end}
	sleep(2)
	pixelateScreen(8)
	fadeOut(4)
	waitForFade()
	setScreenLocked(false)
	eventFlagSet(1350, false)
	eventFlagSet(1315, false)
	sleep(5/4)
	setMap{mapIndex=123, dir=2, pos={0x08, 0x08}, noFadeIn=true, useStartEvent=true, async=true}
	eventFlagSet(218, true)
	eventFlagSet(401, false)
	PartySetSolid()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	giveItem(48)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	sleep(2)
	pixelateScreen(8)
	setScreenLocked(true)
	SetPartyForCharFlag()
	partySetChars(2, 255, 255, 255)
	sortObjects()
	objScript{objIndex=2, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=52, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
	fadeIn(4)
	sleep(2)
	objScript{objIndex=2, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(8/15)
		objSetDir(objIndex, 2)
	end}
	dialog("[CYAN]: Elayne and Owain live on in my heart.[CLEAR]I must leave the past behind.\n[PAUSE]I have much to live for…", {bottomOfScreen=true})
	objWaitFor(2)
	sleep(5/4)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 1)
		sleep(8/15)
		objAction(objIndex, 25, false)
	end}
	dialog"\n[CYAN]'s soul cleared itself of all doubt and confusion."
	sleep(3/4)
	objScript{objIndex=2, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	playSound(109)
	flashScreenColor(224)
	sleep(1/2)
	dialog"\n[CYAN]'s swordsmanship attained its peak level of skill."
	fadeInSong(12, 32, true)
	sleep(1/2)
	PartySetNotSolid()
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
	end}
	objScript{objIndex=52, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
	end}
	PartySetSolid()
	eventFlagSet(460, false)
	unlockAllSwdTechs()
	setScreenLocked(false)
	PartyHideAllExceptLeaderAndGiveUserControl()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
end

return map
