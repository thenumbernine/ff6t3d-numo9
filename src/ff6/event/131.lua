local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map131_ ----------------
-- Crazy Old Man's House: Exterior (WoR)

local commonEvents = require 'ff6.event.common'
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

local GauMakeOver = require 'ff6.event.gau-dad'!.GauMakeOver

map.start=||do
	playSong(43)
end

map.touch[0]=||do
	if not eventFlagGet(581) or eventFlagGet(583) then return end
	setCharSwitchFlags(0xde)
	if not eventFlagGet(421) or not eventFlagGet(427) then return end

	--_0b65a8
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 2)
	end}
	SetPartyForCharFlag()
	partySetChars(11, 5, 255, 255)
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=11, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 2)
	end}
	sleep(1)
	return GauMakeOver()
end

return map
