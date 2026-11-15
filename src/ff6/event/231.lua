local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map231_ ----------------
-- Opera House: Theater (WoR)

local commonEvents = require 'ff6.event.common'
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl

local operaHouseEvents = require 'ff6.event.opera-house'
local _0af0fa = operaHouseEvents!._0af0fa
local _0af11f = operaHouseEvents!._0af11f
local _0ad0c2 = operaHouseEvents!._0ad0c2
local _0ad2ec = operaHouseEvents!._0ad2ec
local _0abe38 = operaHouseEvents!._0abe38
local _0aba0b = operaHouseEvents!._0aba0b

timerAddrs[0x0aba09]=||do
	fadeOut()
	waitForFade()
	return _0aba0b()
end

-- "You okay Maduin?" again...
map.npc[24] = require 'ff6.event.219'.npc![8]

map.npc[23] = operaHouseEvents!.TalkAboutDirtDragon

-- also map233_npc7, map234_npc7
map.npc[7]=||do
	dialog"[EDGAR]: Go right ahead."
end

-- also map233_npc8, map234_npc8
map.npc[8]=||do
	dialog"[SABIN]: Uh?\nWhy's everyone singing?"
end

-- also map233_npc9, map234_npc9
map.npc[9]=||do
	dialog"[CYAN]: Going somewhere?\nI'm going to relax!"
end

-- also map233_npc10, map234_npc10
map.npc[10]=||do
	dialog"[GAU]: Pretty song!"
end

