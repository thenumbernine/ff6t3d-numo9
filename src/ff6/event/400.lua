local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map400_ ----------------
-- Solitary Island: Beach (Raft)

map.start=||do
	changeMapPalette(15, 11)
end

return map
