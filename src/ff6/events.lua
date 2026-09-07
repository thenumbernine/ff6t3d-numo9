--[[
master file for returning entire game-script
I'll generate it per-map / region and then tidy things up per file
I'll also only use one env file for lookup's sake

individual ff6/event/*.lua are built with scripts/build-event-scripts.rua

I would like to give each file its own unique env.
and this works smoothly for generated levels loading into generated event/touch code...
but it gets messy when remapping all internal calls to common functions.
so to smooth that over, I'll just put it in one env
--]]
local env = setmetatable({}, {__index=require 'ff6.event-env'})

-- includes GameOver which loads map 5
require 'ff6.event.common'(env)

-- this has the playback of maps 23, 20, 244, 18, 19
require 'ff6.event.start'(env)
--require 'ff6.event.5'(env)	-- game over / black generic stage

-- Narshe:
require 'ff6.event.narshe'(env)
--require 'ff6.event.18'(env)	-- intro cliff
require 'ff6.event.19'(env)		-- intro narshe
require 'ff6.event.20'(env)		-- wob narshe south exterior
require 'ff6.event.23'(env)		-- intro cutscene narshe north cliff
require 'ff6.event.30'(env)		-- narshe indoors
require 'ff6.event.39'(env)		-- intro narshe south exterior
require 'ff6.event.41'(env)		-- narshe caves: intro north mines & west cave to south exit
require 'ff6.event.42'(env)		-- intro narshe tritoch mines
require 'ff6.event.50'(env)		-- narshe west caves
require 'ff6.event.51'(env)		-- narshe west caves defend-terra locke+moogles battle
require 'ff6.event.104'(env)	-- tutorial house entrance hallway
require 'ff6.event.105'(env)	-- tutorial house left room
require 'ff6.event.106'(env)	-- tutorial house middle room
require 'ff6.event.107'(env)	-- tutorial house right room

-- Vector:
require 'ff6.event.244'(env)	-- vector ziggurat roof
require 'ff6.event.250'(env)	-- vector indoors & banquet

-- World Map:
require 'ff6.event.0'(env)		-- WoB map
--require 'ff6.event.14'(env)	-- chocobo stable WoB outside
require 'ff6.event.15'(env)		-- chocobo stable inside

-- Figaro Castle
require 'ff6.event.figarocastle'(env)
require 'ff6.event.55'(env)	-- figaro castle outside
require 'ff6.event.57'(env)	-- figaro castle left tower
require 'ff6.event.58'(env)	-- figaro castle throneroom
require 'ff6.event.59'(env)	-- figaro castle interior
require 'ff6.event.60'(env)	-- figaro castle library
require 'ff6.event.61'(env)	-- figaro castle engine room
--require 'ff6.event.56'(env)	-- figaro castle sand

-- Cave To South Figaro
require 'ff6.event.71'(env)	-- cave to south figaro

return env
