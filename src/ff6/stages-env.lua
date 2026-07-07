-- putting all the generated src/ff6/stage/*.lua env code in one place
-- even tho it's small

local fork = require 'util'.fork
local setMap = require 'ff6.gamestate'.setMap

local env = setmetatable({}, {__index=_G})
setfenv(1, env)

-- fill in whatever scripts/build-stages.lua uses in its namespace:
vec3 = require 'vec.vec3'
sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName
paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
Stage = require 'stage'
anims = require 'anims'
items = require 'items'
Treasure = require 'treasure'
Entity = require 'entity'

-- binding layer
mapTouch = |callbackKey, triggerEnt, playerEnt|do
	local eventEnv = require 'ff6.event-env'
	if eventEnv.inScript then return end	-- if we're mid-cutscene then don't do touch-events
	eventEnv.runEventNamed(callbackKey)
end

npcAct = |callbackKey, npcEnt, clientEnt, client|do
	local eventEnv = require 'ff6.event-env'
	eventEnv.runEventNamed(callbackKey)
end

-- used in src/ff6/stage/*.lua Entrance->TouchTrigger (so I can fix the client.stage)
entranceSetMap = |args|do
	return |touchTriggerEnt, who|do
		-- only operate on human players
		local army = who.army
		if not army then return end
		local client = army.client
		if not client then return end

		setMap{
			mapIndex = args!.mapIndex,
			pos = args!.pos,	-- not flipped so setMap() can flip it
			dir = args!.dir,
		}
	end
end

return env
