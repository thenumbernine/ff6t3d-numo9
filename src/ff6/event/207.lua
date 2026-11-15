local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map207_ ----------------
-- Jidoor: Owzer's Basement

local commonEvents = require 'ff6.event.common'
local _0b2caa = commonEvents!._0b2caa
local PostBattle = commonEvents!.PostBattle

local jidoorEvents = require 'ff6.event.jidoor'
local InitSong = jidoorEvents!.InitSong
local _0b4928 = jidoorEvents!._0b4928
local _0b46d7 = jidoorEvents!._0b46d7

map.touch[5] = commonEvents!.SavePoint

-- map207 only
local _0b49ab=||do
	setMapLayer{layer=1, x=88, y=49, w=1, h=2, data={5, 21}}
	setMapLayer{layer=1, x=90, y=49, w=1, h=2, data={6, 22}}
	refreshMapLayerChanges()

	--_0b4768
	eventFlagSet(1173, false)
	deleteObj(19)
	objSetVisible(19, false)

	--_0b474c
	eventFlagSet(1172, true)
	createObj(18)
	objSetVisible(18, true)

	playSound(152)
	eventFlagSet(509, true)
	eventFlagSet(508, false)
	startTimer{duration=160, timerIndex=2, cb=0x0b49cf}
end
timerAddrs[0x0b49ab] = assert(_0b49ab)

-- map207 only
local _0b4987=||do
	setMapLayer{layer=1, x=92, y=49, w=1, h=2, data={5, 21}}
	setMapLayer{layer=1, x=88, y=49, w=1, h=2, data={6, 22}}
	refreshMapLayerChanges()

	--_0b4761
	eventFlagSet(1172, false)
	deleteObj(18)
	objSetVisible(18, false)

	--_0b475a
	eventFlagSet(1174, true)
	createObj(20)
	objSetVisible(20, true)

	playSound(152)
	eventFlagSet(508, true)
	eventFlagSet(510, false)
	startTimer{duration=160, timerIndex=1, cb=0x0b49ab}
end
timerAddrs[0x0b4987] = assert(_0b4987)

-- map207 only
local _0b49cf=||do
	setMapLayer{layer=1, x=90, y=49, w=1, h=2, data={5, 21}}
	setMapLayer{layer=1, x=92, y=49, w=1, h=2, data={6, 22}}
	refreshMapLayerChanges()

	--_0b476f
	eventFlagSet(1174, false)
	deleteObj(20)
	objSetVisible(20, false)

	--_0b4753
	eventFlagSet(1173, true)
	createObj(19)
	objSetVisible(19, true)

	playSound(152)
	eventFlagSet(510, true)
	eventFlagSet(509, false)
	startTimer{duration=160, timerIndex=3, cb=0x0b4987}
end
timerAddrs[0x0b49cf] = assert(_0b49cf)

map.start=||do
	createObj(16)
	objSetVisible(16, true)
	sortObjects()
	-- really goto's the next line ...
	--if eventFlagGet(579) or eventFlagGet(595) then end
	eventFlagSet(1160, true)
	if not eventFlagGet(595) then
		changeBackgroundPalette{func=7, color=7, intensity=3}
		changeSpritePalette{func=7, color=7, intensity=3}
		_0b4928()
		eventFlagSet(1159, true)
		eventFlagSet(1167, true)
		eventFlagSet(1168, true)
		eventFlagSet(1169, true)
	end
	if eventFlagGet(588) then
		--_0b4920
		changeBackgroundPalette{func=7, color=7, intensity=3}
		for i=1,5 do
			changeBackgroundPalette{func=4, color=6, intensity=3}
		end
	end
	if eventFlagGet(596) then
		--_0b4c1d
		setMapLayer{layer=1, x=75, y=47, w=3, h=5, data={223, 52, 220, 239, 145, 236, 239, 242, 236, 239, 5, 236, 108, 21, 104}}
		setMapLayer{layer=2, x=75, y=47, w=3, h=5, data={0, 0, 0, 249, 0, 0, 249, 249, 0, 249, 188, 249, 138, 218, 138}}
		refreshMapLayerChanges()
	end
	if eventFlagGet(508) then
		_0b4987()
	end
	if eventFlagGet(509) then
		_0b49ab()
	end
	if eventFlagGet(510) then
		_0b49cf()
	end
	if not eventFlagGet(508)
	and not eventFlagGet(509)
	and not eventFlagGet(510)
	then
		_0b2caa()
	end
	if not eventFlagGet(438) then
		if not eventFlagGet(601) then
			objScript{objIndex=22, cb=|objIndex|do
				objSetSpeed(objIndex, 0)
				repeat
					objMove(objIndex, 0, 1)
					sleep(4/15)
					objMove(objIndex, 2, 1)
					sleep(4/15)
				until false
			end}
		end
		if not eventFlagGet(602) then
			objScript{objIndex=23, cb=|objIndex|do
				objSetSpeed(objIndex, 0)
				repeat
					objMove(objIndex, 2, 1)
					sleep(4/15)
					objMove(objIndex, 0, 1)
					sleep(4/15)
				until false
			end}
		end
		if not eventFlagGet(603) then
			objScript{objIndex=24, cb=|objIndex|do
				objSetSpeed(objIndex, 0)
				repeat
					objMove(objIndex, 0, 1)
					sleep(4/15)
					objMove(objIndex, 2, 1)
					sleep(4/15)
				until false
			end}
		end
		if not eventFlagGet(604) then
			objScript{objIndex=25, cb=|objIndex|do
				objSetSpeed(objIndex, 0)
				repeat
					objMove(objIndex, 2, 1)
					sleep(4/15)
					objMove(objIndex, 0, 1)
					sleep(4/15)
				until false
			end}
		end
	end
	_0b46d7()
	changeMapPalette(15, 17)
	InitSong()
