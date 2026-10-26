local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map12_ ----------------
-- Falcon: Interior

local ChangePartyPrompt = require 'ff6.event.airship'!.ChangePartyPrompt

map.npc[14] = require 'ff6.event.7'.npc![21]

map.npc[0]=||do
	dialog"[TERRA]: General Leo…\nI believe I understand what you're trying to say."
	ChangePartyPrompt()
end
map.npc[1]=||do
	dialog"[LOCKE]: As long as there're people who need to be protected, I'll fight!"
	ChangePartyPrompt()
end
map.npc[2]=||do
	dialog"[CYAN]: What an amazing device!"
	ChangePartyPrompt()
end
map.npc[3]=||do
	dialog"[SHADOW]: ……"
	ChangePartyPrompt()
end
map.npc[4]=||do
	dialog"[EDGAR]: If something happens to me, all the world's women will grieve!"
	ChangePartyPrompt()
end
map.npc[5]=||do
	dialog"[SABIN]: Riiiiiight!"
	ChangePartyPrompt()
end
map.npc[6]=||do
	dialog"[CELES]: I'm glad I made it this far…I feel I have a lot to live for…"
	ChangePartyPrompt()
end
map.npc[7]=||do
	dialog"[STRAGO]: Hey everyone!\nLet me see the light in your eyes! The old man, here, hasn't given up yet!"
	ChangePartyPrompt()
end
map.npc[8]=||do
	dialog"[RELM]: Let's do it!\nLet's go get that madman!"
	ChangePartyPrompt()
end
map.npc[9]=||do
	dialog"[SETZER]: Something good will come of it all!"
	ChangePartyPrompt()
end
map.npc[10]=||do
	dialog"[MOG]: Kupoppo!!"
	ChangePartyPrompt()
end
map.npc[11]=||do
	dialog"[GAU]: [GAU] become stronger on the Veldt."
	ChangePartyPrompt()
end
map.npc[12]=||do
	dialog"[GOGO]: ……"
	ChangePartyPrompt()
end
map.npc[13]=||do
	dialog"[UMARO]: Uhhhh…"
	ChangePartyPrompt()
end

return map
