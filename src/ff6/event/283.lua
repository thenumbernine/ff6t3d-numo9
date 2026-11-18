local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map283 ----------------
-- Umaro's Cave: Umaro's Room

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local _0ad015 = commonEvents!._0ad015
local _0ad00f = commonEvents!._0ad00f
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local Return = commonEvents!.Return

map.touch[0]=||do
	setMap{mapIndex=33, dir=2, pos={0x23, 0x11}, noFadeIn=true, useStartEvent=true}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	fadeIn()
	waitForFade()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 31, false)
	end}
	for i=1,4 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	playSound(186)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 22, false)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 6)
		objAction(objIndex, 9, false)
	end}
	playSound(181)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	setUserControl(true)
end

map.npc[0]=||do
	if eventFlagGet(634) then return end
	MoveToFaceUpAtNPC()
	dialog"What's with this carving?\nLooks like bone.[CLEAR]Something…in that eye.\n… [PAUSE]Magicite?!"
	sleep(1/2)
	playSound(103)
	flashScreenColor(128)
	sleep(1)
	dialog"Remove the Magicite from the eye of the carving?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			sleep(1/2)
			createObj(18)
			objSetVisible(18, true)
			sortObjects()
			objSetSolid(18, false)
			playSound(103)
			flashScreenColor(128)
			objScript{objIndex=18, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 0, 2)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 23, false)
			end}
			playSound(103)
			flashScreenColor(128)
			objScript{objIndex=18, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 2, 2)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 23, false)
			end}
			objSetVisible(18, false)
			sortObjects()
			sleep(1/2)
			playSound(141)
			dialog"\n[TAB 5]Received the Magicite\n[TAB 14]“Terrato”[END]O"
			sleep(1/2)
			playSound(187)
			shakeScreen(243)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objDisableAnimation(objIndex)
				objAction(objIndex, 31, false)
				objJump(objIndex)
				objSetDir(objIndex, 2)
				sleep(4/15)
				objEnableAnimation(objIndex)
				objSetDir(objIndex, 2)
			end}
			sleep(1)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			sleep(1/2)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMoveDiag(objIndex, 0)
				objMoveDiag(objIndex, 3)
				objMove(objIndex, 0, 1)
			end}
			for i=1,4 do
			playSound(187)
			shakeScreen(243)
			sleep(3/4)
			end--for
			sleep(6/4)
			createObj(17)
			objScript{objIndex=17, block=true, cb=|objIndex|do
				objSetPos(objIndex, 57, 7)
			end}
			objSetVisible(17, true)
			sortObjects()
			objSetSolid(17, false)
			objScript{objIndex=17, cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objMove(objIndex, 2, 5)
			end}
			for i=1,6 do
			playSound(187)
			shakeScreen(243)
			sleep(1/2)
			end--for
			objWaitFor(17)
			eventBattle{eventBattleOptionsIndex=117, background=63}
			PostBattle()
			objScript{objIndex=17, block=true, cb=|objIndex|do
				objSetPos(objIndex, 59, 13)
				objAction(objIndex, 9, false)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 1)
			end}
			fadeIn()
			waitForFade()
			eventFlagSet(634, true)
			eventFlagSet(1627, true)
			giveEsper(58)
			setUserControl(true)
		end,
		assert(Return)
	)
end

map.npc[1]=||do
	setCharSwitchFlags(0xde)
	if not eventFlagGet(426) then
		--_0cd88e
		dialog"Ooh…"
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 9, false)
		end}
		return
	end
	charResetStats(13, 13)
	createObj(13)
	objSetSprite(13, 13)
	objSetPal(13, 5)
	eventFlagSet(749, true)	-- charInit_umaro
	eventFlagSet(765, true)	-- charAvail_umaro

	local gameState = require 'ff6.gamestate'
	gameState.unlockJob'Berserker'

	sortObjects()
	MoveToFaceUpAtNPC()
	SetPartyForCharFlag()
	partySetChars(10, 255, 255, 255)
	PartySetNotSolid()
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"[MOG]: I'm your boss, kupo!\nYou're gonna join us, kupo!!!"
	sleep(1/2)
	for i=1,2 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 15, true)
		end}
		sleep(1/4)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		sleep(1/4)
	end
	sleep(1/2)
	for i=1,4 do
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 34, false)
			sleep(2/15)
			objSetDir(objIndex, 3)
		end}
		sleep(1/4)
	end
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	eventFlagSet(460, true)
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	objSetVisible(16, false)
	sortObjects()
	_0ad00f()
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 1)
	end}
	dialog("Admirer of bone-carvings, \nas strong as a gigas, \na sasquatch pal with muscle!", {hideBG=true,bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	sleep(1/2)
	fadeOut()
	waitForFade()
	charSetName(13, 13)
	charNameChange(13)
	createObj(16)
	objSetVisible(16, true)
	objSetVisible(49, true)
	objSetVisible(50, true)
	objSetVisible(51, true)
	objSetVisible(52, true)
	sortObjects()
	fadeIn()
	waitForFade()
	_0ad015()
	eventFlagSet(460, false)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
	end}
	setScreenLocked(false)
	sleep(1/2)
	dialog"Ooh…me [UMARO]…\nYes, boss…\nMe join you![CLEAR][MOG]: [UMARO]!\nNo slouching, now!"
	sleep(1/2)
	for i=1,2 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 34, true)
			sleep(2/15)
			objSetDir(objIndex, 1)
		end}
		sleep(1/2)
	end
	sleep(1)
	objScript{objIndex=50, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(8/15)
	end}
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	PartySetSolid()
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"Ooo…me wait for you in big airship!"
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 6)
	end}
	objSetVisible(17, false)
	sortObjects()
	eventFlagSet(1627, false)
	eventFlagSet(126, true)
	setUserControl(true)
end

map.start=||do
	if not eventFlagGet(634) then return end
	if eventFlagGet(126) then return end
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
end

return map
