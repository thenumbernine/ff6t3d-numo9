local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map112_ ----------------
-- Returner's Hideout: Tunnel to Lete River

map.start=||do
	playSong(0)
	spcInterrupt(0x641e10)
end

return map
