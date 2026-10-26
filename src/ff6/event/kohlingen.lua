local env = require 'ff6.events-env'
setfenv(1, env)

local M = {}
-- kohlingen common

-- called by map189_start, map191_start, map192_start, map193_start, map194_start, map197_start
--_0c3b0e
M.PlaySongKidsRunThroughTheCity=||do
	playSong(42)
end

-- called by map191_start, map192_start, map193_start, map194_start, map197_start
--_0c6f7b
M.PlaySongDayAfter=||do
	playSong(52)
end

return M