end

map.touch[0]=||do
	if eventFlagGet(595) or eventFlagGet(437) then return end
	if not (eventFlagGet(508) or eventFlagGet(509) or eventFlagGet(510))
	or eventFlagGet(374)
	then
		startTimer{duration=1, timerIndex=0, cb=0x0b49ab}
	end
	eventFlagSet(437, true)
end

map.touch[8]=map.npc[10]:=||do
	if eventFlagGet(600) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objAction(objIndex, 32, false)
		changeLayerPriority(2)
		objDisableAnimation(objIndex)
		objMove(objIndex, 0, 3)
		objSetSpeed(objIndex, 3)
		objJump(objIndex)
		objEnableAnimation(objIndex)
	end}
	playSound(199)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(2/15)
		objSetDir(objIndex, 2)
	end}
	createObj(26)
	sortObjects()
	objSetVisible(26, true)
	objSetSolid(26, false)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
		sleep(2/15)
		objAction(objIndex, 35, true)
		sleep(2/15)
		objAction(objIndex, 35, false)
		sleep(2/15)
		objAction(objIndex, 35, true)
	end}
	eventBattle{eventBattleOptionsIndex=151, background=63}
	PostBattle()
	eventFlagSet(600, true)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		changeLayerPriority(2)
	end}
	fadeIn()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objAction(objIndex, 40, false)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 3)
		changeLayerPriority(0)
		objEnableAnimation(objIndex)
	end}
	playSound(199)
	sleep(1/2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(1/15)
		objSetDir(objIndex, 3)
	end}
	setUserControl(true)
end

map.touch[9]=map.npc[6]:=||do
	if eventFlagGet(601) then return end
	objSetSolid(22, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objDisableAnimation(objIndex)
		objSetDir(objIndex, 0)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 4)
		changeLayerPriority(0)
	end}
	eventBattle{eventBattleOptionsIndex=151, background=63}
	PostBattle()
	eventFlagSet(1197, false)
	deleteObj(22)
	sortObjects()
	objSetVisible(22, false)
	setMapLayer{layer=1, x=73, y=54, w=1, h=1, data={19}, refresh=true}
	fadeIn()
	waitForFade()
	sleep(3/4)
	playSound(166)
	setMapLayer{layer=1, x=73, y=54, w=1, h=1, data={18}, refresh=true}
	giveGP(293)
	dialog"\n[TAB 8]2000 GP inside![END]"
	eventFlagSet(601, true)
	setUserControl(true)
end

map.touch[10]=map.npc[7]:=||do
	if eventFlagGet(602) then return end
	objSetSolid(23, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objDisableAnimation(objIndex)
		objSetDir(objIndex, 0)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=23, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 4)
		changeLayerPriority(0)
	end}
	eventBattle{eventBattleOptionsIndex=151, background=63}
	PostBattle()
	eventFlagSet(1198, false)
	deleteObj(23)
	sortObjects()
	objSetVisible(23, false)
	setMapLayer{layer=1, x=75, y=55, w=1, h=1, data={19}, refresh=true}
	fadeIn()
	waitForFade()
	sleep(3/4)
	playSound(166)
	setMapLayer{layer=1, x=75, y=55, w=1, h=1, data={18}, refresh=true}
	giveItem(232)
	dialog"\n[TAB 8]Found Potion![END]"
	eventFlagSet(602, true)
	setUserControl(true)
end

