local env = require 'ff6.event-env'
setfenv(1, env)

local M = {}
-- opera house common

local commonEvents = require 'ff6.event.common'
local _0ac8e1 = commonEvents!._0ac8e1
local GameOver = commonEvents!.GameOver
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl

-- map231_npc23, map233_npc23
--_0aae11
M.TalkAboutDirtDragon=||do
	dialog"A dragon is sitting smack in the middle of the stage!"
end

M._0af0fc=|objIndex|do
	repeat
		objDisableAnimation(objIndex)
		repeat
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 0)
			objSetSpeed(objIndex, 4)
			objMoveDiag(objIndex, 2)
			sleep(1/15)
		until math.random() < .5
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 3)
	until false
end

local _0af10e=|objIndex|do
	repeat
		objDisableAnimation(objIndex)
		repeat
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 3)
			objSetSpeed(objIndex, 4)
			objMoveDiag(objIndex, 1)
			sleep(1/15)
		until math.random() < .5
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetSpeed(objIndex, 4)
		objMoveDiag(objIndex, 0)
	until false
end

-- called by 231, 233, 234
M._0af0fa=||do
	objScript{objIndex=19, cb=assert(M._0af0fc)}
	objScript{objIndex=21, cb=assert(_0af10e)}
end

-- called by 231, 233, 234, 235
M._0af11f=||do
	objScript{objIndex=22, cb=assert(M._0af0fc)}
	objScript{objIndex=20, cb=assert(_0af10e)}
end

-- called by 231, 233, 234, 237
M._0ad0c2=||do
	setMapLayer{layer=1, x=8, y=9, w=17, h=16, data={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}, refresh=true}
end

-- called by 231, 233, 235
M._0ad2ec=||do
	setMapLayer{layer=2, x=8, y=9, w=17, h=16, data={1, 1, 3, 3, 1, 1, 3, 3, 3, 3, 3, 1, 1, 3, 3, 1, 1, 1, 1, 19, 19, 1, 1, 19, 19, 19, 19, 19, 1, 1, 19, 19, 1, 1, 1, 1, 35, 35, 1, 1, 35, 35, 35, 35, 35, 1, 1, 35, 35, 1, 1, 1, 1, 51, 51, 2, 1, 51, 51, 51, 51, 51, 1, 2, 51, 51, 1, 1, 1, 2, 1, 10, 18, 1, 10, 10, 10, 10, 10, 1, 18, 10, 1, 2, 1, 1, 18, 1, 1, 34, 1, 1, 1, 1, 1, 1, 1, 34, 1, 1, 18, 1, 1, 34, 205, 1, 50, 5, 7, 7, 7, 7, 7, 8, 50, 1, 220, 34, 1, 2, 50, 221, 186, 6, 26, 26, 26, 26, 26, 26, 26, 6, 186, 253, 50, 2, 18, 6, 11, 12, 13, 26, 26, 26, 26, 26, 26, 26, 27, 28, 29, 6, 18, 34, 36, 37, 54, 43, 44, 44, 44, 44, 44, 44, 44, 45, 55, 40, 41, 34, 50, 2, 52, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 53, 2, 50, 6, 18, 52, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 26, 53, 18, 6, 36, 34, 4, 22, 26, 26, 26, 26, 26, 26, 26, 26, 26, 23, 9, 34, 41, 1, 50, 1, 21, 22, 26, 26, 26, 26, 26, 26, 26, 23, 24, 1, 50, 1, 1, 6, 1, 1, 38, 42, 42, 42, 42, 42, 42, 42, 39, 1, 1, 6, 1, 1, 36, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 41, 1}, refresh=true}
end

