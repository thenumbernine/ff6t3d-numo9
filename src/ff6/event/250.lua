local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map250_ ----------------
-- Vector Indoors & Banquet

local commonEvents = require 'ff6.event.common'
local _0ac7f1 = commonEvents!._0ac7f1
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local Return = commonEvents!.Return

-- only called by map.npc[7], map.npc[8]
local _0c83de=||do
	if eventFlagGet(316) then return map.npc[3]() end
	dialog"Dinner preparations underway.\nOne moment, please."
end -- return

local _0c926e=||do
	sleep(1/2)
	dialog"Well…"
	sleep(1/2)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 7)
	end}
	objSetVisible(20, false)
	sortObjects()
	objSetSolid(20, true)
	eventVars[0] = 0
	eventFlagSet(568, true)
	setUserControl(true)
end

local _0c9269=||do
	dialog"Your behavior at the banquet was impeccable. Please take this as well![CLEAR]\n[TAB 5]Received “Charm Bangle.”[END]"
	giveItem(223)
	_0c926e()
end

local _0c9254=||do
	dialog"And this is from the Emperor himself…[CLEAR]\n[TAB 5]Received “Tintinabar.”[END]"
	giveItem(229)
	eventVarCmp(eventVars[0], 90)
	charSwitch{
		{2, _0c926e},
		{0, _0c9269},
		{1, _0c9269},
	}
end

local _0c923b=||do
	dialog"We hereby give you the right to take any weapons you desire from the Imperial base to the east, near the sealed gate."

	--_0b2566
	eventFlagSet(1117, false)

	eventFlagSet(632, true)
	eventVarCmp(eventVars[0], 77)
	charSwitch{
		{2, _0c926e},
		{0, _0c9254},
		{1, _0c9254},
	}
end

local _0c9223=||do
	dialog"In addition, our troops have also pulled out of Doma."
	eventFlagSet(1298, false)
	eventFlagSet(631, true)
	eventVarCmp(eventVars[0], 67)
	charSwitch{
		{2, _0c926e},
		{0, _0c923b},
		{1, _0c923b},
	}
end

local _0c8bb7=||do
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 42, false)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
	end}
	objScript{objIndex=50, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
	end}
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
	end}
	objScript{objIndex=52, block=true, cb=|objIndex|do
		objAction(objIndex, 27, false)
	end}
	sleep(2)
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
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
end

-- declared below
local _0c8d09, _0c8d7d

-- called by _0c8c99
local _0c8cf9=||do
	sleep(1)
	dialog"GESTAHL: With your permission, I'd like to talk about the Espers…"
	sleep(1/2)
	dialog"[PROMPT] One more question please!\n[PROMPT] Okay."
	return callForDialogResult(
		assert(_0c8d09),
		assert(_0c8d7d)
	)
end

local _0c8c99=||do
	dialog"GESTAHL: Kefka was lying.\nGeneral [CELES] realized the war was stupid before anyone else.[CLEAR]That's why she joined the returners. Any other questions for me?"
	sleep(3/4)
	dialog"[PROMPT] Why'd you start the war?\n[PROMPT] Why do you want peace now?\n[PROMPT] Why'd we have to talk to \n[TAB 6]your men?[END]"
	return callForDialogResult(
		||do
			dialog"GESTAHL: My desire for power got the best of me.\nNow I've come to my senses."
			eventFlagSet(564, true)
			eventVars[0] += 2
			if not eventFlagGet(560) then
				eventFlagSet(560, true)
				eventFlagSet(561, true)
			end
			if not eventFlagGet(559) then return _0c8cf9() end
		end,
		||do
			dialog"GESTAHL: I feel we need each other's help at this time…"
			eventFlagSet(565, true)
			eventVars[0] += 2
			if not eventFlagGet(560) then
				eventFlagSet(560, true)
				eventFlagSet(562, true)
			end
			if not eventFlagGet(559) then return _0c8cf9() end
		end,
		||do
			dialog"GESTAHL: Some of my men refuse to embrace peace. I felt they'd understand if they actually met you face to face."
			eventFlagSet(566, true)
			eventVars[0] += 2
			if not eventFlagGet(560) then
				eventFlagSet(560, true)
				eventFlagSet(563, true)
			end
			if not eventFlagGet(559) then return _0c8cf9() end
		end
	)
end

