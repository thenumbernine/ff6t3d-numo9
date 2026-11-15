local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map11_ ----------------
-- Falcon: Exterior

map.touch[0] = require 'ff6.event.airship'!.AirshipControls

map.start=||do
	eventFlagSet(904, false)
	eventFlagSet(905, false)
	eventFlagSet(907, false)
	eventFlagSet(906, false)
	eventFlagSet(908, false)
	eventFlagSet(909, false)
	eventFlagSet(910, false)
	eventFlagSet(911, false)
	eventFlagSet(912, false)
	eventFlagSet(913, false)
	eventFlagSet(914, false)
	eventFlagSet(915, false)
	eventFlagSet(916, false)
	eventFlagSet(917, false)
	if eventFlagGet(752) then
		eventFlagSet(904, true)
	end
	if eventFlagGet(753) then
		eventFlagSet(905, true)
	end
	if eventFlagGet(754) then
		eventFlagSet(907, true)
	end
	if eventFlagGet(755) then
		eventFlagSet(906, true)
	end
	if eventFlagGet(756) then
		eventFlagSet(908, true)
	end
	if eventFlagGet(757) then
		eventFlagSet(909, true)
	end
	if eventFlagGet(758) then
		eventFlagSet(910, true)
	end
	if eventFlagGet(759) then
		eventFlagSet(911, true)
	end
	if eventFlagGet(760) then
		eventFlagSet(912, true)
	end
	if eventFlagGet(761) then
		eventFlagSet(913, true)
	end
	if eventFlagGet(762) then
		eventFlagSet(914, true)
	end
	if eventFlagGet(763) then
		eventFlagSet(915, true)
	end
	if eventFlagGet(764) then
		eventFlagSet(916, true)
	end
	if eventFlagGet(765) then
		eventFlagSet(917, true)
	end
	setCharSwitchFlags(0xde)
	if eventFlagGet(416) then
		eventFlagSet(904, false)
	end
	if eventFlagGet(417) then
		eventFlagSet(905, false)
	end
	if eventFlagGet(418) then
		eventFlagSet(907, false)
	end
	if eventFlagGet(419) then
		eventFlagSet(906, false)
	end
	if eventFlagGet(420) then
		eventFlagSet(908, false)
	end
	if eventFlagGet(421) then
		eventFlagSet(909, false)
	end
	if eventFlagGet(422) then
		eventFlagSet(910, false)
	end
	if eventFlagGet(423) then
		eventFlagSet(911, false)
	end
	if eventFlagGet(424) then
		eventFlagSet(912, false)
	end
	if eventFlagGet(425) then
		eventFlagSet(913, false)
	end
	if eventFlagGet(426) then
		eventFlagSet(914, false)
	end
	if eventFlagGet(427) then
		eventFlagSet(915, false)
	end
	if eventFlagGet(428) then
		eventFlagSet(916, false)
	end
	if eventFlagGet(429) then
		eventFlagSet(917, false)
	end
end

return map
