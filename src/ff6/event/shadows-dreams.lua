local env = require 'ff6.event-env'
setfenv(1, env)

local M = {}
-- Shadow's dreams

local InnDream4=||do
	if eventFlagGet(40) then return end
	setMap{mapIndex=182, dir=0, pos={0x18, 0x1a}, noFadeIn=true, async=true}
	tintColors(7, 4, 255)
	pixelateScreen(1)
	fadeIn()
	waitForFade()
	objScript{objIndex=22, cb=|objIndex|do
		sleep(8/15)
		objMove(objIndex, 2, 5)
		objMove(objIndex, 3, 6)
		objMove(objIndex, 2, 4)
		objMove(objIndex, 1, 1)
	end}
	for i=1,4 do
		objScript{objIndex=20, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 2)
			sleep(2/15)
		end}
	end
	playSound(151)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	objWaitFor(22)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 8)
	end}
	playSound(151)
	sleep(1/4)
	playSound(151)
	sleep(2)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 3)
		sleep(6/15)
		objMove(objIndex, 1, 4)
	end}
	sleep(1)
	dialog("Hey…HEY!\nStay with me now!", {hideBG=true})
	sleep(1/2)
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 1, 8)
	end}
	playSound(151)
	sleep(1/2)
	playSound(151)
	sleep(6/4)
	objWaitFor(22)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(2)
	dialog("CLYDE: Where…am…?[CLEAR]A small village called Thama…\nHang in there!", {hideBG=true})
	playSound(151)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	fadeOut(8)
	waitForFade()
	sleep(2)
	eventFlagSet(40, true)
end

local InnDream3=||do
	if eventFlagGet(39) then return InnDream4() end
	setMap{mapIndex=170, dir=0, pos={0x08, 0x10}, noFadeIn=true, async=true}
	changeBackgroundPalette{func=5, color=7, intensity=0}
	changeSpritePalette{func=5, color=7, intensity=0}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objAction(objIndex, 45, false)
	end}
	fadeIn()
	waitForFade()
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 1)
	end}
	for i=1,10 do
		changeSpritePalette{func=1, color=7, intensity=0, 17, 17}
	end
	objWaitFor(16)
	playSound(39)
	dialog("CLYDE: Open your eyes!\nBARAM: I'm scared…hack, cough…\nIs…is this MY blood…?\nCLYDE: You're gonna be okay!", {hideBG=true})
	for i=1,2 do
		changeBackgroundPalette{func=1, color=7, intensity=2, 62, 62}
		changeSpritePalette{func=6, color=7, intensity=0, 18, 127}
	end
	for i=1,8 do
		changeBackgroundPalette{func=1, color=7, intensity=1, 49, 49}
		changeBackgroundPalette{func=1, color=7, intensity=1, 57, 58}
		changeSpritePalette{func=6, color=7, intensity=0, 18, 127}
	end
	for i=1,16 do
		changeSpritePalette{func=6, color=7, intensity=0, 18, 127}
		changeSpritePalette{func=3, color=7, intensity=0, 17, 17}
	end
	dialog("BARAM: I've let you down…\nI'm sorry…\nCLYDE: Save your strength.\nWe're almost to a town.[CLEAR]BARAM: You don't have to pretend. I know. I've lost…too much blood.", {hideBG=true})
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objDisableAnimation(objIndex)
		objMove(objIndex, 3, 1)
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
	end}
	dialog("BARAM: Get going!\nI'm gonna slow you down.\nCLYDE: But…!\nBARAM: You wanna get caught?", {hideBG=true})
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
		sleep(8/15)
		objSetDir(objIndex, 2)
		sleep(10/15)
		objSetDir(objIndex, 1)
		sleep(6/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
	end}
	playSound(39)
	dialog("BARAM: Before you go…\nYou have to use your knife…", {hideBG=true})
	sleep(10/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	dialog("CLYDE: WHAT!!!!\nBARAM: Think what they'll do to me if I get caught.[CLEAR]I don't want to go through that. Do me this favor.", {hideBG=true})
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 1)
	end}
	dialog("BARAM: Are you…shaking?\nI can't believe it!\nYou're acting like a coward![CLEAR]Come on, you weakling!\nGrab a knife and…\nCLYDE: I CAN'T!", {hideBG=true})
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 4)
	end}
	playSound(39)
	dialog("BARAM: Clyde!!!", {hideBG=true})
	sleep(8/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 45, false)
	end}
	sleep(2)
	dialog("CLYDE: I'm sorry…", {hideBG=true})
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 5)
	end}
	for i=1,16 do
		changeBackgroundPalette{func=4, color=7, intensity=0}
	end
	playSound(174)
	dialog("BARAM: Clyde!\nHow dare you!?", {hideBG=true})
	fadeOut(8)
	eventFlagSet(39, true)
	sleep(2)
