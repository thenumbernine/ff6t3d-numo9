local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map384_ ----------------
-- Cave to the Sealed Gate: Other Caves

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle
local Return = commonEvents!.Return

-- called by map.start, map.touch[3]
local _0b2fd1=||do
	setMapLayer{layer=1, x=56, y=18, w=5, h=1, data={109, 249, 100, 250, 251}}
	setMapLayer{layer=2, x=56, y=18, w=5, h=1, data={248, 99, 143, 101, 143}}
	refreshMapLayerChanges()
end

-- called by map.start, map.touch[3]
local _0b2fd1=||do
	setMapLayer{layer=1, x=56, y=18, w=5, h=1, data={109, 249, 100, 250, 251}}
	setMapLayer{layer=2, x=56, y=18, w=5, h=1, data={248, 99, 143, 101, 143}}
	refreshMapLayerChanges()
end
-- called by map.start, map.touch[4]
local _0b303e=||do
	setMapLayer{layer=1, x=62, y=10, w=1, h=1, data={138}}
	setMapLayer{layer=1, x=63, y=9, w=3, h=3, data={69, 1, 67, 85, 1, 83, 168, 123, 170}}
	setMapLayer{layer=2, x=63, y=9, w=3, h=3, data={127, 198, 127, 143, 208, 143, 99, 116, 117}}
	refreshMapLayerChanges()
end
-- called by map.start, map.touch[11]
local _0b362b=||do
	setMapLayer{layer=1, x=112, y=15, w=1, h=1, data={138}}
end
-- called by map.start, map.touch[11]
local _0b3632=||do
	setMapLayer{layer=1, x=102, y=12, w=7, h=9, data={17, 162, 163, 164, 17, 17, 17, 171, 28, 146, 28, 172, 172, 171, 17, 106, 107, 108, 17, 17, 17, 17, 131, 138, 134, 164, 17, 17, 98, 106, 148, 146, 28, 28, 28, 114, 99, 106, 110, 84, 102, 17, 115, 131, 116, 126, 117, 118, 17, 17, 131, 116, 116, 117, 17, 17, 17, 17, 131, 110, 17, 17, 17}}
	setMapLayer{layer=2, x=102, y=12, w=7, h=8, data={143, 208, 143, 208, 143, 208, 143, 143, 206, 143, 203, 143, 208, 143, 127, 192, 127, 192, 127, 192, 127, 143, 208, 116, 208, 143, 208, 143, 193, 106, 143, 1, 203, 172, 174, 209, 0, 0, 1, 192, 214, 143, 209, 192, 0, 0, 192, 230, 127, 242, 241, 0, 0, 230, 127, 127}}
	refreshMapLayerChanges()
end

map.touch[0]=||do
	setMap{mapIndex=382, dir=0, pos={0x1f, 0x29}}
end

