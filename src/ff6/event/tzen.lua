local env = require 'ff6.events-env'
setfenv(1, env)

local M = {}

-- map307_start, map308_start, map309_start, map310_start, map311_start, map312_start
-- also called by map306_start
M.Start=||do
	if mapFlagGet(460) then
		return
	elseif mapFlagGet(164) then
		playSong(52)
	elseif mapFlagGet(155) or not mapFlagGet(125) then
		playSong(29)
	else
		playSong(42)
	end
end

return M
