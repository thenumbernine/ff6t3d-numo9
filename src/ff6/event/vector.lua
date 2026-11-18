local env = require 'ff6.event-env'
setfenv(1, env)

local M = {}
-- vector common

local commonEvents = require 'ff6.event.common'
local RestoreParty = commonEvents!.RestoreParty
local _0acb25 = commonEvents!._0acb25

-- used in a few vector maps for talking to soldiers
-- in map244, map250, etc
--_0c88bf
M.BanquetTalkCounter=||do
	for i=0,23 do
		local flag = i == 0 and 335 or 511 + i
		if not eventFlagGet(flag) then
			eventFlagSet(flag, true)
			eventVars[0] += 1
			dialog("         "
				..(i == 0 and '1 person' or (i+1)..' people')
				.."[END]", {hideBG=true})
			return
		end
	end
end

-- called by _0c8f0b (below) and _0c8f53 (below)
local _0c8f62=||do
	dialog"GESTAHL: I'll have my finest warrior accompany us!\nGeneral Leo!"
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	createObj(17)
	objSetVisible(17, true)
	sortObjects()
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 3)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 4)
	end}
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(7/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"LEO: I'm General Leo\nNice to meet you."
	setCharSwitchFlags(0xde)
	if eventFlagGet(421) then
		sleep(1)
		dialog("[SABIN]: Didn't I see you at Doma?\n…I'm SURE I did…\nSo that was General Leo…", {bottomOfScreen=true})
	end
	--_0c8fb5
	setCharSwitchFlags(0xde)
	if eventFlagGet(418) then
		sleep(6/4)
		dialog"LEO: You! You're [CYAN], liege to the king of Doma!\nPlease forgive me for not being there to stop Kefka…[CLEAR][CYAN]: ……\nThat wasn't your fault."
	end
	--_0c8fc1
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 5)
		objMove(objIndex, 2, 5)
		objSetDir(objIndex, 1)
	end}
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
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	dialog"LEO: I'll be waiting for you in Albrook."
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
	end}
	objSetVisible(17, false)
	sortObjects()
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
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"GESTAHL: We must find the Espers and come to terms with them! You are our last hope!"
	sleep(1)
	fadeOut(4)
	waitForFade()
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 5)
	end}
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	sortObjects()
	objSetVisible(16, false)
	objSetVisible(18, false)
	objSetVisible(19, false)
	objSetVisible(20, false)
	objSetVisible(21, false)
	objSetVisible(22, false)
	sortObjects()
	setCharSwitchFlags(0xe1)
	if eventFlagGet(427) then
		createObj(11)
		sortObjects()
		objScript{objIndex=11, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objSetPos(objIndex, 77, 23)
			objSetDir(objIndex, 1)
		end}
		objSetVisible(11, true)
		objUnequipAll(11)
	end
	--_0c9042
	setCharSwitchFlags(0xe1)
	if eventFlagGet(426) then
		createObj(10)
		sortObjects()
		objScript{objIndex=10, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objSetPos(objIndex, 77, 21)
			objSetDir(objIndex, 1)
		end}
		objSetVisible(10, true)
		objUnequipAll(10)
	end
	--_0c9058
	eventFlagSet(752, true)		-- charAvail_terra
	eventFlagSet(753, true)		-- charAvail_locke
	eventFlagSet(754, true)		-- charAvail_cyan
	eventFlagSet(756, true)		-- charAvail_edgar
	eventFlagSet(757, true)		-- charAvail_sabin
	eventFlagSet(761, true)		-- charAvail_setzer
	eventFlagSet(758, false)	-- charAvail_celes
	eventFlagSet(755, false)	-- charAvail_shadow
	eventFlagSet(759, false)	-- charAvail_strago
	eventFlagSet(760, false)	-- charAvail_relm
	objSetFullHPMP(1)
	objSetFullHPMP(0)
	createObj(0)
	createObj(1)
	createObj(4)
	createObj(5)
	createObj(2)
	createObj(9)
	sortObjects()
	objUnequipAll(2)
	objUnequipAll(4)
	objUnequipAll(5)
	objUnequipAll(9)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetPos(objIndex, 81, 23)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetPos(objIndex, 79, 22)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetPos(objIndex, 79, 23)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetPos(objIndex, 80, 25)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=9, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetPos(objIndex, 80, 21)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetPos(objIndex, 78, 24)
		objSetDir(objIndex, 1)
	end}
	objSetVisible(0, true)
	objSetVisible(1, true)
	objSetVisible(4, true)
	objSetVisible(5, true)
	objSetVisible(2, true)
	objSetVisible(9, true)
	fadeIn(8)
	waitForFade()
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[LOCKE]: If [TERRA] goes, I'll go."
	sleep(1/2)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog"[TERRA]: [LOCKE]…\nThank you…"
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"[LOCKE]: The rest of you wait here. I smell a rat…"
	sleep(1/2)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(4/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog"[EDGAR]: Agreed…\nIt's hard to trust the Emperor just like that…"
	sleep(1/2)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	sleep(1/2)
	dialog"[CYAN]: We'll stay here and investigate."
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[LOCKE]: Please do.\nLeave no stone unturned!"
	objScript{objIndex=9, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"[EDGAR]: Right.\nAnd you be careful!"
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(4/15)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	fadeOut(8)
	waitForFade()
	_0acb25()
	charSetParty(0, 1)
	charSetParty(4, 0)
	charSetParty(5, 0)
	charSetParty(2, 0)
	charSetParty(6, 0)
	charSetParty(9, 0)
	charSetParty(3, 0)
	sortObjects()
	setCharSwitchFlags(0xe1)
	if eventFlagGet(427) then
		charSetParty(11, 0)
		objSetVisible(11, false)
		deleteObj(11)
		sortObjects()
	end
	--_0c9154:
	setCharSwitchFlags(0xe1)
	if eventFlagGet(426) then
		charSetParty(10, 0)
		objSetVisible(10, false)
		deleteObj(10)
		sortObjects()
	end
	--_0c9163
	charSetParty(1, 1)
	sortObjects()
	deleteObj(4)
	deleteObj(5)
	deleteObj(2)
	deleteObj(9)
	sortObjects()
	objSetVisible(0, false)
	objSetVisible(1, false)
	objSetVisible(4, false)
	objSetVisible(5, false)
	objSetVisible(2, false)
	objSetVisible(9, false)
	updateParty()
	RestoreParty()
	eventFlagSet(1580, false)
	eventFlagSet(1588, false)
	eventFlagSet(1590, true)
	eventFlagSet(1596, true)
	eventFlagSet(1614, false)
	setCharSwitchFlags(0xe1)
	if eventFlagGet(427) then
		eventFlagSet(1591, true)
		charSetParty(11, 0)
		objSetVisible(11, false)
		deleteObj(11)
		sortObjects()
	end
	--_0c919c
	setCharSwitchFlags(0xe1)
	if eventFlagGet(426) then
		eventFlagSet(1592, true)
	end
	--_0c91a5
	eventFlagSet(125, true)
	eventFlagSet(460, false)
	eventFlagSet(700, false)
	eventFlagSet(1300, false)
	eventFlagSet(1301, true)
	eventFlagSet(1628, false)
	eventFlagSet(1629, true)
	eventFlagSet(1633, false)
	eventFlagSet(1635, false)
	setMap{mapIndex=251, dir=2, pos={0x50, 0x19}, useStartEvent=true, async=true}
	setScreenLocked(false)
	setUserControl(true)
end

-- called by _0c8f0b
-- calls itself and _0c8f62
local _0c8f53
_0c8f53=||do
	dialog"GESTAHL: We cannot simply ignore the Espers!![CLEAR]Please…come with me!\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		assert(_0c8f62),
		assert(_0c8f53)
	)
end

-- called by IsThereAnythingElse (below)
-- calls _0c8f62 (above) and _0c8f53 (above)
local _0c8f0b=||do
	sleep(1)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	dialog"GESTAHL: After they devastated my Empire, the Espers headed northward, toward Crescent Island.[CLEAR]They must be found…!\nWe must tell them we're no longer their enemy.[CLEAR]After all that I have put them through, it is up to me to set things right.[CLEAR]That is why… [PAUSE]\nI need to borrow [TERRA]'s power."
	sleep(1/2)
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"Only [TERRA] can bridge the gap between Esper and human."
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	dialog"GESTAHL: We must make for Crescent Island aboard the freighter from Albrook.[CLEAR]Will you accompany me?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			eventVars[0] += 3
			return _0c8f62()
		end,
		assert(_0c8f53)
	)
end -- return

-- called by map251_touch0 and _0c8def
-- (banquet's "yes take a break")
-- calls _0c8f0b (above)
--_0c8ece
M.IsThereAnythingElse=||do
	sleep(1/2)
	dialog"GESTAHL: Is there anything you wish to hear me say?"
	sleep(1/2)
	dialog"[PROMPT] That all you really want\n[TAB 5]is peace.\n[PROMPT] That your war's truly over.\n[PROMPT] That you're sorry…[END]"
	return callForDialogResult(
		||do
			dialog"GESTAHL: I understand.\nMy only dream in life is…peace! Now I must ask for a favor…"
			eventVars[0] += 3
			if not eventFlagGet(559) then _0c8f0b() end
		end,
		||do
			dialog"GESTAHL: I understand.\nI've ordered this war to be over! Now I must ask for a favor…"
			eventVars[0] += 5
			if not eventFlagGet(559) then _0c8f0b() end
		end,
		||do
			dialog"GESTAHL: I understand.\nI'm truly sorry for what I've done! Now I must ask for a favor…"
			eventVars[0] += 1
			if not eventFlagGet(559) then _0c8f0b() end
		end
	)
end

return M
