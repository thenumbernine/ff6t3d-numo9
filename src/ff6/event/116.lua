local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map116_ ----------------
-- Crazy Old Man's House: Interior

local commonEvents = require 'ff6.event.common'
local _0b0e1c = commonEvents!._0b0e1c
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

local GauMakeOver = require 'ff6.event.gau-dad'!.GauMakeOver

map.start=||do
	if eventFlagGet(438) then return end
	playSong(43)
	if not eventFlagGet(581) or eventFlagGet(583) then return end
	playSong(9)
end

map.touch[2]=||do
	if eventFlagGet(432) then return end
	if not eventFlagGet(164) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	setMap{mapIndex=131, dir=2, pos={0x07, 0x07}, useStartEvent=true}
end

-- only used by map.npc[0]
local _0b67fe=||do
	setCharSwitchFlags(0xe1)
	if not eventFlagGet(417) then
		if not eventFlagGet(598) then
			if eventFlagGet(474) then
				dialog("AGED MAN: The repairman,\nat last![CLEAR]“Uh, no.\nI was wondering if you knew anything about Emperor Gestahl's map…”[CLEAR]AGED MAN: Map…?! [PAUSE]\nEveryone's askin' 'bout that map![CLEAR]Pardon?![CLEAR]AGED MAN: Little while ago, some guy wearin' a bandana asked for the map.\nSo I told him![CLEAR]W…where is it?", {bottomOfScreen=true})
				dialog("AGED MAN: It's where the mountains form a star-shape![CLEAR]You should have just come out and asked me.\nNo need to be shy!", {bottomOfScreen=true})
				eventFlagSet(598, true)
			end
			--_0b6819
			dialog("AGED MAN: Eh?\nSay, is everything fixed yet?", {bottomOfScreen=true})
		else
			--_0b681d
			dialog("AGED MAN: Got it?!\nWhere the mountains form the shape of a star!", {bottomOfScreen=true})
			dialog("AGED MAN: Eh?\nSay, is everything fixed yet?", {bottomOfScreen=true})
		end
	else
		--_0b6824
		dialog("AGED MAN: Eh?\nSay, is everything fixed yet?", {bottomOfScreen=true})
	end
end

