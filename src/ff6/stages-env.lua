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

-- here and in ff6/scene.lua's mainThread ...
local runScript = |f|
	fork(||do
		--[[
		TODO since I'm allowing the army to lag behind,
		here force them all to catch up to the leader
		--]]
		local eventScriptEnv = require 'ff6.event-script-env'
		inScript = true
		eventScriptEnv.scriptStopUserControl()	-- disables client, disables further touches ...
		f()
		eventScriptEnv.scriptStartUserControl()
		inScript = false
	end)

local runScriptName = |callbackKey|do
	local eventScript = require 'ff6.event-script'
	local f = eventScript[callbackKey]
	if not f then return end
	runScript(f)
end

-- binding layer
mapTouch = |callbackKey, triggerEnt, playerEnt|do
	if inScript then return end	-- if we're mid-cutscene then return
	runScriptName(callbackKey)
end

npcAct = |callbackKey, npcEnt, clientEnt, client|do
	runScriptName(callbackKey)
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