-- also map233_npc17, map234_npc0
map.npc[17]=||do
	if not eventFlagGet(88) or eventFlagGet(272) then
		if not eventFlagGet(86) then
			dialog"[LOCKE]: I'm going to the dressing room."
		end
		if eventFlagGet(281) then
			dialog"IMPRESARIO: Your friend left.\nSaid he'd have fallen asleep in another 5 minutes…"
			eventFlagSet(281, false)
		end
		dialog"IMPRESARIO: Is everything okay?"
		return
	end
	--_0ab744
	fadeOutSong(48)
	dialog"IMPRESARIO: What!!!?"
	setScreenLocked(true)
	if not eventFlagGet(698) then
		playSong(68)
		sleep(13/4)
		objScript{objIndex=48, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 0, 8)
			objMove(objIndex, 0, 8)
			objMove(objIndex, 0, 8)
		end}
		createObj(21)
		objScript{objIndex=21, block=true, cb=|objIndex|do
			objSetPos(objIndex, 10, 16)
		end}
		objSetVisible(21, true)
		objScript{objIndex=21, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 3)
			objMove(objIndex, 2, 3)
			objMove(objIndex, 1, 3)
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=27, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=28, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=29, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=30, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=17, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=16, cb=|objIndex|do
			objMove(objIndex, 3, 2)
			objSetDir(objIndex, 2)
		end}
		dialog("“The survivors of the West attack!”\nRALSE: Impossible! [SLEEP 12][KEYPRESS][END]", {hideBG=true,bottomOfScreen=true})
		objScript{objIndex=27, cb=|objIndex|do
			objMove(objIndex, 3, 3)
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=28, cb=|objIndex|do
			objMoveDiag(objIndex, 9)
			objMove(objIndex, 3, 2)
			objSetDir(objIndex, 1)
		end}
		objScript{objIndex=29, cb=|objIndex|do
			objMove(objIndex, 1, 3)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=30, cb=|objIndex|do
			objMoveDiag(objIndex, 6)
			objMoveDiag(objIndex, 1)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=21, cb=|objIndex|do
			objMove(objIndex, 2, 2)
			objMove(objIndex, 3, 3)
			objSetDir(objIndex, 1)
		end}
		sleep(3/4)
		createObj(19)
		objScript{objIndex=19, block=true, cb=|objIndex|do
			objSetPos(objIndex, 10, 16)
		end}
		objSetVisible(19, true)
		objScript{objIndex=19, cb=|objIndex|do
			objMove(objIndex, 1, 3)
			objMoveDiag(objIndex, 1)
			objMove(objIndex, 2, 4)
			objSetDir(objIndex, 3)
		end}
		dialog("[TAB 7]Attack!! [SLEEP 12][KEYPRESS][END][TAB 7]", {async=true,hideBG=true,bottomOfScreen=true})
		objWaitFor(19)
		_0af0fa()
		sleep(16/4)
		createObj(20)
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objSetPos(objIndex, 22, 16)
		end}
		objSetVisible(20, true)
		objScript{objIndex=20, cb=|objIndex|do
			objMove(objIndex, 3, 3)
			objMove(objIndex, 2, 6)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 1)
		end}
		sleep(1/2)
		createObj(22)
		objScript{objIndex=22, block=true, cb=|objIndex|do
			objSetPos(objIndex, 13, 27)
		end}
		objSetVisible(22, true)
		objScript{objIndex=22, block=true, cb=|objIndex|do
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 5)
			objMoveDiag(objIndex, 0)
			objSetDir(objIndex, 3)
		end}
		eventFlagSet(272, true)
		_0af11f()
		for i=1,31 do
			changeSpritePalette{func=4, color=7, intensity=3, 64, 127}
		end
		sleep(16/4)
		objScript{objIndex=17, cb=|objIndex|do
			sleep(4/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(3/15)
			objSetDir(objIndex, 2)
			sleep(8/15)
			objSetDir(objIndex, 0)
		end}
		dialog("[TAB 7]Wait!! [SLEEP 8][KEYPRESS][END]♬", {hideBG=true,bottomOfScreen=true})
		createObj(34)
		createObj(18)
		objScript{objIndex=18, cb=|objIndex|do
			objSetPos(objIndex, 17, 22)
		end}
		objSetVisible(34, true)
		sortObjects()
		for i=1,31 do
			changeSpritePalette{func=6, color=7, intensity=3, 64, 127}
		end
		objScript{objIndex=34, cb=|objIndex|do
			objMove(objIndex, 2, 8)
		end}
		sleep(1/4)
		objScript{objIndex=21, cb=|objIndex|do
			objMove(objIndex, 3, 3)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=19, cb=|objIndex|do
			objMove(objIndex, 3, 3)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=22, cb=|objIndex|do
			objMove(objIndex, 1, 3)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=20, cb=|objIndex|do
			objMove(objIndex, 1, 3)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=16, cb=|objIndex|do
			objSetDir(objIndex, 1)
			sleep(4/15)
			objSetDir(objIndex, 2)
			objEnableAnimation(objIndex)
		end}
		objScript{objIndex=17, cb=|objIndex|do
			objJumpHigh(objIndex)
			objMove(objIndex, 1, 2)
			objAction(objIndex, 45, false)
			objEnableAnimation(objIndex)
		end}
		objWaitFor(34)
		objSetVehicle(34, 1, false)
		objSetVisible(18, true)
		sortObjects()
		objScript{objIndex=34, cb=|objIndex|do
			sleep(10/15)
			objMoveDiag(objIndex, 9)
			objMoveDiag(objIndex, 9)
			objMoveDiag(objIndex, 2)
			objSetVisible(objIndex, false)
		end}
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objJumpHigh(objIndex)
			objMove(objIndex, 3, 2)
			objSetDir(objIndex, 3)
			sleep(5/15)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 0, 1)
			sleep(2/15)
			objMoveDiag(objIndex, 0)
		end}
		objScript{objIndex=17, block=true, cb=|objIndex|do
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 2)
		end}
		objScript{objIndex=18, cb=|objIndex|do
			objSetDir(objIndex, 1)
			sleep(1/15)
			objSetDir(objIndex, 2)
		end}
		waitForSPC(3)
		playSong(69)
		dialog("♬ Maria [SLEEP 18][KEYPRESS][END]", {async=true,hideBG=true,bottomOfScreen=true})
		for i=1,3 do
			objScript{objIndex=18, block=true, cb=|objIndex|do
				objAction(objIndex, 55, false)
			end}
			objScript{objIndex=18, block=true, cb=|objIndex|do
				objAction(objIndex, 54, false)
			end}
			sleep(3/4)
		end
		sleep(10/4)
		objScript{objIndex=18, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
		syncSPC(2)
		dialog("♬ Draco, [SLEEP 12][KEYPRESS]\n   I've waited so long. [SLEEP 12][KEYPRESS]\n   I knew you'd come. ♬ [SLEEP 16][KEYPRESS][END]♬ ", {async=true,hideBG=true,bottomOfScreen=true})
		for i=1,3 do
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 55, false)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 54, false)
			end}
			sleep(3/4)
		end
		sleep(3/4)
		for i=1,4 do
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 55, false)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 54, false)
			end}
			sleep(1/4)
		end
		sleep(13/60)
		for i=1,6 do
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 55, false)
			end}
			objScript{objIndex=16, block=true, cb=|objIndex|do
				objAction(objIndex, 54, false)
			end}
			sleep(1/4)
		end
		sleep(16/4)
		objScript{objIndex=17, cb=|objIndex|do
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 2)
		end}
		syncSPC(3)
		objScript{objIndex=16, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		dialog("♬ Maria [SLEEP 6][KEYPRESS]will finally [SLEEP 7][KEYPRESS]\n   have to [SLEEP 7][KEYPRESS]become my queen! ♬ [SLEEP 9][KEYPRESS][END]♬ F", {async=true,hideBG=true,bottomOfScreen=true})
		for i=1,4 do
			objScript{objIndex=17, block=true, cb=|objIndex|do
				objAction(objIndex, 55, false)
			end}
			objScript{objIndex=17, block=true, cb=|objIndex|do
				objAction(objIndex, 54, false)
			end}
			sleep(3/60)
		end
		sleep(5/4)
		for i=1,6 do
			objScript{objIndex=17, block=true, cb=|objIndex|do
				objAction(objIndex, 55, false)
			end}
			objScript{objIndex=17, block=true, cb=|objIndex|do
				objAction(objIndex, 54, false)
			end}
			sleep(2/60)
		end
		sleep(1)
		for i=1,4 do
			objScript{objIndex=17, block=true, cb=|objIndex|do
				objAction(objIndex, 55, false)
			end}
			objScript{objIndex=17, block=true, cb=|objIndex|do
				objAction(objIndex, 54, false)
			end}
			sleep(3/60)
		end
		sleep(22/60)
		for i=1,2 do
			objScript{objIndex=17, block=true, cb=|objIndex|do
				objAction(objIndex, 55, false)
			end}
			objScript{objIndex=17, block=true, cb=|objIndex|do
				objAction(objIndex, 54, false)
			end}
			sleep(1/4)
			sleep(4/60)
		end
		sleep(22/60)
		for i=1,6 do
			objScript{objIndex=17, block=true, cb=|objIndex|do
				objAction(objIndex, 55, false)
			end}
			objScript{objIndex=17, block=true, cb=|objIndex|do
				objAction(objIndex, 54, false)
			end}
			sleep(1/4)
		end
		syncSPC(4)
		dialog("♬ For the [SLEEP 7][KEYPRESS]rest of my [SLEEP 8][KEYPRESS]life [SLEEP 3][KEYPRESS]\n   I'll keep you [SLEEP 7][KEYPRESS]near… ♬ [SLEEP 8][KEYPRESS][END]  It", {async=true,hideBG=true,bottomOfScreen=true})
		objScript{objIndex=18, block=true, cb=|objIndex|do
			objMove(objIndex, 3, 2)
			sleep(13/15)
			objMove(objIndex, 0, 1)
			sleep(13/15)
			objSetDir(objIndex, 1)
			sleep(14/15)
			objSetDir(objIndex, 2)
		end}
		sleep(1/2)
		for i=1,3 do
			objScript{objIndex=18, block=true, cb=|objIndex|do
				objAction(objIndex, 55, false)
			end}
			objScript{objIndex=18, block=true, cb=|objIndex|do
				objAction(objIndex, 54, false)
			end}
			sleep(1/4)
		end
		sleep(1)
		for i=1,3 do
			objScript{objIndex=18, block=true, cb=|objIndex|do
				objAction(objIndex, 55, false)
			end}
			objScript{objIndex=18, block=true, cb=|objIndex|do
				objAction(objIndex, 54, false)
			end}
			sleep(1/4)
		end
		syncSPC(5)
		dialog("  It's a duel! ♬ [SLEEP 8][KEYPRESS][END]", {async=true,hideBG=true,bottomOfScreen=true})
		for i=1,4 do
			objScript{objIndex=17, block=true, cb=|objIndex|do
				objAction(objIndex, 55, false)
			end}
			objScript{objIndex=17, block=true, cb=|objIndex|do
				objAction(objIndex, 54, false)
			end}
			sleep(1/60)
		end
		objScript{objIndex=18, cb=|objIndex|do
			objSetDir(objIndex, 1)
		end}
		sleep(16/4)
		waitForSPC(3)
		playSong(70)
		objScript{objIndex=48, block=true, cb=|objIndex|do
			objMove(objIndex, 2, 8)
			objMove(objIndex, 2, 8)
			objMove(objIndex, 2, 8)
		end}
		dialog"IMPRESARIO: But how might he disrupt the opera?[CLEAR]…With that?!"
		if not eventFlagGet(295) then goto _0ab961 end
	end
	--_0ab95f
	playSong(70)
::_0ab961::
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 4)
	end}
	sleep(1/2)
	fadeOut()
	waitForFade()
	objWaitFor(48)
	setMap{mapIndex=235, zUpper=true, dir=0, pos={0x10, 0x12}, noFadeIn=true, useStartEvent=true, async=true}
	objSetVisible(49, false)
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 1)
	end}
	fadeIn()
	objWaitFor(48)
	if not eventFlagGet(698) then
		dialog("ULTROS: Mwa ha ha!\nLet's see if Maria can shrug THIS off!", {bottomOfScreen=true})
		objScript{objIndex=23, block=true, cb=|objIndex|do
			objSetDir(objIndex, 1)
			sleep(10/15)
			objAction(objIndex, 45, false)
		end}
		dialog("ULTROS: N'ghaaa!\nThis is heavier than I thought! It'll take me 5 minutes to drop it!", {bottomOfScreen=true})
		if not eventFlagGet(295) then goto _0ab99b end
	end
	--_0ab994
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objAction(objIndex, 45, false)
	end}
	dialog("ULTROS: N'ghooo!\nAnd it only weighs 4 tons…!", {bottomOfScreen=true})
