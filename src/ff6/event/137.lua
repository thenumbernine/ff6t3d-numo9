local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map137_ ----------------
-- Phantom Train: Platform (After Train Leaves)

map.start=||do
	setMapLayer{layer=1, x=4, y=10, w=15, h=2, data={120, 2, 122, 120, 122, 122, 122, 122, 122, 122, 120, 122, 122, 122, 122, 136, 137, 137, 137, 137, 137, 137, 137, 137, 137, 137, 137, 137, 138, 137}}
	setMapLayer{layer=1, x=19, y=10, w=13, h=2, data={122, 122, 122, 122, 122, 122, 122, 122, 122, 120, 122, 125, 2, 137, 137, 137, 137, 137, 137, 2, 2, 2, 138, 137, 138, 2}}
	setMapLayer{layer=2, x=2, y=9, w=14, h=2, data={0, 249, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0}}
	setMapLayer{layer=2, x=16, y=9, w=13, h=2, data={0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 0, 220, 3, 222, 0, 0, 0}}
	setMapLayer{layer=2, x=26, y=5, w=1, h=4, data={0, 0, 0, 0}}
	refreshMapLayerChanges()
	objScript{objIndex=16, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
end

map.npc[0]=||do
	sleep(5/4)
	dialog"[CYAN]: ……"
end

map.npc[1]=||do
	dialog"[SHADOW]: Leave 'em alone."
end

return map
