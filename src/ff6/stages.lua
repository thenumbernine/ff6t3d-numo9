return |stageArgs|do

local vec3 = require 'vec.vec3'
local fork = require 'util'.fork
local Stage = require 'stage'
local sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName

-- here and in ff6/scene.lua's mainThread ...
local runScript = |f|
	fork(||do
		local gameState = require 'ff6.gamestate'
		local scriptStopUserControl = gameState.scriptStopUserControl
		local scriptStartUserControl = gameState.scriptStartUserControl
		inScript = true
		scriptStopUserControl()	-- disables client, disables further touches ...
		f()
		scriptStartUserControl()
		inScript = false
	end)

local runScriptName = |callbackKey|do
	local f = _G[callbackKey]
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

require 'ff6.stage.5'(stageArgs, mapTouch, npcAct)	-- game over / black generic stage
require 'ff6.stage.18'(stageArgs, mapTouch, npcAct)	-- intro cliff
require 'ff6.stage.19'(stageArgs, mapTouch, npcAct)	-- intro narshe
require 'ff6.stage.20'(stageArgs, mapTouch, npcAct)	-- narshe cliff?
require 'ff6.stage.23'(stageArgs, mapTouch, npcAct)	-- narshe?
require 'ff6.stage.39'(stageArgs, mapTouch, npcAct)	-- intro north narshe
require 'ff6.stage.41'(stageArgs, mapTouch, npcAct)	-- intro narshe mines
require 'ff6.stage.244'(stageArgs, mapTouch, npcAct)	-- vector top of ziggurat

end