::_0ab99b::
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 2, 4)
	end}
	sleep(1/2)
	fadeOut()
	waitForFade()
	objWaitFor(48)
	eventFlagSet(838, false)
	eventFlagSet(840, false)
	eventFlagSet(839, true)
	setMap{mapIndex=231, zUpper=true, dir=0, pos={0x0f, 0x25}, noFadeIn=true, useStartEvent=true, async=true}
	_0abe38()
	partySetChars(1, 255, 255, 255)
	objSetVisible(49, true)
	objSetVisible(50, true)
	objSetVisible(51, true)
	objScript{objIndex=50, cb=|objIndex|do
		objSetPos(objIndex, 16, 45)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetPos(objIndex, 17, 45)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 15, 45)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 2, 8)
	end}
	fadeIn()
	objWaitFor(48)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		changeLayerPriority(0)
	end}
	setScreenLocked(false)
	dialog"[LOCKE]: We haven't a second to lose![CLEAR]IMPRESARIO: Talk to the man in the room to the far right!\nHe'll help you get up there![CLEAR][LOCKE]: It's as good as done!"
	PartySetNotSolid()
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 2)
	end}
	sleep(1/2)
	PartyHideAllExceptLeaderAndGiveUserControl()
	PartySetSolid()
	eventFlagSet(272, true)
	eventFlagSet(698, true)
	eventFlagSet(700, true)
	startTimer{duration=18000, timerIndex=0, showInMenu=true, endsBattle=true, showInMap=true, cb=0x0aba09}