map.start=||do
	if eventFlagGet(507) then
		--_0b2eea
		setMapLayer{layer=1, x=41, y=11, w=5, h=1, data={171, 171, 171, 171, 171}}
		setMapLayer{layer=2, x=41, y=11, w=5, h=1, data={143, 143, 143, 143, 143}}
		refreshMapLayerChanges()
	end
	if eventFlagGet(505) and eventFlagGet(506) then
		--_0b2ebc
		setMapLayer{layer=1, x=48, y=12, w=3, h=1, data={28, 171, 28}}
		setMapLayer{layer=2, x=48, y=12, w=3, h=1, data={203, 143, 206}}
		refreshMapLayerChanges()
	end
	if eventFlagGet(506) then
		_0b2fd1()
	end
	if eventFlagGet(371) then
		_0b303e()
	end
	if eventFlagGet(372) then
		--_0b3148
		setMapLayer{layer=1, x=71, y=14, w=1, h=1, data={138}}
		setMapLayer{layer=1, x=76, y=16, w=1, h=3, data={151, 176, 176}}
		setMapLayer{layer=1, x=76, y=19, w=1, h=3, data={176, 176, 176}}
		setMapLayer{layer=1, x=76, y=22, w=1, h=3, data={160, 160, 177}}
		setMapLayer{layer=2, x=76, y=22, w=1, h=1, data={1}}
		setMapLayer{layer=1, x=76, y=25, w=1, h=3, data={161, 161, 161}}
		refreshMapLayerChanges()
	end
	if eventFlagGet(373) then
		--_0b31ca
		setMapLayer{layer=2, x=89, y=29, w=1, h=1, data={122}}
		setMapLayer{layer=1, x=94, y=25, w=1, h=2, data={1, 1}}
		setMapLayer{layer=2, x=94, y=25, w=1, h=2, data={198, 208}}
		setMapLayer{layer=1, x=94, y=24, w=1, h=3, data={1, 1, 123}}
		setMapLayer{layer=2, x=94, y=24, w=1, h=3, data={198, 1, 208}}
		refreshMapLayerChanges()
	end
	if eventFlagGet(499) then
		--_0b3233
		setMapLayer{layer=1, x=96, y=18, w=1, h=1, data={122}}
		setMapLayer{layer=1, x=94, y=16, w=1, h=3, data={160, 177, 177}}
		setMapLayer{layer=1, x=94, y=13, w=1, h=3, data={151, 176, 160}}
		setMapLayer{layer=1, x=97, y=12, w=1, h=1, data={115}}
		refreshMapLayerChanges()
	end
	if eventFlagGet(500) then
		--_0b3281
		setMapLayer{layer=1, x=99, y=18, w=1, h=1, data={122}}
		setMapLayer{layer=1, x=99, y=16, w=1, h=1, data={100}}
		refreshMapLayerChanges()
	end
	if eventFlagGet(501) then
		--_0b32a9
		setMapLayer{layer=1, x=104, y=16, w=1, h=1, data={9}}
		setMapLayer{layer=1, x=109, y=10, w=5, h=13, data={17, 17, 17, 17, 174, 17, 17, 17, 110, 17, 17, 17, 17, 126, 17, 17, 162, 163, 142, 164, 173, 28, 146, 150, 92, 17, 106, 151, 107, 108, 17, 83, 160, 9, 101, 98, 48, 176, 148, 50, 28, 28, 146, 146, 108, 98, 106, 107, 108, 84, 114, 114, 116, 85, 83, 114, 114, 116, 85, 83, 17, 114, 131, 99, 133}}
		setMapLayer{layer=2, x=109, y=10, w=5, h=13, data={192, 127, 192, 127, 192, 208, 143, 208, 208, 208, 192, 127, 192, 127, 192, 208, 208, 208, 208, 208, 192, 206, 1, 1, 1, 208, 1, 1, 1, 1, 192, 1, 1, 85, 85, 193, 1, 1, 1, 1, 172, 206, 1, 1, 192, 193, 143, 1, 1, 208, 209, 173, 192, 127, 192, 209, 173, 192, 127, 230, 208, 243, 245, 245, 246}}
		setMapLayer{layer=1, x=109, y=10, w=5, h=13, data={17, 17, 17, 110, 174, 17, 17, 17, 126, 17, 17, 162, 163, 142, 164, 173, 28, 146, 150, 92, 17, 106, 151, 107, 108, 17, 83, 160, 9, 101, 98, 48, 176, 148, 50, 28, 28, 146, 146, 108, 17, 106, 107, 108, 84, 98, 114, 116, 85, 83, 98, 114, 116, 85, 117, 114, 98, 115, 85, 83, 17, 114, 131, 99, 133}}
		setMapLayer{layer=2, x=109, y=10, w=5, h=13, data={208, 143, 208, 208, 208, 192, 127, 192, 127, 192, 208, 208, 208, 208, 208, 192, 206, 1, 1, 1, 208, 1, 1, 1, 1, 192, 1, 1, 85, 85, 193, 1, 1, 1, 1, 172, 206, 1, 1, 192, 192, 143, 1, 1, 208, 193, 173, 192, 127, 192, 209, 173, 192, 127, 192, 241, 173, 192, 127, 230, 208, 243, 245, 245, 246}}
		refreshMapLayerChanges()
	end
	if eventFlagGet(502) then
		_0b362b()
		_0b3632()
	end
	if eventFlagGet(503) then
		--_0b3867
		setMapLayer{layer=1, x=113, y=10, w=1, h=1, data={171}, refresh=true}
	end
	if eventFlagGet(121) then
		--_0b2aa6
		setMapLayer{layer=1, x=4, y=41, w=3, h=4, data={146, 146, 1, 146, 62, 146, 17, 146, 17, 1, 17, 1}}
		setMapLayer{layer=2, x=4, y=41, w=3, h=4, data={180, 1, 51, 233, 91, 232, 1, 2, 1, 1, 1, 1}}
		refreshMapLayerChanges()
	end
