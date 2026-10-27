local env = require 'ff6.event-env'
setfenv(1, env)

local M = {}
-- gogo's lair

M.EnterGogosLair=||do	-- worldScript
	setMap{mapIndex=276, setParentMap=true, zUpper=true, dir=0, pos={0x0a, 0x0c}, useStartEvent=true}
end

return M
