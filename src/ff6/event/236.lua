local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map236_ ----------------
-- Opera House: Castle

map.npc[3]=||do
	if eventFlagGet(498) then
		dialog("DRACO: Ha, ha, ha…", {hideBG=true})
		for i=1,31 do
			changeSpritePalette{func=1, color=7, intensity=3, 48, 79}
		end
		createObj(16)
		objSetVisible(16, true)
		sortObjects()
		sleep(1/4)
		objSetVisible(19, false)
		sortObjects()
		for i=1,31 do
			changeSpritePalette{func=3, color=7, intensity=3, 48, 79}
		end
		objSetSolid(6, true)
	elseif eventFlagGet(497) then
		objScript{objIndex=19, cb=|objIndex|do
			objMoveDiag(objIndex, 6)
			objSetDir(objIndex, 0)
			objMove(objIndex, 1, 1)
			objMoveDiag(objIndex, 4)
			objSetDir(objIndex, 3)
			objMoveDiag(objIndex, 11)
			objSetDir(objIndex, 2)
		end}
		setUserControl(true)
		objWaitFor(19)
		eventFlagSet(498, true)
	elseif eventFlagGet(496) then
		objScript{objIndex=19, cb=|objIndex|do
			objMoveDiag(objIndex, 10)
			objSetDir(objIndex, 2)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 1)
			objMoveDiag(objIndex, 2)
		end}
		setUserControl(true)
		objWaitFor(19)
		eventFlagSet(497, true)
	else
		dialog("DRACO: Come, Maria!\nFollow my lead…", {hideBG=true})
		objScript{objIndex=19, cb=|objIndex|do
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 1)
			objMoveDiag(objIndex, 2)
			objSetDir(objIndex, 1)
			objMove(objIndex, 2, 2)
			objSetDir(objIndex, 0)
			objMoveDiag(objIndex, 1)
			objMoveDiag(objIndex, 0)
			objSetDir(objIndex, 3)
		end}
		setUserControl(true)
		objWaitFor(19)
		eventFlagSet(496, true)
	end
end

map.touch[0]=||do
	if not eventFlagGet(87) then return end
	stopTimer(0)
	setScreenLocked(true)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 1)
	end}
	syncSPC(4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 45, false)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		sleep(128/15)
		objSetSpeed(objIndex, 1)
		objSetPos(objIndex, 8, 9)
		sleep(4/15)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 3)
		objSetSpeed(objIndex, 0)
		objMoveDiag(objIndex, 10)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 2)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 8)
	end}
	dialog("♬ We must part now. [SLEEP 10]\n   My life goes on. [SLEEP 12][KEYPRESS]\n   But my heart [SLEEP 8]won't give\n   you up. [SLEEP 17][KEYPRESS][CLEAR]♬ Ere I walk away, [SLEEP 10]\n   let me hear you say. [SLEEP 12][KEYPRESS]\n   I meant as much to you… ♬ [SLEEP 19][KEYPRESS][END]♬ So gen", {hideBG=true})
	syncSPC(5)
	dialog("♬ So gently, [SLEEP 10]\n   you touched my heart. [SLEEP 11][KEYPRESS]\n   I will be [SLEEP 9]forever [SLEEP 6]yours. [SLEEP 10][KEYPRESS][CLEAR]♬ Come what may, [SLEEP 12]\n   I won't age a day, [SLEEP 12][KEYPRESS]\n   I'll wait [SLEEP 7]for you, [SLEEP 4]always… ♬ [SLEEP 12][KEYPRESS][END]DRACO: Com", {hideBG=true})
	sleep(6/4)
	createObj(17)
	objSetVisible(17, true)
	sortObjects()
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 8)
		objSetVisible(objIndex, false)
	end}
	sleep(8/4)
	createObj(18)
	objSetVisible(18, true)
	sortObjects()
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 5)
		objMove(objIndex, 3, 2)
	end}
	dialog"CHANCELLOR: Prince Ralse is looking for a dance partner. [SLEEP 16][KEYPRESS][CLEAR]Leave the past behind!\nOur kingdom is adopting the spirit of the East…! [SLEEP 16][KEYPRESS][END][LOCKE]"
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 5)
		objMove(objIndex, 3, 1)
	end}
	sleep(1)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objSetDir(objIndex, 3)
		sleep(16/15)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 2, 4)
	end}
	sleep(22/4)
	fadeOut(8)
	waitForFade()
	waitForSPC(3)
	sleep(8/4)
	objSetSolid(6, true)
	charSetParty(1, 1)
	charSetParty(6, 0)
	objSetVisible(6, false)
	playSong(38)
	sleep(16/4)
	setMap{mapIndex=233, zUpper=true, dir=2, pos={0x10, 0x1e}, useStartEvent=true, async=true}
	objSetVisible(49, false)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 3)
	end}
	sleep(32/4)
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 1, 3)
	end}
	sleep(2)
	fadeOut()
	waitForFade()
	objWaitFor(48)
	eventFlagSet(837, true)
	setMap{mapIndex=238, zUpper=true, dir=3, pos={0x62, 0x07}, noFadeIn=true, useStartEvent=true, async=true}
	objSetVisible(49, true)
	fadeIn()
	setScreenLocked(false)
	sleep(6/4)
	dialog"[LOCKE]: Well done, [CELES]."
	setUserControl(true)
	eventFlagSet(838, false)
	eventFlagSet(273, true)
	eventFlagSet(449, false)
	eventFlagSet(450, false)
end

map.npc[0]=||do
	objScript{objIndex=16, cb=|objIndex|do
		objSetPos(objIndex, 17, 31)
	end}
	sortObjects()
	eventFlagSet(87, true)
end

return map
