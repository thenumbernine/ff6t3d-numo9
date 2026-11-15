local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map313_ ----------------
-- Phoenix Cave: Downstairs

local commonEvents = require 'ff6.event.common'
local _0c2109 = commonEvents!._0c2109
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local _0acca4 = commonEvents!._0acca4
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local _0acb25 = commonEvents!._0acb25
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local CountParty = commonEvents!.CountParty

local _0c27d7 = require 'ff6.event.phoenix-cave'!._0c27d7

-- 313 only
local _0c25fe=||do
	setMapLayer{layer=1, x=43, y=20, w=7, h=6, data={162, 49, 49, 49, 49, 50, 95, 90, 146, 150, 150, 146, 92, 95, 106, 107, 107, 107, 107, 108, 95, 115, 116, 48, 49, 50, 102, 95, 131, 132, 109, 109, 109, 118, 95, 147, 148, 95, 109, 95, 149, 109}, refresh=true}
end

-- 313 only
local _0c25ce=||do
	setMapLayer{layer=1, x=43, y=20, w=7, h=6, data={95, 48, 49, 49, 49, 49, 164, 95, 90, 146, 150, 150, 146, 92, 95, 106, 107, 107, 107, 107, 108, 95, 115, 48, 49, 50, 84, 102, 95, 131, 109, 109, 109, 100, 118, 109, 147, 95, 109, 95, 149, 149}, refresh=true}
end

-- 313 only
local _0c3297=||do
	for i=1,2 do
		changeBackgroundPalette{func=1, color=4, intensity=3, 7, 7}
	end
	for i=1,2 do
		changeBackgroundPalette{func=1, color=4, intensity=3, 7, 7}
		changeBackgroundPalette{func=1, color=4, intensity=3, 6, 6}
	end
	for i=1,14 do
		changeBackgroundPalette{func=1, color=4, intensity=3, 7, 7}
		changeBackgroundPalette{func=1, color=4, intensity=3, 6, 6}
		changeBackgroundPalette{func=1, color=4, intensity=3, 5, 5}
	end
end

map.touch[23]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	playSound(81)
	pixelateScreen(4)
	sleep(1)
	fadeOut()
	waitForFade()
	_0c2109()
end

map.touch[2]=||do
	if not eventFlagGet(680) or not eventFlagGet(433) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	setUserControl(true)
end
map.touch[3]=||do
	if not eventFlagGet(433) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	setUserControl(true)
end
map.touch[4]=map.touch[5]:=||do
	if not eventFlagGet(435) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	setUserControl(true)
end
map.touch[9]=||do
	if not eventFlagGet(435) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 1)
	end}
	objWaitFor(49)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	setUserControl(true)
end
map.touch[10]=||do
	if not eventFlagGet(433) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 1)
	end}
	objWaitFor(49)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	setUserControl(true)
end
map.touch[11]=||do
	if not eventFlagGet(434) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	setUserControl(true)
end
map.touch[12]=||do
	if not eventFlagGet(432) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	setUserControl(true)
end
map.touch[13]=||do
	if not eventFlagGet(433) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	setUserControl(true)
end
map.touch[14]=||do
	if not eventFlagGet(435) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	setUserControl(true)
end
map.touch[15]=||do
	if not eventFlagGet(432) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	setUserControl(true)
end
map.touch[16]=||do
	if not eventFlagGet(434) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 4)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	setUserControl(true)
end
map.touch[17]=||do
	if not eventFlagGet(432) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	setUserControl(true)
end
map.touch[18]=||do
	if not eventFlagGet(434) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 4)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	setUserControl(true)
end

map.touch[21]=||do
	if not eventFlagGet(433) then return end
	objSetSolid(49, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	objSetSolid(49, true)
	setUserControl(true)
end
map.touch[22]=||do
	if not eventFlagGet(435) then return end
	objSetSolid(49, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 3, 2)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	objSetSolid(49, true)
	setUserControl(true)
end

map.start=||do
	if not eventFlagGet(720) then
		for i=1,31 do
			changeBackgroundPalette{func=4, color=7, intensity=3, 5, 7}
		end
		if not eventFlagGet(559) then goto _0c241d end
	end
	--_0c23fa
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 5, 7}
	end
	for i=1,2 do
		changeBackgroundPalette{func=1, color=7, intensity=3, 7, 7}
	end
	for i=1,3 do
		changeBackgroundPalette{func=1, color=7, intensity=3, 6, 6}
	end
	for i=1,4 do
		changeBackgroundPalette{func=1, color=7, intensity=3, 5, 5}
	end
	for i=1,24 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 96, 111}
	end
