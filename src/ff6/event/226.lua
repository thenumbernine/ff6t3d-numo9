local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map226_ ----------------
-- Zozo: Ramuh's Room

local commonEvents = require 'ff6.event.common'
local _0ad033 = commonEvents!._0ad033
local _0ac810 = commonEvents!._0ac810
local _0ac807 = commonEvents!._0ac807
local _0acfe6 = commonEvents!._0acfe6
local _0acca4 = commonEvents!._0acca4
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local _0acb25 = commonEvents!._0acb25
local MoveToFaceLeftAtNPC = commonEvents!.MoveToFaceLeftAtNPC
local MoveToFaceRightAtNPC = commonEvents!.MoveToFaceRightAtNPC
local _0ac7fe = commonEvents!._0ac7fe
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local SetPartyToLeader = commonEvents!.SetPartyToLeader

local _0aacbe=||do
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 49, false)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 0, false)
	end}
end

map.npc[0]=||do
	if eventFlagGet(83) then
		--_0a9d10
		dialog"[TERRA]…wait for us.\nWe'll be back!"
		return
	end
	fadeOutSong(128)
	MoveToFaceLeftAtNPC()
	SetPartyForCharFlag()
	setCharSwitchFlags(0xde)
	SetPartyToLeader()
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	for i=1,2 do
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 19, false)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	sleep(1/4)
	dialog"Oooooh…gurururu…"
	objScript{objIndex=50, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	objScript{objIndex=50, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	sleep(1/60)
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	playSong(5)
	dialog"[TERRA]?"
	objScript{objIndex=51, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	for i=1,2 do _0ac807() end
	sleep(3/4)
	dialog"[TERRA]?"
	sleep(1/2)
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(1/4)
	objScript{objIndex=52, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	sleep(5/4)
	dialog("RAMUH: She's scared, you know.", {hideBG=true,bottomOfScreen=true})
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		sleep(1/15)
		objAction(objIndex, 31, false)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(6/4)
	createObj(17)
	playSound(70)
	for i=1,6 do
		objSetVisible(17, false)
		sortObjects()
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 0, false)
		end}
		objSetVisible(17, true)
		sortObjects()
	end
	setScreenLocked(true)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 2)
	end}
	for i=1,2 do
		objScript{objIndex=52, cb=|objIndex|do
			objAction(objIndex, 21, true)
		end}
		sleep(1/60)
		objScript{objIndex=52, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		sleep(1/60)
	end
	sleep(1/2)
	for i=1,2 do _0ac7fe() end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	objWaitFor(48)
	dialog("Who're you?", {bottomOfScreen=true})
	_0aacbe()
	sleep(1/4)
	dialog("RAMUH: This girl is your friend?", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(10/15)
		objAction(objIndex, 35, false)
		sleep(8/15)
		objAction(objIndex, 35, true)
		sleep(8/15)
		objMove(objIndex, 1, 1)
	end}

	local _0aacc7=||do
		dialog("Is [TERRA] all right?", {bottomOfScreen=true})
	end
	charSwitch{
		{1, _0aacc7},
		{4, _0aacc7},
		{6, ||do
			dialog("[CELES]: Is [TERRA] okay?", {bottomOfScreen=true})
		end},
		{5, _0aacc7},
		{2, ||do
			dialog("[CYAN]: Is Miss [TERRA] okay?", {bottomOfScreen=true})
		end},
		{3, _0aacc7},
		{11, ||do
			dialog("[GAU]: [TERRA]…she ok?", {bottomOfScreen=true})
		end},
	}
	_0aacbe()
	dialog("RAMUH: You call her [TERRA]…\n…[TERRA]?? How odd…", {bottomOfScreen=true})
	for i=1,2 do _0aacbe() end
	playSound(5)
	sleep(3/4)
	for i=1,5 do
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 24, false)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	for i=1,5 do
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 24, false)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	sleep(3/4)
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(4/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	playSound(195)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		changeLayerPriority(0)
		objJump(objIndex)
		objMoveDiag(objIndex, 3)
		objAction(objIndex, 9, false)
		sleep(6/15)
		objAction(objIndex, 9, true)
		sleep(2/15)
		objAction(objIndex, 9, false)
		objDisableAnimation(objIndex)
	end}
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		sleep(15/15)
		objMoveDiag(objIndex, 11)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objAction(objIndex, 22, false)
		objMoveDiag(objIndex, 8)
		objAction(objIndex, 9, false)
		sleep(3/15)
		objAction(objIndex, 10, true)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objAction(objIndex, 9, true)
		sleep(2/15)
		objAction(objIndex, 23, false)
		objMoveDiag(objIndex, 4)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objAction(objIndex, 9, false)
		objAction(objIndex, 10, false)
		objJump(objIndex)
		objMoveDiag(objIndex, 3)
		objAction(objIndex, 9, false)
		objAction(objIndex, 23, false)
		objJump(objIndex)
		objMoveDiag(objIndex, 11)
		objAction(objIndex, 9, false)
		sleep(8/15)
		objAction(objIndex, 40, false)
	end}
	playSound(195)
	sleep(1/2)
	playSound(195)
	sleep(1/2)
	playSound(195)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objSetDir(objIndex, 2)
	end}
	playSound(195)
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		sleep(4/15)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
	sleep(6/60)
	playSound(195)
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objWaitFor(16)
	fadeOutSong(128)
	sleep(1/2)
	objWaitFor(48)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		sleep(4/15)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 27, false)
		sleep(12/15)
		objSetDir(objIndex, 0)
		sleep(8/15)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	sleep(1/4)
	dialog("RAMUH: She is undamaged. But I fear she can't understand you. As for me, I am Ramuh. The Esper, Ramuh.", {bottomOfScreen=true})
	playSong(33)
	objScript{objIndex=48, cb=|objIndex|do
		objMoveDiag(objIndex, 7)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	objWaitFor(48)
	dialog("ESPER!?", {bottomOfScreen=true})
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
	end}
	local _0aacd7=||do
		dialog("“But don't Espers live in another world?”", {bottomOfScreen=true})
	end
	charSwitch{
		{1, _0aacd7},
		{4, _0aacd7},
		{6, ||do
			dialog("[CELES]: But don't Espers live in another world?", {bottomOfScreen=true})
		end},
		{5, _0aacd7},
		{2, _0aacd7},
		{3, _0aacd7},
		{11, ||do
			dialog("[GAU]: Espers…from other world?", {bottomOfScreen=true})
		end},
	}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 48, false)
		sleep(1/15)
		objAction(objIndex, 0, false)
	end}
	sleep(1/4)
	for i=1,2 do _0aacbe() end
	sleep(1/2)
	dialog("RAMUH: That doesn't mean we don't live here, too.\nEspers take a variety of forms.[CLEAR]Sometimes we live here, taking the shape of humans.\nYou have nothing to fear from us.", {bottomOfScreen=true})
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		sleep(4/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		sleep(6/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	local _0aace3=||do
		dialog("“Why do you hide the fact that you're Espers?”", {bottomOfScreen=true})
	end
	charSwitch{
		{1, _0aace3},
		{4, _0aace3},
		{6, _0aace3},
		{5, _0aace3},
		{2, _0aace3},
		{3, _0aace3},
		{11, ||do
			dialog("[GAU]: Why hide fact you Esper?", {bottomOfScreen=true})
		end},
	}
	sleep(1/2)
	_0aacbe()
	sleep(1/2)
	dialog("RAMUH: Humans and Espers can't survive together.", {bottomOfScreen=true})
	sleep(3/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	sleep(1/2)
	local _0aacef=||do
		dialog("“But grandmother once told me that Espers and people once lived side by side.\nWas that just a fairy tale?”", {bottomOfScreen=true})
	end
	local _0aacf3=||do
		dialog("I heard that Espers and people once lived side by side.\nWas that just a fairy tale…?", {bottomOfScreen=true})
	end
	charSwitch{
		{1, ||do
			dialog("[LOCKE]: But my grandma told me that Espers and people once lived side by side![CLEAR]Was that just a fairy tale?", {bottomOfScreen=true})
		end},
		{4, _0aacef},
		{6, _0aacf3},
		{5, _0aacef},
		{2, _0aacef},
		{3, _0aacf3},
		{11, ||do
			dialog("[GAU]: [GAU] hear fairy tale. People…Esper once live together peacefully…", {bottomOfScreen=true})
		end},
	}
	sleep(1/2)
	for i=1,3 do _0aacbe() end
	sleep(1/2)
	dialog("RAMUH: No, that was no fairy tale. That was true.\nWe started out as friends.[CLEAR]Then along came the War of the Magi…", {bottomOfScreen=true})
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	for i=1,2 do _0ac7fe() end
	sleep(1/4)
	objScript{objIndex=50, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	sleep(1/60)
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog("War of the Magi…", {bottomOfScreen=true})
	objScript{objIndex=51, cb=|objIndex|do
		objAction(objIndex, 21, true)
	end}
	sleep(1/60)
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/60)
	objScript{objIndex=50, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objAction(objIndex, 35, true)
	end}
	sleep(6/4)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 48, false)
		sleep(1/15)
		objAction(objIndex, 0, false)
	end}
	sleep(1)
	dialog("RAMUH: It took place…long ago. Espers fought humans who were infused with magical power extracted from Espers…", {bottomOfScreen=true})
	for i=1,31 do
		changeSpritePalette{func=4, color=7, intensity=3}
		changeBackgroundPalette{func=4, color=7, intensity=3}
		sleep(6/60)
	end
	dialog("Fearing our magical powers would once again become a target, we fashioned a new realm, and moved there.", {hideBG=true,bottomOfScreen=true})
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	eventFlagSet(460, true)
	sleep(1)
	setMap{mapIndex=217, zUpper=true, dir=2, pos={0x1d, 0x2e}}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 8)
	end}
	dialog("About 20 years ago, humans stumbled upon it…humans who knew about Espers, and the secret to Magitek power. [SLEEP 24][KEYPRESS][END]", {hideBG=true})
	sleep(1)
	dialog("Thus began a hunt for Espers. Only in this way could Emperor Gestahl create his invincible army. [SLEEP 24][KEYPRESS][END]", {hideBG=true})
	sleep(1/2)
	objWaitFor(48)
	setMap{mapIndex=391, zUpper=true, dir=2, pos={0x08, 0x07}, noFadeIn=true}
	changeMapPalette(15, 14)
	for i=1,2 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
	end
	fadeIn()
	sleep(2)
	dialog("In response to this, we erected a doorway, and threw the humans out.", {hideBG=true})
	sleep(1/2)
	flashScreenColor(224)
	sleep(1/2)
	eventFlagSet(798, true)
	setMap{mapIndex=226, zUpper=true, dir=2, pos={0x51, 0x11}, noFadeIn=true, useStartEvent=true}
	eventFlagSet(460, false)
	objScript{objIndex=17, cb=|objIndex|do
		objAction(objIndex, 49, false)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetPos(objIndex, 82, 12)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetPos(objIndex, 81, 15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetPos(objIndex, 80, 17)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetPos(objIndex, 81, 19)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 83, 15)
		objAction(objIndex, 35, true)
	end}
	objSetVisible(49, true)
	objSetVisible(50, true)
	objSetVisible(51, true)
	objSetVisible(52, true)
	fadeIn(2)
	waitForFade()
	sleep(2)
	dialog("RAMUH: Even as we speak, many of my kind are trapped in the Empire's Magitek Research Facility, being…[CLEAR]…drained of their powers…\nI fled here to avoid a similar fate.", {bottomOfScreen=true})
	sleep(2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
		sleep(12/15)
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	for i=1,2 do _0ac807() end
	sleep(1/2)
	objScript{objIndex=50, cb=|objIndex|do
		sleep(11/15)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 1)
		sleep(26/15)
		objMove(objIndex, 2, 1)
		sleep(7/15)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 23, false)
		objDisableAnimation(objIndex)
	end}
	sleep(2)
	objSetSolid(49, false)
	objSetSolid(16, false)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 4)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 4)
		objSetSpeed(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 10, false)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
		objAction(objIndex, 21, false)
		sleep(10/15)
		objAction(objIndex, 19, false)
	end}
	sleep(2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 0, false)
	end}
	dialog("RAMUH: That's right, relax.", {bottomOfScreen=true})
	sleep(3/4)
	objScript{objIndex=50, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(5/4)
	dialog("RAMUH: I sensed that [TERRA] was in trouble.\nMy magic…summoned her here.", {bottomOfScreen=true})
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog("“[TERRA]'s…an Esper?”", {bottomOfScreen=true})
	sleep(2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 49, false)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	sleep(3/4)
	objScript{objIndex=51, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 1)
	end}
	sleep(1)
	dialog("RAMUH: No, she's actually quite different.", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(3/4)
	dialog("“[TERRA] looks like she's in pain.”[CLEAR]RAMUH: Her very existence strikes fear into her own heart.", {bottomOfScreen=true})
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 10)
		sleep(6/15)
		objAction(objIndex, 34, false)
		sleep(8/15)
		objSetDir(objIndex, 3)
		sleep(10/15)
		objAction(objIndex, 35, true)
	end}
	dialog("“How can we help her?”", {bottomOfScreen=true})
	sleep(2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 0, false)
		sleep(12/15)
		objAction(objIndex, 48, false)
		sleep(1/15)
		objAction(objIndex, 0, false)
	end}
	dialog("RAMUH: When she accepts this aspect of herself, I think she'll be all right.", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
		sleep(3/15)
		objAction(objIndex, 35, true)
	end}
	sleep(1/2)
	dialog("“We have to do something!”[CLEAR]RAMUH: Then free those of my kind imprisoned in Gestahl's Magitek Research Facility. One of them can surely help her.", {bottomOfScreen=true})
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}

	local _0aad0f=||do
		if not eventFlagGet(422) then return end
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
			sleep(8/15)
			objAction(objIndex, 32, false)
		end}
		sleep(1)
		dialog("[CELES]: Magitek Research Facility…\nYour people are.", {bottomOfScreen=true})
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
			sleep(3/15)
			objSetDir(objIndex, 1)
		end}
	end
	local _0aacfb=||do
		dialog("“If we find the Magitek Research Facility, you're sure we'll find your people?”", {bottomOfScreen=true})
		_0aad0f()
	end
	charSwitch{
		{1, _0aacfb},
		{4, _0aacfb},
		{6, ||do
			dialog("[CELES]: The Magitek Research Facility…?\nYour people are still there?!", {bottomOfScreen=true})
		end},
		{5, _0aacfb},
		{2, _0aacfb},
		{3, _0aacfb},
		{11, ||do
			dialog("[GAU]: Magitek Research Facility…?\nThere.your people?", {bottomOfScreen=true})
			_0aad0f()
		end},
	}
	sleep(1)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 49, false)
	end}
	sleep(1)
	dialog("RAMUH: Like a coward, I escaped leaving the others there.\nIt'll be the end of them…", {bottomOfScreen=true})
	for i=1,3 do _0ac810() end
	sleep(1/2)
	dialog("“What do you mean?”", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 48, false)
		sleep(1/15)
		objAction(objIndex, 0, false)
	end}
	sleep(1/2)
	dialog("RAMUH: Gestahl's methods are incorrect. You can't drain a live Esper of all its power.[CLEAR]It is only when we are reduced to Magicite that our abilities can be transferred in total…", {bottomOfScreen=true})
	fadeOutSong(128)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 2)
	end}
	dialog("“Pardon?!”[CLEAR]RAMUH: When we transform into Magicite, our power can be relocated.\n“Magicite.?!”[CLEAR]RAMUH: That's what's left of us when we.pass away.", {bottomOfScreen=true})
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 0, 5)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	playSound(98)
	for i=1,4 do _0ad033() end
	objWaitFor(48)
	sleep(1/4)
	for i=1,2 do _0ad033() end
	createObj(19)
	createObj(20)
	createObj(21)
	sortObjects()
	playSound(109)
	objScript{objIndex=19, cb=|objIndex|do
		objSetPos(objIndex, 82, 6)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetPos(objIndex, 81, 8)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetPos(objIndex, 83, 8)
	end}
	objSetVisible(19, true)
	objSetVisible(20, true)
	objSetVisible(21, true)
	sortObjects()
	objScript{objIndex=49, cb=|objIndex|do
		sleep(27/15)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		sleep(22/15)
		objMove(objIndex, 2, 5)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 0, false)
		objMove(objIndex, 2, 6)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 0, false)
		objMove(objIndex, 2, 5)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 0, false)
		objMove(objIndex, 2, 5)
	end}
	sleep(2)
	_0ad033()
	objWaitFor(21)
	sleep(1)
	objWaitFor(48)
	dialog("RAMUH: These are my comrades who fell while escaping the Empire. And I will give you my power, as well…", {bottomOfScreen=true})
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(2)
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	objWaitFor(48)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 49, false)
		sleep(6/15)
		objAction(objIndex, 48, false)
	end}
	playSound(196)

	--_0ad01b
	for i=1,31 do
		changeBackgroundPalette{func=1, color=7, intensity=3}
	end

	sleep(10/4)

	--_0ad021
	for i=1,31 do
		changeBackgroundPalette{func=3, color=7, intensity=3}
	end

	sleep(2)
	playSound(80)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 2)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objAction(objIndex, 11, false)
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 3)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objAction(objIndex, 11, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objAction(objIndex, 10, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 8)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 11, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		objEnableAnimation(objIndex)
		sleep(10/15)
		objAction(objIndex, 9, false)
	end}
	for i=1,2 do _0ad033() end
	createObj(18)
	objSetVisible(18, true)
	objSetVisible(17, false)
	sortObjects()
	sleep(16/4)
	objWaitFor(48)
	objScript{objIndex=50, cb=|objIndex|do
		objAction(objIndex, 9, true)
	end}
	sleep(3/4)
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	for i=1,7 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	for i=1,3 do _0ac7fe() end
	objScript{objIndex=50, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	sleep(2)
	objSetSolid(50, false)
	objSetSolid(51, false)
	objSetSolid(52, false)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
		sleep(10/15)
		objAction(objIndex, 34, true)
	end}
	objWaitFor(48)
	sleep(2)
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 6)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	sleep(3/4)
	objScript{objIndex=51, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	sleep(1/2)
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	fadeInSong(64, 127, true)
	sleep(2)

	local _0aad28=||do
		dialog("“Old man…”\nAre you really gone.?", {bottomOfScreen=true})
	end
	charSwitch{
		{1, _0aad28},
		{4, _0aad28},
		{6, ||do
			dialog("[CELES]: Ramuh…\nWhy…?", {bottomOfScreen=true})
		end},
		{5, _0aad28},
		{2, ||do
			dialog("[CYAN]: He's…gone.", {bottomOfScreen=true})
		end},
		{3, ||do
			dialog("[SHADOW]: You old fool…\nWhy throw it all away?", {bottomOfScreen=true})
		end},
		{11, ||do
			dialog("[GAU]: R.a.m.u.h…\nYou leave.?", {bottomOfScreen=true})
		end},
	}
	sleep(2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog("Magicite…?", {bottomOfScreen=true})
	sleep(3/4)
	objScript{objIndex=51, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)

	local _0aad3c=||do
		dialog("He traded his power, so that others might live…", {bottomOfScreen=true})
	end
	charSwitch{
		{1, _0aad3c},
		{4, _0aad3c},
		{6, ||do
			dialog("[CELES]: He traded his power, so that others might live…", {bottomOfScreen=true})
		end},
		{5, _0aad3c},
		{2, ||do
			dialog("[CYAN]: He traded his power, so that others might live…", {bottomOfScreen=true})
		end},
		{3, _0aad3c},
		{11, ||do
			dialog("[GAU]: Awoooo…!", {bottomOfScreen=true})
		end},
	}
	for i=1,2 do _0ac7fe() end
	sleep(3/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	sleep(2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=50, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	sleep(3/4)
	PartyHideAllExceptLeaderAndGiveUserControl()
	eventFlagSet(798, false)
	eventFlagSet(799, true)
	eventFlagSet(800, true)
	eventFlagSet(801, true)
	eventFlagSet(802, true)
	eventFlagSet(83, true)
	setScreenLocked(false)
	objSetSolid(49, true)
	objSetSolid(50, true)
	objSetSolid(51, true)
	objSetSolid(52, true)
end

map.npc[2]=||do
	MoveToFaceRightAtNPC()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"“Why are you doing this…?”"
	sleep(1)
	dialog("RAMUH: We few can help save many. The War of the Magi must not be repeated…", {hideBG=true})
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	for i=1,2 do _0ac810() end
	objSetSolid(18, false)
	objSetSolid(49, false)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 3, 1)
		objSetVisible(objIndex, false)
	end}
	sortObjects()
	playSound(141)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 16, true)
	end}
	sleep(1/2)
	dialog"\n[TAB 5]Received the Magicite\n[TAB 14]“Ramuh.”[END]\n"
	giveEsper(54)
	eventFlagSet(799, false)
	objSetSolid(49, true)
	eventFlagSet(1681, true)
	eventFlagSet(1557, false)
	eventFlagSet(1558, false)
	eventFlagSet(1559, false)
	eventFlagSet(1560, false)
	eventFlagSet(1562, false)
	eventFlagSet(1561, false)
	setCharSwitchFlags(0xde)
	if not eventFlagGet(417) then
		eventFlagSet(803, true)
		createObj(22)
		objSetVisible(22, true)
		sortObjects()
	end
	if not eventFlagGet(418) then
		eventFlagSet(804, true)
		createObj(23)
		objSetVisible(23, true)
		sortObjects()
	end
	if not eventFlagGet(420) then
		eventFlagSet(805, true)
		createObj(24)
		objSetVisible(24, true)
		sortObjects()
	end
	if not eventFlagGet(421) then
		eventFlagSet(806, true)
		createObj(25)
		objSetVisible(25, true)
		sortObjects()
	end
	if not eventFlagGet(422) then
		eventFlagSet(807, true)
		createObj(26)
		objSetVisible(26, true)
		sortObjects()
	end
	if not eventFlagGet(427) then
		setCharSwitchFlags(0xe1)
		if eventFlagGet(427) then
			eventFlagSet(808, true)
			createObj(27)
			objSetVisible(27, true)
			sortObjects()
		end
	end
	battleFlagSet(67, true)
