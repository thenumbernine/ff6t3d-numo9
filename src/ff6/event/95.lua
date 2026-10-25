local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map95_ ----------------
--- Mt. Kolts: Entrance

map.npc[0]=||do
	dialog"The Empire has taken possession here."
end

return map
