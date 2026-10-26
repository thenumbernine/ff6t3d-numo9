local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map186_ ----------------
-- Colosseum Guy's House: Interior

map.npc[0]=||do
	dialog"We can't let the world become too peaceful!\nPeople are at their best when they're at war…[CLEAR]My colosseum will be a monument to war!\nIf I can ever get the help I need to finish it, that is!"
end

return map