-- called by 234, 237
M._0ad1d8=||do
	setMapLayer{layer=2, x=8, y=10, w=18, h=15, data={1, 1, 165, 48, 48, 49, 162, 163, 164, 165, 48, 165, 48, 48, 49, 162, 1, 1, 1, 1, 61, 62, 63, 58, 59, 60, 61, 62, 63, 58, 59, 60, 61, 62, 1, 1, 1, 1, 32, 33, 64, 32, 33, 64, 32, 33, 64, 32, 33, 64, 32, 33, 1, 1, 1, 1, 48, 49, 162, 163, 164, 165, 48, 49, 162, 163, 164, 165, 48, 49, 1, 1, 1, 176, 58, 59, 60, 61, 62, 63, 58, 59, 60, 61, 62, 63, 58, 59, 177, 1, 1, 192, 194, 195, 196, 197, 198, 199, 200, 196, 197, 198, 199, 200, 201, 202, 193, 1, 1, 208, 210, 211, 212, 213, 214, 215, 216, 212, 213, 214, 215, 216, 217, 218, 209, 1, 1, 224, 226, 227, 228, 229, 230, 231, 232, 228, 229, 230, 231, 232, 233, 234, 225, 1, 1, 240, 242, 243, 244, 245, 246, 247, 248, 244, 245, 246, 247, 248, 249, 250, 241, 1, 1, 1, 30, 31, 171, 172, 173, 174, 172, 174, 172, 173, 174, 175, 203, 46, 1, 1, 1, 1, 1, 47, 187, 188, 189, 190, 188, 189, 190, 188, 190, 191, 219, 1, 1, 1, 1, 1, 1, 1, 30, 204, 204, 204, 204, 204, 204, 204, 204, 46, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 206, 207, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 1, 80, 112, 1, 251, 222, 223, 235, 252, 1, 1, 239, 235, 236, 237, 238, 1, 254, 255, 96, 128, 237}, refresh=true}
end

-- opera house
M._0abe38=||do
	if eventFlagGet(849) then
		charSetParty(4, 1)
		objSetVisible(23, false)
		eventFlagSet(849, false)
	end
	if eventFlagGet(850) then
		charSetParty(5, 1)
		objSetVisible(24, false)
		eventFlagSet(850, false)
	end
	if eventFlagGet(851) then
		charSetParty(2, 1)
		objSetVisible(25, false)
		eventFlagSet(851, false)
	end
	if eventFlagGet(852) then
		charSetParty(11, 1)
		objSetVisible(26, false)
		eventFlagSet(852, false)
	end
end

-- called by 238, 231, 233, 234, 235
M._0abdba=||do
	playSound(221)
	sleep(2)
	charSetParty(1, 1)
	charSetParty(6, 1)
	partySetChars(1, 255, 255, 255)
	M._0abe38()
	eventFlagSet(86, false)
	eventFlagSet(87, false)
	eventFlagSet(88, false)
	eventFlagSet(272, false)
	eventFlagSet(832, true)
	eventFlagSet(833, false)
	eventFlagSet(839, false)
	eventFlagSet(840, true)
	eventFlagSet(838, true)
	eventFlagSet(843, true)
	eventFlagSet(844, true)
	eventFlagSet(845, true)
	eventFlagSet(846, true)
	eventFlagSet(847, true)
	eventFlagSet(848, true)
	eventFlagSet(870, false)
	eventFlagSet(853, true)
	eventFlagSet(449, false)
	eventFlagSet(450, false)
	eventFlagSet(460, false)
	eventFlagSet(700, false)
	_0ac8e1()
	if eventFlagGet(277) then
		setMap{mapIndex=3, zUpper=true, dir=2, pos={0x08, 0x10}, noFadeIn=true, async=true}
		objSetVisible(49, false)
		fadeIn()
		dialog("You don't have enough acting ability to convince your own mama!", {hideBG=true})
		GameOver()
		return
	end
	if eventFlagGet(276) then
		eventFlagSet(277, true)
	end
	if eventFlagGet(275) then
		eventFlagSet(276, true)
	end
	eventFlagSet(275, true)
	objSetSprite(6, 6)
	objSetPal(6, 0)
	PartyHideAllExceptLeaderAndGiveUserControl()
	setScreenLocked(false)
	eventFlagSet(281, false)
	setMap{mapIndex=0, dir=0, pos={0x2d, 0x9b}, async=true}
end

-- called by 231, 233, 234, 235
M._0aba0b=||do
	stopTimer(0)
	setMap{mapIndex=235, zUpper=true, dir=2, pos={0x0f, 0x09}, noFadeIn=true, useStartEvent=true, async=true}
	objSetVisible(49, false)
	fadeIn()
	sleep(1/2)
	objScript{objIndex=23, cb=|objIndex|do
		repeat
			objSetDir(objIndex, 2)
			sleep(1/15)
			objAction(objIndex, 45, false)
			sleep(1/15)
		until false
	end}
	dialog("ULTROS: N'ghaa, ha, ha!\nWhooooopie!!", {bottomOfScreen=true})
	objSetSolid(23, false)
	objSetSolid(29, false)
	objScript{objIndex=23, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	fadeOutSong(128)
	playSound(186)
	objScript{objIndex=29, cb=|objIndex|do
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 8)
	end}
	sleep(1/4)
	fadeOut()
	waitForFade()
	sleep(16/4)
	return M._0abdba()
end

return M
