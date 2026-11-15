local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map117_ ----------------
-- Imperial Camp: On Foot

local commonEvents = require 'ff6.event.common'
local _0b6a37 = commonEvents!._0b6a37
local _0b0e1c = commonEvents!._0b0e1c
local PostBattle = commonEvents!.PostBattle
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local _0ad015 = commonEvents!._0ad015
local _0ad00f = commonEvents!._0ad00f
local _0acfbd = commonEvents!._0acfbd
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl

local PoisonWaterPal = require 'ff6.event.imperial-camp'!.PoisonWaterPal

-- called by map117 only
local _0ba3b9=||do
	charSetParty(3, 0)
	deleteObj(3)
	sortObjects()
end

map.start=||do
	if eventFlagGet(438) then return end
	map.touch[16]()
	objScript{objIndex=16, cb=|objIndex|do
		repeat
			repeat
				objSetDir(objIndex, 3)
				sleep(8/15)
				objSetDir(objIndex, 2)
				sleep(16/15)
				objSetDir(objIndex, 1)
				sleep(8/15)
			until math.random() < .5
			objMove(objIndex, 1, 1)
			sleep(2/15)
			objMove(objIndex, 1, 1)
			sleep(2/15)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 2)
			sleep(8/15)
			objSetDir(objIndex, 1)
			repeat
				sleep(5/15)
			until math.random() < .5
			objSetDir(objIndex, 0)
			sleep(2/15)
			objMove(objIndex, 3, 1)
			sleep(2/15)
			objMove(objIndex, 3, 1)
			sleep(2/15)
			objMove(objIndex, 3, 1)
			sleep(2/15)
			objMove(objIndex, 0, 3)
			repeat
				sleep(4/15)
			until math.random() < .5
			objMove(objIndex, 2, 1)
			sleep(2/15)
			objMove(objIndex, 2, 1)
			sleep(2/15)
			objMove(objIndex, 2, 1)
			sleep(2/15)
		until false
	end}
end