map.npc[0]=||do
	if eventFlagGet(164) then
		--_0b645b
		if not eventFlagGet(432) then return end
		if eventFlagGet(583) then
			return _0b67fe()
		end
		setCharSwitchFlags(0xde)
		if not eventFlagGet(421) and not eventFlagGet(427) then
			dialog"AGED MAN: Go, unless you're a repair person!"
			sleep(1)
			dialog"AGED MAN: Haven't seen any skilled repair people in ages…"
		--_0b6478
		elseif eventFlagGet(427) and not eventFlagGet(421) then
			dialog"AGED MAN: Go, unless you're a repair person!"
			dialog"[GAU]: W…what…?"
			dialog"AGED MAN: Haven't seen any skilled repair people in ages…"
		--_0b648a
		elseif eventFlagGet(421) and not eventFlagGet(427) then
			if eventFlagGet(587) then
				return _0b67fe()
			end
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 1)
			end}
			PartySetNotSolid()
			SetPartyForCharFlag()
			partySetChars(5, 255, 255, 255)
			objScript{objIndex=50, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 3, 1)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=51, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=52, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 2)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=5, block=true, cb=|objIndex|do
				sleep(6/15)
				objSetDir(objIndex, 0)
			end}
			dialog"AGED MAN: Oh, hello again!\nYep, you were tops!\n[SABIN]: That's why we.[CLEAR]AGED MAN: Quick!\nFix that chair!\nThen you can use it to reach the roof."
			objScript{objIndex=52, cb=|objIndex|do
				objMove(objIndex, 3, 2)
			end}
			objScript{objIndex=51, cb=|objIndex|do
				objMove(objIndex, 3, 1)
			end}
			objScript{objIndex=50, cb=|objIndex|do
				objMove(objIndex, 1, 1)
			end}
			objScript{objIndex=5, block=true, cb=|objIndex|do
				sleep(6/15)
			end}
			PartyHideAllExceptLeaderAndGiveUserControl()
			updateParty()
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 1, 1)
				objMove(objIndex, 2, 3)
			end}
			setMap{mapIndex=131, dir=2, pos={0x07, 0x07}}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 2, 3)
			end}
			SetPartyForCharFlag()
			objScript{objIndex=50, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objSetDir(objIndex, 1)
			end}
			objScript{objIndex=51, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMoveDiag(objIndex, 1)
				objSetDir(objIndex, 3)
			end}
			objScript{objIndex=52, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 2)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objSetDir(objIndex, 2)
				sleep(6/15)
			end}
			dialog"[SABIN]: You don't suppose.\nCan this be [GAU]'s father?"
			sleep(1)
			objScript{objIndex=50, cb=|objIndex|do
				objMoveDiag(objIndex, 0)
			end}
			objScript{objIndex=51, cb=|objIndex|do
				objMoveDiag(objIndex, 3)
			end}
			objScript{objIndex=52, cb=|objIndex|do
				objMove(objIndex, 0, 2)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				sleep(6/15)
			end}
			eventFlagSet(587, true)
			PartySetSolid()
			PartyHideAllExceptLeaderAndGiveUserControl()
		else
			--_0b6527
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 1)
			end}
			PartySetNotSolid()
			SetPartyForCharFlag()
			partySetChars(5, 11, 255, 255)
			objScript{objIndex=50, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 3, 1)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=51, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=52, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 2)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				sleep(6/15)
				objSetDir(objIndex, 0)
			end}
			dialog"AGED MAN: Oh, hello again!\nYep, you were tops!\n[SABIN]: That's why we.[CLEAR]AGED MAN: Quick!\nFix that chair!\nThen you can use it to reach the roof."
			objScript{objIndex=52, cb=|objIndex|do
				objMove(objIndex, 3, 2)
			end}
			objScript{objIndex=51, cb=|objIndex|do
				objMove(objIndex, 3, 1)
			end}
			objScript{objIndex=50, cb=|objIndex|do
				objMove(objIndex, 1, 1)
			end}
			objScript{objIndex=5, block=true, cb=|objIndex|do
				sleep(6/15)
			end}
			PartyHideAllExceptLeaderAndGiveUserControl()
			updateParty()
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 1, 1)
				objMove(objIndex, 2, 3)
			end}
			setMap{mapIndex=131, dir=2, pos={0x07, 0x07}}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 2, 3)
			end}
			SetPartyForCharFlag()
			objScript{objIndex=50, cb=|objIndex|do
				objMoveDiag(objIndex, 2)
				objSetDir(objIndex, 1)
			end}
			objScript{objIndex=51, cb=|objIndex|do
				objMoveDiag(objIndex, 1)
				objSetDir(objIndex, 3)
			end}
			objScript{objIndex=52, cb=|objIndex|do
				objMove(objIndex, 2, 2)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 2)
				sleep(6/15)
			end}
			dialog"[SABIN]: You don't suppose.\n[GAU], could this be your father?[CLEAR][GAU]: Uooo…"
			sleep(3/4)
			dialog"[SABIN]: Come on,\n[GAU].\nIt's true, right?\n[GAU]: …fffatherrr…?[CLEAR][SABIN]: Yes.\nThis is definitely your father.[CLEAR][GAU]: ……???\n…[GAU]'s…father?!\nOooogauooooo!"
			sleep(1/2)
			dialog"[SABIN]: Right!!\nLet's go tell your father the news![CLEAR]He needs to know you're his son!"
			sleep(1)
			eventFlagSet(581, true)
			if not eventFlagGet(374) then
				return GauMakeOver()
			end
		end
	else
		-- NOTICE 427 (charSwitch_gau) is duplicated
		for _,flag in ipairs{
			416,422,424,427,418,426,427,423
		} do
			setCharSwitchFlags(0xe2)
			if eventFlagGet(flag) then
				--_0b689c
				dialog("AGED MAN: You've come to fix the door!?", {bottomOfScreen=true})
				return
			end
		end

		if eventFlagGet(496) then
			--_0b68d2
			if not eventFlagGet(497) then
				dialog"AGED MAN: Got it!"
				dialog"AGED MAN: Lawnmower repairman, eh? Couldn't provide worse service! Grass's 25 feet high out back!"
				eventFlagSet(497, true)
				eventFlagSet(498, false)
			--_0b68e3
			elseif not eventFlagGet(498) then
				dialog"AGED MAN: No more lip, repairman! Fix that stove, on the double!!!"
				eventFlagSet(498, true)
				eventFlagSet(499, false)
			else
				--_0b68f1
				if eventFlagGet(499) then
					return map.npc[0]()
				else
					dialog"AGED MAN: Goodness! [PAUSE]\nThen you must be…"
					dialog"AGED MAN: You're here to fix my bed! It's squeakin' like all git-out!"
					eventFlagSet(499, true)
					eventFlagSet(496, false)
				end
			end
		elseif eventFlagGet(432) then
			--_0b68a0
			dialog"AGED MAN: Hey!!?"
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objDisableAnimation(objIndex)
				objMove(objIndex, 3, 1)
				objEnableAnimation(objIndex)
				objSetDir(objIndex, 1)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 2, 4)
				sleep(2/15)
				objSetDir(objIndex, 3)
				sleep(1/15)
				objSetDir(objIndex, 0)
			end}
			dialog"AGED MAN: You the clock maker? I been waitin' for ages!"
			objScript{objIndex=49, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
			dialog"Uh…no.\nI'm not the clock maker."
			objScript{objIndex=16, cb=|objIndex|do
				objMove(objIndex, 0, 4)
				sleep(1/15)
				objSetDir(objIndex, 3)
				sleep(1/15)
				objSetDir(objIndex, 2)
			end}
			dialog"AGED MAN: There it is, on the wall. Ain't been tickin' for 1, 5, shucks, maybe even 10 years!"
			eventFlagSet(496, true)
			eventFlagSet(497, false)
		else
			dialog"AGED MAN: Hey!!?"
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 2, 5)
				sleep(2/15)
				objSetDir(objIndex, 3)
				sleep(1/15)
				objSetDir(objIndex, 0)
			end}
			dialog"AGED MAN: You the clock maker? I been waitin' for ages!"
			objScript{objIndex=49, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
			dialog"Uh…no.\nI'm not the clock maker."
			objScript{objIndex=16, cb=|objIndex|do
				objMove(objIndex, 0, 5)
				sleep(1/15)
				objSetDir(objIndex, 3)
				sleep(1/15)
				objSetDir(objIndex, 2)
			end}
			dialog"AGED MAN: There it is, on the wall. Ain't been tickin' for 1, 5, shucks, maybe even 10 years!"
			eventFlagSet(496, true)
			eventFlagSet(497, false)
		end
	end
end

map.touch[0]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	setCharSwitchFlags(0xe2)

	local ret = (not eventFlagGet(421) and not eventFlagGet(419))
	or eventFlagGet(164)
	or eventFlagGet(34)

	--_0b6902
	playSound(247)
	flashScreenColor(32)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	dialog"Yaaaouch!!!!"

	if ret then return end

	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
		sleep(2/15)
		objSetDir(objIndex, 0)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	dialog"Phew!\nNo child could be this mischievious!"
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	dialog"AGED MAN: Child…?\nAin't no child 'round here!\nBolderdash![CLEAR]I'm ready for you to leave!\nGo on, git! I'm tossin' ya out onta the Veldt![CLEAR]???\nI'd rather take a stick in the eye than deal with that guy again…"
	eventFlagSet(34, true)
	setMap{mapIndex=115, dir=2, pos={0x07, 0x07}, useStartEvent=true}
end

map.touch[1]=||do
	if eventFlagGet(437) then return end
	dialog"Take a nap?\n[PROMPT] (Snooze)\n[PROMPT] (No thanks)"
	return callForDialogResult(
		||do
			eventFlagSet(460, true)
			fadeOutSong(96)
			fadeOut(8)
			waitForFade()
			sleep(4/4)
			objStatusAnd(49, 0x4008)
			objStatusAnd(50, 0x4008)
			objStatusAnd(51, 0x4008)
			objStatusAnd(52, 0x4008)
			objIncHP(49, math.huge)
			objIncHP(50, math.huge)
			objIncHP(51, math.huge)
			objIncHP(52, math.huge)
			objIncMP(49, math.huge)
			objIncMP(50, math.huge)
			objIncMP(51, math.huge)
			objIncMP(52, math.huge)
			playSong(184)
			waitForSPC(3)
			fadeInPrevSong(128)
			fadeIn(8)
			sleep(2)
			eventFlagSet(460, false)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objMove(objIndex, 1, 1)
			end}
			_0b0e1c()
			setUserControl(true)
		end,
		||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 1)
			end}
			_0b0e1c()
		end
	)
end

return map
