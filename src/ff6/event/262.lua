local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map262_ ----------------
-- Magitek Factory: Upper Room

local _0c7666=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 2, 4)
	end}
	setMap{mapIndex=263, dir=2, pos={0x10, 0x09}, useStartEvent=true}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 9, true)
		objMove(objIndex, 2, 6)
		objMove(objIndex, 1, 3)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 1)
		objEnableAnimation(objIndex)
		objJump(objIndex)
		objMoveDiag(objIndex, 1)
	end}
	setUserControl(true)
end

map.touch[21]=||do
	if not eventFlagGet(105) then return end
	setMap{mapIndex=240, dir=2, pos={0x3a, 0x03}, useStartEvent=true}
end

map.start=||do
	changeMapPalette(14, 12)
	changeMapPalette(15, 10)
	if eventFlagGet(105) then
		shakeScreen(246)
		setMapLayer{layer=1, x=18, y=22, w=5, h=4, data={81, 208, 81, 208, 81, 96, 81, 96, 2, 96, 148, 208, 148, 240, 148, 209, 105, 3, 2, 165}, refresh=true}
		setMapLayer{layer=2, x=18, y=22, w=5, h=4, data={196, 1, 196, 197, 198, 212, 1, 212, 213, 214, 176, 113, 176, 1, 177, 128, 129, 130, 242, 125}, refresh=true}
	end
	if eventFlagGet(438) then return end
	objScript{objIndex=16, cb=|objIndex|do
		repeat
			objMove(objIndex, 2, 3)
			objMove(objIndex, 2, 3)
			objMove(objIndex, 2, 3)
			objMove(objIndex, 2, 3)
			objSetPos(objIndex, 24, 25)
		until false
	end}
	objScript{objIndex=17, cb=|objIndex|do
		repeat
			objMove(objIndex, 2, 3)
			objMove(objIndex, 2, 3)
			objMove(objIndex, 2, 3)
			objSetPos(objIndex, 24, 25)
			objMove(objIndex, 2, 3)
		until false
	end}
	objScript{objIndex=18, cb=|objIndex|do
		repeat
			objMove(objIndex, 2, 3)
			objMove(objIndex, 2, 3)
			objSetPos(objIndex, 24, 25)
			objMove(objIndex, 2, 3)
			objMove(objIndex, 2, 3)
		until false
	end}
	objScript{objIndex=19, cb=|objIndex|do
		repeat
			objMove(objIndex, 2, 3)
			objSetPos(objIndex, 24, 25)
			objMove(objIndex, 2, 3)
			objMove(objIndex, 2, 3)
			objMove(objIndex, 2, 3)
		until false
	end}
	objScript{objIndex=20, cb=|objIndex|do
		repeat
			objMove(objIndex, 1, 3)
			eventFlagSet(625, true)
			sleep(2/15)
			eventFlagSet(625, false)
			objMove(objIndex, 3, 3)
			eventFlagSet(624, true)
			sleep(2/15)
			eventFlagSet(624, false)
		until false
	end}
end

map.touch[0]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 9, false)
		objDisableAnimation(objIndex)
		objMoveDiag(objIndex, 2)
	end}
	if not eventFlagGet(559) then return _0c7666() end
end

map.touch[1]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 9, false)
		objDisableAnimation(objIndex)
		objMove(objIndex, 3, 1)
	end}
	return _0c7666()
end

map.touch[2]=||do
	playSound(223)
	objScript{objIndex=49, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 3)
	end}
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 3)
	end}
	spcInterrupt(0x0000f2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objEnableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
	end}
	playSound(223)
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 3)
	end}
	spcInterrupt(0x0000f2)
	setUserControl(true)
end

map.touch[3]=||do
	playSound(223)
	objScript{objIndex=49, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 3)
	end}
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 3)
	end}
	spcInterrupt(0x0000f2)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objEnableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 0, 1)
	end}
	playSound(223)
	objScript{objIndex=26, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 3)
	end}
	spcInterrupt(0x0000f2)
	setUserControl(true)
end

map.touch[4]=||do
	if not eventFlagGet(433) or not eventFlagGet(436) or not eventFlagGet(624) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		changeLayerPriority(2)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, true)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 3)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		objAction(objIndex, 9, true)
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	setUserControl(true)
end

map.touch[5]=||do
	if not eventFlagGet(435) or not eventFlagGet(436) or not eventFlagGet(625) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		changeLayerPriority(2)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, false)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 3)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
		objAction(objIndex, 9, false)
		objEnableAnimation(objIndex)
		changeLayerPriority(0)
	end}
	setUserControl(true)
end

map.touch[6]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 9, false)
		changeLayerPriority(3)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 8)
		objEnableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		changeLayerPriority(0)
	end}
	clearOverlay()
	setUserControl(true)
end

map.touch[7]=map.touch[8]:=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 23, false)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	setUserControl(true)
end

map.touch[9]=||do
	if eventFlagGet(105) then return end
	if eventFlagGet(437) then return end
	setMapLayer{layer=1, x=19, y=24, w=1, h=2, data={240, 2}}
	setMapLayer{layer=2, x=19, y=24, w=1, h=2, data={1, 242}}
	refreshMapLayerChanges()
	eventFlagSet(437, true)
end