end

map.touch[2]=||do
	if eventFlagGet(505) then return end
	setUserControl(true)
	for i=1,29 do
		playSound(150)
		sleep(1/4)
	end
	shakeScreen(246)
	playSound(165)
	sleep(2)
	shakeScreen(244)
	sleep(1)
	setMapLayer{layer=1, x=45, y=11, w=1, h=1, data={171}}
	setMapLayer{layer=2, x=45, y=11, w=1, h=1, data={143}}
	refreshMapLayerChanges()
	playSound(152)
	setMapLayer{layer=1, x=44, y=11, w=1, h=1, data={171}}
	setMapLayer{layer=2, x=44, y=11, w=1, h=1, data={143}}
	refreshMapLayerChanges()
	playSound(152)
	setMapLayer{layer=1, x=43, y=11, w=1, h=1, data={171}}
	setMapLayer{layer=2, x=43, y=11, w=1, h=1, data={143}}
	refreshMapLayerChanges()
	playSound(152)
	setMapLayer{layer=1, x=42, y=11, w=1, h=1, data={171}}
	setMapLayer{layer=2, x=42, y=11, w=1, h=1, data={143}}
	refreshMapLayerChanges()
	playSound(152)
	setMapLayer{layer=1, x=41, y=11, w=1, h=1, data={171}}
	setMapLayer{layer=2, x=41, y=11, w=1, h=1, data={143}}
	refreshMapLayerChanges()
	playSound(152)
	eventFlagSet(505, true)
	eventFlagSet(507, true)
end
map.touch[1]=||do
	if not eventFlagGet(505) then return end
	setMapLayer{layer=1, x=40, y=8, w=6, h=7, data={17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 17, 171, 17, 17, 17, 17, 114, 17, 17, 17, 17, 17, 114, 164, 17, 17, 17, 17, 17, 146, 164, 17, 17, 17, 17}}
	setMapLayer{layer=2, x=40, y=8, w=6, h=7, data={208, 143, 127, 192, 127, 192, 192, 143, 143, 208, 143, 208, 208, 143, 127, 192, 127, 192, 192, 143, 192, 127, 127, 193, 208, 143, 208, 143, 143, 209, 192, 143, 192, 127, 127, 242, 208, 143, 208, 143, 208, 127}}
	refreshMapLayerChanges()
	shakeScreen(243)
	playSound(152)
	eventFlagSet(505, false)
end

map.touch[3]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	setMapLayer{layer=1, x=58, y=17, w=1, h=1, data={138}, refresh=true}
	playSound(150)
	sleep(1/2)
	playSound(169)
	_0b2fd1()
	playSound(186)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objDisableAnimation(objIndex)
	end}
	for i=1,2 do
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 22, false)
			sleep(1/15)
			objAction(objIndex, 31, false)
		end}
	end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		objAction(objIndex, 9, false)
		objAction(objIndex, 40, false)
		objMove(objIndex, 2, 5)
	end}
	playSound(152)
	shakeScreen(243)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	playSound(199)
	sleep(3/4)
	setMapLayer{layer=1, x=48, y=12, w=3, h=1, data={28, 171, 28}}
	setMapLayer{layer=2, x=48, y=12, w=3, h=1, data={203, 143, 206}}
	refreshMapLayerChanges()
	playSound(187)
	dialog"\n    Heard a distant sound…"
	eventFlagSet(505, true)
	eventFlagSet(506, true)
