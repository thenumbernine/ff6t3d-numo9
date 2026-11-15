local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map104_ ----------------
-- Tutorial House Entrance Hall

local commonEvents = require 'ff6.event.common'
local RestoreParty = commonEvents!.RestoreParty

map.npc[4] = commonEvents!.MagiciteGhost

map.npc[0]=||do
	if not eventFlagGet(164) then
		dialog"This is a classroom for the beginner. Here we answer your questions about the world.\nThink of us as your advisors…"
	else
		dialog"Welcome to this classroom.\nWe'll be here for you even if the world should crumble."
	end
end -- return

map.npc[1]=||do
	dialog"This is water from a recovery spring. It'll restore your HP and MP. Such springs are located throughout the world."
end

map.npc[2]=||do
	flashScreenColor(128)
	playSound(233)
	RestoreParty()
	setUserControl(true)
end

map.npc[3]=||do
	dialog"Might want to go out and get some experience in the world before coming in here!"
end

map.npc[5]=||do
	dialog"If you select the “Wait” Battle Mode from the Config Menu…[CLEAR]You can take all the time you need to select spells or items without being attacked."
end

map.touch[0]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x21, 0x38}, useStartEvent=true}
end

return map
