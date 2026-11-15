local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map272_ ----------------
-- Magitek Research Facility: Train Room

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC

map.touch[0] = commonEvents!.SavePoint

map.start=||do
	changeMapPalette(15, 12)
	playSong(0)
end

map.npc[0]=||do
	MoveToFaceUpAtNPC()
	sleep(1/2)
	dialog"CID: [CELES]…\nI've known her since she was a baby. I raised her as if she was my own daughter![CLEAR]But she was forced to become a Magitek Knight, and has done some awful things.[CLEAR]If I could only talk to her…\nI'd apologize for the way her life has turned out."
	sleep(1/2)
	playSound(205)
	sleep(1/2)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 4)
	end}
	sleep(1/2)
	dialog"CID: No! It's Kefka!"
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objSetSolid(16, false)
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 2)
		sleep(6/15)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		sleep(1/15)
		objDisableAnimation(objIndex)
		objMove(objIndex, 1, 1)
		objJump(objIndex)
		objMove(objIndex, 1, 2)
	end}
	dialog"CID: GO!!"
	sleep(1/2)
	playSound(214)
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 3)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 3)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 3)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 3)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 3)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 1, 2)
	end}
	objSetSolid(49, true)
	fadeOut(8)
	waitForFade()
	playSong(26)
	eventFlagSet(700, true)
	cutscene'magitek factory'
	PostBattle()
	eventFlagSet(460, true)
	eventFlagSet(700, false)
	eventFlagSet(1699, true)
	eventFlagSet(1710, false)
	setMap{mapIndex=240, zUpper=true, dir=3, pos={0x40, 0x0d}, noFadeIn=true, useStartEvent=true, async=true}
	changeMapPalette(14, 12)
	objSetSolid(49, false)
	objSetSolid(17, false)
	objSetSolid(18, false)
	objSetSolid(19, false)
	objSetSolid(20, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
	end}
	fadeIn()
	waitForFade()
	playSound(222)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 2)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 2)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 2)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 2)
	end}
	shakeScreen(243)
	playSound(25)
	createObj(25)
	sortObjects()
	flashScreenColor(32)
	objScript{objIndex=49, cb=|objIndex|do
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 3)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 2, 8)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 8)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 8)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 8)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 8)
	end}
	objSetVisible(16, false)
	objSetVisible(17, false)
	objSetVisible(18, false)
	objSetVisible(19, false)
	objSetVisible(20, false)
	sortObjects()
	eventFlagSet(1699, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		objEnableAnimation(objIndex)
	end}
	eventFlagSet(105, true)
	eventFlagSet(1638, true)
	changeMapPalette(14, 6)
	objSetVisible(25, true)
	eventFlagSet(1710, true)
	eventFlagSet(460, false)
	setUserControl(true)
end

return map