end

map.npc[6]=map.npc[7]:=map.npc[8]:=map.npc[9]:=map.npc[10]:=map.npc[11]:=||do
	fadeOutSong(64)
	dialog"Everyone here?\nI was thinking, …[CLEAR][EDGAR]: Let's talk on the way!"
	eventFlagSet(816, false)
	spcInterrupt(0x0000f1)
	playSong(64)
	eventFlagSet(460, true)
	setMap{mapIndex=221, zUpper=true, dir=2, pos={0x21, 0x06}, noFadeIn=true, useStartEvent=true}
	eventFlagSet(460, false)
	setScreenLocked(true)
	createObj(4)
	createObj(2)
	createObj(5)
	createObj(6)
	createObj(1)
	objSetVisible(4, true)
	objSetVisible(2, true)
	objSetVisible(5, true)
	objSetVisible(6, true)
	objSetVisible(1, true)
	setCharSwitchFlags(0xe1)
	if eventFlagGet(427) then
		createObj(11)
		objSetVisible(11, true)
		objScript{objIndex=11, block=true, cb=|objIndex|do
			changeLayerPriority(2)
			objSetPos(objIndex, 29, 33)
			objAction(objIndex, 23, false)
			objDisableAnimation(objIndex)
		end}
	end
	setCharSwitchFlags(0xde)
	if eventFlagGet(419) then
		createObj(3)
		objScript{objIndex=3, block=true, cb=|objIndex|do
			objSetPos(objIndex, 60, 44)
			objAction(objIndex, 35, true)
		end}
		objSetVisible(3, true)
	end
	objScript{objIndex=1, cb=|objIndex|do
		objSetPos(objIndex, 59, 45)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		changeLayerPriority(2)
		objSetPos(objIndex, 33, 12)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		changeLayerPriority(2)
		objSetPos(objIndex, 33, 10)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		changeLayerPriority(3)
		objSetPos(objIndex, 31, 38)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		changeLayerPriority(3)
		objSetPos(objIndex, 31, 37)
		objSetSpeed(objIndex, 1)
	end}
	setMapLayer{layer=1, x=32, y=12, w=3, h=2, data={2, 3, 18, 3, 19, 0}, refresh=true}
	setMapLayer{layer=1, x=32, y=15, w=3, h=2, data={2, 3, 18, 3, 19, 0}, refresh=true}
	setMapLayer{layer=1, x=33, y=18, w=3, h=2, data={2, 3, 18, 3, 19, 0}, refresh=true}
	setMapLayer{layer=1, x=33, y=36, w=3, h=2, data={2, 3, 18, 3, 19, 0}, refresh=true}
	setMapLayer{layer=1, x=33, y=39, w=3, h=2, data={2, 3, 18, 3, 19, 0}, refresh=true}
	fadeIn()
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 8)
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 4)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
		sleep(2/15)
		changeLayerPriority(3)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 4)
		changeLayerPriority(2)
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		changeLayerPriority(3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
	end}
	sleep(6/4)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		changeLayerPriority(3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
		sleep(2/15)
		objMove(objIndex, 1, 4)
		objMove(objIndex, 2, 1)
		changeLayerPriority(2)
		objSetDir(objIndex, 3)
	end}
	dialog("[EDGAR]: The Empire's trying to drain magic from Espers… [SLEEP 16][KEYPRESS][END]", {async=true,bottomOfScreen=true})
	sleep(5/4)
	objScript{objIndex=4, cb=|objIndex|do
		objMove(objIndex, 1, 5)
		objMove(objIndex, 2, 1)
		changeLayerPriority(2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		changeLayerPriority(3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 4)
		objMove(objIndex, 2, 1)
		changeLayerPriority(2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
	end}
	sleep(5/4)
	objScript{objIndex=2, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
	end}
	sleep(17/4)
	setCharSwitchFlags(0xe1)
	if eventFlagGet(427) then
		objScript{objIndex=11, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 7)
			objAction(objIndex, 9, false)
			sleep(2/15)
			objSetSpeed(objIndex, 2)
			objAction(objIndex, 14, false)
			objJump(objIndex)
			objMove(objIndex, 3, 1)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 8)
			objSetPos(objIndex, 53, 39)
			objAction(objIndex, 9, false)
		end}
	end
	objScript{objIndex=5, cb=|objIndex|do
		sleep(22/15)
		objSetDir(objIndex, 1)
		sleep(6/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		changeLayerPriority(3)
		objMove(objIndex, 1, 4)
		changeLayerPriority(2)
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		sleep(10/15)
		objAction(objIndex, 34, false)
	end}
	sleep(1)
	dialog("[SABIN]: This can't be true…\n[CELES]…? [SLEEP 16][KEYPRESS][END]", {async=true,bottomOfScreen=true})
	sleep(1)
	for i=1,3 do
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		sleep(1/4)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
		sleep(1/4)
	end
	objScript{objIndex=5, cb=|objIndex|do
		sleep(16/15)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 4)
		changeLayerPriority(2)
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		changeLayerPriority(3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 4)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 34, false)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(3/15)
		objMoveDiag(objIndex, 2)
		changeLayerPriority(3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 4)
		objMove(objIndex, 2, 1)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
	end}
	dialog("[CELES]: I don't remember because I was asleep when they…augmented me.[CLEAR]But I've heard rumors to that effect.", {bottomOfScreen=true})
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
		changeLayerPriority(3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	setMapLayer{layer=1, x=30, y=41, w=1, h=2, data={6, 22}, refresh=true}
	sleep(1/4)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		changeLayerPriority(3)
		objSetPos(objIndex, 34, 49)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 4)
	end}
	sleep(1)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		changeLayerPriority(3)
		objSetPos(objIndex, 34, 49)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 1)
	end}
	dialog"[CYAN]: Then we're going in…[CLEAR][EDGAR]: We'd best split into 2 groups.\nWe still need to beef up our defenses in Narshe."
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	sleep(1/2)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(2/15)
		objSetDir(objIndex, 1)
	end}
	dialog"[CYAN]: Indeed."
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 8)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 5)
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objSetPos(objIndex, 47, 50)
		changeLayerPriority(0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 5)
		objMove(objIndex, 1, 5)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objSetPos(objIndex, 45, 52)
		changeLayerPriority(0)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 5)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 5)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 2)
		changeLayerPriority(0)
	end}
	sleep(3/4)
	objScript{objIndex=2, cb=|objIndex|do
		objMove(objIndex, 1, 3)
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		changeLayerPriority(0)
	end}
	sleep(16/4)
	dialog("[CELES]: I'll go to the Empire. I know it well…[CLEAR][SABIN]: But alone.?", {bottomOfScreen=true})
	objWaitFor(6)
	sleep(3/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 26, false)
		sleep(2/15)
		objAction(objIndex, 25, false)
		sleep(6/15)
		objAction(objIndex, 35, false)
	end}
	dialog("[LOCKE]: Don't worry, I'll go with her.", {bottomOfScreen=true})
	for i=1,3 do
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 21, true)
		end}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
	end
	dialog("[CELES]: [LOCKE]!", {bottomOfScreen=true})
	setCharSwitchFlags(0xe1)
	if eventFlagGet(427) then
		objScript{objIndex=11, cb=|objIndex|do
			sleep(16/15)
			objAction(objIndex, 22, false)
			objJump(objIndex)
			objMove(objIndex, 2, 3)
			objAction(objIndex, 9, true)
			sleep(1/15)
			objAction(objIndex, 15, true)
			objJump(objIndex)
			objMove(objIndex, 1, 1)
			objAction(objIndex, 9, true)
			objEnableAnimation(objIndex)
			changeLayerPriority(0)
		end}
	end
	objScript{objIndex=5, cb=|objIndex|do
		sleep(4/15)
		objSetDir(objIndex, 1)
		sleep(10/15)
		objAction(objIndex, 34, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetPos(objIndex, 47, 49)
		changeLayerPriority(0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 3)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetPos(objIndex, 46, 49)
		changeLayerPriority(0)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 6)
	end}
	dialog("[CYAN]: You need a hand?", {bottomOfScreen=true})
	sleep(1/2)
	setCharSwitchFlags(0xde)
	if eventFlagGet(419) then
		objScript{objIndex=3, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		sleep(1/2)
		dialog("[SHADOW]: There's no need for me to remain with you.", {bottomOfScreen=true})
		sleep(1/2)
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		for i=1,2 do
			objScript{objIndex=3, block=true, cb=|objIndex|do
				objAction(objIndex, 36, false)
			end}
			sleep(1/4)
			objScript{objIndex=3, block=true, cb=|objIndex|do
				objAction(objIndex, 37, false)
			end}
			sleep(1/4)
		end
		sleep(1)
		objScript{objIndex=3, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objAction(objIndex, 10, true)
			sleep(1/15)
			objDisableAnimation(objIndex)
			objAction(objIndex, 15, true)
			objJumpHigh(objIndex)
			objMoveDiag(objIndex, 5)
			objAction(objIndex, 9, true)
			sleep(1/15)
			objAction(objIndex, 10, true)
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objEnableAnimation(objIndex)
		end}
		charSetParty(3, 0)
		objSetVisible(3, false)
		deleteObj(3)
		sortObjects()
		eventFlagSet(755, false)
		sleep(1)
	end
	_0acb25()
	charSetParty(1, 1)
	charSetParty(2, 0)
	charSetParty(4, 0)
	charSetParty(5, 0)
	charSetParty(11, 0)
	charSetParty(6, 1)
	openSelectPartyMenu(1, 66)
	objSetVisible(1, true)
	objSetVisible(6, true)
	objSetVisible(2, true)
	objSetVisible(4, true)
	objSetVisible(5, true)
	sortObjects()
	objScript{objIndex=1, cb=|objIndex|do
		objSetPos(objIndex, 58, 44)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objSetPos(objIndex, 57, 45)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=2, cb=|objIndex|do
		objSetPos(objIndex, 56, 47)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=4, cb=|objIndex|do
		objSetPos(objIndex, 56, 44)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objSetPos(objIndex, 58, 46)
		objSetDir(objIndex, 0)
	end}
	sleep(1/4)
	setCharSwitchFlags(0xe1)
	if eventFlagGet(427) then
		objSetVisible(11, true)
		objScript{objIndex=11, block=true, cb=|objIndex|do
			objSetPos(objIndex, 54, 42)
			objAction(objIndex, 9, true)
		end}
		setCharSwitchFlags(0xde)
		if not eventFlagGet(427) then
			objScript{objIndex=11, block=true, cb=|objIndex|do
				objSetPos(objIndex, 62, 42)
				objSetDir(objIndex, 3)
			end}
			objUnequipAll(11)
			eventFlagSet(1561, true)
		end
	end
	if not eventFlagGet(418) then
		objScript{objIndex=2, cb=|objIndex|do
			objSetPos(objIndex, 61, 44)
			objSetDir(objIndex, 3)
		end}
		objUnequipAll(2)
		eventFlagSet(1562, true)
	end
	if not eventFlagGet(420) then
		objScript{objIndex=4, cb=|objIndex|do
			objSetPos(objIndex, 62, 46)
			objSetDir(objIndex, 3)
		end}
		objUnequipAll(4)
		eventFlagSet(1559, true)
	end
	if not eventFlagGet(421) then
		objScript{objIndex=5, cb=|objIndex|do
			objSetPos(objIndex, 60, 45)
			objSetDir(objIndex, 3)
		end}
		objUnequipAll(5)
		eventFlagSet(1560, true)
	end
	sleep(1/2)
	fadeIn()
	sleep(10/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog("[LOCKE]: Please wait for us in Narshe. We'll find our way back safely.[CLEAR]“If you wish to change group members, head for Narshe.”", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	setCharSwitchFlags(0xe1)
	if eventFlagGet(427) then
		setCharSwitchFlags(0xde)
		if not eventFlagGet(427) then
			objScript{objIndex=11, cb=|objIndex|do
				sleep(1/15)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 4)
			end}
		end
	end
	if not eventFlagGet(418) then
		objScript{objIndex=2, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 4)
		end}
	end
	if not eventFlagGet(420) then
		objScript{objIndex=4, cb=|objIndex|do
			sleep(3/15)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 4)
		end}
	end
	if not eventFlagGet(421) then
		objScript{objIndex=5, cb=|objIndex|do
			sleep(2/15)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 4)
		end}
	end
	sleep(2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	dialog("[CELES]: So…how we gonna get there? The Empire's on the continent to the south. No boats go there…[CLEAR][LOCKE]: The people of Jidoor, a town to the south, can probably help us.", {bottomOfScreen=true})
	for i=1,2 do
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 21, true)
		end}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
	end
	dialog("[CELES]: [LOCKE].[CLEAR][LOCKE]: Yes?\n[CELES]: Why are you coming with me?", {bottomOfScreen=true})
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	dialog("[LOCKE]: Well…\nThere're bound to be treasures there.[CLEAR]And besides, I've always wanted an inside look at the Empire!", {bottomOfScreen=true})
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(6/15)
		objAction(objIndex, 20, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	_0acca4()
	eventFlagSet(803, false)
	eventFlagSet(804, false)
	eventFlagSet(805, false)
	eventFlagSet(806, false)
	eventFlagSet(807, false)
	eventFlagSet(808, false)
	eventFlagSet(815, true)
	eventFlagSet(818, false)
	eventFlagSet(816, true)
	eventFlagSet(901, true)
	setScreenLocked(false)
	fadeOut()
	waitForFade()
	eventFlagSet(84, true)
	_0acfe6()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setMap{mapIndex=221, zUpper=true, dir=1, pos={0x39, 0x2d}, useStartEvent=true, async=true}
end

map.npc[3]=||do
	playSound(141)
	objSetVisible(19, false)
	sortObjects()
	dialog"\n[TAB 5]Received the Magicite\n[TAB 14]“Siren.”[END]\n"
	eventFlagSet(800, false)
	giveEsper(57)
	battleFlagSet(67, true)
end

map.npc[4]=||do
	playSound(141)
	objSetVisible(20, false)
	sortObjects()
	dialog"\n[TAB 5]Received the Magicite\n[TAB 14]“Kirin.”[END]\n"
	eventFlagSet(801, false)
	giveEsper(71)
	battleFlagSet(67, true)
end

map.npc[5]=||do
	playSound(141)
	objSetVisible(21, false)
	sortObjects()
	dialog"\n[TAB 5]Received the Magicite\n[TAB 14]“Stray.”[END]E"
	eventFlagSet(802, false)
	giveEsper(62)
	battleFlagSet(67, true)
end

map.start=||do
	changeMapPalette(14, 8)
end

return map
