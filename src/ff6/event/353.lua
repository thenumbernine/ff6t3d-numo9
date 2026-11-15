local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map353_ ----------------
-- Cave in the Veldt

local commonEvents = require 'ff6.event.common'
local _0b6acd = commonEvents!._0b6acd
local _0b6ac3 = commonEvents!._0b6ac3
local PostBattle = commonEvents!.PostBattle
local _0ac7fe = commonEvents!._0ac7fe
local DogBark = commonEvents!.DogBark

-- only 353
local _0b6a6e=||do
	tintColors(7, 4, 119)
	tintColors(7, 4, 255)
end

map.touch[0] = commonEvents!.SavePoint
map.npc[5] = DogBark

map.start=||do
	objScript{objIndex=18, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	if not eventFlagGet(366) then return end
	setMapLayer{layer=1, x=43, y=14, w=1, h=1, data={138}}
	setMapLayer{layer=1, x=43, y=10, w=1, h=2, data={146, 52}}
	refreshMapLayerChanges()
end

map.touch[1]=||do
	if eventFlagGet(405) then return end
	DogBark()
	sleep(3/4)
	for i=1,3 do _0ac7fe() end
	eventFlagSet(405, true)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 4)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 2, 4)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	DogBark()
	objScript{objIndex=17, block=true, cb=|objIndex|do
		sleep(7/15)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 0, 4)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 0, 4)
		objSetVisible(objIndex, false)
	end}
	eventFlagSet(1356, false)
	sleep(3/4)
	for i=1,2 do _0ac7fe() end
	dialog("You're…coming with us?", {bottomOfScreen=true})
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	if eventFlagGet(163) then
		eventFlagSet(1363, true)
	else
		eventFlagSet(1362, true)
	end
end

map.touch[2]=||do
	if eventFlagGet(366) or not eventFlagGet(432) or not eventFlagGet(436) then return end
	_0b6ac3()
	setMapLayer{layer=1, x=43, y=14, w=1, h=1, data={138}, refresh=true}
	sleep(3/4)
	_0b6acd()
	setMapLayer{layer=1, x=43, y=10, w=1, h=2, data={146, 52}, refresh=true}
	sleep(3/4)
	shakeScreen(248)
	eventFlagSet(366, true)
end