-- used by map117 only
local CyanIntro=||do
	--_0b0c75
	if eventFlagGet(11) then
		dialog("This's an Imperial base.\nToo many soldiers…", {bottomOfScreen=true})
	end
	if not eventFlagGet(11) then
		dialog("[SABIN]: What the…?\nWhere'd these soldiers come from?", {bottomOfScreen=true})
	end
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		sleep(2/15)
		objMove(objIndex, 3, 1)
		sleep(2/15)
		objMove(objIndex, 3, 1)
		sleep(2/15)
		objMove(objIndex, 3, 1)
		sleep(2/15)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		sleep(2/15)
		objMove(objIndex, 0, 1)
		sleep(2/15)
		objMove(objIndex, 0, 1)
		sleep(2/15)
		objMove(objIndex, 0, 1)
		sleep(2/15)
		objMove(objIndex, 0, 1)
		sleep(2/15)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"SOLDIER A: Hey, have you heard?\nSOLDIER B: Oh, you mean…[CLEAR]SOLDIER A: Shhh! Quiet down.\nIf Kefka catches us, we're toast."
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(12/15)
		objSetDir(objIndex, 0)
		sleep(4/15)
		objSetDir(objIndex, 1)
		sleep(12/15)
		objSetDir(objIndex, 0)
	end}
	dialog"SOLDIER A: If he drives General Leo out of our battalion,\nhe'll probably become the next general![CLEAR]SOLDIER B: Don't make me laugh!\nIf someone like him becomes a general, I'll go home!"
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(3/15)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"SOLDIER A: Shhhhh!\nWhat if he hears you?\nYou'll be jailed![CLEAR]SOLDIER B: Alright, alright!"
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	eventFlagSet(1028, true)
	createObj(20)
	objSetVisible(20, true)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 3)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"SOLDIER B: Uh, oh…\nHere he comes…\nBack to the waiting zone!"
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 3, 3)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		sleep(2/15)
		objSetDir(objIndex, 0)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	dialog"KEFKA: Hey, you!\nYou keeping a sharp lookout?[CLEAR]SOLDIER A: Yes, Sir.\nYou're Kefka, correct?\nHow are you, Sir?[CLEAR]KEFKA: Please!\nSave your petty small talk!\nJust do your job!"
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 8)
	end}
	eventFlagSet(1028, false)
	deleteObj(20)
	objSetVisible(20, false)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	dialog"SOLDIER B: Phew…!\nSomeone's gotta put that guy away![CLEAR]SOLDIER B: I'd like to tell him to his face he's no General Leo!"
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"SOLDIER A: Shhhh!\nDo I always have to tell you to keep it down?!\nYou're hopeless…![CLEAR]SOLDIER A: I hate that weirdo, Kefka. I don't even think he's human, not like General Leo…[CLEAR]SOLDIER B: Agreed."
	eventFlagSet(337, true)	-- ImperialCamp_Scene1
	objScript{objIndex=28, block=true, cb=|objIndex|do
		sleep(24/15)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"COMMANDER: You two! We're about to storm Doma Castle…[CLEAR]You will join the assault team!"
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 6)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(8/15)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(9/15)
	end}
	eventFlagSet(1036, false)
	deleteObj(28)
	objSetVisible(28, false)
	objScript{objIndex=17, cb=|objIndex|do
		objMove(objIndex, 2, 7)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 6)
	end}
	eventFlagSet(1026, false)
	deleteObj(18)
	eventFlagSet(1025, false)
	deleteObj(17)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	fadeOut()
	waitForFade()
	eventFlagSet(460, true)
	eventFlagSet(1262, true)
	sleep(1)

	--_0b9aae
	setCharSwitchFlags(0xde)
	charSwitch{
		{3, _0ba3b9},
	}
	charResetStats(2, 2)
	objSetSprite(2, 2)
	objSetPal(2, 4)
	createObj(2)
	charSetParty(2, 1)
	eventFlagSet(738, true)	-- charInit_cyan
	charSetParty(5, 0)
	deleteObj(5)
	setMap{mapIndex=120, dir=0, pos={0x21, 0x2a}, useStartEvent=true, async=true}
	objSetVisible(49, false)
	setScreenLocked(true)
	sleep(2)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 6)
	end}
	sleep(2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(6/15)
		objAction(objIndex, 22, false)
		sleep(5/15)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		sleep(11/15)
		objAction(objIndex, 27, false)
	end}
	sleep(5/4)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 5)
	end}
	objSetSolid(17, false)
	objSetSolid(18, false)
	objSetSolid(19, false)
	objSetSolid(20, false)
	objSetSolid(21, false)
	objSetSolid(22, false)
	objSetSolid(23, false)
	objSetSolid(24, false)
	objSetSolid(25, false)
	objSetSolid(26, false)
	objSetSolid(27, false)
	dialog"COMMANDER: Attack!"
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 4)
		objMove(objIndex, 1, 4)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 4)
		objMove(objIndex, 0, 2)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 6)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 3, 4)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 3)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		sleep(2/15)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 3, 4)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 4)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		repeat
			sleep(6/15)
			objSetSpeed(objIndex, 2)
			objDisableAnimation(objIndex)
			objAction(objIndex, 40, false)
			objJump(objIndex)
			objMove(objIndex, 2, 1)
			objEnableAnimation(objIndex)
			sleep(3/15)
			objAction(objIndex, 9, false)
			sleep(6/15)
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
			sleep(6/15)
			objMove(objIndex, 0, 1)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		repeat
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 3)
			objSetDir(objIndex, 0)
			sleep(2/15)
			objAction(objIndex, 10, false)
			sleep(6/15)
			objSetSpeed(objIndex, 4)
			objMove(objIndex, 0, 3)
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 2)
			objJump(objIndex)
			objMove(objIndex, 2, 1)
			objAction(objIndex, 40, false)
			sleep(10/15)
			objEnableAnimation(objIndex)
			objSetDir(objIndex, 2)
			objAction(objIndex, 35, false)
			sleep(1/15)
			objAction(objIndex, 35, true)
			sleep(1/15)
			objAction(objIndex, 35, false)
			sleep(1/15)
			objAction(objIndex, 35, true)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(6/15)
			objMove(objIndex, 0, 1)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			sleep(8/15)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 0)
			sleep(2/15)
			objMove(objIndex, 3, 2)
			objSetDir(objIndex, 0)
			sleep(2/15)
			objMove(objIndex, 1, 1)
			sleep(2/15)
			objSetDir(objIndex, 2)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		repeat
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 0, 1)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		repeat
			objSetSpeed(objIndex, 2)
			objAction(objIndex, 9, false)
			sleep(6/15)
			objSetDir(objIndex, 0)
			sleep(3/15)
			objAction(objIndex, 10, false)
			sleep(1/15)
			objMove(objIndex, 0, 1)
			objAction(objIndex, 27, false)
			sleep(8/15)
			objMove(objIndex, 2, 1)
			sleep(6/15)
		until false
	end}
	objScript{objIndex=23, cb=|objIndex|do
		repeat
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 2)
			objAction(objIndex, 27, false)
			sleep(4/15)
			objAction(objIndex, 23, false)
			sleep(3/15)
			objSetDir(objIndex, 0)
			objMove(objIndex, 0, 1)
			sleep(3/15)
			objAction(objIndex, 28, false)
			sleep(4/15)
			objAction(objIndex, 23, false)
			objSetDir(objIndex, 0)
			objMove(objIndex, 0, 1)
			sleep(3/15)
			objSetSpeed(objIndex, 4)
			objMove(objIndex, 2, 2)
			objAction(objIndex, 40, true)
			objJump(objIndex)
			objMove(objIndex, 2, 1)
			sleep(6/15)
			objMove(objIndex, 0, 1)
		until false
	end}
	objScript{objIndex=24, cb=|objIndex|do
		repeat
			objAction(objIndex, 3, false)
			sleep(1/15)
			objAction(objIndex, 4, false)
			sleep(1/15)
			objAction(objIndex, 5, false)
			sleep(1/15)
		until false
	end}
	objScript{objIndex=25, cb=|objIndex|do
		repeat
			objJump(objIndex)
			sleep(6/15)
		until false
	end}
	sleep(2)
	eventFlagSet(1386, true)
	fadeOut(6)
	waitForFade()
	setMap{mapIndex=123, dir=0, pos={0x0a, 0x2c}, noFadeIn=true, async=true}
	fadeIn(6)
	waitForFade()
	sleep(3/4)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 6)
	end}
	sleep(1/2)
	dialog("DOMA SENTRY: It's hopeless.\nWe can't keep them out.", {bottomOfScreen=true})
	sleep(3/4)
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	dialog("DOMA SENTRY: So, it's finally happening…", {bottomOfScreen=true})
	sleep(2)
	fadeOutSong(16)
	waitForSPC(3)
	sleep(3/4)
	dialog"A moment, Sir!"
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 4)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	playSong(12)
	setMapLayer{layer=1, x=16, y=32, w=1, h=2, data={6, 22}, refresh=true}
	playSound(44)
	partySetChars(2, 255, 255, 255)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetPos(objIndex, 16, 31)
	end}
	objSetVisible(2, true)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		changeLayerPriority(3)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 5)
		objMove(objIndex, 3, 6)
		objMove(objIndex, 2, 3)
	end}
	sleep(2)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		sleep(10/15)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 4)
		objSetDir(objIndex, 1)
	end}
	objWaitFor(26)
	objWaitFor(25)
	objWaitFor(48)
	objWaitFor(2)
	dialog"Allow me the honor!"
	sleep(1/2)
	objSetVisible(26, false)
	objSetVisible(25, false)
	_0ad00f()
	sleep(1)
	dialog("Faithful retainer to his family's liege, with the courage and strength of a hundred men…", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	charSetName(2, 2)
	charNameChange(2)
	_0acfbd()
	changeBackgroundPalette{func=5, color=7, intensity=0}
	fadeIn(16)
	sleep(1/2)

	-- here's me unlocking jobs here because there's no map-flag-setters I can wait for
	local gameState = require 'ff6.gamestate'
	gameState.unlockJob'Samurai'
	gameState.unlockJob'Dragoon'

	_0ad015()
	objSetVisible(26, true)
	objSetVisible(25, true)
	sleep(1)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	dialog"[CYAN]: If we can fell their commander, they'll surely give up."
	sleep(3/4)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 25, true)
	end}
	dialog"[CYAN]: Let us give it a try."
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 8)
	end}
	sleep(1/2)
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 8)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 8)
	end}
	sleep(3/4)
	fadeOut(16)
	waitForFade()
	objWaitFor(2)
	objWaitFor(26)
	objWaitFor(25)
	eventFlagSet(1386, false)
	setMap{mapIndex=120, dir=2, pos={0x21, 0x31}, noFadeIn=true, async=true}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 33, 44)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetPos(objIndex, 29, 50)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetPos(objIndex, 40, 50)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetPos(objIndex, 36, 53)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetPos(objIndex, 28, 51)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetPos(objIndex, 42, 52)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetPos(objIndex, 38, 49)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetPos(objIndex, 26, 50)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetPos(objIndex, 25, 51)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetPos(objIndex, 33, 54)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetPos(objIndex, 33, 58)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetPos(objIndex, 31, 58)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetPos(objIndex, 35, 58)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		repeat
			sleep(6/15)
			objSetSpeed(objIndex, 2)
			objDisableAnimation(objIndex)
			objAction(objIndex, 40, false)
			objJump(objIndex)
			objMove(objIndex, 2, 1)
			objEnableAnimation(objIndex)
			sleep(3/15)
			objAction(objIndex, 9, false)
			sleep(6/15)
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
			sleep(6/15)
			objMove(objIndex, 0, 1)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		repeat
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 3)
			objSetDir(objIndex, 0)
			sleep(2/15)
			objAction(objIndex, 10, false)
			sleep(6/15)
			objSetSpeed(objIndex, 4)
			objMove(objIndex, 0, 3)
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 2)
			objJump(objIndex)
			objMove(objIndex, 2, 1)
			objAction(objIndex, 40, false)
			sleep(10/15)
			objEnableAnimation(objIndex)
			objSetDir(objIndex, 2)
			objAction(objIndex, 35, false)
			sleep(1/15)
			objAction(objIndex, 35, true)
			sleep(1/15)
			objAction(objIndex, 35, false)
			sleep(1/15)
			objAction(objIndex, 35, true)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(6/15)
			objMove(objIndex, 0, 1)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		repeat
			sleep(8/15)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 0)
			sleep(2/15)
			objMove(objIndex, 3, 2)
			objSetDir(objIndex, 0)
			sleep(2/15)
			objMove(objIndex, 1, 1)
			sleep(2/15)
			objSetDir(objIndex, 2)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		repeat
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 0, 1)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		repeat
			objSetSpeed(objIndex, 2)
			objAction(objIndex, 9, false)
			sleep(6/15)
			objSetDir(objIndex, 0)
			sleep(3/15)
			objAction(objIndex, 10, false)
			sleep(1/15)
			objMove(objIndex, 0, 1)
			objAction(objIndex, 27, false)
			sleep(8/15)
			objMove(objIndex, 2, 1)
			sleep(6/15)
		until false
	end}
	objScript{objIndex=23, cb=|objIndex|do
		repeat
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 2)
			objAction(objIndex, 27, false)
			sleep(4/15)
			objAction(objIndex, 23, false)
			sleep(3/15)
			objSetDir(objIndex, 0)
			objMove(objIndex, 0, 1)
			sleep(3/15)
			objAction(objIndex, 28, false)
			sleep(4/15)
			objAction(objIndex, 23, false)
			objSetDir(objIndex, 0)
			objMove(objIndex, 0, 1)
			sleep(3/15)
			objSetSpeed(objIndex, 4)
			objMove(objIndex, 2, 2)
			objAction(objIndex, 40, true)
			objJump(objIndex)
			objMove(objIndex, 2, 1)
			sleep(6/15)
			objMove(objIndex, 0, 1)
		until false
	end}
	objScript{objIndex=24, cb=|objIndex|do
		repeat
			objAction(objIndex, 3, false)
			sleep(1/15)
			objAction(objIndex, 4, false)
			sleep(1/15)
			objAction(objIndex, 5, false)
			sleep(1/15)
		until false
	end}
	objScript{objIndex=25, cb=|objIndex|do
		repeat
			objJump(objIndex)
			sleep(6/15)
		until false
	end}
	fadeIn(16)
	waitForFade()
	sleep(1/2)
	setMapLayer{layer=1, x=32, y=45, w=3, h=2, data={8, 9, 10, 24, 25, 26}, refresh=true}
	playSound(187)
	sleep(3/4)
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 5)
	end}
	sleep(3/4)
	objScript{objIndex=29, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 4)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 3)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	sleep(3/4)
	setMapLayer{layer=1, x=32, y=45, w=3, h=2, data={11, 12, 13, 27, 28, 29}, refresh=true}
	playSound(187)
	sleep(3/4)
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	dialog"DOMA SENTRY: Sir [CYAN]!\nLet their commander have it!"
	objScript{objIndex=29, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 7)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 7)
	end}
	_0b6a37()
	setScreenLocked(false)
	setUserControl(true)
