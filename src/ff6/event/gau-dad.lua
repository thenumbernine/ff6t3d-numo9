local env = require 'ff6.event-env'
setfenv(1, env)

local M = {}
-- general functions for Gau's dad's house
-- (map116 & map131)

local commonEvents = require 'ff6.event.common'
local _0b0e1c = commonEvents!._0b0e1c
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local CountParty = commonEvents!.CountParty

-- called by GauMakeOver only:
local _0b6288=||do
	deleteObj(17)
	deleteObj(18)
	deleteObj(19)
	deleteObj(20)
	deleteObj(21)
	deleteObj(22)
	deleteObj(23)
	deleteObj(24)
	deleteObj(25)
	sortObjects()
	objSetVisible(17, false)
	objSetVisible(18, false)
	objSetVisible(19, false)
	objSetVisible(20, false)
	objSetVisible(21, false)
	objSetVisible(22, false)
	objSetVisible(23, false)
	objSetVisible(24, false)
	objSetVisible(25, false)
end

-- called by GauMakeOver only:
local _0b39b5=||do
	objSetVisible(49, true)
	objSetVisible(50, true)
	objSetVisible(51, true)
	objSetVisible(52, true)
end

-- gau makeover scene
-- called by map116_npc0 and map131_touch0
--_0b65cc
M.GauMakeOver=||do
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(3/15)
		objSetDir(objIndex, 0)
	end}
	dialog"[SABIN]: Just a minute.\nWe can't just go there with you looking like this.[CLEAR][SABIN]: I know!\nLet's go to Jidoor and give you a make-over!"
	fadeOut()
	waitForFade()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	PartySetSolid()

	--_0b5faf
	setMap{mapIndex=206, dir=2, pos={0x13, 0x28}, noFadeIn=true, useStartEvent=true, async=true}
	playSong(21)
	SetPartyForCharFlag()
	partySetChars(11, 5, 255, 255)
	_0b39b5()
	objScript{objIndex=50, cb=|objIndex|do
		objSetPos(objIndex, 19, 42)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetPos(objIndex, 18, 40)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetPos(objIndex, 20, 40)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(8/15)
	end}

	--_0b62b3
	setCharSwitchFlags(0xde)
	if not eventFlagGet(416) then
		createObj(18)
		sortObjects()
		objSetVisible(18, true)
	end
	if not eventFlagGet(417) then
		createObj(19)
		sortObjects()
		objSetVisible(19, true)
	end
	if not eventFlagGet(418) then
		createObj(20)
		sortObjects()
		objSetVisible(20, true)
	end
	if not eventFlagGet(419) then
		createObj(21)
		sortObjects()
		objSetVisible(21, true)
	end
	if not eventFlagGet(420) then
		createObj(22)
		sortObjects()
		objSetVisible(22, true)
	end
	if not eventFlagGet(422) then
		createObj(23)
		sortObjects()
		objSetVisible(23, true)
	end
	if not eventFlagGet(423) then
		createObj(24)
		sortObjects()
		objSetVisible(24, true)
	end
	if not eventFlagGet(424) then
		createObj(25)
		sortObjects()
		objSetVisible(25, true)
	end
	if not eventFlagGet(425) then
		createObj(26)
		sortObjects()
		objSetVisible(26, true)
	end
	setCharSwitchFlags(0xe1)
	if not eventFlagGet(416) then
		deleteObj(18)
		sortObjects()
		objSetVisible(18, false)
	end
	if not eventFlagGet(417) then
		deleteObj(19)
		sortObjects()
		objSetVisible(19, false)
	end
	if not eventFlagGet(418) then
		deleteObj(20)
		sortObjects()
		objSetVisible(20, false)
	end
	if not eventFlagGet(419) then
		deleteObj(21)
		sortObjects()
		objSetVisible(21, false)
	end
	if not eventFlagGet(420) then
		deleteObj(22)
		sortObjects()
		objSetVisible(22, false)
	end
	if not eventFlagGet(422) then
		deleteObj(23)
		sortObjects()
		objSetVisible(23, false)
	end
	if not eventFlagGet(423) then
		deleteObj(24)
		sortObjects()
		objSetVisible(24, false)
	end
	if not eventFlagGet(424) then
		deleteObj(25)
		sortObjects()
		objSetVisible(25, false)
	end
	if not eventFlagGet(425) then
		deleteObj(26)
		sortObjects()
		objSetVisible(26, false)
	end

	fadeIn()
	waitForFade()
	for i=1,3 do
		objScript{objIndex=11, block=true, cb=|objIndex|do
			objAction(objIndex, 36, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
		end}
		playSound(147)
		sleep(8/60)
	end
	sleep(1)
	for i=1,4 do
		objScript{objIndex=11, block=true, cb=|objIndex|do
			objAction(objIndex, 37, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
		end}
		playSound(147)
		sleep(8/60)
	end
	sleep(6/4)
	for i=1,2 do
		objScript{objIndex=11, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
			sleep(1/15)
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	playSound(219)
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		objAction(objIndex, 8, false)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objAction(objIndex, 27, false)
		sleep(2/15)
		objSetDir(objIndex, 0)
		sleep(1/15)
		objAction(objIndex, 27, false)
	end}
	dialog"[SABIN]: No, [GAU]!\nDon't eat with your fingers!"
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(12/15)
	end}
	objScript{objIndex=11, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(6/15)
		objSetDir(objIndex, 2)
	end}
	dialog"[GAU]: Yaoooo…"
	objScript{objIndex=50, cb=|objIndex|do
		objAction(objIndex, 23, false)
		sleep(2/15)
		objSetDir(objIndex, 0)
		sleep(2/15)
		objAction(objIndex, 23, false)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	dialog"[SABIN]: Don't say “Yaoooo” when you mean “Yes!”"
	objScript{objIndex=11, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(3/15)
		objAction(objIndex, 25, false)
	end}
	dialog"[GAU]: Ho!"
	objScript{objIndex=50, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	dialog"[SABIN]: ……"
	fadeOut()
	waitForFade()
	eventFlagSet(460, true)
	PartyHideAllExceptLeaderAndGiveUserControl()
	_0b6288()

	--_0b606b
	setMap{mapIndex=201, dir=2, pos={0x22, 0x10}, noFadeIn=true, async=true}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 36, 17)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		repeat
			repeat
				objMove(objIndex, 1, 1)
				sleep(1/15)
				objMove(objIndex, 1, 1)
				sleep(2/15)
				objMove(objIndex, 3, 1)
				sleep(1/15)
				objMove(objIndex, 3, 1)
				sleep(2/15)
			until math.random() < .5
			objSetDir(objIndex, 0)
			sleep(16/15)
			objSetDir(objIndex, 3)
			sleep(3/15)
			objSetDir(objIndex, 1)
			sleep(3/15)
			objSetDir(objIndex, 0)
			sleep(4/15)
		until false
	end}
	SetPartyForCharFlag()
	partySetChars(11, 5, 255, 255)
	_0b39b5()
	setCharSwitchFlags(0xde)
	if eventFlagGet(417) and eventFlagGet(420) then
		partySetChars(11, 5, 1, 4)
	end
	objScript{objIndex=52, cb=|objIndex|do
		objSetPos(objIndex, 35, 18)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetPos(objIndex, 33, 18)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objSetPos(objIndex, 34, 17)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetPos(objIndex, 34, 18)
		objAction(objIndex, 32, false)
		sleep(8/15)
	end}

	--_0b637c
	setCharSwitchFlags(0xde)
	if not eventFlagGet(416) then
		createObj(17)
		sortObjects()
		objSetVisible(17, true)
	end
	if not eventFlagGet(417) then
		createObj(18)
		sortObjects()
		objSetVisible(18, true)
	end
	if not eventFlagGet(418) then
		createObj(19)
		sortObjects()
		objSetVisible(19, true)
	end
	if not eventFlagGet(419) then
		createObj(20)
		sortObjects()
		objSetVisible(20, true)
	end
	if not eventFlagGet(420) then
		createObj(21)
		sortObjects()
		objSetVisible(21, true)
	end
	if not eventFlagGet(422) then
		createObj(22)
		sortObjects()
		objSetVisible(22, true)
	end
	if not eventFlagGet(423) then
		createObj(23)
		sortObjects()
		objSetVisible(23, true)
	end
	if not eventFlagGet(424) then
		createObj(24)
		sortObjects()
		objSetVisible(24, true)
	end
	if not eventFlagGet(425) then
		createObj(25)
		sortObjects()
		objSetVisible(25, true)
	end
	setCharSwitchFlags(0xe1)
	if not eventFlagGet(416) then
		deleteObj(17)
		sortObjects()
		objSetVisible(17, false)
	end
	if not eventFlagGet(417) then
		deleteObj(18)
		sortObjects()
		objSetVisible(18, false)
	end
	if not eventFlagGet(418) then
		deleteObj(19)
		sortObjects()
		objSetVisible(19, false)
	end
	if not eventFlagGet(419) then
		deleteObj(20)
		sortObjects()
		objSetVisible(20, false)
	end
	if not eventFlagGet(420) then
		deleteObj(21)
		sortObjects()
		objSetVisible(21, false)
	end
	if not eventFlagGet(422) then
		deleteObj(22)
		sortObjects()
		objSetVisible(22, false)
	end
	if not eventFlagGet(423) then
		deleteObj(23)
		sortObjects()
		objSetVisible(23, false)
	end
	if not eventFlagGet(424) then
		deleteObj(24)
		sortObjects()
		objSetVisible(24, false)
	end
	if not eventFlagGet(425) then
		deleteObj(25)
		sortObjects()
		objSetVisible(25, false)
	end

	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 2)
	end}
	fadeIn()
	waitForFade()
	setCharSwitchFlags(0xe1)
	if eventFlagGet(416) then
		objScript{objIndex=17, cb=|objIndex|do
			objAction(objIndex, 33, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=5, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=11, cb=|objIndex|do
			sleep(4/15)
			objSetDir(objIndex, 3)
		end}
		dialog"[TERRA]: How do you like these?\nWait! What about those?[CLEAR]Hm…oh well…"
		objWaitFor(11)
		objScript{objIndex=17, cb=|objIndex|do
			objAction(objIndex, 31, false)
			sleep(1/15)
			objSetDir(objIndex, 2)
			objAction(objIndex, 31, false)
			sleep(1/15)
			objAction(objIndex, 24, false)
		end}
		objScript{objIndex=5, cb=|objIndex|do
			objAction(objIndex, 31, false)
			sleep(3/15)
			objAction(objIndex, 9, false)
		end}
		playSound(195)
		dialog"[TERRA]: Did you say something?\n“N…no! Nothing…\n…Uh huh…”"
		objScript{objIndex=5, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=17, cb=|objIndex|do
			objAction(objIndex, 33, false)
		end}
		sleep(1/2)
	end
	setCharSwitchFlags(0xe1)
	if eventFlagGet(422) then
		objScript{objIndex=22, cb=|objIndex|do
			objAction(objIndex, 33, false)
			sleep(2/15)
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=5, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
		objScript{objIndex=11, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		dialog"[CELES]: Which is it gonna be? Oh! This is nice…but…\nDo you think it becomes [GAU]?[CLEAR]Well…"
		objScript{objIndex=50, cb=|objIndex|do
			objAction(objIndex, 33, false)
			sleep(1/15)
			objSetDir(objIndex, 0)
		end}
		sleep(3/4)
		objScript{objIndex=22, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objAction(objIndex, 31, false)
			sleep(1/15)
			objSetDir(objIndex, 2)
			objAction(objIndex, 31, false)
			sleep(1/15)
			objAction(objIndex, 24, false)
		end}
		objScript{objIndex=5, cb=|objIndex|do
			objAction(objIndex, 31, false)
			sleep(3/15)
			objAction(objIndex, 9, false)
			sleep(2/15)
		end}
		dialog"[CELES]: What?!\n“…Nothing…”"
		objWaitFor(5)
		objScript{objIndex=5, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=22, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		sleep(1/2)
	end
	setCharSwitchFlags(0xde)
	if not eventFlagGet(418) then
		setCharSwitchFlags(0xe1)
		if eventFlagGet(418) then
			objScript{objIndex=19, cb=|objIndex|do
				objAction(objIndex, 9, false)
				sleep(2/15)
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=11, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			dialog"[CYAN]: What a jaunty hat!\n“Not at…”"
			objScript{objIndex=50, cb=|objIndex|do
				objAction(objIndex, 33, false)
				sleep(1/15)
				objSetDir(objIndex, 0)
			end}
			sleep(3/4)
			objScript{objIndex=19, cb=|objIndex|do
				objAction(objIndex, 31, false)
				sleep(1/15)
				objSetDir(objIndex, 2)
				objAction(objIndex, 31, false)
				sleep(1/15)
				objAction(objIndex, 24, false)
			end}
			dialog"[CYAN]: Wait a minute!\nWhere's the hat?\n“……”"
			objScript{objIndex=19, block=true, cb=|objIndex|do
				objSetDir(objIndex, 3)
				sleep(4/15)
				objAction(objIndex, 9, false)
			end}
			objScript{objIndex=5, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
			sleep(3/4)
		end
	end
	objSetVisible(11, false)
	createObj(26)
	sortObjects()
	objSetVisible(26, true)
	objScript{objIndex=5, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog"[SABIN]: This is it!\nMe go to funeral?\n[SABIN]: Perfect!\nFunctional yet sporty! Done![CLEAR]“I don't think…”"
	sleep(3/4)
	setCharSwitchFlags(0xde)
	if not eventFlagGet(425) then
		setCharSwitchFlags(0xe1)
		if eventFlagGet(425) then
			objScript{objIndex=25, cb=|objIndex|do
				objAction(objIndex, 34, true)
				sleep(3/15)
				objSetDir(objIndex, 1)
			end}
			dialog"[SETZER]: Phew!\nCompletely lacking in fashion…[CLEAR][SETZER]: Excuse me, sir.\nCould you order some clothes like the ones I'm wearing?[CLEAR]Impossible!\n[SETZER]! How dare you think of sticking him in that kinda getup?!"
			objWaitFor(25)
			sleep(3/4)
		end
	end
	setCharSwitchFlags(0xde)
	if eventFlagGet(417) and eventFlagGet(420) then
		objSetVisible(26, false)
		deleteObj(26)
		sortObjects()
		objSetSprite(11, 32)
		objSetVisible(11, true)
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
			sleep(4/15)
			objSetDir(objIndex, 2)
		end}
		sleep(1/2)
		playSound(220)
		objScript{objIndex=11, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
			sleep(4/15)
			objSetDir(objIndex, 1)
			sleep(4/15)
			objSetDir(objIndex, 2)
		end}
		playSound(220)
		objScript{objIndex=5, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 34, false)
			sleep(3/15)
			objSetDir(objIndex, 3)
		end}
		dialog"[EDGAR]: I got it!\nA tuxedo, silk hat…and…\n…a rose in his teeth!"
		objScript{objIndex=5, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=1, cb=|objIndex|do
			objAction(objIndex, 36, false)
			sleep(2/15)
			objAction(objIndex, 37, false)
			sleep(2/15)
			objAction(objIndex, 36, false)
			sleep(2/15)
			objAction(objIndex, 37, false)
		end}
		dialog"[LOCKE]: I think that's overdoing it just a bit…\nHe should have a bandana on his head!"
		objWaitFor(1)
		objSetVisible(11, false)
		createObj(27)
		sortObjects()
		objSetVisible(27, true)
		sleep(1)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
			sleep(2/15)
			objAction(objIndex, 30, false)
			sleep(4/15)
			objSetDir(objIndex, 3)
		end}
		dialog"[EDGAR]: What's so great about a bandana? Most of the time I see 'em tied around dogs at the beach!"
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(2/15)
			objAction(objIndex, 31, false)
			sleep(1/15)
			objAction(objIndex, 24, false)
		end}
		playSound(195)
		dialog"[LOCKE]: HEY!\nWhat do you mean by that?"
		sleep(1/2)
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 1)
		end}
		objScript{objIndex=4, cb=|objIndex|do
			objAction(objIndex, 31, false)
		end}
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 2)
			sleep(2/15)
			objAction(objIndex, 27, false)
			objDisableAnimation(objIndex)
			objJump(objIndex)
			objEnableAnimation(objIndex)
		end}
		fadeOut()
		playSound(51)
		sleep(1/4)
		for i=1,2 do
			playSound(120)
			sleep(1/4)
			playSound(148)
			sleep(1/2)
		end
		for i=1,3 do
			playSound(51)
			sleep(8/60)
		end
		sleep(1/2)
		playSound(57)
		sleep(1)
		playSound(199)
		objSetVisible(27, false)
		deleteObj(27)
		sortObjects()
		if eventFlagGet(374) then
			--_0b6275
			fadeOut()
			waitForFade()
		end
	else
		--_0b6275
		fadeOut()
		waitForFade()
	end
	--_0b6277

	fadeOutSong(64)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
	end}
	setScreenLocked(false)
	PartyHideAllExceptLeaderAndGiveUserControl()
	_0b6288()

	eventFlagSet(460, false)
	setMap{mapIndex=131, dir=0, pos={0x07, 0x0c}, noFadeIn=true, async=true}
	objSetSprite(11, 32)
	SetPartyForCharFlag()
	partySetChars(11, 5, 255, 255)
	objScript{objIndex=11, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
		sleep(3/15)
	end}
	fadeIn()
	waitForFade()
	sleep(1/2)
	dialog"[SABIN]: Okay, [GAU]?\nNow, any father'd be glad to have a son like you!\n[GAU]: Hooo…"
	sleep(3/4)
	PartySetNotSolid()
	objScript{objIndex=51, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		sleep(2/15)
	end}
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	PartySetSolid()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 5)
	end}
	setMapLayer{layer=1, x=7, y=6, w=1, h=2, data={20, 35}, refresh=true}
	sleep(1/4)
	setMap{mapIndex=116, dir=0, pos={0x74, 0x0e}, noFadeIn=true}
	playSong(9)
	sleep(1/2)
	fadeIn()
	waitForFade()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		objMove(objIndex, 3, 1)
	end}
	SetPartyForCharFlag()
	partySetChars(5, 11, 255, 255)
	PartySetNotSolid()
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	setCharSwitchFlags(0xe1)
	if not eventFlagGet(417) and not eventFlagGet(598) then
		if eventFlagGet(474) then
			eventFlagSet(598, true)
			dialog("AGED MAN: The repairman,\nat last![CLEAR]“Uh, no.\nI was wondering if you knew anything about Emperor Gestahl's map…”[CLEAR]AGED MAN: Map…?! [PAUSE]\nEveryone's askin' 'bout that map![CLEAR]Pardon?![CLEAR]AGED MAN: Little while ago, some guy wearin' a bandana asked for the map.\nSo I told him![CLEAR]W…where is it?", {bottomOfScreen=true})
			dialog("AGED MAN: It's where the mountains form a star-shape![CLEAR]You should have just come out and asked me.\nNo need to be shy!", {bottomOfScreen=true})
			dialog("[SABIN]: Now, Sir… [PAUSE]\nAGED MAN: Oh! Yes!\nI'd like you to make those repairs on the double![CLEAR][SABIN]: Sir…\nYou…had a son, right?\nYou with me!?", {bottomOfScreen=true})
		end
		if not eventFlagGet(474) then
			--_0b66a1
			dialog("[SABIN]: Excuse me, Sir.\nAGED MAN: Who'n blazes 'r you? [PAUSE]\nOh! The repairman![CLEAR][SABIN]: Sir…\nYou…had a son, right?\nYou with me!?", {bottomOfScreen=true})
		end
		--_0b66a4
	else
		--_0b66a1
		dialog("[SABIN]: Excuse me, Sir.\nAGED MAN: Who'n blazes 'r you? [PAUSE]\nOh! The repairman![CLEAR][SABIN]: Sir…\nYou…had a son, right?\nYou with me!?", {bottomOfScreen=true})
	end
	dialog("AGED MAN: …son?\n[SABIN]: Right.\nThe truth is, he's alive!\nCome here, [GAU]!", {bottomOfScreen=true})
	objScript{objIndex=5, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(12/15)
		objSetDir(objIndex, 0)
	end}
	dialog("[GAU]: Fffatherrr…", {bottomOfScreen=true})
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(4/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	dialog("AGED MAN: What is this?!\nWhat's with this “son” business? I never had a son!", {bottomOfScreen=true})
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(6/4)

	--_0b5f92
	for i=1,5 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
		sleep(8/60)
	end

	dialog("AGED MAN: But now that you mention it, I once had a terrible dream. [PAUSE] In it, a demon-child was born![CLEAR]I grabbed the creature, and rushed off to the Veldt with it…\n[PAUSE]It was crying like crazy when I arrived on the Veldt.[CLEAR][SABIN]: But, Sir…!", {bottomOfScreen=true})
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog("AGED MAN: I left the child there… [PAUSE]\nAnd without looking back,\nI turned and started to run.[CLEAR][SABIN]: I'm trying to tell you…", {bottomOfScreen=true})
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	sleep(1)
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(12/15)
		objAction(objIndex, 32, false)
	end}
	dialog("AGED MAN: Suddenly the crying stopped. I turned around and saw a frightful monster…[CLEAR]Hideous! Still gives me the shakes.\n[SABIN]: I give up…", {bottomOfScreen=true})
	objWaitFor(5)
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog("AGED MAN: But you, young man, your parents must be proud of you! I still have dreams of that demon child…[CLEAR]Frightening…", {bottomOfScreen=true})
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=11, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=5, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	dialog("[SABIN]: Why! You old…\nHe's completely lost his mind!\n[GAU], I'm gonna clobber him!!", {bottomOfScreen=true})
	objWaitFor(5)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
	end}
	sleep(3/4)
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(6/4)
	dialog("[GAU]: Uwaooo…ooooo…", {bottomOfScreen=true})
	objWaitFor(11)
	sleep(3/4)
	objScript{objIndex=5, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	objSetVisible(11, false)
	sleep(1)
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		sleep(2/15)
		objMove(objIndex, 1, 1)
	end}
	charSetParty(11, 0)
	deleteObj(11)
	sortObjects()
	_0b0e1c()
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	eventFlagSet(460, true)
	eventFlagSet(1166, true)
	setMap{mapIndex=131, dir=2, pos={0x07, 0x07}}
	PartySetSolid()
	setUserControl(true)
	eventFlagSet(583, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	SetPartyForCharFlag()
	partySetChars(5, 255, 255, 255)
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objSetDir(objIndex, 2)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objSetDir(objIndex, 2)
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objSetDir(objIndex, 2)
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 2)
		objEnableAnimation(objIndex)
		sleep(4/15)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	sleep(1/2)
	objScript{objIndex=5, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	dialog"[SABIN]: I…I'm sorry…"
	sleep(1)
	CountParty()
	if eventFlagGet(418) then
		objScript{objIndex=50, cb=|objIndex|do
			objAction(objIndex, 35, true)
			sleep(12/15)
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=51, cb=|objIndex|do
			objAction(objIndex, 35, false)
			sleep(12/15)
			objSetDir(objIndex, 2)
		end}
	end
	sleep(6/4)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[GAU]: Fffatherrr…alive…\nH… [PAUSE]a… [PAUSE]p… [PAUSE]p… [PAUSE]y…"
	sleep(2)
	fadeOut(4)
	waitForFade()
	eventFlagSet(1166, false)
	objSetSprite(11, 11)
	createObj(11)
	sortObjects()
	charSetParty(11, 1)
	PartyHideAllExceptLeaderAndGiveUserControl()
	eventFlagSet(585, true)
	eventFlagSet(460, false)
	fadeOutSong(160)
	waitForSPC(3)
	setMap{mapIndex=511, dir=2, pos={0x00, 0x00}, async=true}
	endScript()
end

return M