local _0c8c58=||do
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 44, false)
	end}
	sleep(1)
	dialog"GESTAHL: I'm so terribly sorry! Kefka's being severely punished, and we're cleaning up the poison."
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"GESTAHL: By the way…\nWith regard to General [CELES]…"
	sleep(3/4)
	dialog"[PROMPT] Was she an Imperial spy?\n[PROMPT] [CELES] is one of us!\n[PROMPT] We trust [CELES]!"
	return callForDialogResult(
		||do
			eventVars[0] += 1
			if not eventFlagGet(559) then return _0c8c99() end
		end,
		||do
			eventVars[0] += 5
			if not eventFlagGet(559) then return _0c8c99() end
		end,
		||do
			eventVars[0] += 3
			if not eventFlagGet(559) then return _0c8c99() end
		end
	)
end

local _0c8c16=||do
	sleep(1/2)
	dialog"GESTAHL: Hmm…\nWell, let's let him stew in his cell for a while. Then we'll decide what to do."
	sleep(1)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 44, false)
	end}
	sleep(6/4)
	dialog"GESTAHL: I truly apologize about the poisoning of Doma.\nNo one dreamed Kefka would use poison."
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[PROMPT] What's done is done…\n[PROMPT] That was inexcusable.\n[PROMPT] Apologize again!!"
	return callForDialogResult(
		||do
			eventVars[0] += 1
			if not eventFlagGet(559) then return _0c8c58() end
		end,
		||do
			eventVars[0] += 5
			if not eventFlagGet(559) then return _0c8c58() end
		end,
		||do
			eventVars[0] += 3
			if not eventFlagGet(559) then return _0c8c58() end
		end
	)
end

local _0c8be3=||do
	dialog"GESTAHL: As you know, Kefka's in jail for war crimes.\nWhat shall we do with him?"
	sleep(1/2)
	dialog"[PROMPT] Leave him in jail…\n[PROMPT] Pardon him…\n[PROMPT] Execute him…"
	return callForDialogResult(
		||do
			eventVars[0] += 5
			if not eventFlagGet(559) then return _0c8c16() end
		end,
		||do
			eventVars[0] += 1
			if not eventFlagGet(559) then return _0c8c16() end
		end,
		||do
			eventVars[0] += 3
			if not eventFlagGet(559) then return _0c8c16() end
		end
	)
end

local IsThereAnythingElse = require 'ff6.event.vector'!.IsThereAnythingElse

local _0c8def=||do
	sleep(1/2)
	dialog"GESTAHL: Right. Anyway, more than anything I want peace. That's my true dream. I want you to understand that!"
	sleep(1/2)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog"CID: You seem a bit tired.\nCare for a rest break?"
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	dialog"[PROMPT] Yes, let's take a break.\n[PROMPT] Let's keep talking."
	return callForDialogResult(
		||do
			objScript{objIndex=22, block=true, cb=|objIndex|do
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			PartySetNotSolid()
			objScript{objIndex=51, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 3, 2)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=50, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 2)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=52, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 3, 4)
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
				sleep(16/15)
			end}
			objSetVisible(50, false)
			objSetVisible(51, false)
			objSetVisible(52, false)
			sortObjects()
			updateParty()
			objScript{objIndex=48, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 5)
			end}
			sleep(1/2)
			setScreenLocked(false)
			setUserControl(true)
			PartySetSolid()
			eventFlagSet(437, true)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 2)
			end}
			setUserControl(true)
		end,
		||do
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objSetDir(objIndex, 2)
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
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			objScript{objIndex=22, block=true, cb=|objIndex|do
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 0)
			end}
			return IsThereAnythingElse()
		end
	)
end