end

map.touch[0]=||do
	if eventFlagGet(738)	-- charInit_cyan
	or eventFlagGet(337)	-- ImperialCamp_Scene1
	then return end

	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 2)
		objAction(objIndex, 9, false)
	end}
	return CyanIntro()
end

map.touch[1]=||do
	if eventFlagGet(738)	-- charInit_cyan
	or eventFlagGet(337)	-- ImperialCamp_Scene1
	then return end

	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 1)
		objAction(objIndex, 9, false)
	end}
	return CyanIntro()
end

map.touch[2]=||do
	if eventFlagGet(738)	-- charInit_cyan
	or eventFlagGet(337)	-- ImperialCamp_Scene1
	then return end

	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 4)
		objAction(objIndex, 9, false)
	end}
	return CyanIntro()
end

map.npc[0]=map.npc[1]:=map.npc[2]:=map.npc[6]:=||do
	--_0b0d87
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(2/15)
	end}
	_0b0e1c()
	eventBattle{eventBattleOptionsIndex=16, background=14}
	PostBattle()
	updateParty()
	fadeIn()

	objSetVisible(16, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
end

map.npc[10]=||do
	if eventFlagGet(437) then return end
	playSound(151)
	eventFlagSet(437, true)
end

map.npc[13]=||do
	dialog"Urrgh! The top won't open.[CLEAR]Right…\n[PROMPT] (Kick it)\n[PROMPT] (Hit it)\n[PROMPT] (Leave it)"
	return callForDialogResult(
		||do	-- kick it
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 1)
				objMove(objIndex, 2, 2)
				sleep(12/15)
				objSetSpeed(objIndex, 3)
				objJumpHigh(objIndex)
				objMove(objIndex, 0, 2)
				objEnableAnimation(objIndex)
			end}
			playSound(91)
			playSound(152)
			objScript{objIndex=49, cb=|objIndex|do
				objSetDir(objIndex, 3)
				sleep(1/15)
				objSetDir(objIndex, 2)
				objAction(objIndex, 11, false)
			end}
			dialog"Yeeeouch!"
			objScript{objIndex=26, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 3, 2)
				objMove(objIndex, 0, 2)
			end}
			playSound(151)
			dialog"No! A sentry!"
			objScript{objIndex=26, block=true, cb=|objIndex|do
				objMoveDiag(objIndex, 0)
				objMove(objIndex, 0, 1)
			end}
			_0b0e1c()
			eventBattle{eventBattleOptionsIndex=42, background=14}
			PostBattle()
			updateParty()
			objScript{objIndex=26, block=true, cb=|objIndex|do
				objSetPos(objIndex, 46, 11)
				objSetDir(objIndex, 3)
			end}
			fadeIn()
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
			eventFlagSet(1034, false)
			deleteObj(26)
			objSetVisible(26, false)
			eventFlagSet(1262, false)
			deleteObj(29)
			objSetVisible(29, false)
		end,
		||do	-- hit it
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 27, false)
				sleep(6/15)
				objSetDir(objIndex, 0)
				sleep(1/15)
				objAction(objIndex, 33, false)
			end}
			playSound(152)
			objScript{objIndex=49, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objAction(objIndex, 11, false)
				objDisableAnimation(objIndex)
				objJump(objIndex)
				objMove(objIndex, 2, 1)
				sleep(2/15)
				objJump(objIndex)
				objMove(objIndex, 2, 1)
			end}
			dialog"Yeeeouch!"
			objWaitFor(49)
			dialog"SOLDIER: Who goes there?"
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 31, false)
				objJump(objIndex)
				objMove(objIndex, 0, 1)
				objEnableAnimation(objIndex)
			end}
			dialog"No! A sentry!"
			PartySetNotSolid()
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 35, false)
				objSetDir(objIndex, 3)
				objAction(objIndex, 35, false)
				objSetDir(objIndex, 2)
				objAction(objIndex, 35, true)
				objSetDir(objIndex, 1)
				objAction(objIndex, 35, true)
				objSetDir(objIndex, 2)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 0, 1)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				sleep(4/15)
				objJump(objIndex)
				objMove(objIndex, 0, 1)
			end}
			_0b0e1c()
			objSetVisible(49, false)
			eventFlagSet(1035, true)
			createObj(27)
			objSetVisible(27, true)
			objScript{objIndex=27, block=true, cb=|objIndex|do
				objSetPos(objIndex, 49, 13)
			end}
			objScript{objIndex=27, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 3, 5)
				sleep(2/15)
			end}
			playSound(106)
			objScript{objIndex=27, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				changeLayerPriority(2)
				objJumpHigh(objIndex)
				objMove(objIndex, 0, 2)
				changeLayerPriority(0)
				objMove(objIndex, 0, 2)
			end}
			dialog"SOLDIER: …???\nI knew I heard something…[CLEAR]Meoooow[CLEAR]SOLDIER: Just a lousy cat…"
			objScript{objIndex=27, block=true, cb=|objIndex|do
				objSetDir(objIndex, 3)
				sleep(1/15)
				objSetDir(objIndex, 2)
				sleep(1/15)
				objMove(objIndex, 2, 2)
			end}
			playSound(106)
			objScript{objIndex=27, block=true, cb=|objIndex|do
				changeLayerPriority(2)
				objJumpHigh(objIndex)
				objMove(objIndex, 2, 2)
				changeLayerPriority(0)
				sleep(2/15)
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 1, 5)
			end}
			eventFlagSet(1035, false)
			deleteObj(27)
			sortObjects()
			objSetVisible(27, false)
			objSetVisible(49, true)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 32, false)
				sleep(6/15)
				objSetDir(objIndex, 2)
			end}
			dialog("That was too close…!", {bottomOfScreen=true})
			updateParty()
			PartySetSolid()
			eventFlagSet(1262, false)
			deleteObj(29)
			objSetVisible(29, false)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objJump(objIndex)
				objMove(objIndex, 2, 2)
			end}
		end,
		||do	-- leave it
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 3)
				sleep(1/15)
				objSetDir(objIndex, 2)
			end}
			setUserControl(true)
		end
	)