end
map.touch[4]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	setMapLayer{layer=1, x=62, y=10, w=1, h=1, data={138}, refresh=true}
	playSound(150)
	sleep(1/2)
	_0b303e()
	shakeScreen(241)
	playSound(187)
	eventFlagSet(371, true)
end
map.touch[5]=map.npc[3]:=||do
	if eventFlagGet(437) then return end
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	setMapLayer{layer=1, x=66, y=10, w=1, h=1, data={138}, refresh=true}
	playSound(150)
	sleep(1/2)
	eventFlagSet(1157, true)
	createObj(19)
	sortObjects()
	objSetVisible(19, true)
	playSound(186)
	objSetSolid(19, false)
	objScript{objIndex=19, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objDisableAnimation(objIndex)
		objMove(objIndex, 2, 7)
		objEnableAnimation(objIndex)
		objSetDir(objIndex, 1)
	end}
	sleep(3/4)
	playSound(181)
	objWaitFor(19)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	eventBattle{eventBattleOptionsIndex=149, background=63}
	PostBattle()
	fadeIn(4)
	waitForFade()
	dialog"N…nuts!!! I thought I had the monopoly on the stuff buried in the plaza beneath the grand stairway…"
	sleep(1)
	objScript{objIndex=19, block=true, cb=|objIndex|do
		objSetPos(objIndex, 65, 4)
	end}
	eventFlagSet(1157, false)
	deleteObj(19)
	sortObjects()
	objSetVisible(19, false)
	eventFlagSet(437, true)
end
map.touch[15]=||do
	if not eventFlagGet(436) then return end
	if eventFlagGet(589) then return end
	if math.random() < .5 then return end
	dialog"\nThere's something under the ground…"
	sleep(3/4)
	playSound(27)
	dialog"\n[TAB 8]Got “Inviz Edge.”[END]"
	giveItem(174)
	eventFlagSet(589, true)
end
map.touch[16]=||do
	if not eventFlagGet(436) then return end
	if eventFlagGet(590) then return end
	if math.random() < .5 then return end
	dialog"\nThere's something under the ground…"
	sleep(3/4)
	playSound(27)
	dialog"\n[TAB 8]Got “Water Skean.”[END]"
	giveItem(172)
	eventFlagSet(590, true)
end
map.touch[17]=||do
	if not eventFlagGet(436) then return end
	if eventFlagGet(591) then return end
	if math.random() < .5 then return end
	dialog"\nThere's something under the ground…"
	sleep(3/4)
	playSound(27)
	dialog"\n[TAB 8]Found Remedy![END]"
	giveItem(244)
	eventFlagSet(591, true)
end
map.touch[18]=||do
	if not eventFlagGet(436) then return end
	if eventFlagGet(592) then return end
	if math.random() < .5 then return end
	dialog"\nThere's something under the ground…"
	sleep(3/4)
	playSound(27)
	dialog"\n[TAB 8]2000 GP inside![END]"
	giveGP(293)
	eventFlagSet(592, true)
end

map.touch[6]=||do
	if eventFlagGet(372) then return end
	if not eventFlagGet(432) or not eventFlagGet(436) then return end
	setMapLayer{layer=1, x=71, y=14, w=1, h=1, data={138}, refresh=true}
	playSound(150)
	sleep(1/2)
	setMapLayer{layer=1, x=76, y=16, w=1, h=3, data={151, 176, 176}, refresh=true}
	shakeScreen(241)
	playSound(187)
	sleep(1/2)
	setMapLayer{layer=1, x=76, y=19, w=1, h=3, data={176, 176, 176}, refresh=true}
	shakeScreen(241)
	playSound(187)
	sleep(1/2)
	setMapLayer{layer=1, x=76, y=22, w=1, h=3, data={160, 160, 177}}
	setMapLayer{layer=2, x=76, y=22, w=1, h=1, data={1}}
	refreshMapLayerChanges()
	shakeScreen(241)
	playSound(187)
	sleep(1/2)
	setMapLayer{layer=1, x=76, y=25, w=1, h=3, data={161, 161, 161}, refresh=true}
	shakeScreen(241)
	playSound(187)
	eventFlagSet(372, true)
