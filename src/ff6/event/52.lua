local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map52_ ----------------
-- Narshe: Moogle Cave (WoB)

map.npc[1]=map.npc[2]:=map.npc[3]:=map.npc[4]:=map.npc[5]:=map.npc[6]:=map.npc[7]:=map.npc[8]:=map.npc[9]:=map.npc[10]:=||do
	dialog"Kupo!"
end

map.npc[0]=||do
	dialog"Kupo… [PAUSE] … [PAUSE] po!"
end

return map