end

-- also map233_start
map.start=||do
	spcInterrupt(0xff1081)
	_0ad0c2()
	_0ad2ec()
	if eventFlagGet(272) then
		if eventFlagGet(612) then
			objSetVisible(4, true)
			objScript{objIndex=4, cb=|objIndex|do
				objSetPos(objIndex, 17, 46)
				objSetDir(objIndex, 0)
			end}
		end
		if eventFlagGet(613) then
			objSetVisible(5, true)
			objScript{objIndex=5, cb=|objIndex|do
				objSetPos(objIndex, 18, 46)
				objSetDir(objIndex, 0)
			end}
		end
		if eventFlagGet(610) then
			objSetVisible(2, true)
			objScript{objIndex=2, cb=|objIndex|do
				objSetPos(objIndex, 19, 46)
				objSetDir(objIndex, 0)
			end}
		end
		if eventFlagGet(619) then
			objSetVisible(11, true)
			objScript{objIndex=11, cb=|objIndex|do
				objSetPos(objIndex, 20, 46)
				objSetDir(objIndex, 0)
			end}
		end
	end
	if eventFlagGet(438) then return end
	if eventFlagGet(839) then
		_0af0fa()
		_0af11f()
	end
	if eventFlagGet(272) then return end
	objSetSolid(16, false)
	objSetSolid(17, false)
	local _0af07f=|objIndex|do
		while true do
			objDisableAnimation(objIndex)
			objMove(objIndex, 3, 1)
			sleep(4/15)
			objMove(objIndex, 1, 1)
			sleep(4/15)
			objMove(objIndex, 1, 1)
			sleep(4/15)
			objMove(objIndex, 3, 1)
			sleep(8/15)
			objMoveDiag(objIndex, 0)
			objSetDir(objIndex, 2)
			objMoveDiag(objIndex, 1)
			objSetDir(objIndex, 3)
			objMoveDiag(objIndex, 2)
			objSetDir(objIndex, 0)
			objMoveDiag(objIndex, 3)
			objSetDir(objIndex, 1)
			sleep(6/15)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(6/15)
			sleep(8/15)
		end
	end
	objScript{objIndex=16, cb=_0af07f}
	objScript{objIndex=27, cb=_0af07f}
	objScript{objIndex=29, cb=_0af07f}
	local _0af0b5=|objIndex|do
		while true do
			objDisableAnimation(objIndex)
			objMove(objIndex, 3, 1)
			sleep(4/15)
			objMove(objIndex, 1, 1)
			sleep(4/15)
			objMove(objIndex, 1, 1)
			sleep(4/15)
			objMove(objIndex, 3, 1)
			sleep(8/15)
			sleep(1/15)
			objSetDir(objIndex, 0)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(6/15)
			objMoveDiag(objIndex, 2)
			objSetDir(objIndex, 0)
			objMoveDiag(objIndex, 3)
			objSetDir(objIndex, 1)
			objMoveDiag(objIndex, 0)
			objSetDir(objIndex, 2)
			objMoveDiag(objIndex, 1)
			objSetDir(objIndex, 3)
			sleep(6/15)
			sleep(8/15)
		end
	end
	objScript{objIndex=17, cb=_0af0b5}
	objScript{objIndex=28, cb=_0af0b5}
	objScript{objIndex=30, cb=_0af0b5}
	if not eventFlagGet(838) then return end
	objScript{objIndex=31, cb=_0af07f}
	objScript{objIndex=32, cb=_0af0b5}
end

return map
