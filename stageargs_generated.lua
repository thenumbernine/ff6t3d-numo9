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
	drawBackground = drawBackground_sky,

	onload = |stage|do
		--map18_start?()
	end,
}
