local env = require 'ff6.event-env'
setfenv(1, env)

local M = {}

-- map325_start, map326_start, map327_start, map328_start
M.Start = ||do
	local _0c5f28=||do
		spcInterrupt(0xff0181)
		playSong(29)
	end
	if eventFlagGet(164) then
		spcInterrupt(0xff0181)
		playSong(52)
	elseif eventFlagGet(155) then
		return _0c5f28()
	elseif eventFlagGet(154) then
		playSong(7)
	elseif not eventFlagGet(125) then
		return _0c5f28()
	else
		spcInterrupt(0xff0181)
		playSong(42)
	end
end

return M
