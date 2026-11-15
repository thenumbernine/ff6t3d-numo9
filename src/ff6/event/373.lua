local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map373_ ----------------
-- Esper Mountain: Exterior B

map.touch[0]=||do
	if eventFlagGet(153) then return end
	if eventFlagGet(380) then return end
	setUserControl(true)
	eventFlagSet(1313, true)
	createObj(16)
	sortObjects()
	objSetVisible(16, true)
	objSetSolid(16, false)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		sleep(2/15)
		objSetDir(objIndex, 0)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objMove(objIndex, 1, 1)
		objSetVisible(objIndex, false)
	end}
	objSetSolid(16, true)
	eventFlagSet(380, true)
	eventFlagSet(1313, false)
end

return map