end

map.touch[21]=map.touch[22]:=map.touch[23]:=map.touch[24]:=map.touch[25]:=map.touch[26]:=map.touch[27]:=map.touch[28]:=map.touch[29]:=map.touch[30]:=map.touch[31]:=map.touch[32]:=map.touch[33]:=map.touch[34]:=||do
	if eventFlagGet(437) then return end
	showLamp(11)
	eventFlagSet(437, true)
end

map.touch[16]=map.touch[17]:=map.touch[18]:=map.touch[19]:=map.touch[20]:=||do
	if eventFlagGet(437) then return end
	showLamp(0)
	eventFlagSet(437, true)
end

map.touch[14]=||do
	if not eventFlagGet(432) then return end
	playSound(106)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		sleep(2/15)
		changeLayerPriority(0)
		objMove(objIndex, 0, 2)
	end}
end

map.touch[15]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	playSound(106)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objAction(objIndex, 9, false)
		sleep(4/15)
		objMove(objIndex, 1, 1)
		changeLayerPriority(0)
	end}
end

map.touch[3]=map.npc[3]:=map.npc[12]:=||do
	if eventFlagGet(43) then return end
	setScreenLocked(true)
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(6/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 2)
		sleep(3/15)
		objAction(objIndex, 9, false)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		sleep(6/15)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		sleep(4/15)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"SOLDIER: General Leo.\nThe citizens of Doma seem to be playing a waiting game…[CLEAR]LEO: So, that's their strategy."
	dialog"SOLDIER: General.\nWe're ready to take the castle. Just give the order…[CLEAR]LEO: Patience!\nIf we attack now, we'll have to sacrifice too many lives."
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	dialog"SOLDIER: But, General!\nI'm ready to lay my life down at any time for the Empire!"
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 32, false)
		objAction(objIndex, 24, false)
		objAction(objIndex, 35, false)
	end}
	dialog"LEO: You're from Maranda, right?[CLEAR]SOLDIER: Y…yes Sir. Why?"
	objScript{objIndex=19, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	dialog"LEO: And your family lives there? Fall in battle, and I'll have to deliver the bad news…\nWhat shall I say to them?[CLEAR]You have a life to go back to someday. Don't throw it all away for nothing. Emperor Gestahl wouldn't want that."
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"SOLDIER: Yes, Sir!"
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(2/15)
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	eventFlagSet(1033, false)
	deleteObj(25)
	objSetVisible(25, false)
	eventFlagSet(1032, true)
	createObj(24)
	objSetVisible(24, true)
	sleep(8/60)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		sleep(4/15)
		objAction(objIndex, 35, false)
		sleep(8/15)
		objAction(objIndex, 31, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(1/15)
		objAction(objIndex, 9, false)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		sleep(24/15)
		objAction(objIndex, 35, false)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 5)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 8)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 5)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"SOLDIER: General Leo!"
	dialog"SOLDIER: A carrier pigeon from Emperor Gestahl."
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 0)
		sleep(4/15)
		objAction(objIndex, 33, false)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 3, 1)
		objEnableAnimation(objIndex)
		sleep(40/15)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	dialog"LEO: What…?"
	objScript{objIndex=19, block=true, cb=|objIndex|do
		sleep(8/15)
		objSetDir(objIndex, 3)
	end}
	dialog"LEO: The Emperor summons me.\nI must return immediately."
	dialog"SOLDIER: I understand, Sir."
	objScript{objIndex=19, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(1/15)
		objSetDir(objIndex, 3)
	end}
	dialog"LEO: Right.\nI'll leave Doma in your hands.\nSOLDIER: Yes, Sir.[CLEAR]LEO: Okay…\nJust don't jump the gun.\nPlease…"
	dialog"SOLDIER: Sir!\nLeave it to us, Sir!"
	objScript{objIndex=19, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	dialog"LEO: Right."
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		sleep(2/15)
		objMove(objIndex, 0, 3)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 9)
		objMove(objIndex, 3, 8)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 2)
		objSetVisible(objIndex, false)
	end}
	eventFlagSet(1027, false)
	eventFlagSet(1032, false)
	deleteObj(19)
	deleteObj(24)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 11)
		objMove(objIndex, 0, 2)
	end}
	setScreenLocked(false)
	eventFlagSet(1029, true)
	createObj(21)
	objSetVisible(21, true)
	eventFlagSet(43, true)
	dialog"So that's General Leo…\nHe could be my friend, if he weren't my enemy…"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
