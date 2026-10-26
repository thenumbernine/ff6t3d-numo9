local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map285_ ----------------
-- Doma Castle: Exterior (WoB)

map.start = require 'ff6.event.121'!.start

map.npc[0]=map.npc[1]:=map.npc[2]:=||do
	dialog"TROOPER: This is off limits."
end

return map
