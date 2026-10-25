-- bit of a mess
-- this holds the map touch & npc & start events
-- and all the event-script really
-- but the file is separate of src/ff6/event-env
-- ... which holds the event-script to FC API
-- I had to move this out of src/ff6/events.lua for the time being....

local env = setmetatable({}, {__index=require 'ff6.event-env'})

return env
