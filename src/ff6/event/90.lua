local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map90_ ----------------
-- Cave to South Figaro: Turtle Room (WoR)

-- TurtleMove
-- called by map90
local _0aed53=||do
	objScript{objIndex=16, cb=|objIndex|do
		repeat
			objMove(objIndex, 1, 1)
			sleep(4/15)
			objMove(objIndex, 1, 1)
			eventFlagSet(496, true)
			sleep(2/15)
			eventFlagSet(496, false)
			sleep(2/15)
			objMove(objIndex, 1, 1)
			sleep(4/15)
			objMove(objIndex, 1, 1)
			sleep(4/15)
			objMove(objIndex, 3, 1)
			sleep(4/15)
			objMove(objIndex, 3, 1)
			eventFlagSet(496, true)
			sleep(2/15)
			eventFlagSet(496, false)
			sleep(2/15)
			objMove(objIndex, 3, 1)
			sleep(4/15)
			objMove(objIndex, 3, 1)
			sleep(4/15)
		until false
	end}
end

local map91_npc2 = require 'ff6.event.91'.npc![2]
map.npc[1] = map91_npc2
map.npc[2] = map91_npc2
map.npc[3] = map91_npc2
map.npc[4] = map91_npc2

map.start=||do
	setMapLayer{layer=1, x=46, y=37, w=2, h=3, data={146, 146, 146, 146, 17, 17}, refresh=true}
	setMapLayer{layer=2, x=46, y=37, w=2, h=3, data={53, 150, 233, 180, 2, 233}, refresh=true}
	if not eventFlagGet(291) then return end
	if eventFlagGet(438) then return end
	return _0aed53()
end

map.touch[0]=||do
	if not eventFlagGet(496) or not eventFlagGet(436) or not eventFlagGet(432) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		changeLayerPriority(2)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		changeLayerPriority(0)
	end}
end

map.touch[1]=||do
	if not eventFlagGet(496) or not eventFlagGet(436) or not eventFlagGet(434) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		changeLayerPriority(2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		changeLayerPriority(0)
	end}
end

map.touch[2]=||do
	if not eventFlagGet(895) then return end
	setScreenLocked(true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		sleep(4/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
		objMoveDiag(objIndex, 9)
	end}
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		sleep(8/15)
		objAction(objIndex, 35, true)
		sleep(7/15)
		objAction(objIndex, 35, false)
		sleep(8/15)
		objMove(objIndex, 0, 3)
	end}
	dialog("GERAD: Now, where were we.?", {bottomOfScreen=true})
	objScript{objIndex=48, cb=|objIndex|do
		objMove(objIndex, 0, 4)
	end}
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 3)
	end}
	sleep(1/2)
	dialog("Here, boy…\nHere's some nice food for you!", {bottomOfScreen=true})
	objWaitFor(48)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
	end}
	sleep(1/2)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	createObj(22)
	objSetVisible(22, true)
	sortObjects()
	dialog"Presto!\nGERAD: Good Job!\nI used to have a turtle.!"
	local _0a7727=|objIndex|do
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 0, 2)
		changeLayerPriority(3)
		objMove(objIndex, 0, 2)
		objSetVisible(objIndex, false)
	end
	objScript{objIndex=17, block=true, cb=_0a7727}
	local _0a7732=|objIndex|do
		objMoveDiag(objIndex, 4)
		return _0a7727(objIndex)
	end
	objScript{objIndex=18, cb=_0a7732}
	sleep(1/4)
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		return _0a7732(objIndex)
	end}
	sleep(3/4)
	objScript{objIndex=20, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 11)
		return _0a7727(objIndex)
	end}
	sleep(1/2)
	objScript{objIndex=21, cb=|objIndex|do
		objMove(objIndex, 0, 5)
		return _0a7727(objIndex)
	end}
	sleep(5/4)
	objScript{objIndex=22, cb=|objIndex|do
		objMoveDiag(objIndex, 11)
		sleep(6/15)
		objSetDir(objIndex, 1)
		sleep(4/15)
		objSetDir(objIndex, 3)
		sleep(4/15)
		objMove(objIndex, 0, 3)
		return _0a7727(objIndex)
	end}
	sleep(6/4)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 6)
	end}
	setScreenLocked(false)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 45, 27)
	end}
	eventFlagSet(291, true)
	eventFlagSet(895, false)
	eventFlagSet(899, true)
	_0aed53()
end

return map