end

local InnDream2=||do
	if eventFlagGet(38) then return InnDream3() end
	setMap{mapIndex=174, dir=0, pos={0x17, 0x09}, noFadeIn=true, async=true}
	changeBackgroundPalette{func=5, color=7, intensity=0}
	for i=1,31 do
		changeBackgroundPalette{func=6, color=7, intensity=3, 55, 55}
		changeBackgroundPalette{func=6, color=7, intensity=3, 5, 5}
		changeBackgroundPalette{func=6, color=7, intensity=3, 41, 41}
	end
	fadeIn()
	waitForFade()
	sleep(1)
	createObj(16)
	createObj(17)
	objSetVisible(16, true)
	objSetVisible(17, true)
	sortObjects()
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 2)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 8)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 8)
		objMove(objIndex, 3, 3)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 8)
		objSetDir(objIndex, 2)
	end}
	objWaitFor(48)
	dialog("BARAM: Yahoooo!\nWe did it, Clyde![CLEAR]CLYDE: A million GP!\nWhat a blast! I love this!", {hideBG=true})
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 2)
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog("BARAM: Guess it's time to change our name.[CLEAR]CLYDE: Our name?\nBARAM: We need something more.appropriate.\nBARAM: Such as…?[CLEAR]BARAM: … [SHADOW]!\nNot bad, huh?", {hideBG=true})
	objScript{objIndex=16, cb=|objIndex|do
		sleep(3/15)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 4)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(17, false)
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3}
		sleep(4/60)
	end
	objWaitFor(16)
	playSound(39)
	dialog("CLYDE: Great train robbers of the century…\n[SHADOW]…?", {hideBG=true})
	fadeOut(8)
	sleep(10/4)
	eventFlagSet(38, true)
end

M.InnDream1=||do
	local _0acdd4=||do
		playSound(173)
		sleep(11/4)
	end
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	if eventFlagGet(36) then return InnDream2() end
	setMap{mapIndex=4, dir=0, pos={0x08, 0x07}, noFadeIn=true, async=true}
	createObj(16)
	objSetVisible(16, true)
	fadeIn(8)
	objScript{objIndex=16, cb=|objIndex|do
		objAction(objIndex, 45, false)
	end}
	for i=1,4 do _0acdd4() end
	createObj(17)
	objSetVisible(17, true)
	sortObjects()
	playSound(174)
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(2/15)
		objSetDir(objIndex, 0)
	end}
	sleep(15/4)
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 3)
	end}
	_0acdd4()
	dialog("BARAM: Clyde…I'm…\ndone for…\nF…find me here…\nPlease, Clyde. [SLEEP 24][KEYPRESS][END]", {async=true,hideBG=true})
	objScript{objIndex=16, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	for i=1,3 do _0acdd4() end
	deleteObj(17)
	playSound(174)
	sleep(15/4)
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(6/15)
		objSetDir(objIndex, 0)
		sleep(4/15)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(6/15)
		objSetDir(objIndex, 0)
		sleep(4/15)
	end}
	for i=1,4 do _0acdd4() end
	fadeOut(8)
	deleteObj(16)
	for i=1,2 do _0acdd4() end
	eventFlagSet(36, true)
end

return M
