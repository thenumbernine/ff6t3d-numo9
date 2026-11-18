local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map371_ ----------------
-- Esper Mountain: Statue Cave

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

map.touch[0]=||do
	if not eventFlagGet(151) then return end	-- EsperCave_Statues
	if eventFlagGet(149) then return end		-- EsperCave_Ultros
	eventFlagSet(1313, true)
	createObj(16)
	sortObjects()
	objSetVisible(16, true)
	objSetSolid(16, false)
	playSound(186)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 8)
	end}
	setScreenLocked(true)
	SetPartyForCharFlag()
	shakeScreen(251)
	playSound(187)
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 40, false)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objDisableAnimation(objIndex)
		objAction(objIndex, 31, false)
		objMoveDiag(objIndex, 1)
		objAction(objIndex, 9, false)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 40, false)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		repeat
			objJump(objIndex)
			sleep(5/15)
		until false
	end}
	sleep(1)
	shakeScreen(56)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	sleep(3/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objJump(objIndex)
		sleep(2/15)
		objJump(objIndex)
		sleep(2/15)
		objJump(objIndex)
		sleep(5/15)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 6)
	end}
	sleep(6/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog("ULTROS: G'heh, heh…these shiny statues are all mine!\nThese'll get Ziegfried's attention!", {bottomOfScreen=true})
	sleep(3/4)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
		objJump(objIndex)
		sleep(2/15)
		objJump(objIndex)
		sleep(2/15)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
		objJump(objIndex)
		sleep(2/15)
		objJump(objIndex)
		sleep(2/15)
	end}
	sleep(1/2)
	dialog("ULTROS: Oh!\nThey're glowing!!\nThey're.beautiful!", {bottomOfScreen=true})
	objWaitFor(16)
	objScript{objIndex=1, cb=|objIndex|do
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
	objScript{objIndex=0, cb=|objIndex|do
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
	objScript{objIndex=7, block=true, cb=|objIndex|do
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
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 2)
		objSetDir(objIndex, 0)
	end}
	objWaitFor(16)
	dialog"[LOCKE]: Hey, squidball!\nDon't you ever learn?[CLEAR]ULTROS: Uh, well they always said I was a slow learner…\nbut I eat FAST!!"
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
	end}
	charResetStats(8, 8)
	objStatusAnd(8, 0x4008)
	objIncHP(8, math.huge)
	objIncMP(8, math.huge)
	createObj(8)
	charSetParty(8, 1)
	eventFlagSet(460, true)
	eventFlagSet(744, true)
	eventFlagSet(760, true)
	eventBattle{eventBattleOptionsIndex=125, background=63}
	PostBattle()
	eventFlagSet(1313, false)
	setMap{mapIndex=371, dir=2, pos={0x10, 0x16}, noFadeIn=true, async=true}
	setScreenLocked(false)
	eventFlagSet(460, false)
	SetPartyForCharFlag()
	partySetChars(7, 0, 1, 8)
	objScript{objIndex=7, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetPos(objIndex, 15, 21)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetPos(objIndex, 15, 22)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetPos(objIndex, 18, 22)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=8, cb=|objIndex|do
		repeat
			objAction(objIndex, 15, false)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(1/15)
		until false
	end}
	fadeIn()
	waitForFade()
	dialog("[RELM]: Hey! Did you see me? I was awesome!\nWouldn't I be more helpful than Gramps?[CLEAR][STRAGO]: G…GRAMPS!!?", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 13, true)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 12, true)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 13, true)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 12, true)
	end}
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog("[TERRA]: I suppose it wouldn't hurt to have you along…", {bottomOfScreen=true})
	sleep(3/4)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(5/15)
		objAction(objIndex, 32, false)
		sleep(5/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
	end}
	dialog("[STRAGO]: All right all ready!\nIf you insist…\n[RELM]: That's better!", {bottomOfScreen=true})
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	sleep(1/2)
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	PartySetNotSolid()
	objScript{objIndex=1, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
	end}
	objScript{objIndex=8, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 2)
	end}
	eventFlagSet(1305, false)
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	eventFlagSet(149, true)		-- EsperCave_Ultros

	local gameState = require 'ff6.gamestate'
	gameState.unlockJob'Artist'
	gameState.unlockJob'Oracle'

	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	setUserControl(true)
end