::_0c241d::
	if eventFlagGet(680) then
		--_0c2570
		setMapLayer{layer=1, x=38, y=35, w=1, h=1, data={52}}
		setMapLayer{layer=2, x=38, y=35, w=1, h=1, data={175}}
		setMapLayer{layer=1, x=40, y=35, w=1, h=1, data={52}}
		setMapLayer{layer=2, x=40, y=35, w=1, h=1, data={175}}
		setMapLayer{layer=1, x=42, y=35, w=1, h=1, data={52}}
		setMapLayer{layer=2, x=42, y=35, w=1, h=1, data={175}}
		refreshMapLayerChanges()
	end
	if eventFlagGet(682) then
		_0c25fe()
		if not eventFlagGet(559) then return end
	end
	_0c25ce()
end
map.touch[0]=map.touch[6]:=||do
	setCharSwitchFlags(0xe4)
	if eventFlagGet(417) and not eventFlagGet(708) then
		_0c27d7()
		eventFlagSet(708, true)
	end
	setCharSwitchFlags(0xe4)
	if not eventFlagGet(418) or eventFlagGet(712) then return end
	_0c27d7()
	eventFlagSet(712, true)
	setUserControl(true)
end
map.touch[1]=||do
	if eventFlagGet(680) then return end
	eventFlagSet(680, true)
	setMapLayer{layer=1, x=38, y=35, w=1, h=1, data={52}}
	setMapLayer{layer=2, x=38, y=35, w=1, h=1, data={175}}
	refreshMapLayerChanges()
	shakeScreen(242)
	playSound(187)
	sleep(1/2)
	setMapLayer{layer=1, x=40, y=35, w=1, h=1, data={52}}
	setMapLayer{layer=2, x=40, y=35, w=1, h=1, data={175}}
	refreshMapLayerChanges()
	shakeScreen(242)
	playSound(187)
	sleep(1/2)
	setMapLayer{layer=1, x=42, y=35, w=1, h=1, data={52}}
	setMapLayer{layer=2, x=42, y=35, w=1, h=1, data={175}}
	refreshMapLayerChanges()
	shakeScreen(242)
	playSound(187)
	setUserControl(true)
end

map.touch[7]=||do
	if eventFlagGet(711) then return end
	if eventFlagGet(715) then return end
	if eventFlagGet(682) then return end
	eventFlagSet(682, true)
	_0c25fe()
	shakeScreen(242)
	playSound(187)
	setCharSwitchFlags(0xe4)
	if eventFlagGet(417) then
		eventFlagSet(711, true)
	else
		eventFlagSet(715, true)
	end
end

map.touch[8]=||do
	if not eventFlagGet(682) then return end
	eventFlagSet(682, false)
	_0c25ce()
	shakeScreen(242)
	playSound(187)
end

map.touch[19]=||do
	if eventFlagGet(215) then return end
	eventFlagSet(1688, true)
	createObj(16)
	objSetVisible(16, true)
	sortObjects()
	setUserControl(true)
end

-- map.touch[20] only
local _0c32b9=||do
	for i=1,2 do
		changeBackgroundPalette{func=4, color=4, intensity=3, 7, 7}
	end
	for i=1,2 do
		changeBackgroundPalette{func=4, color=4, intensity=3, 7, 7}
		changeBackgroundPalette{func=4, color=4, intensity=3, 6, 6}
	end
	for i=1,31 do
		changeBackgroundPalette{func=4, color=4, intensity=3, 7, 7}
		changeBackgroundPalette{func=4, color=4, intensity=3, 6, 6}
		changeBackgroundPalette{func=4, color=4, intensity=3, 5, 5}
	end
end

