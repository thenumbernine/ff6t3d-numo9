local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map192_ ----------------
-- Kohlingen (Unused) ... but it has scripts ...

map.start = require 'ff6.event.194'!.start

return map