map.touch[10]=||do
	if eventFlagGet(105) then return end
	if eventFlagGet(437) then return end
	setMapLayer{layer=1, x=19, y=24, w=1, h=2, data={51, 2}}
	setMapLayer{layer=2, x=19, y=24, w=1, h=2, data={202, 218}}
	refreshMapLayerChanges()
	eventFlagSet(437, true)
end

map.touch[11]=||do
	if eventFlagGet(105) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objDisableAnimation(objIndex)
		objAction(objIndex, 27, false)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 27, true)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 27, false)
		objMove(objIndex, 2, 1)
		changeLayerPriority(3)
		objAction(objIndex, 27, true)
		objMove(objIndex, 2, 2)
		objAction(objIndex, 9, false)
	end}
	setMapLayer{layer=1, x=19, y=24, w=1, h=2, data={51, 2}}
	setMapLayer{layer=2, x=19, y=24, w=1, h=2, data={202, 218}}
	refreshMapLayerChanges()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 4)
		changeLayerPriority(2)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
		changeLayerPriority(3)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 3)
		objEnableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(0)
	end}
	setUserControl(true)
end

map.touch[12]=||do
	if eventFlagGet(105) then return end
	if eventFlagGet(437) then return end
	setMapLayer{layer=1, x=21, y=24, w=1, h=2, data={240, 2}}
	setMapLayer{layer=2, x=21, y=24, w=1, h=2, data={1, 242}}
	refreshMapLayerChanges()
	eventFlagSet(437, true)
end

map.touch[13]=||do
	if eventFlagGet(105) then return end
	if eventFlagGet(437) then return end
	setMapLayer{layer=1, x=21, y=24, w=1, h=2, data={51, 2}}
	setMapLayer{layer=2, x=21, y=24, w=1, h=2, data={202, 218}}
	refreshMapLayerChanges()
	eventFlagSet(437, true)
end

map.touch[14]=||do
	if eventFlagGet(105) then return end
	if eventFlagGet(437) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objDisableAnimation(objIndex)
		objAction(objIndex, 27, false)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 27, true)
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
	setMapLayer{layer=1, x=21, y=24, w=1, h=2, data={51, 2}}
	setMapLayer{layer=2, x=21, y=24, w=1, h=2, data={202, 218}}
	refreshMapLayerChanges()
	eventFlagSet(437, true)
end

map.touch[15]=||do
	if eventFlagGet(105) then return end
	if not eventFlagGet(432) or eventFlagGet(437) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objDisableAnimation(objIndex)
		objAction(objIndex, 27, false)
		objMove(objIndex, 0, 1)
	end}
	setMapLayer{layer=1, x=21, y=24, w=1, h=2, data={240, 2}}
	setMapLayer{layer=2, x=21, y=24, w=1, h=2, data={1, 242}}
	refreshMapLayerChanges()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 27, true)
		objMove(objIndex, 0, 1)
		objSetSpeed(objIndex, 2)
		objEnableAnimation(objIndex)
		objMove(objIndex, 0, 1)
	end}
	eventFlagSet(437, true)
end

map.touch[16]=||do
	if eventFlagGet(437) then return end
	setMapLayer{layer=1, x=11, y=17, w=1, h=2, data={240, 2}}
	setMapLayer{layer=2, x=11, y=17, w=1, h=2, data={1, 242}}
	refreshMapLayerChanges()
	eventFlagSet(437, true)
end

map.touch[17]=||do
	if eventFlagGet(437) then return end
	setMapLayer{layer=1, x=11, y=17, w=1, h=2, data={2, 2}}
	setMapLayer{layer=2, x=11, y=17, w=1, h=2, data={202, 218}}
	refreshMapLayerChanges()
	eventFlagSet(437, true)
end

map.touch[18]=||do
	if eventFlagGet(437) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 27, false)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 27, true)
		objMove(objIndex, 2, 1)
		objAction(objIndex, 27, false)
		objMove(objIndex, 2, 1)
	end}
	setMapLayer{layer=1, x=11, y=17, w=1, h=2, data={2, 2}}
	setMapLayer{layer=2, x=11, y=17, w=1, h=2, data={202, 218}}
	refreshMapLayerChanges()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
	end}
	eventFlagSet(437, true)
end

map.touch[19]=||do
	if not eventFlagGet(432) or eventFlagGet(437) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objAction(objIndex, 27, false)
		objMove(objIndex, 0, 1)
	end}
	setMapLayer{layer=1, x=11, y=17, w=1, h=2, data={240, 2}}
	setMapLayer{layer=2, x=11, y=17, w=1, h=2, data={1, 242}}
	refreshMapLayerChanges()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 27, true)
		objMove(objIndex, 0, 1)
		objAction(objIndex, 27, false)
		objMove(objIndex, 0, 1)
		objSetSpeed(objIndex, 2)
		objEnableAnimation(objIndex)
		objMove(objIndex, 0, 1)
	end}
	eventFlagSet(437, true)
end

map.touch[20]=||do
	objScript{objIndex=49, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objSetSpeed(objIndex, 3)
		objDisableAnimation(objIndex)
		objAction(objIndex, 9, true)
		objMove(objIndex, 1, 8)
		objEnableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 1, 1)
		changeLayerPriority(0)
	end}
	setUserControl(true)
end

return map
