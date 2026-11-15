local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map218_ ----------------
-- Esper World: Cave to Exit

local commonEvents = require 'ff6.event.common'
local _0a9d14 = commonEvents!._0a9d14
local _0c6928 = commonEvents!._0c6928
local UpdateAndShowParty = commonEvents!.UpdateAndShowParty

local BlackjackManual = require 'ff6.event.airship'!.BlackjackManual

-- map218 only
local _0a9fa6=||do
	objSetSolid(16, false)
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
end

map.npc[12]=||do
	if eventFlagGet(280) then
		--_0aa4e0
		dialog("MADONNA: Maduin…\nI'm not their friend…[CLEAR]MADUIN: I understand that![CLEAR]MADONNA: Thank you…\nMADUIN: Can you make it back here?[CLEAR]MADONNA: Sure.", {bottomOfScreen=true})
		objSetSolid(49, false)
		objSetSolid(28, false)
		setScreenLocked(true)
		objScript{objIndex=49, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objDisableAnimation(objIndex)
			objMove(objIndex, 2, 1)
		end}
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objDisableAnimation(objIndex)
			objMove(objIndex, 2, 1)
		end}
		createObj(29)
		objSetVisible(29, true)
		sortObjects()
		objSetSolid(29, false)
		objScript{objIndex=29, block=true, cb=|objIndex|do
			objJump(objIndex)
			objMoveDiag(objIndex, 0)
			objSetSpeed(objIndex, 4)
			objMove(objIndex, 0, 2)
			objMoveDiag(objIndex, 11)
			objSetVisible(objIndex, false)
		end}
		sleep(1/2)
		dialog("[TERRA]!!!", {bottomOfScreen=true})
		objScript{objIndex=28, cb=|objIndex|do
			objMove(objIndex, 0, 1)
			sleep(3/15)
			objSetSpeed(objIndex, 4)
			objMove(objIndex, 0, 5)
			objSetVisible(objIndex, false)
		end}
		sleep(1)
		objScript{objIndex=48, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 3)
		end}
		dialog"MADUIN: Madonna!!"
		objScript{objIndex=49, cb=|objIndex|do
			objSetSpeed(objIndex, 4)
			objAction(objIndex, 45, false)
			objMove(objIndex, 0, 6)
			objEnableAnimation(objIndex)
			objSetVisible(objIndex, false)
		end}
		objScript{objIndex=33, cb=|objIndex|do
			objMove(objIndex, 1, 1)
		end}
		objScript{objIndex=34, cb=|objIndex|do
			objMove(objIndex, 3, 1)
		end}
		sleep(3/4)
		objWaitFor(49)
		setMap{mapIndex=216, zUpper=true, dir=0, pos={0x08, 0x07}, noFadeIn=true}
		setScreenLocked(false)
		shakeScreen(253)
		objSetSolid(17, false)
		objScript{objIndex=16, cb=|objIndex|do
			objAction(objIndex, 45, false)
		end}
		objScript{objIndex=17, cb=|objIndex|do
			objAction(objIndex, 41, false)
		end}
		objScript{objIndex=19, block=true, cb=|objIndex|do
			objAction(objIndex, 45, false)
		end}
		objSetVisible(49, false)
		fadeIn()
		sleep(16/4)
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
			sleep(9/15)
			objSetDir(objIndex, 1)
			sleep(8/15)
			objMove(objIndex, 1, 2)
		end}
		dialog"GESTAHL: A…human girl?\n[PAUSE]Wh… [PAUSE]Who is she?"
		createObj(18)
		sortObjects()
		objSetVisible(18, true)
		sortObjects()
		objSetSolid(17, false)
		objSetSolid(18, false)
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objMove(objIndex, 3, 1)
		end}
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		dialog"MADONNA: Please.\ntake care.of my baby…[CLEAR]GESTAHL: YOUR girl!?\nEh!? Hmmm…Then she's half human and half…\n[PAUSE]How absolutely fascinating![CLEAR]GESTAHL: Mwa, ha, ha…\nShe will help us realize our dream faster than we ever imagined!"
		objSetVisible(18, false)
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objMove(objIndex, 3, 2)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
		sleep(1/2)
		dialog"MADONNA: N…noooo!!!\nGESTAHL: Quiet, my dear!!"
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objMove(objIndex, 3, 1)
		end}
		sleep(1/2)
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 1)
			sleep(8/15)
			objAction(objIndex, 42, true)
			sleep(2/15)
			objAction(objIndex, 44, false)
		end}
		playSound(51)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objAction(objIndex, 45, false)
		end}
		sleep(10/4)
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 2)
		end}
		dialog"GESTAHL: We will own this world!\nHa, ha, ha…"
		shakeScreen(243)
		setLayerVel(3, -4, 0, true)
		sleep(56/60)
		shakeScreen(245)
		setLayerVel(1, 4, 0, true)
		sleep(15/4)
		setLayerVel(3, 0, 0, true)
		setLayerVel(1, 0, 0, true)
		playSound(237)
		shakeScreen(243)
		shakeScreen(248)
		sleep(2)
		fadeOutSong(160)
		fadeOut(4)
		waitForFade()
		eventFlagSet(788, false)
		createObj(1)
		createObj(9)
		createObj(0)
		charResetStats(14, 32)
		charSetParty(1, 1)
		charSetParty(14, 0)
		charSetParty(9, 1)
		if not eventFlagGet(819) then
			createObj(2)
			charSetParty(2, 1)
		end
		if not eventFlagGet(820) then
			createObj(4)
			charSetParty(4, 1)
		end
		if not eventFlagGet(821) then
			createObj(5)
			charSetParty(5, 1)
		end
		if eventFlagGet(763) and not eventFlagGet(822) then
			createObj(11)
			charSetParty(11, 1)
		end
		deleteObj(14)
		setMap{mapIndex=226, zUpper=true, dir=3, pos={0x52, 0x11}, noFadeIn=true, useStartEvent=true, async=true}
		sleep(16/4)
		playSong(5)
		sleep(12/4)
		objSetVisible(0, true)
		UpdateAndShowParty()
		partySetChars(1, 9, 255, 255)
		objScript{objIndex=0, cb=|objIndex|do
			objSetPos(objIndex, 81, 17)
			objSetDir(objIndex, 2)
			changeLayerPriority(2)
			objSetSpeed(objIndex, 2)
		end}
		objScript{objIndex=50, cb=|objIndex|do
			objSetPos(objIndex, 82, 16)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=51, cb=|objIndex|do
			objSetPos(objIndex, 81, 20)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=52, cb=|objIndex|do
			objSetPos(objIndex, 83, 18)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetPos(objIndex, 82, 17)
			objSetDir(objIndex, 3)
			changeLayerPriority(0)
		end}
		fadeIn(8)
		sleep(12/4)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		_0a9d14()
		dialog"[TERRA]: That was my father…?"
		sleep(1)
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
		dialog"[TERRA]: I'm the product of an Esper and a human…\nThat's where I got my powers…[CLEAR]Now I understand…\nI finally feel I can begin to control this power of mine…"
		objSetVisible(19, false)
		sleep(1)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 2)
		end}
		dialog"[EDGAR]: So Gestahl must've known the secret of the Espers' power back then.[CLEAR][LOCKE]: And those Espers at the facility were grabbed during that expedition![CLEAR]That means [CELES]'s power came.…\nat the expense of an Esper…"
		dialog"[SABIN]: They can't get away with this! We have to strike back!"
		sleep(1)
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 1)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
		sleep(1/4)
		dialog"[TERRA]: What's happening in Narshe?[CLEAR][LOCKE]: Hmm…\nMaybe we should head back that way."
		sleep(1)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 34, false)
			sleep(3/15)
			objSetDir(objIndex, 3)
		end}
		sleep(1)
		objScript{objIndex=9, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 2)
			sleep(6/15)
			objAction(objIndex, 25, false)
			sleep(4/15)
			objAction(objIndex, 26, false)
			sleep(4/15)
			objAction(objIndex, 36, false)
		end}
		dialog"[SETZER]: The airship's ready!"
		sleep(1)
		objScript{objIndex=0, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 1)
			changeLayerPriority(0)
		end}
		sleep(3/4)
		fadeOutSong(128)
		dialog"[TERRA]: Come on!"
		waitForSPC(3)
		playSong(53)
		fadeOut(8)
		waitForFade()
		eventFlagSet(1113, false)
		objSetVisible(0, false)
		eventFlagSet(819, false)
		eventFlagSet(820, false)
		eventFlagSet(821, false)
		eventFlagSet(822, false)
		eventFlagSet(857, false)
		objSetFullHPMP(0)
		eventFlagSet(752, true)
		eventFlagSet(112, true)
		battleFlagSet(66, true)
		_0c6928()-- hide mobliz letter
		setMap{mapIndex=0, dir=0, pos={0x16, 0x5e}, vehicle=1, async=true}
		vehicleScript{cb=|objIndex|do
			vehicleMove(32, 64)
			fadeOut()
			sleep(2/60)
		end}
		BlackjackManual()	-- airship
	else
		objScript{objIndex=28, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		dialog"MADUIN: If you don't want to return to your world, you may stay here.[CLEAR]MADONNA: But humans and Espers can never coexist…!"
		objScript{objIndex=28, cb=|objIndex|do
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 3)
		end}
		setMapLayer{layer=3, x=54, y=28, w=3, h=4, data={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}, refresh=true}
		dialog"MADUIN: How do we know for sure unless we observe for ourselves?"
		for i=1,32 do
			changeBackgroundPalette{func=4, color=7, intensity=3, 16, 112}
			sleep(4/60)
		end
		setScreenLocked(true)
		_0a9fa6()
		objSetSolid(28, false)
		objSetSolid(49, false)
		objScript{objIndex=19, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
		end}
		objScript{objIndex=20, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
		end}
		objScript{objIndex=21, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
		end}
		objScript{objIndex=22, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
		end}
		objScript{objIndex=23, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
		end}
		objScript{objIndex=24, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
		end}
		objScript{objIndex=25, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
		end}
		objScript{objIndex=26, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
		end}
		objScript{objIndex=27, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
		end}
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 1)
			objMoveDiag(objIndex, 11)
			objSetSpeed(objIndex, 1)
			objMoveDiag(objIndex, 3)
		end}
		objScript{objIndex=49, cb=|objIndex|do
			changeLayerPriority(2)
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 3)
			objSetDir(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 4)
			objSetDir(objIndex, 3)
			objMove(objIndex, 0, 1)
			objMoveDiag(objIndex, 11)
			objMoveDiag(objIndex, 3)
			objSetDir(objIndex, 2)
			objMoveDiag(objIndex, 10)
			objMove(objIndex, 3, 1)
			objMoveDiag(objIndex, 9)
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=28, cb=|objIndex|do
			objSetDir(objIndex, 0)
			changeLayerPriority(2)
		end}
		objScript{objIndex=19, cb=|objIndex|do
			objSetPos(objIndex, 55, 34)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(14/60)
		objScript{objIndex=20, cb=|objIndex|do
			objSetPos(objIndex, 55, 35)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
		end}
		objScript{objIndex=22, cb=|objIndex|do
			objSetPos(objIndex, 56, 33)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(14/60)
		objScript{objIndex=21, cb=|objIndex|do
			objSetPos(objIndex, 55, 36)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
		end}
		objScript{objIndex=23, cb=|objIndex|do
			objSetPos(objIndex, 56, 34)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
		end}
		objScript{objIndex=25, cb=|objIndex|do
			objSetPos(objIndex, 57, 31)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(10/60)
		objScript{objIndex=19, cb=|objIndex|do
			objSetPos(objIndex, 57, 30)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(4/60)
		objScript{objIndex=24, cb=|objIndex|do
			objSetPos(objIndex, 56, 35)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
		end}
		objScript{objIndex=26, cb=|objIndex|do
			objSetPos(objIndex, 57, 32)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(5/60)
		objScript{objIndex=22, cb=|objIndex|do
			objSetPos(objIndex, 56, 28)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(5/60)
		objScript{objIndex=20, cb=|objIndex|do
			objSetPos(objIndex, 57, 31)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(4/60)
		objScript{objIndex=27, cb=|objIndex|do
			objSetPos(objIndex, 57, 33)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
		end}
		objScript{objIndex=25, cb=|objIndex|do
			objSetPos(objIndex, 55, 27)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(5/60)
		objScript{objIndex=23, cb=|objIndex|do
			objSetPos(objIndex, 56, 29)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(5/60)
		objScript{objIndex=19, cb=|objIndex|do
			objSetPos(objIndex, 53, 26)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
		end}
		objScript{objIndex=26, cb=|objIndex|do
			objSetPos(objIndex, 55, 28)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
		end}
		objScript{objIndex=21, cb=|objIndex|do
			objSetPos(objIndex, 57, 32)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(4/60)
		objScript{objIndex=27, cb=|objIndex|do
			objSetPos(objIndex, 55, 29)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(5/60)
		objScript{objIndex=20, cb=|objIndex|do
			objSetPos(objIndex, 53, 27)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
		end}
		objScript{objIndex=24, cb=|objIndex|do
			objSetPos(objIndex, 56, 30)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(4/60)
		objScript{objIndex=22, cb=|objIndex|do
			objSetPos(objIndex, 52, 26)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(10/60)
		objScript{objIndex=21, cb=|objIndex|do
			objSetPos(objIndex, 53, 28)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(4/60)
		objScript{objIndex=23, cb=|objIndex|do
			objSetPos(objIndex, 52, 27)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(6/60)
		objScript{objIndex=24, block=true, cb=|objIndex|do
			objSetPos(objIndex, 52, 28)
			objMove(objIndex, 2, 1)
			objSetPos(objIndex, 0, 0)
		end}
		objScript{objIndex=16, cb=|objIndex|do
			repeat
				objSetPos(objIndex, 50, 27)
				objMove(objIndex, 2, 1)
				objSetPos(objIndex, 0, 0)
			until false
		end}
		sleep(14/60)
		objScript{objIndex=17, cb=|objIndex|do
			repeat
				objSetPos(objIndex, 50, 28)
				objMove(objIndex, 2, 1)
				objSetPos(objIndex, 0, 0)
			until false
		end}
		sleep(14/60)
		objScript{objIndex=18, cb=|objIndex|do
			repeat
				objSetPos(objIndex, 50, 29)
				objMove(objIndex, 2, 1)
				objSetPos(objIndex, 0, 0)
			until false
		end}
		objWaitFor(48)
		dialog("\n    How do we know…", {bottomOfScreen=true})
		objScript{objIndex=16, cb=|objIndex|do
			objSetPos(objIndex, 0, 0)
		end}
		objScript{objIndex=17, cb=|objIndex|do
			objSetPos(objIndex, 0, 0)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objSetPos(objIndex, 0, 0)
		end}
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objSetSpeed(objIndex, 1)
			objMoveDiag(objIndex, 6)
		end}
		objScript{objIndex=28, cb=|objIndex|do
			objSetDir(objIndex, 3)
			sleep(4/15)
			objSetDir(objIndex, 2)
			sleep(2/15)
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objMoveDiag(objIndex, 8)
			objSetDir(objIndex, 1)
			objMove(objIndex, 2, 2)
			objMoveDiag(objIndex, 7)
			objMoveDiag(objIndex, 1)
			objSetDir(objIndex, 0)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 6)
			objMove(objIndex, 1, 4)
			objSetDir(objIndex, 3)
			objMoveDiag(objIndex, 5)
		end}
		objWaitFor(48)
		dialog"\n[TAB 8]unless we.[END]"
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 10)
			objMove(objIndex, 3, 4)
			sleep(14/15)
			objMoveDiag(objIndex, 1)
			objMove(objIndex, 1, 2)
			objSetSpeed(objIndex, 1)
			objMoveDiag(objIndex, 0)
		end}
		objScript{objIndex=28, cb=|objIndex|do
			sleep(6/15)
			objSetDir(objIndex, 0)
			sleep(4/15)
			objSetDir(objIndex, 3)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(1/15)
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 3, 4)
			objSetDir(objIndex, 3)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(1/15)
			objSetDir(objIndex, 2)
			objMoveDiag(objIndex, 7)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 2)
			objMoveDiag(objIndex, 1)
			objSetDir(objIndex, 3)
			objMoveDiag(objIndex, 5)
			objMoveDiag(objIndex, 5)
			objMoveDiag(objIndex, 0)
			objSetSpeed(objIndex, 3)
		end}
		objScript{objIndex=49, cb=|objIndex|do
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 10)
			objMove(objIndex, 3, 3)
			objSetDir(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objSetDir(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objSetDir(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objSetDir(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objSetDir(objIndex, 2)
			objMove(objIndex, 3, 4)
			objMoveDiag(objIndex, 2)
			objSetDir(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objSetDir(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objSetDir(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objSetDir(objIndex, 2)
			objMoveDiag(objIndex, 2)
			objSetDir(objIndex, 1)
			objMoveDiag(objIndex, 1)
			objSetDir(objIndex, 0)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 3)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(1/15)
			objSetDir(objIndex, 1)
			objMoveDiag(objIndex, 5)
			objMoveDiag(objIndex, 5)
			objSetSpeed(objIndex, 3)
		end}
		objWaitFor(49)
		objScript{objIndex=19, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
		end}
		objScript{objIndex=20, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
		end}
		objScript{objIndex=21, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
		end}
		objScript{objIndex=19, cb=|objIndex|do
			repeat
				objSetPos(objIndex, 55, 33)
				objMove(objIndex, 2, 1)
				objSetPos(objIndex, 0, 0)
			until false
		end}
		sleep(5/60)
		objScript{objIndex=16, cb=|objIndex|do
			repeat
				objSetPos(objIndex, 56, 33)
				objMove(objIndex, 2, 1)
				objSetPos(objIndex, 0, 0)
			until false
		end}
		sleep(9/60)
		objScript{objIndex=20, cb=|objIndex|do
			repeat
				objSetPos(objIndex, 55, 34)
				objMove(objIndex, 2, 1)
				objSetPos(objIndex, 0, 0)
			until false
		end}
		sleep(5/60)
		objScript{objIndex=17, cb=|objIndex|do
			repeat
				objSetPos(objIndex, 56, 34)
				objMove(objIndex, 2, 1)
				objSetPos(objIndex, 0, 0)
			until false
		end}
		sleep(9/60)
		objScript{objIndex=21, cb=|objIndex|do
			repeat
				objSetPos(objIndex, 55, 35)
				objMove(objIndex, 2, 1)
				objSetPos(objIndex, 0, 0)
			until false
		end}
		sleep(5/60)
		objScript{objIndex=18, cb=|objIndex|do
			repeat
				objSetPos(objIndex, 56, 35)
				objMove(objIndex, 2, 1)
				objSetPos(objIndex, 0, 0)
			until false
		end}
		objWaitFor(48)
		dialog"\n   observe for ourselves…?"
		objScript{objIndex=16, cb=|objIndex|do
			objSetPos(objIndex, 0, 0)
		end}
		objScript{objIndex=17, cb=|objIndex|do
			objSetPos(objIndex, 0, 0)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objSetPos(objIndex, 0, 0)
		end}
		objScript{objIndex=49, cb=|objIndex|do
			repeat
				objMoveDiag(objIndex, 4)
				objSetDir(objIndex, 3)
				objMoveDiag(objIndex, 11)
				objSetDir(objIndex, 1)
			until false
		end}
		objScript{objIndex=28, cb=|objIndex|do
			repeat
				objMoveDiag(objIndex, 11)
				objSetDir(objIndex, 1)
				objMoveDiag(objIndex, 4)
				objSetDir(objIndex, 3)
			until false
		end}
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 3)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 0, 1)
			sleep(16/15)
			objMove(objIndex, 2, 4)
			objSetSpeed(objIndex, 0)
			objMove(objIndex, 2, 3)
		end}
		sleep(11/60)
		objScript{objIndex=19, cb=|objIndex|do
			objSetPos(objIndex, 55, 31)
			objMoveDiag(objIndex, 2)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(7/60)
		objScript{objIndex=22, cb=|objIndex|do
			objSetPos(objIndex, 56, 31)
			objMoveDiag(objIndex, 1)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(7/60)
		objScript{objIndex=20, cb=|objIndex|do
			objSetPos(objIndex, 54, 32)
			objMoveDiag(objIndex, 2)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(7/60)
		objScript{objIndex=23, cb=|objIndex|do
			objSetPos(objIndex, 57, 32)
			objMoveDiag(objIndex, 1)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(7/60)
		objScript{objIndex=21, cb=|objIndex|do
			objSetPos(objIndex, 53, 33)
			objMoveDiag(objIndex, 2)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(7/60)
		objScript{objIndex=24, cb=|objIndex|do
			objSetPos(objIndex, 58, 33)
			objMoveDiag(objIndex, 1)
			objSetPos(objIndex, 0, 0)
		end}
		objScript{objIndex=19, cb=|objIndex|do
			objSetPos(objIndex, 55, 28)
			objMoveDiag(objIndex, 2)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(4/60)
		objScript{objIndex=22, cb=|objIndex|do
			objSetPos(objIndex, 56, 27)
			objMoveDiag(objIndex, 1)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(10/60)
		objScript{objIndex=20, cb=|objIndex|do
			objSetPos(objIndex, 54, 29)
			objMoveDiag(objIndex, 2)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(4/60)
		objScript{objIndex=23, cb=|objIndex|do
			objSetPos(objIndex, 57, 28)
			objMoveDiag(objIndex, 1)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(10/60)
		objScript{objIndex=21, cb=|objIndex|do
			objSetPos(objIndex, 53, 30)
			objMoveDiag(objIndex, 2)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(4/60)
		objScript{objIndex=24, cb=|objIndex|do
			objSetPos(objIndex, 58, 29)
			objMoveDiag(objIndex, 1)
			objSetPos(objIndex, 0, 0)
		end}
		objScript{objIndex=19, cb=|objIndex|do
			objSetPos(objIndex, 55, 23)
			objMoveDiag(objIndex, 2)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(7/60)
		objScript{objIndex=22, cb=|objIndex|do
			objSetPos(objIndex, 56, 23)
			objMoveDiag(objIndex, 1)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(7/60)
		objScript{objIndex=20, cb=|objIndex|do
			objSetPos(objIndex, 54, 24)
			objMoveDiag(objIndex, 2)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(7/60)
		objScript{objIndex=23, cb=|objIndex|do
			objSetPos(objIndex, 57, 24)
			objMoveDiag(objIndex, 1)
			objSetPos(objIndex, 0, 0)
		end}
		sleep(7/60)
		objScript{objIndex=21, cb=|objIndex|do
			objSetPos(objIndex, 53, 25)
			objMoveDiag(objIndex, 2)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 2)
			objSetSpeed(objIndex, 1)
			objMoveDiag(objIndex, 7)
			objMoveDiag(objIndex, 7)
			objSetSpeed(objIndex, 0)
			objMoveDiag(objIndex, 7)
			objMove(objIndex, 2, 1)
		end}
		sleep(7/60)
		objScript{objIndex=24, block=true, cb=|objIndex|do
			objSetPos(objIndex, 58, 25)
			objMoveDiag(objIndex, 1)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 2)
			objSetSpeed(objIndex, 1)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 8)
			objSetSpeed(objIndex, 0)
			objMoveDiag(objIndex, 8)
			objMoveDiag(objIndex, 2)
		end}
		flashScreenColor(224)
		objSetSolid(49, true)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objEnableAnimation(objIndex)
			changeLayerPriority(0)
		end}
		objSetVisible(49, false)
		objSetVisible(28, false)
		objSetVisible(21, false)
		objSetVisible(24, false)
		createObj(29)
		objSetVisible(29, true)
		fadeOutSong(176)
		for i=1,32 do
			changeBackgroundPalette{func=4, color=7, intensity=3}
			sleep(4/60)
		end
		objWaitFor(48)
		dialog("MADUIN: We've given her a name…\nMADONNA: What?[CLEAR]MADUIN: It's [TERRA].\nNot bad, huh?", {hideBG=true})
		sleep(1)
		eventFlagSet(111, true)
		eventFlagSet(460, true)
		setMap{mapIndex=217, zUpper=true, dir=2, pos={0x21, 0x08}, noFadeIn=true, useStartEvent=true}
		shakeScreen(253)
		playSong(27)
		objSetVisible(49, false)
		objScript{objIndex=18, cb=|objIndex|do
			objSetPos(objIndex, 31, 14)
			objSetDir(objIndex, 0)
			objSetSpeed(objIndex, 2)
		end}
		objScript{objIndex=19, block=true, cb=|objIndex|do
			objSetPos(objIndex, 32, 16)
			objSetDir(objIndex, 0)
			objSetSpeed(objIndex, 2)
		end}
		fadeIn()
		dialog("\n[TAB 6]2 years later…[END]", {async=true,hideBG=true})
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 0)
			objMove(objIndex, 0, 3)
		end}
		sleep(2)
		waitForDialogWindow()
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 3)
			objAction(objIndex, 45, false)
			objSetSpeed(objIndex, 2)
			objJump(objIndex)
			objMoveDiag(objIndex, 3)
		end}
		objScript{objIndex=18, cb=|objIndex|do
			objMove(objIndex, 0, 1)
		end}
		objScript{objIndex=19, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 2)
		end}
		dialog"Humans!!!!!\nThe nexus between our worlds has opened again!! The wind…\nso odd…just like 2 years ago…"
		createObj(23)
		objSetVisible(23, true)
		sortObjects()
		objScript{objIndex=23, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 2)
			objSetDir(objIndex, 3)
			sleep(4/15)
			objAction(objIndex, 34, false)
			sleep(1/15)
			objAction(objIndex, 9, false)
			sleep(10/15)
			objMoveDiag(objIndex, 3)
			objSetDir(objIndex, 2)
			objDisableAnimation(objIndex)
		end}
		objSetSolid(23, false)
		objSetSolid(16, false)
		dialog"But something's different now…\nTroops have come seeking our magical power."
		objScript{objIndex=23, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 0, 2)
			objSetVisible(objIndex, false)
		end}
		objScript{objIndex=16, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 0, 3)
			objSetVisible(objIndex, false)
		end}
		sleep(3/4)
		createObj(24)
		objSetVisible(24, true)
		sortObjects()
		objScript{objIndex=24, cb=|objIndex|do
			objMove(objIndex, 2, 1)
			objMoveDiag(objIndex, 2)
			objAction(objIndex, 22, false)
		end}
		objScript{objIndex=19, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 4)
		end}
		objSetSolid(24, false)
		objSetSolid(19, false)
		sleep(1/2)
		objScript{objIndex=24, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=19, block=true, cb=|objIndex|do
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 1, 1)
		end}
		sleep(1/2)
		objScript{objIndex=24, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 1)
		end}
		objScript{objIndex=24, cb=|objIndex|do
			objMove(objIndex, 1, 1)
			objAction(objIndex, 27, false)
		end}
		objScript{objIndex=19, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
			objMove(objIndex, 0, 1)
		end}
		sleep(1)
		objScript{objIndex=24, cb=|objIndex|do
			repeat
				objAction(objIndex, 10, true)
				sleep(4/15)
				objAction(objIndex, 27, false)
				sleep(1/15)
				objSetDir(objIndex, 3)
				sleep(6/15)
			until false
		end}
		objScript{objIndex=19, cb=|objIndex|do
			repeat
				sleep(5/15)
				objSetDir(objIndex, 3)
				sleep(7/15)
				objSetDir(objIndex, 2)
			until false
		end}
		sleep(3/4)
		dialog"Blast it!\nThey've made it as far as the Elder's house!"
		objScript{objIndex=18, cb=|objIndex|do
			objMove(objIndex, 2, 4)
			objSetVisible(objIndex, false)
		end}
		objScript{objIndex=19, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objDisableAnimation(objIndex)
			objMove(objIndex, 0, 3)
			objSetVisible(objIndex, false)
		end}
		objScript{objIndex=24, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objDisableAnimation(objIndex)
			objAction(objIndex, 23, false)
			objMove(objIndex, 0, 4)
			objEnableAnimation(objIndex)
			objSetVisible(objIndex, false)
		end}
		createObj(22)
		objSetVisible(22, true)
		sortObjects()
		objScript{objIndex=48, cb=|objIndex|do
			objMoveDiag(objIndex, 2)
		end}
		objScript{objIndex=22, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 4)
		end}
		objWaitFor(48)
		dialog"GESTAHL: Aha!\nWe've finally found it![CLEAR]Those ancient writings told us of this world, and described the awesome magical properties of these beasts!"
		objSetVisible(24, true)
		objScript{objIndex=24, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 4)
		end}
		objScript{objIndex=22, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
			sleep(10/15)
			objSetDir(objIndex, 2)
		end}
		dialog"GESTAHL: Grab them!\nRiches to any man who captures an Esper!\nGO!"
		objSetVisible(23, true)
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 2, 4)
		end}
		objScript{objIndex=24, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 2)
			objMove(objIndex, 2, 7)
			objSetPos(objIndex, 33, 7)
			objMove(objIndex, 2, 4)
		end}
		objScript{objIndex=23, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMoveDiag(objIndex, 1)
			objMove(objIndex, 2, 4)
			objMoveDiag(objIndex, 2)
			objMove(objIndex, 2, 6)
		end}
		sleep(6/4)
		fadeOut()
		waitForFade()
		objWaitFor(48)
		eventFlagSet(830, false)
		eventFlagSet(858, true)
		eventFlagSet(827, true)
		eventFlagSet(859, true)
		shakeScreen(248)
		objSetVisible(49, true)
		setScreenLocked(false)
		setMap{mapIndex=219, zUpper=true, dir=0, pos={0x2e, 0x2c}, noFadeIn=true, async=true}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objSetPos(objIndex, 41, 56)
			objSetDir(objIndex, 0)
		end}
		fadeIn()
	end
end

map.touch[0]=||do
	if not eventFlagGet(279) or eventFlagGet(280) then return end
	fadeOutSong(64)
	dialog("SOLDIER: Look what popped out!", {bottomOfScreen=true})
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 1)
	end}
	setScreenLocked(true)
	playSong(57)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=31, cb=|objIndex|do
		objAction(objIndex, 9, false)
		objDisableAnimation(objIndex)
		objMove(objIndex, 0, 1)
		sleep(1/15)
		objMove(objIndex, 0, 2)
		objAction(objIndex, 31, false)
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMove(objIndex, 0, 2)
		objMoveDiag(objIndex, 4)
		objSetVisible(objIndex, false)
	end}
	sleep(3/4)
	objScript{objIndex=32, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 0, 2)
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 4)
		objMoveDiag(objIndex, 11)
		objMove(objIndex, 0, 2)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(4/15)
		objSetDir(objIndex, 1)
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	objWaitFor(48)
	dialog"GESTAHL: Shriek!!!\nJust when we were in reach of a veritable bonanza…!"
	objScript{objIndex=30, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 0, 1)
		sleep(6/15)
		objEnableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		sleep(4/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objDisableAnimation(objIndex)
		objAction(objIndex, 41, false)
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 0, 8)
		objSetVisible(objIndex, false)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 4)
	end}
	setScreenLocked(false)
	eventFlagSet(861, false)
	eventFlagSet(280, true)
