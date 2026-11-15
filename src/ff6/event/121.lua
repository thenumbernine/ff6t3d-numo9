local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map121_ ----------------
-- Doma Castle: Exterior (Poisoning)

local PoisonWaterPal = require 'ff6.event.imperial-camp'!.PoisonWaterPal

local map120_start = require 'ff6.event.120'!.start

-- also map285_start
map.start=||do
	map120_start()
	if eventFlagGet(50) then return end
	if not eventFlagGet(48) then return end
	for i=1,6 do PoisonWaterPal() end
	if not eventFlagGet(49) then return end
	objScript{objIndex=24, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=19, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=20, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=21, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=25, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	objScript{objIndex=23, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
end

map.npc[0]=||do
	dialog"DOMA SENTRY: To the King, on the double!"
end

return map