-- called by _0c8d7d
local _0c8da3=||do
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 44, false)
		sleep(12/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"GESTAHL: After the Espers went on their rampage, I knew I couldn't go on with my war.[CLEAR]I asked myself why I had started it in the first place.\nBy the way…[CLEAR]About those questions you asked me…\nwhich did you ask first?"
	dialog"[PROMPT] Why'd you start the war?\n[PROMPT] Why do you want peace now?\n[PROMPT] Why'd we have to talk to \n[TAB 6]your men?[END]"
	return callForDialogResult(
		||do
			if not eventFlagGet(561) then return _0c8def() end
			eventVars[0] += 5
			if not eventFlagGet(559) then return _0c8def() end
		end,
		||do
			if not eventFlagGet(562) then return _0c8def() end
			eventVars[0] += 5
			if not eventFlagGet(559) then return _0c8def() end
		end,
		||do
			if not eventFlagGet(563) then return _0c8def() end
			eventVars[0] += 5
			if not eventFlagGet(559) then return _0c8def() end
		end
	)
end

-- declared above
-- called by _0c8cf9, _0c8d71
_0c8d7d=||do
	sleep(1/2)
	dialog"GESTAHL: My Empire's been decimated by the Espers that emerged from the sealed gate.[CLEAR]They're acting spiteful. Unless they're stopped, they'll rip the world asunder!"
	sleep(1/2)
	dialog"[PROMPT] Yes, the Espers have gone\n[TAB 5]too far.\n[PROMPT] But you unleashed their\n[TAB 5]power!![END]G"
	return callForDialogResult(
		||do
			eventVars[0] += 5
			if not eventFlagGet(559) then return _0c8da3() end
		end,
		||do
			eventVars[0] += 2
			if not eventFlagGet(559) then return _0c8da3() end
		end
	)
end

-- called by _0c8d09, _0c8d61
local _0c8d71=||do
	sleep(1/2)
	dialog"[PROMPT] One more question please!\n[PROMPT] Let's talk about Espers…"
	return callForDialogResult(
		assert(_0c8d09),
		assert(_0c8d7d)
	)
end

local _0c8d61=||do
	sleep(1/2)
	dialog"GESTAHL: I assure you, I have answered your questions truthfully."
	sleep(1/2)
	eventVars[0] -= 10
	if not eventFlagGet(559) then return _0c8d71() end
end


-- declared above
-- called by _0c8cf9, _0c8d71
_0c8d09=||do
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 42, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	dialog"[PROMPT] Why'd you start the war?\n[PROMPT] Why do you want peace now?\n[PROMPT] Why'd we have to talk to \n[TAB 6]your men?[END]"
	return callForDialogResult(
		||do
			if eventFlagGet(564) then return _0c8d61() end
			dialog"GESTAHL: My desire for power got the best of me.\nNow I've come to my senses."
			eventVars[0] += 2
			eventFlagSet(564, true)
			if not eventFlagGet(559) then return _0c8d71() end
		end,
		||do
			if eventFlagGet(565) then return _0c8d61() end
			dialog"GESTAHL: I feel we need each other's help at this time…"
			eventVars[0] += 2
			eventFlagSet(565, true)
			if not eventFlagGet(559) then return _0c8d71() end
		end,
		||do
			if eventFlagGet(566) then return _0c8d61() end
			dialog"GESTAHL: Some of my men refuse to embrace peace. I felt they'd understand if they actually met you face to face."
			eventVars[0] += 2
			eventFlagSet(566, true)
			if not eventFlagGet(559) then return _0c8d71() end
		end
	)
end

timerAddrs[0x0c8a96]=||do
	stopTimer(0)
	eventFlagSet(316, true)
	objSetScript(0, Return)
	objSetScript(1, Return)
	objSetScript(4, Return)
	objSetScript(5, Return)
	objSetScript(2, Return)
	objSetScript(11, Return)
	objSetScript(9, Return)
	setMap{mapIndex=5, dir=3, pos={0x08, 0x07}, noFadeIn=true}
	objSetVisible(49, false)
	sortObjects()
	fadeIn()
	waitForFade()
	dialog("\nThat evening, the banquet\nwith the Emperor took place.", {hideBG=true})
	sleep(1/2)
	eventFlagSet(1580, true)
	eventFlagSet(460, true)
	eventFlagSet(700, true)
	playSong(46)
	setMap{mapIndex=251, dir=0, pos={0x50, 0x19}, noFadeIn=true, useStartEvent=true}
	updateParty()
	fadeIn(4)
	waitForFade()
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"TROOPER: This way, please."
	objSetSolid(23, false)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 4)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 25, true)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	SetPartyForCharFlag()
	PartySetNotSolid()
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 3)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 6)
		sleep(6/15)
	end}
	objSetVisible(23, false)
	sortObjects()
	objSetSolid(23, true)
	PartySetSolid()
	sleep(1/2)
	setScreenLocked(true)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 3)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=50, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=52, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"CID: You can count me in as a Returner!"
	sleep(1/2)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=50, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 5)
	end}
	sleep(1)
	dialog"GESTAHL: Imagine!\nAll of us here together, sharing a meal! First we must have a toast!"
	sleep(1/2)
	dialog"[PROMPT] To the Empire…\n[PROMPT] To the Returners…\n[PROMPT] To our hometowns…"
	return callForDialogResult(
		||do
			dialog"GESTAHL: Well then…\nTo the Empire!"
			eventVars[0] += 2
			_0c8bb7()
			if not eventFlagGet(559) then return _0c8be3() end
		end,
		||do
			dialog"GESTAHL: Well then…\nTo the Returners!"
			eventVars[0] += 1
			_0c8bb7()
			if not eventFlagGet(559) then return _0c8be3() end
		end,
		||do
			dialog"GESTAHL: Well then…\nTo our hometowns!"
			eventVars[0] += 5
			_0c8bb7()
			if not eventFlagGet(559) then return _0c8be3() end
		end
	)
