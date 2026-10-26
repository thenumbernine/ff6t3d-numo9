local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map311_ ----------------
-- Tzen: Collapsing House

map.touch[1]=||do
	if not mapFlagGet(432) or not mapFlagGet(436) or mapFlagGet(651) then return end
	dialog("“I'm scared…!”\n“Don't worry, you're safe now.”", {bottomOfScreen=true})
	sleep(1/2)
	objSetSolid(17, false)
	objScript{objIndex=17, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJump(objIndex)
		objMove(objIndex, 2, 2)
	end}
	objSetVisible(17, false)
	sortObjects()
	mapFlagSet(1645, false)
	mapFlagSet(651, true)
end

map.touch[0]=||do
	if mapFlagGet(164) then
		setMap{mapIndex=305, dir=2, pos={0x10, 0x09}, useStartEvent=true}
	else
		setMap{mapIndex=306, dir=2, pos={0x10, 0x09}, useStartEvent=true}
	end
end

map.start = require 'ff6.event.tzen'!.Start
map.npc[0] = require 'ff6.event.30'.npc![19]

return map