end

map.touch[7]=||do
	if eventFlagGet(437) then return end
	if eventFlagGet(373) then return end
	setMapLayer{layer=2, x=89, y=29, w=1, h=1, data={122}, refresh=true}
	playSound(150)
	sleep(1/2)
	setMapLayer{layer=1, x=94, y=25, w=1, h=2, data={1, 1}}
	setMapLayer{layer=2, x=94, y=25, w=1, h=2, data={198, 208}}
	refreshMapLayerChanges()
	shakeScreen(241)
	playSound(187)
	sleep(1/4)
	setMapLayer{layer=1, x=94, y=24, w=1, h=3, data={1, 1, 123}}
	setMapLayer{layer=2, x=94, y=24, w=1, h=3, data={198, 1, 208}}
	refreshMapLayerChanges()
	shakeScreen(241)
	playSound(187)
	eventFlagSet(437, true)
	eventFlagSet(373, true)
end
map.touch[8]=||do
	if eventFlagGet(499) then return end
	setMapLayer{layer=1, x=96, y=18, w=1, h=1, data={122}, refresh=true}
	playSound(150)
	sleep(1/2)
	setMapLayer{layer=1, x=94, y=16, w=1, h=3, data={160, 177, 177}, refresh=true}
	playSound(187)
	sleep(1/2)
	setMapLayer{layer=1, x=94, y=13, w=1, h=3, data={151, 176, 160}, refresh=true}
	playSound(187)
	sleep(1/2)
	setMapLayer{layer=1, x=97, y=12, w=1, h=1, data={115}, refresh=true}
	playSound(187)
	eventFlagSet(499, true)
end
map.touch[9]=||do
	if eventFlagGet(500) then return end
	setMapLayer{layer=1, x=99, y=18, w=1, h=1, data={122}, refresh=true}
	playSound(150)
	sleep(1/2)
	setMapLayer{layer=1, x=99, y=16, w=1, h=1, data={100}, refresh=true}
	playSound(187)
	eventFlagSet(500, true)
end

