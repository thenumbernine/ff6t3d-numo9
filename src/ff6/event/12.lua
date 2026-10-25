local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map12_ ----------------
-- Falcon: Interior

map.npc[14] = require 'ff6.event.7'.npc![21]

map.npc[0]=||do
	dialog"[TERRA]: General Leo…\nI believe I understand what you're trying to say."
	_0af59d()
end
map.npc[1]=||do
	dialog"[LOCKE]: As long as there're people who need to be protected, I'll fight!"
	_0af59d()
end
map.npc[2]=||do
	dialog"[CYAN]: What an amazing device!"
	_0af59d()
end
map.npc[3]=||do
	dialog"[SHADOW]: ……"
	_0af59d()
end
map.npc[4]=||do
	dialog"[EDGAR]: If something happens to me, all the world's women will grieve!"
	_0af59d()
end
map.npc[5]=||do
	dialog"[SABIN]: Riiiiiight!"
	_0af59d()
end
map.npc[6]=||do
	dialog"[CELES]: I'm glad I made it this far…I feel I have a lot to live for…"
	_0af59d()
end
map.npc[7]=||do
	dialog"[STRAGO]: Hey everyone!\nLet me see the light in your eyes! The old man, here, hasn't given up yet!"
	_0af59d()
end
map.npc[8]=||do
	dialog"[RELM]: Let's do it!\nLet's go get that madman!"
	_0af59d()
end
map.npc[9]=||do
	dialog"[SETZER]: Something good will come of it all!"
	_0af59d()
end
map.npc[10]=||do
	dialog"[MOG]: Kupoppo!!"
	_0af59d()
end
map.npc[11]=||do
	dialog"[GAU]: [GAU] become stronger on the Veldt."
	_0af59d()
end
map.npc[12]=||do
	dialog"[GOGO]: ……"
	_0af59d()
end
map.npc[13]=||do
	dialog"[UMARO]: Uhhhh…"
	_0af59d()
end

return map
