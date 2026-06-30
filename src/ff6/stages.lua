return |stageArgs|do

local vec3 = require 'vec.vec3'
local fork = require 'util'.fork
local Stage = require 'stage'
local sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName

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
local mapTouch = |callbackKey, triggerEnt, playerEnt|do
	if inScript then return end	-- if we're mid-cutscene then return
	runScriptName(callbackKey)
end

local npcAct = |callbackKey, npcEnt, clientEnt, client|do
	runScriptName(callbackKey)
end

-- dummy stage for hiding objects
stageArgs:insert{
	name = "generated dummy",
	voxelmap = "generated maps #3",	-- is this a good empty map?
	sheet = sheetBlobIndexForName!["generated maps #3"],
	palette = paletteBlobIndexForName!["generated maps #3"],
	voxelmapCullSideFlags = 0,
	useSunlight = false,
	drawBackground = Stage.drawBackground_black,
	onload = ||do end,
}

-- used in intro scene:

stageArgs:insert(require 'ff6.stage.5'(mapTouch, npcAct))	-- game over / black generic stage
stageArgs:insert(require 'ff6.stage.18'(mapTouch, npcAct))	-- intro cliff
stageArgs:insert(require 'ff6.stage.19'(mapTouch, npcAct))	-- intro narshe
stageArgs:insert(require 'ff6.stage.20'(mapTouch, npcAct))	-- narshe cliff?
stageArgs:insert(require 'ff6.stage.23'(mapTouch, npcAct))	-- narshe?
stageArgs:insert(require 'ff6.stage.39'(mapTouch, npcAct))	-- intro north narshe
stageArgs:insert(require 'ff6.stage.41'(mapTouch, npcAct))	-- intro narshe mines
stageArgs:insert(require 'ff6.stage.244'(mapTouch, npcAct))	-- vector top of ziggurat

end
