local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map399_ ----------------
-- Solitary Island: Cliff

local commonEvents = require 'ff6.event.common'
local _0ac8f6 = commonEvents!._0ac8f6
local _0ac807 = commonEvents!._0ac807
local _0ac8e1 = commonEvents!._0ac8e1
local MoveToFaceRightAtNPC = commonEvents!.MoveToFaceRightAtNPC

map.npc[0]=||do
	dialog("CID: Those others who were here.[CLEAR]when they were feeling down they'd take a leap of faith from the cliffs up north…perked 'em right up!", {hideBG=true,bottomOfScreen=true})
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
	end}
	MoveToFaceRightAtNPC()
	sleep(10/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(16/15)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		objEnableAnimation(objIndex)
	end}
	sleep(2)
	dialog"[CELES]: Everyone's gone.\nEven [LOCKE], who promised to watch over me.[CLEAR]The world's slowly ebbing away…"
	sleep(16/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(24/15)
		objAction(objIndex, 35, false)
		sleep(32/15)
		objMove(objIndex, 3, 1)
		sleep(32/15)
		objAction(objIndex, 21, false)
		sleep(96/15)
		objAction(objIndex, 34, false)
		sleep(1/15)
		objAction(objIndex, 9, false)
	end}
	sleep(1/4)
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 80, 95}
		sleep(1/60)
	end
	setScreenLocked(true)
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 11, true)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 0)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 8)
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 8)
		objMoveDiag(objIndex, 8)
	end}
	sleep(2)
	createObj(17)
	objSetVisible(17, true)
	sortObjects()
	objScript{objIndex=17, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objSetVisible(objIndex, false)
	end}
	sleep(29/60)
	createObj(18)
	objSetVisible(18, true)
	sortObjects()
	objScript{objIndex=18, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objSetVisible(objIndex, false)
	end}
	sleep(1/2)
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 2)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 3)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 2)
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 1)
	end}
	sleep(6/4)
	createObj(19)
	objSetVisible(19, true)
	sortObjects()
	objScript{objIndex=19, cb=|objIndex|do
		objMoveDiag(objIndex, 4)
		objSetVisible(objIndex, false)
	end}
	sleep(29/60)
	createObj(20)
	objSetVisible(20, true)
	sortObjects()
	objScript{objIndex=20, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objSetVisible(objIndex, false)
	end}
	objWaitFor(48)
	objWaitFor(49)
	objSetSolid(49, true)
	fadeOutSong(160)
	fadeOut(2)
	sleep(48/4)
	eventFlagSet(460, false)
	eventFlagSet(873, false)
	eventFlagSet(874, false)
	eventFlagSet(875, false)
	eventFlagSet(876, false)
	setScreenLocked(false)
	setMap{mapIndex=400, zUpper=true, dir=0, pos={0x0a, 0x09}, noFadeIn=true, async=true}
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 40, false)
		objEnableAnimation(objIndex)
	end}
	sleep(24/4)
	fadeIn(2)
	sleep(48/4)
	createObj(18)
	objSetVisible(18, true)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 9)
	end}
	createObj(19)
	objSetVisible(19, true)
	objSetVisible(18, false)
	sleep(2)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objJump(objIndex)
		objMove(objIndex, 1, 1)
	end}
	sleep(16/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	sleep(2)
	dialog"[CELES]: Phew…\nWhy did you nurse me back to health? Did I ever ask you to help me?!"
	sleep(1)
	playSong(14)
	createObj(21)
	objSetVisible(21, true)
	sortObjects()
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objJumpHigh(objIndex)
		objSetDir(objIndex, 2)
		sleep(8/15)
	end}
	objSetVisible(21, false)
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(3/4)
	for i=1,3 do _0ac807() end
	sleep(1)
	MoveToFaceRightAtNPC()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 9, true)
	end}
	dialog"[CELES]: A bandana???\n[PAUSE]No…it can't be…[CLEAR][CELES]: Hey, you!\nWhere'd you get this?!\nIs the person who healed you still alive? Answer me!"
	objSetVisible(19, false)
	objScript{objIndex=49, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetPos(objIndex, 9, 9)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMove(objIndex, 0, 3)
		objSetVisible(objIndex, false)
	end}
	sleep(16/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	sleep(6/4)
	dialog"[CELES]: He's alive…\n[PAUSE][LOCKE]'s still alive!!!"
	eventFlagSet(460, true)
	eventFlagSet(882, true)
	eventFlagSet(872, false)
	eventFlagSet(880, false)
	_0ac8e1()
	setParentMap{mapIndex=1, dir=2, pos={76, 240}}
end

map.touch[0]=map.touch[1]:=map.touch[2]:=||do
	_0ac8e1()
end

map.start=||do
	_0ac8f6()
	if not eventFlagGet(880) then return end
	objScript{objIndex=16, cb=|objIndex|do
		objAction(objIndex, 45, false)
	end}
end

return map
