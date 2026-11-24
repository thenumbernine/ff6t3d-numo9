local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map29_ ----------------
-- Narshe: Cafe

local narsheEvents = require 'ff6.event.narshe'
local InitSong = narsheEvents!.InitSong

map.start = InitSong

return map
