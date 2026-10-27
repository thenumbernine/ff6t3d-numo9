local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map347_ ----------------
-- Thamasa: Item Shop

local thamasaEvents = require 'ff6.event.thamasa'
local IveNeverSeenYouBefore = thamasaEvents!.IveNeverSeenYouBefore
local SayRight = thamasaEvents!.SayRight

map.start = thamasaEvents!.Start

map.touch[0]=||do
	if mapFlagGet(164) then
		setMap{mapIndex=344, dir=2, pos={0x1a, 0x27}, useStartEvent=true}
	elseif mapFlagGet(156) then
		setMap{mapIndex=340, dir=2, pos={0x1a, 0x27}, useStartEvent=true}
	elseif mapFlagGet(153) then
		setMap{mapIndex=341, dir=2, pos={0x1a, 0x27}, useStartEvent=true}
	end
end

map.npc[0]=||do
	if mapFlagGet(164) then
		openShopMenu(74)
	elseif not mapFlagGet(125) then
		return IveNeverSeenYouBefore()
	else
		openShopMenu(35)
	end
end

map.npc[1]=||do
	if not mapFlagGet(125) then
		return SayRight()
	elseif mapFlagGet(141) then
		dialog"Actually, [RELM] isn't [STRAGO]'s real grandchild.[CLEAR]I heard she's his friend's daughter."
	else
		dialog"Listen, I have to tell you… [PAUSE]\nNaaah…never mind."
	end
end

return map
