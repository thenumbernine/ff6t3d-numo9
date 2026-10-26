local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map11_ ----------------
-- Falcon: Exterior

map.touch[0] = require 'ff6.event.airship'!.AirshipControls

map.start=||do
	mapFlagSet(904, false)
	mapFlagSet(905, false)
	mapFlagSet(907, false)
	mapFlagSet(906, false)
	mapFlagSet(908, false)
	mapFlagSet(909, false)
	mapFlagSet(910, false)
	mapFlagSet(911, false)
	mapFlagSet(912, false)
	mapFlagSet(913, false)
	mapFlagSet(914, false)
	mapFlagSet(915, false)
	mapFlagSet(916, false)
	mapFlagSet(917, false)
	if mapFlagGet(752) then
		mapFlagSet(904, true)
	end
	if mapFlagGet(753) then
		mapFlagSet(905, true)
	end
	if mapFlagGet(754) then
		mapFlagSet(907, true)
	end
	if mapFlagGet(755) then
		mapFlagSet(906, true)
	end
	if mapFlagGet(756) then
		mapFlagSet(908, true)
	end
	if mapFlagGet(757) then
		mapFlagSet(909, true)
	end
	if mapFlagGet(758) then
		mapFlagSet(910, true)
	end
	if mapFlagGet(759) then
		mapFlagSet(911, true)
	end
	if mapFlagGet(760) then
		mapFlagSet(912, true)
	end
	if mapFlagGet(761) then
		mapFlagSet(913, true)
	end
	if mapFlagGet(762) then
		mapFlagSet(914, true)
	end
	if mapFlagGet(763) then
		mapFlagSet(915, true)
	end
	if mapFlagGet(764) then
		mapFlagSet(916, true)
	end
	if mapFlagGet(765) then
		mapFlagSet(917, true)
	end
	setCharSwitchFlags(0xde)
	if mapFlagGet(416) then
		mapFlagSet(904, false)
	end
	if mapFlagGet(417) then
		mapFlagSet(905, false)
	end
	if mapFlagGet(418) then
		mapFlagSet(907, false)
	end
	if mapFlagGet(419) then
		mapFlagSet(906, false)
	end
	if mapFlagGet(420) then
		mapFlagSet(908, false)
	end
	if mapFlagGet(421) then
		mapFlagSet(909, false)
	end
	if mapFlagGet(422) then
		mapFlagSet(910, false)
	end
	if mapFlagGet(423) then
		mapFlagSet(911, false)
	end
	if mapFlagGet(424) then
		mapFlagSet(912, false)
	end
	if mapFlagGet(425) then
		mapFlagSet(913, false)
	end
	if mapFlagGet(426) then
		mapFlagSet(914, false)
	end
	if mapFlagGet(427) then
		mapFlagSet(915, false)
	end
	if mapFlagGet(428) then
		mapFlagSet(916, false)
	end
	if mapFlagGet(429) then
		mapFlagSet(917, false)
	end
end

return map