map.touch[20]=||do
	if eventFlagGet(215) then return end

	eventFlagSet(1688, false)
	eventFlagSet(215, true)
	createObj(17)
	sortObjects()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	SetPartyForCharFlag()
	PartySetNotSolid()
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		sleep(6/15)
	end}
	sleep(6/4)
	playSound(166)
	setMapLayer{layer=1, x=6, y=47, w=1, h=1, data={18}, refresh=true}
	sleep(1/2)
	playSound(103)
	sleep(1)
	dialog("[LOCKE]!!", {bottomOfScreen=true})
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	dialog("[LOCKE]: You're all safe! [PAUSE] Behold…\nA legendary relic that can restore life.", {bottomOfScreen=true})
	sleep(1/2)
	objSetVisible(17, true)
	playSound(103)
	sleep(1)
	dialog("That looks like. [PAUSE]\nMagicite…[CLEAR][LOCKE]: Correct!\nLegend has it that ages ago the Phoenix was turned to stone.[CLEAR]And many legends are based on facts…[CLEAR]This has some major cracks in it though…\nI fear it may have lost its power over time.", {bottomOfScreen=true})
	sleep(1/2)
	objSetVisible(17, false)
	sleep(1/2)
	setCharSwitchFlags(0xde)
	if eventFlagGet(422) then
		dialog("[CELES]: [LOCKE]…\nThat's for Rachel, isn't it…?", {bottomOfScreen=true})
	end
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
	end}
	sleep(6/4)
	dialog("[LOCKE]: I wasn't able to save Rachel…\nI've lost all sense of purpose…[CLEAR]My life will have no meaning until I can right this terrible wrong…", {bottomOfScreen=true})
	sleep(6/4)
	dialog("Will you come with us?\nOnly as far as Kohlingen…", {bottomOfScreen=true})
	sleep(1)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	fadeOutSong(160)
	fadeOut(4)
	waitForFade()
	eventFlagSet(460, true)
	sleep(2)
	playSong(0)
	setMap{mapIndex=5, dir=3, pos={0x08, 0x07}, noFadeIn=true, async=true}
	objSetVisible(16, false)
	sortObjects()
	partySetActive(2)
	sortObjects()
	updateParty()
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	partySetActive(1)
	sortObjects()
	updateParty()
	objSetVisible(49, false)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	dialog("\n\n\n   The village of Kohlingen… [SLEEP 255][KEYPRESS][END]", {async=true,hideBG=true})
	sleep(1)
	fadeIn(2)
	waitForFade()
	sleep(2)
	fadeOut(2)
	waitForFade()
	_0acb25()		-- common
	createObj(6)
	sortObjects()
	charSetParty(6, 1)
	charSetParty(9, 0)
	charSetParty(0, 0)
	charSetParty(1, 0)
	charSetParty(4, 0)
	charSetParty(5, 0)
	charSetParty(2, 0)
	charSetParty(3, 0)
	charSetParty(11, 0)
	charSetParty(7, 0)
	charSetParty(8, 0)
	charSetParty(10, 0)
	charSetParty(12, 0)
	charSetParty(13, 0)
	sortObjects()
	_0acca4()		-- common
	updateParty()
	eventFlagSet(460, true)
	playSong(0)
	eventFlagSet(1671, true)
	setMap{mapIndex=195, dir=3, pos={0x0a, 0x39}, noFadeIn=true, async=true}
	objSetVisible(49, false)
	createObj(1)
	sortObjects()
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 45, false)
	end}
	setScreenLocked(true)
	objSetSolid(1, false)
	objSetSolid(18, false)
	objSetSolid(19, false)
	objSetSolid(20, false)
	objSetSolid(21, false)
	objSetSolid(22, false)
	objSetSolid(23, false)
	objSetSolid(24, false)
	objSetSolid(25, false)
	objSetSolid(26, false)
	objSetSolid(27, false)
	objSetSolid(28, false)
	objSetSolid(29, false)
	objScript{objIndex=20, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
	end}
	fadeIn(2)
	waitForFade()
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetPos(objIndex, 15, 55)
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 3)
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	objSetVisible(1, true)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 3)
	end}
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 2)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 3, 2)
		sleep(8/15)
	end}
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 24, false)
	end}
	playSound(141)
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetPos(objIndex, 9, 57)
		objSetSpeed(objIndex, 1)
	end}
	sleep(1)
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	sleep(1)
	sleep(6/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 21, false)
	end}
	sleep(3/60)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 21, false)
	end}
	sleep(3/60)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(12/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(2)
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
	end}
	sleep(1)
	dialog"PATRIARCH: If only the Magicite didn't bear those deep cracks…\nI think you've been wasting your time, young man!"
	sleep(1/2)
	playSound(103)
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	for i=1,31 do
		changeSpritePalette{func=1, color=6, intensity=3, 32, 47}
	end
	for i=1,31 do
		changeSpritePalette{func=3, color=6, intensity=3, 32, 47}
	end
	sleep(1/2)
	playSound(103)
	for i=1,31 do
		changeSpritePalette{func=1, color=6, intensity=3, 32, 47}
	end
	for i=1,31 do
		changeSpritePalette{func=3, color=6, intensity=3, 32, 47}
	end
	sleep(1)
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 2)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 1)
	end}
	sleep(1)
	playSound(103)
	_0c3297()
	sleep(1/4)
	_0c32b9()
	sleep(1)
	objScript{objIndex=18, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetPos(objIndex, 8, 53)
	end}
	objScript{objIndex=29, block=true, cb=|objIndex|do
		objSetPos(objIndex, 0, 0)
	end}
	sleep(1/4)
	playSound(108)
	objScript{objIndex=20, cb=|objIndex|do
		objSetPos(objIndex, 8, 53)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetPos(objIndex, 8, 53)
		objJump(objIndex)
		objMoveDiag(objIndex, 3)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetPos(objIndex, 8, 53)
		objJump(objIndex)
		objMoveDiag(objIndex, 0)
	end}
	sleep(14/60)
	objScript{objIndex=21, cb=|objIndex|do
		objSetPos(objIndex, 8, 54)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetPos(objIndex, 7, 52)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objSetPos(objIndex, 9, 52)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetPos(objIndex, 8, 54)
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetPos(objIndex, 7, 52)
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objSetPos(objIndex, 9, 52)
		objMove(objIndex, 2, 3)
	end}
	sleep(14/60)
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 8, 55)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 7, 53)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 9, 53)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 8, 56)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 7, 54)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 9, 54)
	end}
	sleep(5/60)
	objScript{objIndex=21, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 8, 56)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 7, 54)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 9, 54)
	end}
	sleep(5/60)
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	sleep(5/60)
	sleep(1)
	dialog("PATRIARCH: Uwaaaaaa!\nThe Magicite's gonna shatter!", {bottomOfScreen=true})
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	sleep(12/4)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/4)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objAction(objIndex, 45, false)
	end}
	sleep(1)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog("RACHEL: [LOCKE]…", {bottomOfScreen=true})
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog("[LOCKE]: Rachel!!!", {bottomOfScreen=true})
	sleep(1)
	playSong(14)
	sleep(2)
	playSound(103)
	for i=1,2 do
		changeBackgroundPalette{func=1, color=4, intensity=3, 7, 7}
	end
	sleep(1/4)
	for i=1,2 do
		changeBackgroundPalette{func=1, color=4, intensity=3, 7, 7}
		changeBackgroundPalette{func=1, color=4, intensity=3, 6, 6}
	end
	sleep(1/4)
	for i=1,6 do
		changeBackgroundPalette{func=1, color=4, intensity=3, 7, 7}
		changeBackgroundPalette{func=1, color=4, intensity=3, 6, 6}
		changeBackgroundPalette{func=1, color=4, intensity=3, 5, 5}
	end
	sleep(2)
	dialog("RACHEL: [LOCKE]…\nI've dreamed of seeing you.\nI wanted to hear your voice.\n[LOCKE]: Rachel…[CLEAR]RACHEL: The Phoenix has given me so little time.\nI have to leave again soon…[CLEAR]But I have something I must tell you…", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 21, false)
	end}
	sleep(3/60)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 21, false)
	end}
	sleep(3/60)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog("[LOCKE]: ……[CLEAR]RACHEL: [LOCKE]… [PAUSE]… [PAUSE]\nWith you I was so happy…[CLEAR]In the instant that the accident occurred, I thought only of you… [PAUSE][CLEAR]And about the joy you brought me. Thank you, [LOCKE]…\nI'll never forget you… [PAUSE]", {bottomOfScreen=true})
	sleep(2)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objAction(objIndex, 45, false)
	end}
	sleep(1/2)
	playSound(103)
	_0c32b9()
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 1)
	end}
	dialog("[LOCKE]: RACHEL!!!![CLEAR]RACHEL: I have to go now… [PAUSE]\n…I'll always love you…[CLEAR]You must now cast off the anguish you've been harboring inside for so long…\nToday I set your heart free.[CLEAR]You must learn to love yourself again, and regain your self respect.[CLEAR]…… [PAUSE]Phoenix!\nBe reborn again!!\nAnd give your power…to [LOCKE]!!", {bottomOfScreen=true})
	sleep(1)
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 1)
	end}
	sleep(1/2)
	dialog("[LOCKE]: Rachel!!!", {bottomOfScreen=true})
	sleep(6/4)
	sleep(1/2)
	objSetVisible(19, false)
	sleep(14/60)
	objSetVisible(19, true)
	sleep(14/60)
	objSetVisible(19, false)
	sleep(8/60)
	objSetVisible(19, true)
	sleep(8/60)
	for i=1,2 do
		objSetVisible(19, false)
		sleep(6/60)
		objSetVisible(19, true)
		sleep(6/60)
	end
	for i=1,4 do
		objSetVisible(19, false)
		sleep(3/60)
		objSetVisible(19, true)
		sleep(3/60)
	end
	for i=1,4 do
		objSetVisible(19, false)
		sleep(1/60)
		objSetVisible(19, true)
		sleep(1/60)
	end
	objSetVisible(19, false)
	playSound(39)
	objScript{objIndex=22, cb=|objIndex|do
		objSetPos(objIndex, 8, 54)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 1)
	end}
	sleep(2)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetPos(objIndex, 8, 53)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetPos(objIndex, 8, 53)
		objJump(objIndex)
		objMoveDiag(objIndex, 3)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetPos(objIndex, 8, 53)
		objJump(objIndex)
		objMoveDiag(objIndex, 0)
	end}
	sleep(8/60)
	objScript{objIndex=21, cb=|objIndex|do
		objSetPos(objIndex, 8, 54)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetPos(objIndex, 7, 52)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objSetPos(objIndex, 9, 52)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetPos(objIndex, 8, 54)
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetPos(objIndex, 7, 52)
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objSetPos(objIndex, 9, 52)
		objMove(objIndex, 2, 3)
	end}
	sleep(14/60)
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 8, 55)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 7, 53)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 9, 53)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 8, 56)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 7, 54)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 9, 54)
	end}
	sleep(5/60)
	objScript{objIndex=21, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 8, 56)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 7, 54)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 9, 54)
	end}
	sleep(5/60)
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	sleep(12/4)
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 0, 5)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objMove(objIndex, 3, 2)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
		objMoveDiag(objIndex, 0)
	end}
	_0c3297()
	sleep(1/2)
	objScript{objIndex=22, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objSetPos(objIndex, 8, 53)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objSetPos(objIndex, 1, 52)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objSetPos(objIndex, 15, 52)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objSetPos(objIndex, 8, 53)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objSetPos(objIndex, 1, 52)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objSetPos(objIndex, 15, 52)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objSetPos(objIndex, 8, 53)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objSetPos(objIndex, 1, 52)
		objMove(objIndex, 2, 2)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objSetPos(objIndex, 15, 52)
		objMove(objIndex, 2, 2)
	end}
	sleep(14/60)
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=26, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 8, 54)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 1, 53)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 15, 53)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 8, 55)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 1, 54)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 15, 54)
	end}
	sleep(5/60)
	objScript{objIndex=21, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=27, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 8, 55)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 1, 54)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 15, 54)
	end}
	sleep(5/60)
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	objScript{objIndex=28, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetPos(objIndex, 0, 0)
	end}
	sleep(1)

	--begin _0c32db
	for i=1,2 do
		changeBackgroundPalette{func=1, color=4, intensity=3, 7, 7}
		sleep(1/2)
	end
	for i=1,2 do
		changeBackgroundPalette{func=1, color=4, intensity=3, 7, 7}
		changeBackgroundPalette{func=1, color=4, intensity=3, 6, 6}
		sleep(1/2)
	end
	for i=1,8 do
		changeBackgroundPalette{func=1, color=4, intensity=3, 7, 7}
		changeBackgroundPalette{func=1, color=4, intensity=3, 6, 6}
		changeBackgroundPalette{func=1, color=4, intensity=3, 5, 5}
		sleep(1/2)
	end
	--end _0c32db

	sleep(2)
	setLayerVel(3, 0, 10, true)
	sleep(20/4)
	_0c32b9()
	sleep(1)
	setLayerVel(3, 0, 0, true)
	sleep(6/4)
	fadeOutSong(240)
	fadeOut(2)
	waitForFade()
	sleep(16/4)
	eventFlagSet(1671, false)
	setScreenLocked(false)
	setMap{mapIndex=195, dir=3, pos={0x25, 0x39}, noFadeIn=true, async=true}
	playSong(0)
	objSetVisible(49, false)
	createObj(1)
	createObj(6)
	sortObjects()
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetPos(objIndex, 32, 58)
		objSetDir(objIndex, 1)
		objSetSpeed(objIndex, 1)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetPos(objIndex, 34, 55)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(1, true)
	objSetVisible(6, true)
	setScreenLocked(true)
	fadeIn(4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 1, 3)
	end}
	waitForFade()
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	sleep(6/4)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	dialog"[CELES]: [LOCKE]…"
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	dialog"[LOCKE]: Thanks, I'm okay… [PAUSE]\nI feel lighter than air…\nFrom here on… [PAUSE][CLEAR]I'll be all right.\nLet's go!\nWe have work to do!!"
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	eventFlagSet(460, true)
	playSong(13)
	sleep(6/4)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(4/15)
		objSetDir(objIndex, 1)
	end}
	sleep(6/4)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	sleep(12/4)
	fadeOut(2)
	waitForFade()
	PartySetSolid()
	objSetSolid(1, true)
	eventFlagSet(1671, false)
	eventFlagSet(1678, false)
	eventFlagSet(1679, true)
	eventFlagSet(215, true)
	giveEsper(80)
	setCharSwitchFlags(0xde)
	if not eventFlagGet(422) then
		deleteObj(6)
		sortObjects()
	end
	CountParty()		-- common
	if not eventFlagGet(419) then
		createObj(1)
		charSetParty(1, 1)
		sortObjects()
	end
	objSetFullHPMP(1)
	objIncHP(1, math.huge)
	objIncMP(1, math.huge)
	objStatusAnd(1, 0x0000)
	eventFlagSet(753, true)
	objSetVisible(1, false)
	objSetVisible(6, false)
	sortObjects()
	setMap{mapIndex=1, dir=0, pos={0x26, 0x2e}, vehicle=1, async=true}
	vehicleScript{cb=|objIndex|do
		airshipSetPos(38, 48)
	end}
	setMap{mapIndex=189, setParentMap=true, zUpper=true, dir=2, pos={0x1a, 0x06}, noFadeIn=true}
	setMapLayer{layer=1, x=26, y=6, w=1, h=2, data={4, 20}, refresh=true}
	updateParty()
	objSetVisible(49, true)
	sortObjects()
	setScreenLocked(false)
	fadeIn()
	waitForFade()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 6)
	end}
	setScreenLocked(true)
	SetPartyForCharFlag()
	PartySetNotSolid()
	partySetChars(1, 6, 255, 255)
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 3)
	end}
	sleep(1/2)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	dialog"[CELES]: What's up?"
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 2, false)
	end}
	sleep(8/60)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 26, false)
	end}
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 6)
	end}
	objSetVisible(1, false)
	sortObjects()
	sleep(1)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	for i=1,3 do
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objAction(objIndex, 19, false)
		end}
		objScript{objIndex=6, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		sleep(1/4)
	end
	sleep(2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objSetVisible(1, true)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 4)
	end}
	sleep(1/2)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 26, false)
	end}
	sleep(8/60)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
	end}
	sleep(8/60)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 36, false)
	end}
	sleep(1/2)
	dialog"\n[TAB 8]“X-Potion”![CLEAR]\n[TAB 8]“Fenix Down”![CLEAR]\n[TAB 8]“X-Ether”![CLEAR]\n[TAB 8]“Elixir”![CLEAR]\n[TAB 8]“Flame Shld”![CLEAR]\n[TAB 8]“ValiantKnife”![END][LOCKE]: The t"
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 20, false)
	end}
	sleep(1/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"[LOCKE]: The treasures of the Phoenix Cave!"
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 36, false)
	end}
	sleep(1/2)
	dialog"[LOCKE]: Right, let's move out! We have an appointment with Kefka!"
	sleep(3/4)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objAction(objIndex, 33, false)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	sleep(3/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objAction(objIndex, 32, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	setScreenLocked(false)
	PartySetSolid()
	PartyHideAllExceptLeaderAndGiveUserControl()
	giveItem(234)
	giveItem(240)
	giveItem(237)
	giveItem(238)
	giveItem(96)
	giveItem(9)
	eventFlagSet(460, false)
	eventFlagSet(462, false)
	eventFlagSet(703, false)
	eventFlagSet(496, true)
end

return map
