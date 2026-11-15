local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map124_ ----------------
-- Doma Castle: Cyan's Room

local _0b13ff = require 'ff6.event.imperial-camp'!._0b13ff

map.touch[0]=||do
	if eventFlagGet(125) then return end
	fadeOutSong(10)
	sleep(6/4)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objAction(objIndex, 31, false)
		sleep(1/15)
		objAction(objIndex, 10, true)
		sleep(5/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 3)
		objSetDir(objIndex, 1)
		objAction(objIndex, 9, true)
	end}
	dialog("[CYAN]: Elayne!\n[PAUSE]Elayne! Wake up!", {bottomOfScreen=true})
	sleep(2)
	setScreenLocked(true)
	objScript{objIndex=2, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	dialog("[CYAN]: This…\nThis…can't be happening!", {bottomOfScreen=true})
	sleep(10/4)
	objScript{objIndex=2, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"[CYAN]: ! [PAUSE]Owain…\nNOT YOU TOO!\nSon…you can't BOTH leave me!"
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 2)
	end}
	sleep(3/4)
	objScript{objIndex=2, cb=|objIndex|do
		objDisableAnimation(objIndex)
		sleep(3/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		sleep(3/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objAction(objIndex, 45, false)
		objEnableAnimation(objIndex)
	end}
	sleep(5/4)
	dialog("[CYAN]: D… [PAUSE]Dear me.", {async=true})
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		sleep(5/15)
		objMove(objIndex, 3, 1)
		sleep(3/15)
	end}
	waitForDialogWindow()
	objScript{objIndex=2, cb=|objIndex|do
		objAction(objIndex, 9, true)
		sleep(8/15)
		objMove(objIndex, 3, 1)
		sleep(11/15)
		objAction(objIndex, 35, false)
		sleep(1/15)
		objAction(objIndex, 35, true)
		sleep(1/15)
		objAction(objIndex, 35, false)
		sleep(1/15)
		objAction(objIndex, 35, true)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(10/15)
		objAction(objIndex, 24, false)
	end}
	dialog"[CYAN]: I…impossible!\n[PAUSE]Idiotic!!!"
	objWaitFor(2)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		objEnableAnimation(objIndex)
	end}
	playSong(50)
	eventFlagSet(460, true)
	sleep(2)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	dialog"We can't forgive this! [PAUSE]\nThe Empire must pay!"
	fadeOut(2)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objSetDir(objIndex, 2)
		sleep(4/15)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 2, 5)
	end}
	waitForFade()
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 6)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 0, 2)
	end}
	setScreenLocked(false)
	eventFlagSet(1298, true)
	eventFlagSet(1297, false)
	eventFlagSet(1291, false)
	eventFlagSet(1281, true)
	eventFlagSet(50, true)
	objSetVisible(49, false)
	if eventFlagGet(755) then
		createObj(3)
		sortObjects()
		charSetParty(3, 1)
	end
	charSetParty(2, 0)
	deleteObj(2)
	createObj(5)
	sortObjects()
	charSetParty(5, 1)
	partySetChars(5, 255, 255, 255)
	sortObjects()
	eventFlagSet(1068, true)
	eventFlagSet(1069, true)
	setMap{mapIndex=119, dir=1, pos={0x08, 0x19}, noFadeIn=true, async=true}
	fadeIn(8)
	setScreenLocked(true)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetPos(objIndex, 8, 33)
	end}
	objSetVisible(5, true)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 3)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objAction(objIndex, 10, true)
		sleep(1/15)
		objAction(objIndex, 15, true)
		sleep(1/15)
		objAction(objIndex, 10, true)
	end}
	dialog("WARRIOR: I am [CYAN],\nretainer to King Doma!", {bottomOfScreen=true})
	objWaitFor(18)
	objScript{objIndex=19, cb=|objIndex|do
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 2, 5)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 3)
	end}
	dialog("SOLDIER: The enemy!\nGet ready, everyone!", {bottomOfScreen=true})
	_0b13ff()
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objAction(objIndex, 10, false)
		objDisableAnimation(objIndex)
		objMove(objIndex, 3, 1)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 4)
	end}
	dialog"[SABIN]: ! [SLEEP 3][KEYPRESS][END]"
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objAction(objIndex, 10, false)
		objDisableAnimation(objIndex)
		objMove(objIndex, 3, 1)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 4)
	end}
	setScreenLocked(false)
	eventFlagSet(51, true)
	setUserControl(true)
	_0b13ff()
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objAction(objIndex, 10, false)
		objDisableAnimation(objIndex)
		objMove(objIndex, 3, 1)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objEnableAnimation(objIndex)
	end}
end

map.start=||do
	objScript{objIndex=16, cb=|objIndex|do
		objAction(objIndex, 45, false)
	end}
end

return map