map.touch[10]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then
		return
	elseif not eventFlagGet(501) then
		setMapLayer{layer=1, x=104, y=16, w=1, h=1, data={9}, refresh=true}
		playSound(150)
		sleep(1/2)
		setMapLayer{layer=1, x=109, y=10, w=5, h=13, data={17, 17, 17, 17, 174, 17, 17, 17, 110, 17, 17, 17, 17, 126, 17, 17, 162, 163, 142, 164, 173, 28, 146, 150, 92, 17, 106, 151, 107, 108, 17, 83, 160, 9, 101, 98, 48, 176, 148, 50, 28, 28, 146, 146, 108, 98, 106, 107, 108, 84, 114, 114, 116, 85, 83, 114, 114, 116, 85, 83, 17, 114, 131, 99, 133}}
		setMapLayer{layer=2, x=109, y=10, w=5, h=13, data={192, 127, 192, 127, 192, 208, 143, 208, 208, 208, 192, 127, 192, 127, 192, 208, 208, 208, 208, 208, 192, 206, 1, 1, 1, 208, 1, 1, 1, 1, 192, 1, 1, 85, 85, 193, 1, 1, 1, 1, 172, 206, 1, 1, 192, 193, 143, 1, 1, 208, 209, 173, 192, 127, 192, 209, 173, 192, 127, 230, 208, 243, 245, 245, 246}}
		refreshMapLayerChanges()
		shakeScreen(241)
		playSound(187)
		sleep(1/2)
		setMapLayer{layer=1, x=109, y=10, w=5, h=13, data={17, 17, 17, 110, 174, 17, 17, 17, 126, 17, 17, 162, 163, 142, 164, 173, 28, 146, 150, 92, 17, 106, 151, 107, 108, 17, 83, 160, 9, 101, 98, 48, 176, 148, 50, 28, 28, 146, 146, 108, 17, 106, 107, 108, 84, 98, 114, 116, 85, 83, 98, 114, 116, 85, 117, 114, 98, 115, 85, 83, 17, 114, 131, 99, 133}}
		setMapLayer{layer=2, x=109, y=10, w=5, h=13, data={208, 143, 208, 208, 208, 192, 127, 192, 127, 192, 208, 208, 208, 208, 208, 192, 206, 1, 1, 1, 208, 1, 1, 1, 1, 192, 1, 1, 85, 85, 193, 1, 1, 1, 1, 172, 206, 1, 1, 192, 192, 143, 1, 1, 208, 193, 173, 192, 127, 192, 209, 173, 192, 127, 192, 241, 173, 192, 127, 230, 208, 243, 245, 245, 246}}
		refreshMapLayerChanges()
		shakeScreen(241)
		playSound(187)
		eventFlagSet(501, true)
	else
		--_0b3506
		setMapLayer{layer=1, x=104, y=16, w=1, h=1, data={9}, refresh=true}
		playSound(150)
		sleep(1/2)
		setMapLayer{layer=1, x=109, y=10, w=5, h=13, data={17, 17, 17, 17, 174, 17, 17, 17, 110, 17, 17, 17, 17, 126, 17, 17, 162, 163, 142, 164, 173, 28, 146, 150, 92, 17, 106, 151, 107, 108, 17, 83, 160, 9, 101, 98, 48, 176, 148, 50, 28, 28, 146, 146, 108, 98, 106, 107, 108, 84, 114, 114, 116, 85, 83, 114, 114, 116, 85, 83, 17, 114, 131, 99, 133}}
		setMapLayer{layer=2, x=109, y=10, w=5, h=13, data={192, 127, 192, 127, 192, 208, 143, 208, 208, 208, 192, 127, 192, 127, 192, 208, 208, 208, 208, 208, 192, 206, 1, 1, 1, 208, 1, 1, 1, 1, 192, 1, 1, 85, 85, 193, 1, 1, 1, 1, 172, 206, 1, 1, 192, 193, 143, 1, 1, 208, 209, 173, 192, 127, 192, 209, 173, 192, 127, 230, 208, 243, 245, 245, 246}}
		refreshMapLayerChanges()
		shakeScreen(241)
		playSound(187)
		sleep(1/2)
		setMapLayer{layer=1, x=109, y=11, w=5, h=12, data={17, 17, 17, 17, 17, 17, 17, 17, 110, 17, 17, 17, 17, 126, 17, 17, 162, 163, 142, 164, 173, 28, 146, 150, 92, 17, 106, 151, 107, 108, 17, 83, 160, 9, 101, 98, 48, 176, 148, 50, 28, 28, 146, 146, 108, 98, 106, 107, 108, 84, 114, 114, 116, 85, 83, 17, 114, 131, 99, 133}}
		setMapLayer{layer=2, x=109, y=11, w=5, h=12, data={192, 127, 192, 127, 192, 208, 143, 208, 208, 208, 192, 127, 192, 127, 192, 208, 208, 208, 208, 208, 192, 206, 1, 1, 1, 208, 1, 1, 1, 1, 192, 1, 1, 85, 85, 193, 1, 1, 1, 1, 172, 206, 1, 1, 192, 193, 143, 1, 1, 208, 209, 173, 192, 127, 230, 208, 243, 245, 245, 246}}
		refreshMapLayerChanges()
		shakeScreen(241)
		playSound(187)
		eventFlagSet(501, false)
	end
