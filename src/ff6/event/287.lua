local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map287_ ----------------
-- Kefka's Tower: After Guardian

map.touch[0] = require 'ff6.event.334'.touch![9]
map.touch[1] = require 'ff6.event.303'.touch![1]

return map
