local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map152_ ----------------
-- Phantom Train: Caboose

local phantomTrainEvents = require 'ff6.event.phantom-train'
local InviteGhost = phantomTrainEvents!.InviteGhost

map.npc[0]=||InviteGhost(16)

return map