end

map.touch[11]=||do
	if not eventFlagGet(432) or not eventFlagGet(436) then
		return
	elseif not eventFlagGet(502) then
		_0b362b()
		playSound(150)
		sleep(1/2)
		_0b3632()
		shakeScreen(241)
		playSound(187)
		eventFlagSet(502, true)
	else
		--_0b376b
		setMapLayer{layer=1, x=112, y=15, w=1, h=1, data={9}, refresh=true}
		playSound(150)
		sleep(1/2)
		setMapLayer{layer=1, x=102, y=12, w=7, h=9, data={17, 17, 17, 17, 17, 17, 17, 17, 162, 163, 164, 17, 17, 17, 171, 28, 146, 28, 172, 172, 171, 17, 106, 107, 108, 17, 17, 17, 17, 131, 138, 134, 164, 17, 17, 98, 106, 148, 146, 28, 28, 28, 114, 99, 106, 110, 84, 118, 17, 17, 131, 116, 126, 117, 17, 17, 17, 17, 131, 110, 17, 17, 17}}
		setMapLayer{layer=2, x=102, y=12, w=7, h=9, data={143, 208, 143, 208, 143, 208, 143, 127, 192, 127, 192, 127, 192, 127, 143, 206, 143, 203, 143, 208, 143, 127, 192, 127, 192, 127, 127, 127, 143, 208, 116, 208, 143, 208, 143, 209, 106, 143, 1, 203, 172, 171, 241, 0, 0, 1, 24, 230, 143, 127, 241, 0, 0, 230, 127, 127, 143, 192, 243, 0, 143, 208, 143}}
		refreshMapLayerChanges()
		shakeScreen(241)
		playSound(187)
		eventFlagSet(502, false)
	end
end

local _0b386e=||do
	if not eventFlagGet(503) then
		playSound(150)
		sleep(1/2)
		setMapLayer{layer=1, x=113, y=10, w=1, h=1, data={17}, refresh=true}
		playSound(169)
		eventFlagSet(503, true)
	else
		--_0b3882
		playSound(150)
		sleep(1/2)
		setMapLayer{layer=1, x=113, y=10, w=1, h=1, data={171}, refresh=true}
		playSound(169)
		eventFlagSet(503, false)
	end
end
map.touch[12]=||do
	if not eventFlagGet(433) or not eventFlagGet(436) then return end
	if not eventFlagGet(504) then
		setMapLayer{layer=1, x=100, y=13, w=1, h=1, data={18}, refresh=true}
		eventFlagSet(504, true)
	end
	dialog"There's a switch inside.\nWhat will you do?\n[PROMPT] (Flick the switch.)\n[PROMPT] (Leave it alone.)"
	return callForDialogResult(assert(_0b386e), assert(Return))
end
map.touch[13]=||do
	if not eventFlagGet(434) or not eventFlagGet(436) then return end
	if not eventFlagGet(504) then
		setMapLayer{layer=1, x=100, y=13, w=1, h=1, data={18}, refresh=true}
		eventFlagSet(504, true)
	end
	dialog"There's a switch inside.\nWhat will you do?\n[PROMPT] (Flick the switch.)\n[PROMPT] (Leave it alone.)"
	return callForDialogResult(assert(_0b386e), assert(Return))
end
map.touch[14]=||do
	if not eventFlagGet(435) or not eventFlagGet(436) then return end
	if not eventFlagGet(504) then
		setMapLayer{layer=1, x=100, y=13, w=1, h=1, data={18}, refresh=true}
		eventFlagSet(504, true)
	end
	dialog"There's a switch inside.\nWhat will you do?\n[PROMPT] (Flick the switch.)\n[PROMPT] (Leave it alone.)"
	return callForDialogResult(assert(_0b386e), assert(Return))
end

map.npc[0]=map.npc[1]:=map.npc[2]:=||do
	dialog"Anyway,\nlet's return to the airship."
end

return map
