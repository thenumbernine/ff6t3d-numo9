return |stageArgs|do

local vec3 = require 'vec.vec3'
local fork = require 'util'.fork
local Stage = require 'stage'
local sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName

-- binding layer
local mapTouch = |callbackKey, triggerEnt, playerEnt|do
	if inScript then return end	-- if we're mid-cutscene then return

print(callbackKey)
	local f = _G[callbackKey]
	if not f then return end

	local th = fork(||do
		inScript = true
		scriptStartUserControl()	-- disables client, disables further touches ...
		f()
		scriptStopUserControl()
		inScript = false
	end)
end

-- dummy stage for hiding objects
stageArgs:insert{
	name = "generated dummy",
	voxelmap = "generated maps #3",	-- is this a good empty map?
	sheet = sheetBlobIndexForName!["generated maps #0"] + 3,
	palette = paletteBlobIndexForName!["generated maps #0"] + 3,
	voxelmapCullSideFlags = 0,
	useSunlight = false,
	drawBackground = Stage.drawBackground_black,
	onload = ||do end,
}

-- used in intro scene:

require 'ff6.stage.18'(stageArgs, mapTouch)
require 'ff6.stage.19'(stageArgs, mapTouch)
require 'ff6.stage.20'(stageArgs, mapTouch)
require 'ff6.stage.23'(stageArgs, mapTouch)
require 'ff6.stage.244'(stageArgs, mapTouch)

end
