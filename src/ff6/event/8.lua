local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map8_ ----------------
-- Blackjack: Parlor

local commonEvents = require 'ff6.event.common'
local _0b39ac = commonEvents!._0b39ac
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl

map.npc[0]=||do
	setMap{mapIndex=8, dir=2, pos={0x6d, 0x2c}, noFadeIn=true, async=true}
	spcInterrupt(0x820a81)
	setScreenLocked(true)
	_0b39ac()
	eventFlagSet(1112, true)
	createObj(16)
	setCharSwitchFlags(0xde)
	if eventFlagGet(418) then
		charSetParty(2, 0)
	end
	if eventFlagGet(421) then
		charSetParty(5, 0)
	end
	if eventFlagGet(427) then
		charSetParty(11, 0)
	end
	if eventFlagGet(420) then
		charSetParty(4, 0)
	end
	charSetParty(1, 0)
	fadeIn(8)
	waitForFade()
	playSound(44)
	eventFlagSet(92, true)
	setMapLayer{layer=1, x=109, y=39, w=1, h=2, data={4, 20}, refresh=true}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetPos(objIndex, 109, 40)
	end}
	objSetVisible(6, true)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	objSetVisible(16, true)
	objScript{objIndex=6, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 3)
		objAction(objIndex, 9, false)
		objEnableAnimation(objIndex)
	end}
	playSound(199)
	objWaitFor(6)
	sleep(1/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	dialog("[SETZER]: I'll deal with you in a minute!", {bottomOfScreen=true})
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetVisible(objIndex, false)
	end}
	fadeOutSong(64)
	setMapLayer{layer=1, x=109, y=39, w=1, h=2, data={5, 21}, refresh=true}
	playSound(152)
	sleep(3/4)
	playSound(150)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(4/15)
		objSetDir(objIndex, 3)
		sleep(4/15)
		objMove(objIndex, 0, 3)
	end}
	for i=1,3 do
		playSound(154)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 28, false)
			sleep(1/15)
			objSetDir(objIndex, 0)
		end}
	end
	sleep(1/2)
	for i=1,4 do
		playSound(154)
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 28, false)
			sleep(1/15)
			objSetDir(objIndex, 0)
		end}
	end
	sleep(1)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(4/15)
		objAction(objIndex, 33, false)
	end}
	sleep(1)
	playSong(0)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 3)
	end}
	setScreenLocked(false)
	playSound(141)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 20, false)
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 2, 4)
	end}
	setScreenLocked(true)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
		objMove(objIndex, 3, 4)
		objSetDir(objIndex, 0)
		sleep(24/15)
		objAction(objIndex, 28, false)
		sleep(4/15)
		objAction(objIndex, 33, false)
	end}
	spcInterrupt(0x5a0083)
	playSound(40)
	sleep(7/4)
	if eventFlagGet(418) then
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objSetPos(objIndex, 101, 51)
		end}
		charSetParty(2, 1)
		objSetVisible(2, true)
		objSetSolid(2, false)
		objScript{objIndex=2, cb=|objIndex|do
			objAction(objIndex, 22, false)
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 1)
			objJump(objIndex)
			objMove(objIndex, 2, 1)
			objEnableAnimation(objIndex)
		end}
		playSound(106)
		objWaitFor(2)
		objScript{objIndex=2, cb=|objIndex|do
			objAction(objIndex, 9, false)
		end}
		playSound(181)
		objWaitFor(2)
		objScript{objIndex=2, block=true, cb=|objIndex|do
			sleep(6/15)
			objSetDir(objIndex, 2)
		end}
		sleep(1/2)
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objAction(objIndex, 33, false)
		end}
	end
	if eventFlagGet(420) then
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objSetPos(objIndex, 101, 51)
		end}
		if eventFlagGet(418) then
			objScript{objIndex=4, block=true, cb=|objIndex|do
				objSetPos(objIndex, 103, 51)
			end}
		end
		charSetParty(4, 1)
		objSetVisible(4, true)
		objSetSolid(4, false)
		objScript{objIndex=4, cb=|objIndex|do
			objAction(objIndex, 22, false)
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 1)
			objJump(objIndex)
			objMove(objIndex, 2, 1)
			objEnableAnimation(objIndex)
		end}
		playSound(106)
		objWaitFor(4)
		objScript{objIndex=4, cb=|objIndex|do
			objAction(objIndex, 9, false)
		end}
		playSound(181)
		objWaitFor(4)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			sleep(6/15)
			objSetDir(objIndex, 2)
		end}
		sleep(1/2)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 33, false)
		end}
	end
	if eventFlagGet(421) then
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objSetPos(objIndex, 101, 51)
		end}
		if eventFlagGet(418) or eventFlagGet(420) then
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objSetPos(objIndex, 103, 51)
			end}
		end
		charSetParty(5, 1)
		objSetVisible(5, true)
		objSetSolid(5, false)
		objScript{objIndex=5, cb=|objIndex|do
			objAction(objIndex, 22, false)
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 1)
			objJump(objIndex)
			objMove(objIndex, 2, 1)
			objEnableAnimation(objIndex)
		end}
		playSound(106)
		objWaitFor(5)
		objScript{objIndex=5, cb=|objIndex|do
			objAction(objIndex, 9, false)
		end}
		playSound(181)
		objWaitFor(5)
		objScript{objIndex=5, block=true, cb=|objIndex|do
			sleep(6/15)
			objSetDir(objIndex, 2)
		end}
		sleep(1/2)
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objAction(objIndex, 33, false)
		end}
	end
	if eventFlagGet(427) then
		objScript{objIndex=11, block=true, cb=|objIndex|do
			objSetPos(objIndex, 103, 51)
		end}
		charSetParty(11, 1)
		objSetVisible(11, true)
		objSetSolid(11, false)
		objScript{objIndex=11, cb=|objIndex|do
			objAction(objIndex, 22, false)
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 1)
			objJump(objIndex)
			objMove(objIndex, 2, 1)
			objEnableAnimation(objIndex)
		end}
		playSound(106)
		objWaitFor(11)
		objScript{objIndex=11, cb=|objIndex|do
			objAction(objIndex, 9, false)
		end}
		playSound(181)
		objWaitFor(11)
		objScript{objIndex=11, block=true, cb=|objIndex|do
			sleep(6/15)
			objSetDir(objIndex, 2)
		end}
		sleep(1/2)
		objScript{objIndex=11, block=true, cb=|objIndex|do
			objAction(objIndex, 33, false)
		end}
	end
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetPos(objIndex, 102, 51)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 2)
		objEnableAnimation(objIndex)
	end}
	charSetParty(1, 1)
	objSetVisible(1, true)
	objSetSolid(1, false)
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 22, false)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 1)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	playSound(106)
	objWaitFor(1)
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	playSound(181)
	spcInterrupt(0x800083)
	objWaitFor(1)
	sleep(3/4)
	partySetChars(1, 6, 255, 255)
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		sleep(5/15)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	objScript{objIndex=1, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	dialog"[LOCKE]: What a performance!\n[CELES]: Enough already!"
	objScript{objIndex=6, cb=|objIndex|do
		sleep(8/15)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		sleep(12/15)
		objAction(objIndex, 35, true)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		sleep(16/15)
		objAction(objIndex, 35, true)
	end}
	sleep(3/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 35, true)
	end}
	dialog"[LOCKE]: But this is the tough one! Part 2 begins now!"
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	dialog"[LOCKE]: …\nWhere's [SETZER]?"
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(3/4)
	spcInterrupt(0x822881)
	objScript{objIndex=6, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"[CELES]: He's coming."
	sleep(6/4)
	spcInterrupt(0xc80083)
	playSound(44)
	objSetVisible(16, true)
	sleep(1/2)
	playSound(152)
	spcInterrupt(0x800083)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 4)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 2, 6)
		objSetDir(objIndex, 3)
	end}
	dialog"[SETZER]: W…who're YOU?\nYou're not Maria!"
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 1)
	end}
	sleep(1/4)
	objScript{objIndex=6, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	dialog"[CELES]: [SETZER], we need your help. We have to go to Vector. We need this ship to get there."
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	dialog"[SETZER]: Look, if you're not Maria, I don't want you aboard."
	sleep(1/2)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=6, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	dialog"[CELES]: Wait! [PAUSE]\nWe were told your ship is the finest vessel in the world."
	objScript{objIndex=6, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 2)
	end}
	dialog"[LOCKE]: And that you were the world's most notorious gambler…"
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 4)
		objMove(objIndex, 0, 1)
	end}
	sleep(6/4)
	objScript{objIndex=51, cb=|objIndex|do
		sleep(2/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 1)
	end}
	sleep(6/4)
	setCharSwitchFlags(0xde)
	charSwitch{
		{4, ||do
			objScript{objIndex=4, cb=|objIndex|do
				objAction(objIndex, 33, false)
				sleep(2/15)
				objSetDir(objIndex, 0)
			end}
			dialog"[EDGAR]: I'm the King of Figaro. If you cooperate, you'll be well rewarded…"
			objWaitFor(4)
		end},
		{5, ||do
			objScript{objIndex=5, cb=|objIndex|do
				objAction(objIndex, 33, false)
				sleep(2/15)
				objSetDir(objIndex, 0)
			end}
			dialog"[SABIN]: My brother's the King of Figaro. Cooperate, and you'll be well rewarded!"
			objWaitFor(5)
		end},
	}
	if eventFlagGet(418) then
		sleep(1/4)
		objScript{objIndex=2, cb=|objIndex|do
			objAction(objIndex, 33, false)
			sleep(2/15)
			objSetDir(objIndex, 0)
		end}
		dialog"[CYAN]: I'm one of Doma's Knights. Please, help us."
	end
	sleep(1/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	sleep(6/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"[SETZER]: Come here."
	objScript{objIndex=6, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(2/15)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		sleep(18/15)
		objSetDir(objIndex, 3)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	dialog"[CELES]: Yeah… [PAUSE][CLEAR][SETZER]: Don't misunderstand me. I'm still not sure if I'm going to help you."
	sleep(5/4)
	fadeOutSong(128)
	fadeOut(8)
	waitForFade()
	eventFlagSet(1112, false)
	deleteObj(16)
	sleep(1)
	setScreenLocked(false)
	setMap{mapIndex=7, dir=0, pos={0x0c, 0x0a}, noFadeIn=true, useStartEvent=true, async=true}
	eventFlagSet(582, true)
	playSong(16)
	sleep(6/4)
	PartyHideAllExceptLeaderAndGiveUserControl()
	PartySetSolid()
	fadeIn(8)
end

return map