map.touch[1]=||do
	if eventFlagGet(151) then return end	-- EsperCave_Statues
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	SetPartyForCharFlag()
	setScreenLocked(true)
	objScript{objIndex=7, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(3/4)
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		sleep(3/15)
		objJumpHigh(objIndex)
	end}
	dialog("[STRAGO]: I can't believe it…\n[PAUSE]The Statues…!\n[TERRA]: “The” Statues?!", {bottomOfScreen=true})
	objScript{objIndex=7, cb=|objIndex|do
		sleep(8/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objAction(objIndex, 33, false)
		sleep(5/15)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 9, true)
	end}
	dialog("[LOCKE]: Some faint letters are carved on the back of the stone figures…", {bottomOfScreen=true})
	sleep(3/4)
	objWaitFor(7)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		sleep(4/15)
		objSetDir(objIndex, 3)
	end}
	dialog("[LOCKE]: Say, old man, what else can you tell us about these goddesses?", {bottomOfScreen=true})
	objWaitFor(7)
	eventFlagSet(1313, true)
	createObj(17)
	sortObjects()
	objSetVisible(17, true)
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 3)
		objAction(objIndex, 31, false)
		sleep(5/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 2)
		objAction(objIndex, 9, true)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
		sleep(8/15)
		objSetDir(objIndex, 2)
	end}
	dialog("[STRAGO]: They quite literally created magic, as we know it.[CLEAR][LOCKE]: So, they're the goddesses of magic, then?\n[STRAGO]: You could say that.", {bottomOfScreen=true})
	objWaitFor(7)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objAction(objIndex, 33, false)
		sleep(5/15)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 34, false)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog("[TERRA]: I can feel their power…\n[STRAGO]: The Statues are the source of all magic.[CLEAR]It's said the Espers made these images, and put them in a very special place.[CLEAR]These represent power beyond all comprehension…", {bottomOfScreen=true})
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
	end}
	dialog("[TERRA]: Our Espers no doubt came to this island to bask in all this magical power!", {bottomOfScreen=true})
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 25, false)
		sleep(3/15)
		objAction(objIndex, 26, false)
		sleep(3/15)
		objAction(objIndex, 25, false)
		sleep(3/15)
		objAction(objIndex, 26, false)
		sleep(3/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	dialog("[LOCKE]: Say, old timer,\nwhat happened to the stone goddesses?[CLEAR][STRAGO]: Legend has it that they're hidden somewhere beyond the reach of humans.[CLEAR]I'd say they're beyond the sealed gate…", {bottomOfScreen=true})
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	dialog("[TERRA]: I wonder if the barrier that protects that place is generated by those stone goddesses?", {bottomOfScreen=true})
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(3/15)
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog("[LOCKE]: Phew…what a story.[CLEAR][TERRA]: If the Espers were attracted here by these statues, they must be around here somewhere!", {bottomOfScreen=true})
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=7, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 2)
		sleep(5/15)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog("[LOCKE]: I think it's worth a look.", {bottomOfScreen=true})
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		sleep(2/15)
	end}
	PartySetNotSolid()
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=7, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	PartySetSolid()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	for i=1,3 do
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objAction(objIndex, 19, false)
		end}
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	eventFlagSet(150, true)	-- EsperCave_Statues2
	eventFlagSet(151, true)	-- EsperCave_Statues
	eventFlagSet(1313, false)
	setScreenLocked(false)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	setUserControl(true)
end
map.npc[4]=||do
	dialog("The birth of magic…[CLEAR]3 goddesses were banished here. In time they began quarreling, which led to all-out war.[CLEAR]Those unlucky humans who got in the way were transformed into Espers, and used as living war machines…", {hideBG=true,bottomOfScreen=true})
end
map.npc[3]=||do
	dialog("The goddesses finally realized that they were being laughed at by those who had banished them here.[CLEAR]In a rare moment of mutual clarity, they agreed to seal themselves away from the world.[CLEAR]With their last ounce of energy they gave the Espers back their own free will, and then transformed themselves…[CLEAR]…into stone.\nTheir only request was that the Espers keep them sealed away for all eternity.", {hideBG=true,bottomOfScreen=true})
end
map.npc[5]=||do
	dialog("The Espers created these statues as a symbol of their vow to let the goddesses sleep in peace.[CLEAR]The Espers have sworn to keep the goddesses' power from being abused.", {hideBG=true,bottomOfScreen=true})
end

return map
