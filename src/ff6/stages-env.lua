-- putting all the generated src/ff6/stage/*.lua env code in one place
-- even tho it's small

local fork = require 'util'.fork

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

return env
