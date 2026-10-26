local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map348_ ----------------
-- Thamasa: Elder's House

map.touch[0]=||do
	if mapFlagGet(164) then
		setMap{mapIndex=344, dir=2, pos={0x10, 0x09}, useStartEvent=true}
	elseif mapFlagGet(156) then
		setMap{mapIndex=340, dir=2, pos={0x10, 0x09}, useStartEvent=true}
	elseif mapFlagGet(153) then
		setMap{mapIndex=341, dir=2, pos={0x10, 0x09}, useStartEvent=true}
	end
end

map.start=||do
	_0bd65f()
	if mapFlagGet(144) then return end
	if not mapFlagGet(142) then return end
	_0b6a03()
end

map.npc[0] = require 'ff6.event.343'.npc![10]

map.npc[1]=||do
	if mapFlagGet(164) then
		dialog"MAYOR: It's only been a year\nsince the world changed…\nBut it feels like forever."
	else
		dialog"MAYOR: I can only take some comfort in the fact that there were so few casualties."
	end
end

return map
