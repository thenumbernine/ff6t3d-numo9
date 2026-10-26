local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map233_ ----------------
-- Opera House: Stage (Fight Scene)

-- weird, what is this?
-- "You okay Maduin?"
-- in opera house?
map.npc[24] = require 'ff6.event.219'.npc![8]

map.npc[23] = assert(_0aae11)

local map231 = require 'ff6.event.231'
map.npc[7] = map231.npc![7]
map.npc[8] = map231.npc![8]
map.npc[9] = map231.npc![9]
map.npc[10] = map231.npc![10]
map.npc[17] = map231.npc![17]
map.start = map231!.start

return map
