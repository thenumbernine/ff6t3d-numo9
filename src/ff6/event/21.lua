local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map21_ ----------------
-- Narshe: North Exterior (WoB)

map.start=||do
	if eventFlagGet(438) then return end
	objScript{objIndex=17, cb=|objIndex|do
		repeat
			sleep(64/15)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 1)
			sleep(6/15)
			objAction(objIndex, 24, false)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
			objAction(objIndex, 24, false)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
			sleep(4/15)
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 2)
			sleep(96/15)
		until false
	end}
end

map.touch[0]=map.touch[1]:=map.touch[2]:=||do
	if not eventFlagGet(571) or eventFlagGet(572) then return end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	createObj(16)
	objSetVisible(16, true)
	sortObjects()
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 2)
	end}
	sleep(1/2)
	dialog("Persistent, aren't you!", {bottomOfScreen=true})
	eventFlagSet(572, true)
	setUserControl(true)
end

return map
