local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map72_ ----------------
-- Cave to South Figaro (Terra/Locke/Edgar)

map.touch[0]=||do
	if battleFlagGet(65) then return end
	battleFlagSet(65, false)
end

return map