end

map.touch[4]=map.touch[5]:=map.touch[6]:=map.touch[7]:=||do
	if not eventFlagGet(436) or eventFlagGet(437) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objJump(objIndex)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 9, false)
	end}
	sleep(2)
	playSound(95)
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objJump(objIndex)
		objMove(objIndex, 2, 1)
	end}
	eventFlagSet(437, true)
end

map.start=||do
	if not eventFlagGet(314) or eventFlagGet(315) then return end
	if eventFlagGet(438) then return end
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(4/15)
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 7)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 1)
	end}
	setMapLayer{layer=1, x=22, y=29, w=3, h=2, data={8, 9, 10, 24, 25, 26}, refresh=true}
	eventFlagSet(315, true)
	eventFlagSet(1581, false)
end

map.npc[4]=map.npc[11]:=map.npc[12]:=||do
	dialog"Emperor Gestahl waits inside."
end

map.npc[7]=||do
	if eventFlagGet(124) then return _0c83de() end
	dialog"The power of the Espers…\nPhenomenal…"
end

map.npc[8]=||do
	if eventFlagGet(124) then return _0c83de() end
	dialog"Peace at last…"
end

map.touch[3]=||do
	if eventFlagGet(156) then return end
	if eventFlagGet(157) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 5)
	end}
	sleep(1)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objJump(objIndex)
		objMoveDiag(objIndex, 3)
		objAction(objIndex, 9, false)
	end}
	sleep(6/4)
	dialog("KEFKA: Grrr!\nHow DARE they put me in a place like this!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=26, cb=|objIndex|do
		repeat
			objAction(objIndex, 36, false)
			sleep(1/15)
			objAction(objIndex, 37, false)
			sleep(1/15)
		until false
	end}
	dialog("KEFKA: I don't believe this!", {bottomOfScreen=true})
	sleep(1/2)
	for i=1,3 do
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
			sleep(2/15)
		end}
		playSound(205)
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	for i=1,9 do
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
	end
	sleep(1)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objMove(objIndex, 0, 2)
	end}
	sleep(1)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,2 do
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 19, false)
		end}
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	sleep(1/2)
	dialog("KEFKA: What a bore.", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 6)
	end}
	setScreenLocked(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,2 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 19, false)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
end