map.touch[11]=map.npc[8]:=||do
	if eventFlagGet(603) then return end
	objSetSolid(24, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objDisableAnimation(objIndex)
		objSetDir(objIndex, 0)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 4)
		changeLayerPriority(0)
	end}
	eventBattle{eventBattleOptionsIndex=151, background=63}
	PostBattle()
	eventFlagSet(1199, false)
	deleteObj(24)
	sortObjects()
	objSetVisible(24, false)
	setMapLayer{layer=1, x=77, y=54, w=1, h=1, data={19}, refresh=true}
	fadeIn()
	waitForFade()
	sleep(3/4)
	playSound(166)
	setMapLayer{layer=1, x=77, y=54, w=1, h=1, data={18}, refresh=true}
	giveItem(235)
	dialog"\n[TAB 8]Found Ether![END]"
	eventFlagSet(603, true)
	setUserControl(true)
end

map.touch[12]=map.npc[9]:=||do
	if eventFlagGet(604) then return end
	objSetSolid(25, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objDisableAnimation(objIndex)
		objSetDir(objIndex, 0)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 4)
		changeLayerPriority(0)
	end}
	eventBattle{eventBattleOptionsIndex=151, background=63}
	PostBattle()
	eventFlagSet(1200, false)
	deleteObj(25)
	sortObjects()
	objSetVisible(25, false)
	setMapLayer{layer=1, x=79, y=55, w=1, h=1, data={19}, refresh=true}
	fadeIn()
	waitForFade()
	sleep(3/4)
	playSound(166)
	setMapLayer{layer=1, x=79, y=55, w=1, h=1, data={18}, refresh=true}
	giveItem(244)
	dialog"\n[TAB 8]Found Remedy![END]"
	eventFlagSet(604, true)
	setUserControl(true)
end

map.touch[1]=map.touch[2]:=||do
	setMap{mapIndex=207, dir=2, pos={0x71, 0x36}, noFadeIn=true, useStartEvent=true}
	objSetVisible(49, false)
	fadeIn()
	setMapLayer{layer=1, x=113, y=52, w=1, h=2, data={6, 22}, refresh=true}
	playSound(44)
	sleep(1/2)
	objSetVisible(49, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		changeLayerPriority(2)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 2)
		objAction(objIndex, 40, false)
		sleep(8/15)
		changeLayerPriority(0)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 2)
	end}
	setMapLayer{layer=1, x=113, y=52, w=1, h=2, data={5, 21}, refresh=true}
	playSound(152)
	setUserControl(true)
end

map.touch[3]=||do
	eventFlagSet(588, true)
	setMap{mapIndex=207, dir=2, pos={0x47, 0x31}, noFadeIn=true, useStartEvent=true}
	objSetVisible(49, false)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	fadeIn()
	setMapLayer{layer=1, x=71, y=48, w=1, h=2, data={6, 22}, refresh=true}
	playSound(44)
	sleep(1/2)
	objSetVisible(49, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		changeLayerPriority(2)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 3)
		objAction(objIndex, 40, false)
		sleep(8/15)
		changeLayerPriority(0)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 2)
	end}
	setMapLayer{layer=1, x=71, y=48, w=1, h=2, data={5, 21}, refresh=true}
	playSound(152)
	setUserControl(true)
end

map.touch[4]=||do
	setMap{mapIndex=207, dir=2, pos={0x5a, 0x38}, noFadeIn=true, useStartEvent=true}
	objSetVisible(49, false)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	fadeIn()
	setMapLayer{layer=1, x=90, y=55, w=1, h=2, data={6, 22}, refresh=true}
	playSound(44)
	sleep(1/2)
	objSetVisible(49, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		changeLayerPriority(2)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 2)
		objAction(objIndex, 40, false)
		sleep(8/15)
		changeLayerPriority(0)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 2)
	end}
	setMapLayer{layer=1, x=90, y=55, w=1, h=2, data={5, 21}, refresh=true}
	playSound(152)
	setUserControl(true)
end

map.touch[6]=||do
	if eventFlagGet(596) then return end
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	flashScreenColor(32)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	eventBattle{eventBattleOptionsIndex=148, background=32}
	PostBattle()
	sleep(3/4)
	setMapLayer{layer=1, x=75, y=47, w=3, h=5, data={223, 52, 220, 239, 145, 236, 239, 242, 236, 239, 5, 236, 108, 21, 104}}
	setMapLayer{layer=2, x=75, y=47, w=3, h=5, data={0, 0, 0, 249, 0, 0, 249, 249, 0, 249, 188, 249, 138, 218, 138}}
	refreshMapLayerChanges()
	playSound(45)
	fadeIn()
	eventFlagSet(596, true)
end

map.touch[7]=||do
	setMap{mapIndex=207, dir=0, pos={0x55, 0x2e}, noFadeIn=true, useStartEvent=true}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	fadeIn()
	waitForFade()
end

return map
