local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map158_ ----------------
-- Mobliz: Exterior (WoR)

local commonEvents = require'ff6.event.common'
local DogBark2 = commonEvents!.DogBark2

map.npc[0] = DogBark2
map.npc[1] = DogBark2

map.touch[0]=map.touch[1]:=||do
	if eventFlagGet(657) then
		--_0c4af0
		if not eventFlagGet(205) or not eventFlagGet(657) then return end
		if eventFlagGet(190) then return end
		eventFlagSet(1648, false)
		eventFlagSet(1649, true)
		eventFlagSet(1650, false)
		eventFlagSet(1651, false)
		eventFlagSet(1652, true)
		eventFlagSet(190, true)
		setUserControl(true)
		return
	end
	if eventFlagGet(654) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=17, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 4)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 1, 2)
	end}
	playSound(151)
	sleep(1/2)
	playSound(151)
	sleep(1/4)
	playSound(151)
	playSound(151)
	setScreenLocked(true)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 3)
	end}
	sleep(1/2)
	setMapLayer{layer=1, x=16, y=15, w=1, h=2, data={4, 20}, refresh=true}
	playSound(44)
	createObj(18)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetPos(objIndex, 16, 16)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 3)
	end}
	objSetVisible(18, true)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 4)
		objMove(objIndex, 1, 5)
	end}
	sleep(1/2)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objJump(objIndex)
		objSetDir(objIndex, 1)
		sleep(2/15)
	end}
	dialog"Uwaaa!\nSomeone's coming!!"
	objScript{objIndex=48, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 3)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 5)
		objMove(objIndex, 0, 4)
	end}
	objSetVisible(18, false)
	setScreenLocked(false)
	eventFlagSet(654, true)
	setUserControl(true)
end

map.start=||do
	if eventFlagGet(460) then
	elseif eventFlagGet(191) then
		spcInterrupt(0xff8081)
		playSong(5)
	else
		spcInterrupt(0xff8081)
		playSong(57)
	end
end

return map
