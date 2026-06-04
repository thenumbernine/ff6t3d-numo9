return |stageArgs|do

local Stage = require 'stage'
local sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local sleep = require 'util'.sleep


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

-- map 18
stageArgs:insert{
	name = "generated maps #18",
	voxelmap = "generated maps #18",
	sheet = sheetBlobIndexForName!["generated maps #18"],
	-- TODO I can't use paletteOffset with voxelmap() because the palette offset is a vertex attribute , which is fixed for cached voxelmap meshes
	-- unless I either 1) made it a uniform or 2) made an additional uniform to add to it ...
	--palette = paletteBlobIndexForName!["generated maps #1"] + (13 >> 4),
	--paletteOffset = 13 & 0xf,
	-- so replacement ...
	palette = paletteBlobIndexForName!['generated maps #0'] + 18,
	voxelmapCullSideFlags = 0x20,
	useSunlight = true,
	drawBackground = Stage.drawBackground_sky,

	onload = |stage|do
		--map18_start?()	-- doesn't exist anyways so ...
	end,
}

end