map.touch[0]=||do
	if not eventFlagGet(436) or not eventFlagGet(432) or eventFlagGet(124) then return end
	PartySetNotSolid()
	objSetSolid(22, false)
	objSetSolid(21, false)
	dialog("GESTAHL: I've lost my will to fight…", {bottomOfScreen=true})
	sleep(1/2)
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 2)
	end}
	sleep(1/2)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 44, false)
	end}
	sleep(6/4)
	playSound(44)
	setMapLayer{layer=1, x=53, y=9, w=1, h=2, data={4, 20}, refresh=true}
	createObj(22)
	objSetVisible(22, true)
	sortObjects()
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 4)
	end}
	sortObjects()
	dialog("CID: The Emperor's had a change of heart…", {bottomOfScreen=true})
	SetPartyForCharFlag()
	PartySetNotSolid()
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
		sleep(6/15)
	end}
	dialog("Cid!!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	dialog("CID: The Espers came to save their friends. When they learned the others had perished, they went berserk,[CLEAR]and trashed the town…\nNever will I forget their shrieks of rage.", {bottomOfScreen=true})
	sleep(6/4)
	objScript{objIndex=23, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	dialog("SENTRY: We're hanging up our weapons and armor for good.", {bottomOfScreen=true})
	sleep(1)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	dialog("GESTAHL: The power of those Espers…\nI had no idea…[CLEAR]They'll shred the world…!\nWe must get them to understand that we are no longer at war.", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
	end}
	sleep(6/4)
	dialog("CID: No human's going to make them sit down and listen…", {bottomOfScreen=true})
	sleep(1)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 4)
	end}
	sleep(1/2)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog("GESTAHL: But for now my friends…\nLet us feast and rejoice!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	playSound(44)
	setMapLayer{layer=1, x=55, y=9, w=1, h=2, data={4, 20}, refresh=true}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	objSetVisible(21, false)
	sortObjects()
	playSound(44)
	setMapLayer{layer=1, x=55, y=9, w=1, h=2, data={5, 21}, refresh=true}
	sleep(1/2)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog("CID: There're some people here who'd prefer to keep fighting.[CLEAR]Please, before we dine, talk to as many soldiers as you can! Make them understand!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 4)
	end}
	objSetVisible(22, false)
	sortObjects()
	playSound(44)
	setMapLayer{layer=1, x=53, y=9, w=1, h=2, data={5, 21}, refresh=true}
	sleep(1/2)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 2)
	end}
	setScreenLocked(false)
	dialog"TROOPER: Please talk to as many soldiers as you can. You have 4 minutes until dinner."
	objScript{objIndex=50, cb=|objIndex|do
		objMoveDiag(objIndex, 3)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(8/15)
	end}
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	PartySetSolid()
	sleep(1/2)
	eventFlagSet(1582, false)
	eventFlagSet(1584, false)
	eventFlagSet(1588, true)
	PartySetSolid()
	eventFlagSet(124, true)
	eventVars[0] = 0
	startTimer{duration=14400, timerIndex=0, showInMenu=true, endsBattle=true, showInMap=true, cb=0x0c8a96}

	if not eventFlagGet(496) then
		objScript{objIndex=23, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 2)
		end}

		if eventFlagGet(497) then goto _0c85d5 end
		objScript{objIndex=24, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 2)
		end}
		setUserControl(true)
		objSetSolid(22, true)
		objSetSolid(21, true)
		setUserControl(true)
		return
	end
	--_0c85bc
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 1)
	end}
	eventFlagSet(496, false)

	if not eventFlagGet(497) then
		objScript{objIndex=24, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 2)
		end}
		setUserControl(true)
		objSetSolid(22, true)
		objSetSolid(21, true)
		setUserControl(true)
		return
	end
::_0c85d5::

	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 1)
	end}
	eventFlagSet(497, false)
	setUserControl(true)
	objSetSolid(22, true)
	objSetSolid(21, true)
	setUserControl(true)
end

map.touch[1]=||do
	if eventFlagGet(316) or eventFlagGet(496) then return end
	objSetSolid(23, false)
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=49, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 1, 1)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	objSetSolid(23, true)
	eventFlagSet(496, true)
end

map.touch[2]=||do
	if eventFlagGet(316) or eventFlagGet(497) then return end
	objSetSolid(24, false)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=49, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 3, 1)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	objSetSolid(24, true)
	eventFlagSet(497, true)
end

local BanquetTalkCounter = require 'ff6.event.vector'!.BanquetTalkCounter

map.npc[0]=||do
	dialog"The Espers that emerged from the gate are terrifying the Empire!"
	if eventFlagGet(535) or not eventFlagGet(124) or eventFlagGet(316) then return end
	BanquetTalkCounter()
	eventFlagSet(535, true)
end

map.npc[1]=||do
	dialog"We've lost our will to fight."
	if eventFlagGet(536) or not eventFlagGet(124) or eventFlagGet(316) then return end
	BanquetTalkCounter()
	eventFlagSet(536, true)
end

map.npc[2]=||do
	dialog"Kefka's been imprisoned for unspeakable war crimes.\nHe's on his last legs…"
	if eventFlagGet(537) or not eventFlagGet(124) or eventFlagGet(316) then return end
	BanquetTalkCounter()
	eventFlagSet(537, true)
end