map.touch[3]=||do
	if eventFlagGet(409) then return end
	sleep(1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(4/15)
		objAction(objIndex, 10, false)
	end}
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 4)
		sleep(8/15)
		objMove(objIndex, 0, 4)
	end}
	setScreenLocked(false)
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 0)
	end}
	DogBark()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 6)
		objMove(objIndex, 3, 1)
		objAction(objIndex, 9, false)
	end}
	dialog("Look at those wounds…", {async=true})
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
		sleep(4/15)
	end}
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMove(objIndex, 0, 3)
		objSetDir(objIndex, 3)
		sleep(5/15)
	end}
	waitForDialogWindow()
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(4/15)
		objSetDir(objIndex, 2)
	end}
	DogBark()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(1/15)
		objAction(objIndex, 31, false)
	end}
	objSetSolid(20, false)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
	end}
	eventBattle{eventBattleOptionsIndex=82, background=63}
	PostBattle()
	eventFlagSet(1365, false)
	objSetVisible(20, false)
	deleteObj(20)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	fadeIn(4)
	waitForFade()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		sleep(3/15)
		objAction(objIndex, 32, false)
		sleep(8/15)
		objSetDir(objIndex, 2)
		sleep(7/15)
		objAction(objIndex, 9, false)
	end}
	dialog"We can't do anything for her here.[CLEAR]Let's take her back to Thamasa using the airship."
	fadeOut(2)
	waitForFade()
	eventFlagSet(1371, true)
	eventFlagSet(1362, false)
	eventFlagSet(1363, false)
	eventFlagSet(1364, false)
	eventFlagSet(460, true)

	--_0b7a0c
	if eventFlagGet(163) then
		eventFlagSet(1382, true)
	else
		eventFlagSet(1366, true)
	end

	setMap{mapIndex=1, dir=1, pos={0xcf, 0x5c}, vehicle=1, async=true}
	vehicleScript{cb=|objIndex|do
		miniMapVisible = true
		changeCameraDir(40)
		changeMoveDir(40)
		sleep(5/60)
		vehicleMove(40, 64)
		sleep(6/60)
		vehicleMove(4, 64)
		sleep(24/60)
		vehicleMove(76, 16)
		vehicleMove(12, 16)
		sleep(43/60)
		vehicleMove(8, 23)
		vehicleMove(2, 5)
		sleep(10/60)
		vehicleMove(2, 2)
		vehicleMove(8, 8)
		sleep(5/60)
		vehicleMove(74, 32)
		sleep(11/60)
		fadeOut()
		sleep(4/60)
		setMap{mapIndex=1, dir=0, pos={0xfb, 0xe7}, vehicle=1, async=true}
		airshipSetPos(250, 231)
		miniMapVisible = false
	end}
	setMap{mapIndex=349, setParentMap=true, zUpper=true, dir=2, pos={0x3f, 0x0d}, noFadeIn=true}
	fadeOutSong(64)
	waitForSPC(3)
	playSong(0)
	setScreenLocked(true)
	objSetVisible(49, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	fadeIn(4)
	waitForFade()
	sleep(16/4)
	objScript{objIndex=36, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(6/15)
		objSetDir(objIndex, 3)
		sleep(14/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=37, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(6/15)
		objSetDir(objIndex, 3)
		sleep(14/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	dialog"You were having a nightmare."
	sleep(3/4)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 2)
		sleep(15/15)
	end}
	pixelateScreen(14)
	sleep(1)
	pixelateScreen(8)
	fadeOut(4)
	waitForFade()
	sleep(2)
	if not eventFlagGet(163) then
		eventFlagSet(1366, true)
		eventFlagSet(1385, true)
		setMap{mapIndex=343, dir=2, pos={0x1c, 0x12}, noFadeIn=true, async=true}
		playSong(0)
		_0b6a6e()
		objSetVisible(49, false)
		sleep(2)
		fadeIn(4)
		pixelateScreen(13)
		sleep(2)
		setScreenLocked(true)
		objScript{objIndex=42, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 3)
		end}
		objScript{objIndex=48, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 3)
		end}
		DogBark()
		sleep(1)
		eventFlagSet(1306, true)
		createObj(40)
		sortObjects()
		objScript{objIndex=40, block=true, cb=|objIndex|do
			objSetPos(objIndex, 29, 14)
		end}
		objSetVisible(40, true)
		objScript{objIndex=40, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 6)
		end}
		DogBark()
		sleep(5/4)
		objScript{objIndex=42, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 2)
		end}
		objScript{objIndex=48, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 2, 2)
		end}
		objScript{objIndex=40, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 6)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 0)
		end}
		DogBark()
		dialog("You came to fetch me…\n[PAUSE]But I won't be coming back…\n[PAUSE]I want you, and the girl,\nto live in a peaceful world…", {async=true,hideBG=true})
		objSetSolid(42, false)
		objSetSolid(40, false)
		objScript{objIndex=42, block=true, cb=|objIndex|do
			sleep(16/15)
			objSetDir(objIndex, 1)
			sleep(3/15)
			objSetDir(objIndex, 0)
			sleep(32/15)
			objSetDir(objIndex, 2)
		end}
		waitForDialogWindow()
		objScript{objIndex=42, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 8)
		end}
		objScript{objIndex=40, cb=|objIndex|do
			objSetDir(objIndex, 1)
			objDisableAnimation(objIndex)
			objMove(objIndex, 3, 1)
			objEnableAnimation(objIndex)
			sleep(5/15)
			objSetDir(objIndex, 2)
		end}
		objWaitFor(40)
		DogBark()
		sleep(3/4)
		objScript{objIndex=40, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 1, 1)
			objMove(objIndex, 0, 3)
			sleep(16/15)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 5)
			sleep(16/15)
			objSetDir(objIndex, 0)
			sleep(4/15)
			objJump(objIndex)
			sleep(3/15)
			objJump(objIndex)
			sleep(5/15)
		end}
		DogBark()
		objScript{objIndex=40, block=true, cb=|objIndex|do
			sleep(5/15)
			objMove(objIndex, 2, 5)
		end}
		eventFlagSet(1306, false)
		eventFlagSet(1385, false)
		objSetSolid(42, true)
		objSetSolid(40, true)
		pixelateScreen(14)
		sleep(1)
		sleep(1/2)
		pixelateScreen(7)
		fadeOut(4)
		waitForFade()
		eventFlagSet(495, true)
		eventFlagSet(406, true)
		eventFlagSet(414, true)
		if not eventFlagGet(295) then goto _0b7ccf end
	end
	--_0b7be3
	eventFlagSet(1367, true)
	setMap{mapIndex=349, dir=2, pos={0x29, 0x15}, noFadeIn=true, async=true}
	playSong(0)
	_0b6a6e()
	objSetVisible(49, false)
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	fadeIn(4)
	pixelateScreen(13)
	sleep(2)
	for i=1,2 do
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 13, false)
		end}
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 12, false)
		end}
	end
	objScript{objIndex=26, block=true, cb=|objIndex|do
		sleep(4/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 1)
	end}
	for i=1,2 do
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 23, false)
		end}
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objSetDir(objIndex, 0)
		end}
	end
	objScript{objIndex=26, block=true, cb=|objIndex|do
		sleep(4/15)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
	end}
	for i=1,2 do
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 13, true)
		end}
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 12, true)
		end}
	end
	objScript{objIndex=26, block=true, cb=|objIndex|do
		sleep(4/15)
		objMove(objIndex, 0, 1)
	end}
	for i=1,2 do
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objAction(objIndex, 22, false)
		end}
		objScript{objIndex=26, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	objScript{objIndex=25, block=true, cb=|objIndex|do
		sleep(9/15)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=26, block=true, cb=|objIndex|do
		sleep(10/15)
		objAction(objIndex, 32, false)
	end}
	playSound(151)
	sleep(1/2)
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		repeat
			objJump(objIndex)
			sleep(4/15)
		until false
	end}
	for i=1,2 do DogBark() end
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(5/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=24, cb=|objIndex|do
		repeat
			objJump(objIndex)
			sleep(4/15)
		until false
	end}
	for i=1,2 do DogBark() end
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
		sleep(16/15)
	end}
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(5/15)
	end}
	for i=1,3 do
		objScript{objIndex=25, block=true, cb=|objIndex|do
			objAction(objIndex, 19, false)
		end}
		objScript{objIndex=25, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	objScript{objIndex=25, block=true, cb=|objIndex|do
		sleep(5/15)
		objAction(objIndex, 9, false)
		sleep(4/15)
	end}
	dialog("Papa…?\n[PAUSE]Where'd he go?\n[PAUSE]Is he ever coming back?", {hideBG=true,bottomOfScreen=true})
	objScript{objIndex=26, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
		sleep(6/15)
		objAction(objIndex, 34, true)
	end}
	objScript{objIndex=24, block=true, cb=|objIndex|do
		sleep(5/15)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
		sleep(6/15)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
		sleep(19/15)
		objSetDir(objIndex, 2)
		sleep(15/15)
		objSetDir(objIndex, 3)
	end}
	DogBark()
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 6)
		objMove(objIndex, 2, 6)
	end}
	sleep(3/4)
	pixelateScreen(14)
	sleep(1)
	sleep(1/2)
	pixelateScreen(8)
	fadeOut(4)
	waitForFade()
	eventFlagSet(1367, false)
	if eventFlagGet(295) then return end
::_0b7ccf::
	sleep(2)
	eventFlagSet(460, false)
	setMap{mapIndex=349, dir=2, pos={0x3f, 0x0d}, noFadeIn=true, async=true}
	objSetVisible(49, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	fadeIn(4)
	pixelateScreen(13)
	sleep(2)
	waitForFade()
	sleep(1)
	fadeInSong(8, 48)
	sleep(1)
	for i=1,2 do _0ac7fe() end
	sleep(1/2)
	dialog"Let's rest here for a moment."
	setScreenLocked(false)
	eventFlagSet(409, true)
	eventFlagSet(496, true)
end

map.npc[7]=||do
	dialog"For some reason he never came near when all 4 of us were together."
end

map.npc[8]=||do
	dialog"We 3 recently went hunting on the Veldt. We saw some weird kid there dressed all in hides…"
end

map.npc[9]=||do
	dialog"In a forest north of the Veldt dwells a frightful dragon.[CLEAR]I suppose no human could ever defeat it…but oh, how free we would be if someone could…"
end

map.npc[10]=||do
	dialog"Reduce the number of people in your party if you want him to approach you."
end

map.npc[6] = require 'ff6.event.324'.npc![0]

return map