end

map.start=||do
	changeMapPalette(15, 14)
	for i=1,5 do
		changeSpritePalette{func=1, color=7, intensity=0, 112, 127}
	end
	if not eventFlagGet(279) or eventFlagGet(438) then return end
	shakeScreen(253)
	_0a9fa6()
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 45, false)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		repeat
			objSetPos(objIndex, 62, 37)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			if math.random() < .5 then
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
			end
			objSetPos(objIndex, 0, 0)
			sleep(7/15)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		repeat
			objSetSpeed(objIndex, 4)
			objSetPos(objIndex, 50, 35)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objSetPos(objIndex, 0, 0)
			sleep(20/15)
		until false
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		repeat
			objSetPos(objIndex, 57, 38)
			objMove(objIndex, 0, 2)
			objMoveDiag(objIndex, 11)
			if math.random() < .5 then
				objMove(objIndex, 0, 1)
				objMoveDiag(objIndex, 11)
			end
			objSetPos(objIndex, 0, 0)
			sleep(8/15)
		until false
	end}
	objScript{objIndex=25, cb=|objIndex|do
		repeat
			objSetPos(objIndex, 51, 32)
			objMoveDiag(objIndex, 5)
			if math.random() < .5 then
				objMoveDiag(objIndex, 5)
			end
			objSetPos(objIndex, 0, 0)
			sleep(2/15)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		repeat
			objSetPos(objIndex, 58, 37)
			objMoveDiag(objIndex, 11)
			objMoveDiag(objIndex, 11)
			if math.random() < .5 then
				objMoveDiag(objIndex, 11)
			end
			objSetPos(objIndex, 0, 0)
			sleep(4/15)
		until false
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 5)
		repeat
			objSetPos(objIndex, 61, 33)
			objMoveDiag(objIndex, 10)
			objMoveDiag(objIndex, 10)
			if math.random() < .5 then
				objMoveDiag(objIndex, 10)
			end
			objSetPos(objIndex, 0, 0)
			sleep(16/15)
		until false
	end}
	objScript{objIndex=21, cb=|objIndex|do
		repeat
			objSetPos(objIndex, 53, 35)
			objMoveDiag(objIndex, 4)
			objMoveDiag(objIndex, 4)
			objSetPos(objIndex, 0, 0)
			sleep(12/15)
		until false
	end}
	objScript{objIndex=24, cb=|objIndex|do
		repeat
			objSetPos(objIndex, 58, 34)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objSetPos(objIndex, 0, 0)
			sleep(10/15)
		until false
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objSetSpeed(objIndex, 5)
		repeat
			objSetPos(objIndex, 54, 38)
			objMove(objIndex, 0, 5)
			objMoveDiag(objIndex, 4)
			objSetPos(objIndex, 0, 0)
			sleep(3/15)
		until false
	end}
end

return map
