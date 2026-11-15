local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map348_ ----------------
-- Thamasa: Elder's House

map.start = require 'ff6.event.thamasa'!.Start

map.touch[0]=||do
	if eventFlagGet(164) then
		setMap{mapIndex=344, dir=2, pos={0x10, 0x09}, useStartEvent=true}
	elseif eventFlagGet(156) then
		setMap{mapIndex=340, dir=2, pos={0x10, 0x09}, useStartEvent=true}
	elseif eventFlagGet(153) then
		setMap{mapIndex=341, dir=2, pos={0x10, 0x09}, useStartEvent=true}
	end
end

map.npc[0] = require 'ff6.event.343'.npc![10]

map.npc[1]=||do
	if eventFlagGet(164) then
		dialog"MAYOR: It's only been a year\nsince the world changed…\nBut it feels like forever."
	else
		dialog"MAYOR: I can only take some comfort in the fact that there were so few casualties."
	end
end

return map
