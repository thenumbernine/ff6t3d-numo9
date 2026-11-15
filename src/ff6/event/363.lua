local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map363_ ----------------
-- Fanatics' Tower: 1st Level

map.start=||do
	battleFlagSet(56, true)
	if not eventFlagGet(732) then return end
	setMapLayer{layer=1, x=10, y=12, w=1, h=3, data={5, 21, 69}, refresh=true}
	setMapLayer{layer=2, x=10, y=12, w=1, h=3, data={19, 1, 243}, refresh=true}
end

return map