end

map.touch[4]=||do
	if eventFlagGet(44) then return end
	setScreenLocked(true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(6/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 3)
		objAction(objIndex, 9, false)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 4)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		sleep(4/15)
		objSetDir(objIndex, 1)
	end}
	eventFlagSet(1027, true)
	createObj(19)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetPos(objIndex, 43, 25)
	end}
	objSetVisible(19, true)
	dialog"KEFKA: Now that Leo's gone, I'll turn this water into a flowing river of poison!"
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 4)
		sleep(2/15)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 9)
		sleep(2/15)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"LEO: The Emperor has ordered  me to return home. I don't want any trouble here![CLEAR]KEFKA: You loser!\nI'll take care of this situation in no time!"
	objScript{objIndex=19, cb=|objIndex|do
		objAction(objIndex, 35, true)
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	dialog"LEO: Don't be pompous!\nAnd DON'T forget that they are PEOPLE, just like you and me.[CLEAR]KEFKA: We need not spare those lands that gave rise to the Returners!"
	objScript{objIndex=19, block=true, cb=|objIndex|do
		sleep(4/15)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 4)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 3)
		objSetVisible(objIndex, false)
	end}
	eventFlagSet(1027, false)
	deleteObj(19)
	objScript{objIndex=21, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	dialog"KEFKA: You just go and be a good little boy…!"
	eventFlagSet(1030, true)
	createObj(22)
	objSetVisible(22, true)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 6)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		sleep(2/15)
		objSetDir(objIndex, 0)
		sleep(3/15)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(3/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 4)
		objMove(objIndex, 0, 4)
		objMove(objIndex, 3, 4)
		sleep(4/15)
	end}
	dialog"KEFKA: Is the poison ready?\nSOLDIER: But, General Leo said…[CLEAR]KEFKA: He's no longer here!\nI'm in charge now. Pour it![CLEAR]SOLDIER: Some of our people are prisoners inside the castle!\nIf we poison the river…[CLEAR]KEFKA: Do it!\nTake 'em all out!"
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMoveDiag(objIndex, 11)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		sleep(4/15)
		objMove(objIndex, 1, 4)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 4)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 3)
		objSetDir(objIndex, 2)
	end}
	setScreenLocked(false)
	dialog"That's inhuman!"
	eventFlagSet(1030, false)
	deleteObj(22)
	objSetVisible(22, false)
	eventFlagSet(44, true)
	map.npc[5]()