map.npc[3]=||do
	dialog"The war's over…"
	if eventFlagGet(538) or not eventFlagGet(124) or eventFlagGet(316) then return end
	BanquetTalkCounter()
	eventFlagSet(538, true)
end

map.npc[9]=||do
	dialog"Kefka! Using poison…\nhow low can you get?!\nI've always hated you!"
	if eventFlagGet(543) or not eventFlagGet(124) or eventFlagGet(316) then return end
	BanquetTalkCounter()
	eventFlagSet(543, true)
end

map.npc[14]=||do
	dialog"I oppose peace!"
	if eventFlagGet(550) then return end
	eventBattle{eventBattleOptionsIndex=27, background=63}
	if not battleFlagGet(64) then
		flashScreenColor(32)
		if not eventFlagGet(559) then goto _0c87ed end
	end
--_0c87cf:
	if not battleFlagGet(69) then
		flashScreenColor(128)
		if not eventFlagGet(559) then goto _0c87ed end
	end
--_0c87dc:
	if not battleFlagGet(68) then
		flashScreenColor(64)
		if not eventFlagGet(559) then goto _0c87ed end
	end
--_0c87e9:
	eventVars[0] += 5
::_0c87ed::
	fadeIn()
	waitForFade()
	dialog"Some people fight harder after they're cast down!"
	BanquetTalkCounter()
	eventFlagSet(550, true)
end

map.npc[15]=||do
	dialog"The Empire'll never die!"
	if eventFlagGet(551) then return end
	BanquetTalkCounter()
	eventFlagSet(551, true)
end

map.npc[16]=||do
	dialog"You deserve a thrashing!"
	if eventFlagGet(552) then return end
	eventBattle{eventBattleOptionsIndex=27, background=63}
	if not battleFlagGet(64) then
		flashScreenColor(32)
		if not eventFlagGet(559) then goto _0c8840 end
	end
--_0c8822:
	if not battleFlagGet(69) then
		flashScreenColor(128)
		if not eventFlagGet(559) then goto _0c8840 end
	end
--_0c882f:
	if not battleFlagGet(68) then
		flashScreenColor(64)
		if not eventFlagGet(559) then goto _0c8840 end
	end
--_0c883c:
	eventVars[0] += 5
::_0c8840::
	fadeIn()
	waitForFade()
	dialog"You're strong…\nMaybe you really CAN defeat the Espers…"
	BanquetTalkCounter()
	eventFlagSet(552, true)
end

map.npc[17]=||do
	dialog"Espers…\nWho'd have dreamed they were that powerful…"
	if eventFlagGet(553) then return end
	BanquetTalkCounter()
	eventFlagSet(553, true)
end

map.npc[18]=||do
	dialog"We'll never knuckle under…"
	if eventFlagGet(554) then return end
	BanquetTalkCounter()
	eventFlagSet(554, true)
end

map.touch[8]=||do
	if not eventFlagGet(125) or eventFlagGet(568) then return end
	setCharSwitchFlags(0xe1)
	if eventFlagGet(427) then
		eventFlagSet(1591, true)
		charSetParty(11, 0)
		objSetVisible(11, false)
		deleteObj(11)
		sortObjects()
	end
	createObj(20)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetPos(objIndex, 23, 20)
		objSetDir(objIndex, 0)
	end}
	objSetVisible(20, true)
	sortObjects()
	objSetSolid(20, false)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 7)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"A message from the Emperor…\nBecause you were able to talk to so many soldiers, you are to be rewarded as follows."
	sleep(1/2)
	dialog"Imperial troops have withdrawn from South Figaro."
	_0ac7f1()
	eventFlagSet(630, true)
	eventVarCmp(eventVars[0], 50)
	charSwitch{
		{2, _0c926e},
		{0, _0c9223},
		{1, _0c9223},
	}
end

map.npc[19]=||do
	dialog"[EDGAR]: Albrook's a port to the south of the Empire.\nA Magitek Armor hauling ship plies the waters between……[CLEAR]……there and Crescent Island…\nWe'll penetrate the Imperial base. You deal with the Espers!"
	deleteObj(4)
	sortObjects()
	objSetVisible(4, false)
end

map.npc[20]=||do
	dialog"[CYAN]: Never will I be able to forgive Kefka…"
	deleteObj(2)
	sortObjects()
	objSetVisible(2, false)
end

return map