end

map.touch[7]=map.touch[8]:=map.touch[9]:=||do
	if not eventFlagGet(44) then return end
	dialog"NO!!\nUnless we act now, Kefka'll use the poison to…"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
end

map.touch[10]=map.touch[11]:=map.touch[12]:=map.touch[13]:=||do
	if not eventFlagGet(44) then return end
	if eventFlagGet(47) then return end
	dialog"NO!!\nUnless we act now, Kefka'll use the poison to…"
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
end

map.npc[5]=||do
	if not eventFlagGet(45) then
		dialog"KEFKA: Unh? Silence!\nYou're history, bub…"
		charResetStats(15, 41)
		createObj(15)
		sortObjects()
		charSetName(15, 41)
		objSetSprite(15, 21)
		objSetPal(15, 3)
		objStatusAnd(15, 0xfff7)
		_0b0e1c()
		eventBattle{eventBattleOptionsIndex=56, background=14}
		PartyHideAllExceptLeaderAndGiveUserControl()
		setUserControl(false)
		PostBattle()
		updateParty()
		fadeIn()
		objScript{objIndex=21, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 1)
			objMove(objIndex, 2, 2)
		end}
		dialog"Wait!!!"
		setUserControl(true)
		objScript{objIndex=21, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 3)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
			objSetDir(objIndex, 2)
		end}
		eventFlagSet(45, true)
	--_0b1170
	elseif not eventFlagGet(46) then
		objScript{objIndex=21, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 2)
			objMove(objIndex, 3, 3)
		end}
		dialog"Wait!!!"
		setUserControl(true)
		objScript{objIndex=21, block=true, cb=|objIndex|do
			objMove(objIndex, 3, 5)
			objMoveDiag(objIndex, 3)
			objMove(objIndex, 3, 4)
			objSetDir(objIndex, 0)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 3)
		end}
		eventFlagSet(46, true)
	--_0b1193
	elseif eventFlagGet(47) then
		return map.npc[7]()
	else
		dialog"KEFKA: Ha, ha, ha!\n…What a toad!"
		objStatusAnd(15, 0xff7f)
		objIncHP(15, math.huge)
		objIncMP(15, math.huge)
		_0b0e1c()
		eventBattle{eventBattleOptionsIndex=56, background=14}
		deleteObj(15)
		PostBattle()
		PartyHideAllExceptLeaderAndGiveUserControl()
		setUserControl(false)
		updateParty()
		fadeIn()
		dialog"KEFKA: Huh!?\nHow long do you expect me to put up with you? Next time, you're a goner."
		objScript{objIndex=21, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 2)
		end}
		eventFlagSet(47, true)
		objScript{objIndex=21, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 3, 4)
		end}
	end
end

map.touch[5]=||do
	if eventFlagGet(341) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	map.npc[7]()
end

map.touch[6]=||do
	if eventFlagGet(341) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	map.npc[7]()
end

map.npc[7]=||do
	if not eventFlagGet(47) then return end
	if not eventFlagGet(432) then
		objScript{objIndex=21, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 1)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 1)
		end}
	end
	if eventFlagGet(432) then
		objScript{objIndex=21, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 1)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 1)
		end}
	end
	objScript{objIndex=23, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"KEFKA: Oh, gripe!\nHey! If you know what's good for you…"
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 6)
		objSetPos(objIndex, 7, 40)
		objSetDir(objIndex, 3)
	end}
	_0b0e1c()
	eventBattle{eventBattleOptionsIndex=44, background=14}
	PostBattle()
	playSong(0)
	updateParty()
	objSetVisible(23, false)
	eventFlagSet(341, true)
	sleep(1/2)
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
	end}
	playSong(22)
	sleep(1/2)
	fadeIn(8)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
	end}
	dialog"KEFKA: Hee, hee!\nNothing can beat the music of hundreds of voices screaming in unison![CLEAR]Uwa, ha, ha!"
	objScript{objIndex=21, block=true, cb=|objIndex|do
		sleep(6/15)
		objAction(objIndex, 9, false)
	end}
	sleep(2)
	for i=1,8 do
		changeBackgroundPalette{func=1, color=5, intensity=3, 49, 49}
		changeBackgroundPalette{func=1, color=1, intensity=3, 55, 57}
		changeBackgroundPalette{func=1, color=4, intensity=3, 58, 58}
		sleep(11/60)
	end
	sleep(2)
	objScript{objIndex=21, cb=|objIndex|do
		objSetDir(objIndex, 1)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 4)
	end}
	sleep(2)
	fadeOut()
	waitForFade()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
	end}
	setScreenLocked(false)
	sleep(6/4)
	disableFixedColorMath()
	eventFlagSet(505, true)
	eventFlagSet(458, false)
	eventFlagSet(460, true)

	--_0ba0ec
	setCharSwitchFlags(0xde)
	charSwitch{
		{3, _0ba3b9},
	}
	createObj(2)
	charSetParty(2, 1)
	updateParty()
	charSetParty(5, 0)
	deleteObj(5)
	sortObjects()
	eventFlagSet(1281, false)
	eventFlagSet(1291, false)
	eventFlagSet(1292, true)
	setMap{mapIndex=121, dir=3, pos={0x17, 0x0c}, noFadeIn=true, useStartEvent=true, async=true}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetPos(objIndex, 23, 13)
		objSetDir(objIndex, 3)
	end}
	objSetVisible(49, true)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	fadeIn()
	sleep(12/4)
	dialog"DOMA SENTRY: Sir [CYAN]!"
	setScreenLocked(true)
	objScript{objIndex=2, cb=|objIndex|do
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog("The Empire's base is bustling with activity. Something must be up!", {bottomOfScreen=true})
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 2, 4)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objMove(objIndex, 1, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 3)
	end}
	sleep(1)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 26, false)
	end}
	dialog"[CYAN]: Huh?\nThe water looks odd…"
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 26, false)
	end}
	for i=1,2 do PoisonWaterPal() end
	sleep(5/4)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 6)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 2)
	end}
	sleep(7/4)
	objScript{objIndex=2, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 29, 19)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	sleep(3/4)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 8)
	end}
	PoisonWaterPal()
	objScript{objIndex=17, cb=|objIndex|do
		sleep(3/15)
		objAction(objIndex, 11, false)
		objAction(objIndex, 9, false)
		sleep(4/15)
		objAction(objIndex, 9, false)
		objDisableAnimation(objIndex)
		sleep(2/15)
		objAction(objIndex, 40, false)
		changeLayerPriority(2)
		objSetSpeed(objIndex, 3)
		objAction(objIndex, 11, true)
		objJump(objIndex)
		objMove(objIndex, 2, 6)
		objMove(objIndex, 2, 3)
		objAction(objIndex, 40, false)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
		objEnableAnimation(objIndex)
	end}
	objWaitFor(17)
	waitForDialogWindow()
	sleep(3/4)
	objScript{objIndex=19, cb=|objIndex|do
		sleep(22/15)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 6)
		objMove(objIndex, 1, 8)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 3, 8)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 8)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
		objMove(objIndex, 0, 8)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMove(objIndex, 1, 7)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		sleep(26/15)
		objAction(objIndex, 40, false)
	end}
	PoisonWaterPal()
	sleep(6/4)
	objScript{objIndex=21, cb=|objIndex|do
		sleep(18/15)
		objAction(objIndex, 9, false)
		sleep(6/15)
		objAction(objIndex, 40, false)
	end}
	sleep(7/4)
	PoisonWaterPal()
	objScript{objIndex=22, cb=|objIndex|do
		sleep(32/15)
		objAction(objIndex, 9, false)
		sleep(2/15)
		objAction(objIndex, 11, false)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objAction(objIndex, 40, false)
		objEnableAnimation(objIndex)
	end}
	sleep(10/4)
	PoisonWaterPal()
	objScript{objIndex=23, cb=|objIndex|do
		sleep(24/15)
		objAction(objIndex, 31, false)
		sleep(2/15)
		objAction(objIndex, 40, false)
	end}
	sleep(5/4)
	objWaitFor(48)
	sleep(1/4)
	dialog"DOMA SENTRY: Sir [CYAN]!"
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	fadeOutSong(32)
	sleep(1/2)
	objScript{objIndex=2, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"[CYAN]: This is… [PAUSE]POISON!"
	sleep(3/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	dialog"DOMA SENTRY: What lowdown, contemptible.!"
	sleep(3/4)
	eventFlagSet(460, true)
	waitForSPC(3)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(3/4)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	dialog"[CYAN]: Guard our liege!"
	eventFlagSet(48, true)
	playSong(50)
	objScript{objIndex=2, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objAction(objIndex, 34, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(1/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objAction(objIndex, 34, false)
		sleep(1/15)
		objSetDir(objIndex, 3)
	end}
	eventFlagSet(1291, true)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	setScreenLocked(false)
	setUserControl(true)
end

return map
