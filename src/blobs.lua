-- TODO this is data-blobs, maybe I should put all the other blobs in here as well?

local tilemapBlobNameForIndex = {
	-- generated with scripts/build-prelim-tilemaps.rua
	'generated tilemap #0',
	'generated tilemap #1',
	'generated tilemap #2',
	'generated tilemap #3',
	'generated tilemap #4',
	'generated tilemap #5',
	'generated tilemap #6',
	'generated tilemap #7',
	'generated tilemap #8',
	'generated tilemap #9',
	'generated tilemap #10',
	'generated tilemap #11',
	'generated tilemap #12',
	'generated tilemap #13',
	'generated tilemap #14',
	'generated tilemap #15',
	'generated tilemap #16',
	'generated tilemap #17',
	'generated tilemap #18',
	'generated tilemap #19',
	'generated tilemap #20',
	'generated tilemap #21',
	'generated tilemap #22',
	'generated tilemap #23',
	'temp',						-- blank tilemap for spare layer effects
}
local tilemapBlobIndexForName = table.map(tilemapBlobNameForIndex, |name,i| (i,name)):setmetatable(nil)

-- used by the game and by scripts/getblobs.rua
local dataBlobNameForIndex = {
	[0] = 'battleAnims',				-- 0
	'battleAnimEffects',				-- 1	-- ... still needed just to read #frames, width, height (which i can put into a lua table...)

	'worldTilePropLayout',				-- 2	-- this is for cube-world's 6 sides 6x144x144xU32
	'monsterSprites',					-- 3

	-- these are uint16_t[256] - tile props table
	-- first two are WorldTileProps format
	-- rest are MapTileProps format
	'generated world 0 tile props',		-- 4
	'generated world 1 tile props',		-- 5
	'generated map tile props 12',		-- 6
	'generated map tile props 13',
	'generated map tile props 14',
	'generated map tile props 15',
	'generated map tile props 16',		-- 10
	'generated map tile props 17',
	'generated map tile props 18',
	'generated map tile props 19',
	'generated map tile props 20',
	'generated map tile props 21',
	'generated map tile props 22',
	'generated map tile props 23',
	'generated map tile props 24',
	'generated map tile props 25',
	'generated map tile props 26',		-- 20
	'generated map tile props 27',
	'generated map tile props 28',
	'generated map tile props 29',
	'generated map tile props 30',
	'generated map tile props 31',
	'generated map tile props 32',
	'generated map tile props 33',
	'generated map tile props 34',
	'generated map tile props 35',
	'generated map tile props 36',		-- 30
	'generated map tile props 37',
	'generated map tile props 38',
	'generated map tile props 39',
	'generated map tile props 40',
	'generated map tile props 41',
	'generated map tile props 42',
	'generated map tile props 43',
	'generated map tile props 44',
	'generated map tile props 45',
	'generated map tile props 46',		-- 40
	'generated map tile props 47',
	'generated map tile props 48',
	'generated map tile props 49',
	'generated map tile props 50',
	'generated map tile props 51',
	'generated map tile props 52',
	'generated map tile props 53',		-- 47
}
local dataBlobIndexForName = table.map(dataBlobNameForIndex, |name,i| (i,name)):setmetatable(nil)

--[[
mesh vertex are from ([-32768, 32767] + 1/2) / 256.
on load vertexes are scaled up by 256
voxels use unit meshes within [-16384,16384] mapped to [-1/2, 1/2]
such that in .obj files, -64 maps to mesh coord -16384 maps to voxel coord -1/2
	and 64 maps to mesh coord 16384 maps to voxel coord 1/2
mesh texcoords are float [0,1] from ([-128, 127] + 1/2) / 256
--]]
local mesh3DNameForIndex = table{
	[0] = 'cube',							-- 0 = cube, 16x16 texels
	'slope',								-- 1 - slope from x-=z- to x+=z+, with 16x16 texcoords
	'quad',									-- 2 - quad with 16x16 texcoords, y-flipped so in a RHS system with x-right y-up the sprites will look correct
	'quad uv8',								-- 3 - quad with 8x8 texcoords, y-flipped so in a RHS system with x-right y-up the sprites will look correct
	'cube with top',						-- 4 - cube with top = 16x16 texcoords, sides = v+16, bottom = v+32
	'slope with sides',						-- 5 - slope from x-=z- to x+=z+, with 16x16 texcoords, sides = v+16, bottom = v+32
	'cube half high with top',				-- 6 - cube like #4 but half high
	'slope half high', 						-- 7 - slope like #5 but half high (z from -1/2 to 0)
	'solid bottom half, slope top half',	-- 8 - solid half on bottom, slope on top.
	'cube with top and xy edge clipped',	-- 9 - cube like #4 but xy edge clipped at y=1/2-x
	'quad on x+ side',						-- 10 - quad on yz plane, fixed to the x+ side ... basically just the x+ face of our cubes but not quite along x+ so it doesn't occlude.  good for fences.
											-- - hmm TODO this is for fences ... how to do them with collision ... maybe they should be voxel-centered after all ...
	'barrel',								-- 11 - rounded cube with top = 16x16 texcoords, sides = v+16, bottom = v+0 (same as top)
	'half-high wedge for rooftops',			-- 12 - half-high wedge for the tops of houses
											-- - this is a classic example where no plane of the mesh represents the surface plane (which should be (0,0,1,0)
	'well',									-- 13 - copy of 11, half high, 40% wider, and maybe with some wood boards set up for the bucket and crank.
	'half-tile high stairs',				-- 14 - half-tile high with half-tile in front that is stairs, then rounded on sides to extend over the unit bounds by 1/2 or so.
	'plus quad', 							-- 15 - quad with 16x16 texcoords (like #2) but two of them along the x and y planes so their intersecting axis is along z. used for + trees.

	'cube without bottom',					-- 16 -- TODO not needed anymore now that I have voxelmap cull faces.  cube like 0 but with no z- side.  good for occluding the bottom of your level.

	'cube with top, mirrored',				-- 17 ... can't 3D orientations do this? cube like 4 but with ... x-axis mirrored, and handedness converted back to rhs. TODO is this like #48? is it redundant with texcoord-orientation?
	'cube mirrored',						-- 18 - cube like 0 but with ... x-axis mirrored, and handedness converted back to rhs.

	'bottom quarter cube',					-- 19 - cube like 0 but only bottom 1/4 is used.  honestly I made this with the intention of flipping it over and using it for a wood bridge.
	'Narshe sloped chimney',				-- 20
	'Thamasa square chimney',				-- 21
	'corner 0,0,0,1',						-- 22 - corner profile: 0,0,0,1.  edges x- and y- are on z=0, then x+ and y+ slope up to z=1 (1 corner up)
	'corner 0,1,0,1',						-- 23 - corner profile: 0,1,0,1.  center edge along x=y is at z=1, other two corners are at z=-1 (2 corners up saddle)
	'corner 0,0,0,1 edgeflip',				-- 24 - DON'T USE cuz the center is on edge, so walking is problematic.  corner profile: -,0,0,1.  `z=x+y`, 7/8 is empty and the other 1/8 is a slope from z=-1 to z=0 at the corner.
	'corner 0,1,1,1',						-- 25 - corner profile: 0,1,1,1.  slope from x-,y- at z- up to middle edge, fits with 24 to make a 2:1 slope along diagonal, also fits with one-corner-down.
	'Thamasa tombstone', 					-- 26
	'offset plus quad',						-- 27, used for world single trees. quad + like 15 but offset, used for single trees in the world map
	'double plus quad',						-- 28 used for world double trees. quad + like 15 but double, used for double trees in the world map
	'offset double plus quad',				-- 29 used for world forests. quad double + like 27, used for forests in the world map
	'slope in y-, texcoords unchanged',		-- 30 \_
	'slope in x-, texcoords unchanged',		-- 31 | TODO these are no longer needed now that I have texcoord-orientation.
	'slope in y+, texcoords unchanged',		-- 32 | just use the normal slope, rotate it, then counter-rotate the texcoords.
	'corner 1,0,0,0, texcoords unchanged',	-- 33 | note to self, find what 2D counter-rotations pair with 3D rotations to rotate a mesh without rotating its texcoords...
	'corner 0,1,0,0, texcoords unchanged',	-- 34 |
	'corner 0,0,1,0, texcoords unchanged',	-- 35 |
	'corner 1,0,1,1, texcoords unchanged',	-- 36 |
	'corner 1,1,0,1, texcoords unchanged',	-- 37 |
	'corner 1,1,1,0, texcoords unchanged',	-- 38 |
	'slope in x+, texcoords unchanged',		-- 39 |
	'corner 0,1,2,1, texcoords unchanged',	-- 40 |
	'corner 1,0,1,2, texcoords unchanged',	-- 41 |
	'corner 2,1,0,1, texcoords unchanged',	-- 42 |
	'corner 1,2,1,0, texcoords unchanged',	-- 43 /
	'top quarter cube',						-- 44
	'stairs',								-- 45 = minecraft-style stairs
	'stairs y+, texcoords unchanged',		-- 46 = <- TODO no longer needed, just use texcoord-orientation. ALSO NOTICE ITS SURFACE PLANE IS BAD. DONT USE THIS.
	'cube half on x- side',					-- 47 = cube split down center, only x- side remaining.
	'cube with abs tc',						-- 48 = cube but instead of maintaining orientation of texcoords on all horizontal faces, I just use the vertex coords for tex-coords as-is, so that the plus side is mirror the minus side for X & Y ... & Z too why not.
	'stone standing chimney',				-- 49 = the one in south figaro
	'bannister and finial, corner',			-- 50
	'bannister and finial, one side',		-- 51
	'sloped quad on x+ side',				-- 52 = used for bannisters on sloped tiles
	'bannister and finial, one side, sloped', -- 53 = same but with finial
	'bannister and finial, outward corner', -- 54
	'slope separate sides',					-- 55 = slope but with top texels the tile above it
	'window wedge',							-- 56 = window that is 2:1 slope along x-axis with peak in the middle, then along y-axis it is 1:1.  texcoords for window tile (y- face), then tc v-16 for the roof tile (z+ face), the other faces meh.
	'corner 0,1,1,1 edgeflip',				-- same as #25 but with crease along diagonal, good for roofs.
}
local mesh3DIndexForName = table.map(mesh3DNameForIndex, |name, i| (i, name)):setmetatable(nil)

local sheetBlobNameForIndex = {
	[0] = 'Characters #1',			-- 0
	'Characters #2',
	'Characters #3',
	'Characters #4',
	'Characters #5',
	'Characters #6',
	'Characters #7',
	'Characters #8',
	'Characters #9',
	'Characters #10',
	'Characters #11',				-- 10

	'generic',						-- 11 goes with palette "generic"
	'old quantized world map',		-- 12 (TODO delete me too?)
	'Narshe',						-- 13

	'Monsters #1',					-- 14
	'Monsters #2',
	'Monsters #3',
	'Monsters #4',
	'Monsters #5',
	'Monsters #6',
	'Monsters #7',
	'Monsters #8',
	'Monsters #9',
	'Monsters #10',					-- 23

	'Figaro Castle',				-- 24

	'NO LONGER USED',						-- NO LONGER USED
	'NO LONGER USED',						-- NO LONGER USED
	'NO LONGER USED',						-- NO LONGER USED
	'NO LONGER USED',						-- NO LONGER USED
	'NO LONGER USED',						-- NO LONGER USED
	'NO LONGER USED',				-- 30	-- NO LONGER USED

	'World of Balance',				-- 31 ... very similar to genearted tileset 0, but with extra billboards for 3D voxel popups
	'World of Ruin',				-- 32 ... identical to generated map sheet 1 but I reserve the right to add things to it

	'Narshe Indoors',				-- 33
	'Vehicles',						-- 34 .. chocobo, magitek, raft, airship ... copied from ff6lib's run-vehicle-sheet.lua to produce its worldgfx/vehicle-sheet.png
	'Narshe Cliff Background',		-- 35
	'Narshe Mines',					-- 36
	'Narshe Animations',			-- 37	steam, smoke, gears

	-- generated from scripts/build-prelim-tilemaps.rua ...

	'generated map sheet worldmap_0',	-- 38
	'generated map sheet worldmap_1',	-- 39
	'generated map sheet worldmap_2',	-- 40
	'generated map sheet layer=3_z=0_gfxs=42_17_27_0_gfxLayer3=0_anim=',	-- 41
	'generated map sheet layer=1&2_z=0_tileset=26_gfxs=42_17_27_0_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 42
	'generated map sheet layer=1&2_z=0_tileset=26_gfxs=42_17_27_0_gfxLayer3=0_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 43
	'generated map sheet layer=1&2_z=0_tileset=26_gfxs=42_17_27_0_gfxLayer3=0_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 44
	'generated map sheet layer=1&2_z=0_tileset=26_gfxs=42_17_27_0_gfxLayer3=0_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 45
	'generated map sheet layer=1&2_z=0_tileset=25_gfxs=42_17_27_0_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 46
	'generated map sheet layer=1&2_z=1_tileset=26_gfxs=42_17_27_0_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 47
	'generated map sheet layer=1&2_z=1_tileset=25_gfxs=42_17_27_0_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 48
	'generated map sheet layer=1&2_z=0_tileset=51_gfxs=61_62_79_62_gfxLayer3=0_anim=10_17920_18432_18944_0_0_0_0_0_14848_14976_15104_0_15360_0_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792',	-- 49
	'generated map sheet layer=1&2_z=0_tileset=50_gfxs=61_62_79_62_gfxLayer3=0_anim=10_17920_18432_18944_0_0_0_0_0_14848_14976_15104_0_15360_0_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792',	-- 50
	'generated map sheet layer=1&2_z=1_tileset=51_gfxs=61_62_79_62_gfxLayer3=0_anim=10_17920_18432_18944_0_0_0_0_0_14848_14976_15104_0_15360_0_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792',	-- 51
	'generated map sheet layer=1&2_z=1_tileset=50_gfxs=61_62_79_62_gfxLayer3=0_anim=10_17920_18432_18944_0_0_0_0_0_14848_14976_15104_0_15360_0_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792',	-- 52
	'generated map sheet layer=1&2_z=1_tileset=50_gfxs=61_62_79_62_gfxLayer3=0_anim=10_18048_18560_19072_0_0_0_0_0_14848_14976_15104_0_15488_128_26240_26496_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792',	-- 53
	'generated map sheet layer=1&2_z=1_tileset=50_gfxs=61_62_79_62_gfxLayer3=0_anim=10_18176_18688_19200_0_0_0_0_0_14848_14976_15104_0_15616_256_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792',	-- 54
	'generated map sheet layer=1&2_z=1_tileset=50_gfxs=61_62_79_62_gfxLayer3=0_anim=10_18304_18816_19328_0_0_0_0_0_14848_14976_15104_0_15744_384_26240_26496_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792',	-- 55
	'generated map sheet layer=1&2_z=0_tileset=52_gfxs=61_59_60_60_gfxLayer3=0_anim=9_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0_0_0_14848_14976_15104_0_15360_0_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768',	-- 56
	'generated map sheet layer=1&2_z=0_tileset=52_gfxs=61_59_60_60_gfxLayer3=0_anim=9_20096_20608_21120_21632_14592_0_0_0_18048_18560_19072_0_0_0_0_0_14848_14976_15104_0_15488_128_26240_26496_15872_16000_16128_16256_16384_16512_16640_16768',	-- 57
	'generated map sheet layer=1&2_z=0_tileset=52_gfxs=61_59_60_60_gfxLayer3=0_anim=9_20224_20736_21248_21760_14656_0_0_0_18176_18688_19200_0_0_0_0_0_14848_14976_15104_0_15616_256_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768',	-- 58
	'generated map sheet layer=1&2_z=0_tileset=52_gfxs=61_59_60_60_gfxLayer3=0_anim=9_20352_20864_21376_21888_14720_0_0_0_18304_18816_19328_0_0_0_0_0_14848_14976_15104_0_15744_384_26240_26496_15872_16000_16128_16256_16384_16512_16640_16768',	-- 59
	'generated map sheet layer=1&2_z=1_tileset=52_gfxs=61_59_60_60_gfxLayer3=0_anim=9_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0_0_0_14848_14976_15104_0_15360_0_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768',	-- 60
	'generated map sheet layer=3_z=0_gfxs=61_62_79_62_gfxLayer3=11_anim=',	-- 61
	'generated map sheet layer=1&2_z=0_tileset=40_gfxs=4_5_52_7_gfxLayer3=8_anim=7_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0_0_0_14848_14976_15104_0_15360_0',	-- 62
	'generated map sheet layer=1&2_z=0_tileset=39_gfxs=4_5_52_7_gfxLayer3=8_anim=7_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0_0_0_14848_14976_15104_0_15360_0',	-- 63
	'generated map sheet layer=1&2_z=1_tileset=40_gfxs=4_5_52_7_gfxLayer3=8_anim=7_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0_0_0_14848_14976_15104_0_15360_0',	-- 64
	'generated map sheet layer=1&2_z=1_tileset=39_gfxs=4_5_52_7_gfxLayer3=8_anim=7_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0_0_0_14848_14976_15104_0_15360_0',	-- 65
	'generated map sheet layer=3_z=0_gfxs=4_5_52_7_gfxLayer3=8_anim=',	-- 66
	'generated map sheet layer=1&2_z=0_tileset=17_gfxs=25_17_27_26_gfxLayer3=0_anim=11_14848_14976_15104_0_15360_0_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744',	-- 67
	'generated map sheet layer=1&2_z=0_tileset=16_gfxs=25_17_27_26_gfxLayer3=0_anim=11_14848_14976_15104_0_15360_0_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744',	-- 68
	'generated map sheet layer=1&2_z=0_tileset=16_gfxs=25_17_27_26_gfxLayer3=0_anim=11_14848_14976_15104_0_15488_128_26240_26496_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4736_5248_30976_31360_5760_6208_6784_31776',	-- 69
	'generated map sheet layer=1&2_z=0_tileset=16_gfxs=25_17_27_26_gfxLayer3=0_anim=11_14848_14976_15104_0_15616_256_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4864_5376_30848_31488_5888_6272_6720_31808',	-- 70
	'generated map sheet layer=1&2_z=0_tileset=16_gfxs=25_17_27_26_gfxLayer3=0_anim=11_14848_14976_15104_0_15744_384_26240_26496_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4992_5504_30720_31616_6016_6336_6784_31840',	-- 71
	'generated map sheet layer=1&2_z=1_tileset=17_gfxs=25_17_27_26_gfxLayer3=0_anim=11_14848_14976_15104_0_15360_0_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744',	-- 72
	'generated map sheet layer=1&2_z=1_tileset=16_gfxs=25_17_27_26_gfxLayer3=0_anim=11_14848_14976_15104_0_15360_0_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744',	-- 73
	'generated map sheet layer=1&2_z=0_tileset=49_gfxs=34_0_31_32_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 74
	'generated map sheet layer=1&2_z=0_tileset=49_gfxs=34_0_31_32_gfxLayer3=0_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 75
	'generated map sheet layer=1&2_z=0_tileset=49_gfxs=34_0_31_32_gfxLayer3=0_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 76
	'generated map sheet layer=1&2_z=0_tileset=49_gfxs=34_0_31_32_gfxLayer3=0_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 77
	'generated map sheet layer=1&2_z=0_tileset=23_gfxs=34_0_31_32_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 78
	'generated map sheet layer=1&2_z=0_tileset=23_gfxs=34_0_31_32_gfxLayer3=0_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 79
	'generated map sheet layer=1&2_z=0_tileset=23_gfxs=34_0_31_32_gfxLayer3=0_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 80
	'generated map sheet layer=1&2_z=0_tileset=23_gfxs=34_0_31_32_gfxLayer3=0_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 81
	'generated map sheet layer=1&2_z=1_tileset=49_gfxs=34_0_31_32_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 82
	'generated map sheet layer=1&2_z=1_tileset=49_gfxs=34_0_31_32_gfxLayer3=0_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 83
	'generated map sheet layer=1&2_z=1_tileset=49_gfxs=34_0_31_32_gfxLayer3=0_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 84
	'generated map sheet layer=1&2_z=1_tileset=49_gfxs=34_0_31_32_gfxLayer3=0_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 85
	'generated map sheet layer=1&2_z=1_tileset=23_gfxs=34_0_31_32_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 86
	'generated map sheet layer=1&2_z=0_tileset=20_gfxs=10_30_31_32_gfxLayer3=3_anim=3_13312_10240_10752_11264_11776_12288_12800_13824_6912_7040_7168_7680_8192_8704_9216_9728_24064_24320_24576_24832_25088_25344_25600_0_26624_27136_27648_28160_3584_0_0_0',	-- 87
	'generated map sheet layer=1&2_z=0_tileset=53_gfxs=10_30_31_32_gfxLayer3=3_anim=3_13312_10240_10752_11264_11776_12288_12800_13824_6912_7040_7168_7680_8192_8704_9216_9728_24064_24320_24576_24832_25088_25344_25600_0_26624_27136_27648_28160_3584_0_0_0',	-- 88
	'generated map sheet layer=1&2_z=0_tileset=53_gfxs=10_30_31_32_gfxLayer3=3_anim=3_13440_10368_10880_11392_11904_12416_12928_13952_6912_7040_7296_7808_8320_8832_9344_9856_24192_24448_24704_24960_25216_25472_25696_0_26752_27264_27776_28288_3712_0_0_0',	-- 89
	'generated map sheet layer=1&2_z=0_tileset=53_gfxs=10_30_31_32_gfxLayer3=3_anim=3_13568_10496_11008_11520_12032_12544_13056_14080_6912_7040_7424_7936_8448_8960_9472_9984_24064_24320_24576_24832_25088_25344_25600_0_26880_27392_27904_28416_3840_0_0_0',	-- 90
	'generated map sheet layer=1&2_z=0_tileset=53_gfxs=10_30_31_32_gfxLayer3=3_anim=3_13696_10624_11136_11648_12160_12672_13184_14208_6912_7040_7552_8064_8576_9088_9600_10112_24192_24448_24704_24960_25216_25472_25696_0_27008_27520_28032_28544_3968_0_0_0',	-- 91
	'generated map sheet layer=1&2_z=1_tileset=20_gfxs=10_30_31_32_gfxLayer3=3_anim=3_13312_10240_10752_11264_11776_12288_12800_13824_6912_7040_7168_7680_8192_8704_9216_9728_24064_24320_24576_24832_25088_25344_25600_0_26624_27136_27648_28160_3584_0_0_0',	-- 92
	'generated map sheet layer=1&2_z=1_tileset=20_gfxs=10_30_31_32_gfxLayer3=3_anim=3_13440_10368_10880_11392_11904_12416_12928_13952_6912_7040_7296_7808_8320_8832_9344_9856_24192_24448_24704_24960_25216_25472_25696_0_26752_27264_27776_28288_3712_0_0_0',	-- 93
	'generated map sheet layer=1&2_z=1_tileset=20_gfxs=10_30_31_32_gfxLayer3=3_anim=3_13568_10496_11008_11520_12032_12544_13056_14080_6912_7040_7424_7936_8448_8960_9472_9984_24064_24320_24576_24832_25088_25344_25600_0_26880_27392_27904_28416_3840_0_0_0',	-- 94
	'generated map sheet layer=1&2_z=1_tileset=20_gfxs=10_30_31_32_gfxLayer3=3_anim=3_13696_10624_11136_11648_12160_12672_13184_14208_6912_7040_7552_8064_8576_9088_9600_10112_24192_24448_24704_24960_25216_25472_25696_0_27008_27520_28032_28544_3968_0_0_0',	-- 95
	'generated map sheet layer=1&2_z=1_tileset=53_gfxs=10_30_31_32_gfxLayer3=3_anim=3_13312_10240_10752_11264_11776_12288_12800_13824_6912_7040_7168_7680_8192_8704_9216_9728_24064_24320_24576_24832_25088_25344_25600_0_26624_27136_27648_28160_3584_0_0_0',	-- 96
	'generated map sheet layer=1&2_z=1_tileset=53_gfxs=10_30_31_32_gfxLayer3=3_anim=3_13440_10368_10880_11392_11904_12416_12928_13952_6912_7040_7296_7808_8320_8832_9344_9856_24192_24448_24704_24960_25216_25472_25696_0_26752_27264_27776_28288_3712_0_0_0',	-- 97
	'generated map sheet layer=1&2_z=1_tileset=53_gfxs=10_30_31_32_gfxLayer3=3_anim=3_13568_10496_11008_11520_12032_12544_13056_14080_6912_7040_7424_7936_8448_8960_9472_9984_24064_24320_24576_24832_25088_25344_25600_0_26880_27392_27904_28416_3840_0_0_0',	-- 98
	'generated map sheet layer=1&2_z=1_tileset=53_gfxs=10_30_31_32_gfxLayer3=3_anim=3_13696_10624_11136_11648_12160_12672_13184_14208_6912_7040_7552_8064_8576_9088_9600_10112_24192_24448_24704_24960_25216_25472_25696_0_27008_27520_28032_28544_3968_0_0_0',	-- 99
	'generated map sheet layer=3_z=0_gfxs=10_30_31_32_gfxLayer3=3_anim=6_0',	-- 100
	'generated map sheet layer=3_z=0_gfxs=10_30_31_32_gfxLayer3=3_anim=6_960',	-- 101
	'generated map sheet layer=3_z=0_gfxs=10_30_31_32_gfxLayer3=3_anim=6_1920',	-- 102
	'generated map sheet layer=3_z=0_gfxs=10_30_31_32_gfxLayer3=3_anim=6_2880',	-- 103
	'generated map sheet layer=1&2_z=0_tileset=19_gfxs=10_30_31_32_gfxLayer3=3_anim=3_13312_10240_10752_11264_11776_12288_12800_13824_6912_7040_7168_7680_8192_8704_9216_9728_24064_24320_24576_24832_25088_25344_25600_0_26624_27136_27648_28160_3584_0_0_0',	-- 104
	'generated map sheet layer=1&2_z=0_tileset=19_gfxs=10_30_31_32_gfxLayer3=3_anim=3_13440_10368_10880_11392_11904_12416_12928_13952_6912_7040_7296_7808_8320_8832_9344_9856_24192_24448_24704_24960_25216_25472_25696_0_26752_27264_27776_28288_3712_0_0_0',	-- 105
	'generated map sheet layer=1&2_z=0_tileset=19_gfxs=10_30_31_32_gfxLayer3=3_anim=3_13568_10496_11008_11520_12032_12544_13056_14080_6912_7040_7424_7936_8448_8960_9472_9984_24064_24320_24576_24832_25088_25344_25600_0_26880_27392_27904_28416_3840_0_0_0',	-- 106
	'generated map sheet layer=1&2_z=0_tileset=19_gfxs=10_30_31_32_gfxLayer3=3_anim=3_13696_10624_11136_11648_12160_12672_13184_14208_6912_7040_7552_8064_8576_9088_9600_10112_24192_24448_24704_24960_25216_25472_25696_0_27008_27520_28032_28544_3968_0_0_0',	-- 107
	'generated map sheet layer=1&2_z=1_tileset=19_gfxs=10_30_31_32_gfxLayer3=3_anim=3_13312_10240_10752_11264_11776_12288_12800_13824_6912_7040_7168_7680_8192_8704_9216_9728_24064_24320_24576_24832_25088_25344_25600_0_26624_27136_27648_28160_3584_0_0_0',	-- 108
	'generated map sheet layer=1&2_z=1_tileset=19_gfxs=10_30_31_32_gfxLayer3=3_anim=3_13440_10368_10880_11392_11904_12416_12928_13952_6912_7040_7296_7808_8320_8832_9344_9856_24192_24448_24704_24960_25216_25472_25696_0_26752_27264_27776_28288_3712_0_0_0',	-- 109
	'generated map sheet layer=1&2_z=1_tileset=19_gfxs=10_30_31_32_gfxLayer3=3_anim=3_13568_10496_11008_11520_12032_12544_13056_14080_6912_7040_7424_7936_8448_8960_9472_9984_24064_24320_24576_24832_25088_25344_25600_0_26880_27392_27904_28416_3840_0_0_0',	-- 110
	'generated map sheet layer=1&2_z=1_tileset=19_gfxs=10_30_31_32_gfxLayer3=3_anim=3_13696_10624_11136_11648_12160_12672_13184_14208_6912_7040_7552_8064_8576_9088_9600_10112_24192_24448_24704_24960_25216_25472_25696_0_27008_27520_28032_28544_3968_0_0_0',	-- 111
	'generated map sheet layer=3_z=0_gfxs=34_0_31_32_gfxLayer3=5_anim=',	-- 112
	'generated map sheet layer=1&2_z=0_tileset=38_gfxs=14_49_14_14_gfxLayer3=4_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 113
	'generated map sheet layer=1&2_z=0_tileset=9_gfxs=14_49_14_14_gfxLayer3=4_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 114
	'generated map sheet layer=1&2_z=0_tileset=9_gfxs=14_49_14_14_gfxLayer3=4_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 115
	'generated map sheet layer=1&2_z=0_tileset=9_gfxs=14_49_14_14_gfxLayer3=4_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 116
	'generated map sheet layer=1&2_z=0_tileset=9_gfxs=14_49_14_14_gfxLayer3=4_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 117
	'generated map sheet layer=1&2_z=1_tileset=38_gfxs=14_49_14_14_gfxLayer3=4_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 118
	'generated map sheet layer=1&2_z=1_tileset=38_gfxs=14_49_14_14_gfxLayer3=4_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 119
	'generated map sheet layer=1&2_z=1_tileset=38_gfxs=14_49_14_14_gfxLayer3=4_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 120
	'generated map sheet layer=1&2_z=1_tileset=38_gfxs=14_49_14_14_gfxLayer3=4_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 121
	'generated map sheet layer=1&2_z=1_tileset=9_gfxs=14_49_14_14_gfxLayer3=4_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 122
	'generated map sheet layer=3_z=0_gfxs=14_49_14_14_gfxLayer3=4_anim=4_0',	-- 123
	'generated map sheet layer=3_z=0_gfxs=14_49_14_14_gfxLayer3=4_anim=4_640',	-- 124
	'generated map sheet layer=1&2_z=0_tileset=0_gfxs=0_0_0_0_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 125
	'generated map sheet layer=1&2_z=0_tileset=0_gfxs=0_0_0_0_gfxLayer3=0_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 126
	'generated map sheet layer=1&2_z=0_tileset=0_gfxs=0_0_0_0_gfxLayer3=0_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 127
	'generated map sheet layer=1&2_z=0_tileset=0_gfxs=0_0_0_0_gfxLayer3=0_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 128
	'generated map sheet layer=1&2_z=1_tileset=0_gfxs=0_0_0_0_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 129
	'generated map sheet layer=1&2_z=1_tileset=0_gfxs=0_0_0_0_gfxLayer3=0_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 130
	'generated map sheet layer=1&2_z=1_tileset=0_gfxs=0_0_0_0_gfxLayer3=0_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 131
	'generated map sheet layer=1&2_z=1_tileset=0_gfxs=0_0_0_0_gfxLayer3=0_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 132
	'generated map sheet layer=1&2_z=0_tileset=6_gfxs=10_11_7_8_gfxLayer3=0_anim=4_6912_7040_7168_7680_8192_8704_9216_9728_24064_24320_24576_24832_25088_25344_25600_0_26624_27136_27648_28160_3584_0_0_0_14336_14464_22016_22272_22528_22784_23040_23296',	-- 133
	'generated map sheet layer=1&2_z=0_tileset=5_gfxs=10_11_7_8_gfxLayer3=0_anim=4_6912_7040_7168_7680_8192_8704_9216_9728_24064_24320_24576_24832_25088_25344_25600_0_26624_27136_27648_28160_3584_0_0_0_14336_14464_22016_22272_22528_22784_23040_23296',	-- 134
	'generated map sheet layer=1&2_z=1_tileset=6_gfxs=10_11_7_8_gfxLayer3=0_anim=4_6912_7040_7168_7680_8192_8704_9216_9728_24064_24320_24576_24832_25088_25344_25600_0_26624_27136_27648_28160_3584_0_0_0_14336_14464_22016_22272_22528_22784_23040_23296',	-- 135
	'generated map sheet layer=1&2_z=1_tileset=6_gfxs=10_11_7_8_gfxLayer3=0_anim=4_6912_7040_7296_7808_8320_8832_9344_9856_24192_24448_24704_24960_25216_25472_25696_0_26752_27264_27776_28288_3712_0_0_0_14336_14464_22144_22400_22656_22912_23168_23424',	-- 136
	'generated map sheet layer=1&2_z=1_tileset=6_gfxs=10_11_7_8_gfxLayer3=0_anim=4_6912_7040_7424_7936_8448_8960_9472_9984_24064_24320_24576_24832_25088_25344_25600_0_26880_27392_27904_28416_3840_0_0_0_14336_14464_22016_22272_22528_22784_23040_23296',	-- 137
	'generated map sheet layer=1&2_z=1_tileset=6_gfxs=10_11_7_8_gfxLayer3=0_anim=4_6912_7040_7552_8064_8576_9088_9600_10112_24192_24448_24704_24960_25216_25472_25696_0_27008_27520_28032_28544_3968_0_0_0_14336_14464_22144_22400_22656_22912_23168_23424',	-- 138
	'generated map sheet layer=1&2_z=1_tileset=5_gfxs=10_11_7_8_gfxLayer3=0_anim=4_6912_7040_7168_7680_8192_8704_9216_9728_24064_24320_24576_24832_25088_25344_25600_0_26624_27136_27648_28160_3584_0_0_0_14336_14464_22016_22272_22528_22784_23040_23296',	-- 139
	'generated map sheet layer=1&2_z=1_tileset=5_gfxs=10_11_7_8_gfxLayer3=0_anim=4_6912_7040_7296_7808_8320_8832_9344_9856_24192_24448_24704_24960_25216_25472_25696_0_26752_27264_27776_28288_3712_0_0_0_14336_14464_22144_22400_22656_22912_23168_23424',	-- 140
	'generated map sheet layer=1&2_z=1_tileset=5_gfxs=10_11_7_8_gfxLayer3=0_anim=4_6912_7040_7424_7936_8448_8960_9472_9984_24064_24320_24576_24832_25088_25344_25600_0_26880_27392_27904_28416_3840_0_0_0_14336_14464_22016_22272_22528_22784_23040_23296',	-- 141
	'generated map sheet layer=1&2_z=1_tileset=5_gfxs=10_11_7_8_gfxLayer3=0_anim=4_6912_7040_7552_8064_8576_9088_9600_10112_24192_24448_24704_24960_25216_25472_25696_0_27008_27520_28032_28544_3968_0_0_0_14336_14464_22144_22400_22656_22912_23168_23424',	-- 142
	'generated map sheet layer=1&2_z=0_tileset=0_gfxs=0_1_2_3_gfxLayer3=8_anim=6_26624_27136_27648_28160_3584_0_0_0_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0',	-- 143
	'generated map sheet layer=1&2_z=0_tileset=0_gfxs=0_1_2_3_gfxLayer3=8_anim=6_26752_27264_27776_28288_3712_0_0_0_14336_14464_22144_22400_22656_22912_23168_23424_23680_23936_20096_20608_21120_21632_14592_0_0_0_18048_18560_19072_0_0_0',	-- 144
	'generated map sheet layer=1&2_z=0_tileset=0_gfxs=0_1_2_3_gfxLayer3=8_anim=6_26880_27392_27904_28416_3840_0_0_0_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_20224_20736_21248_21760_14656_0_0_0_18176_18688_19200_0_0_0',	-- 145
	'generated map sheet layer=1&2_z=0_tileset=0_gfxs=0_1_2_3_gfxLayer3=8_anim=6_27008_27520_28032_28544_3968_0_0_0_14336_14464_22144_22400_22656_22912_23168_23424_23680_23936_20352_20864_21376_21888_14720_0_0_0_18304_18816_19328_0_0_0',	-- 146
	'generated map sheet layer=1&2_z=1_tileset=0_gfxs=0_1_2_3_gfxLayer3=8_anim=6_26624_27136_27648_28160_3584_0_0_0_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0',	-- 147
	'generated map sheet layer=1&2_z=1_tileset=0_gfxs=0_1_2_3_gfxLayer3=8_anim=6_26752_27264_27776_28288_3712_0_0_0_14336_14464_22144_22400_22656_22912_23168_23424_23680_23936_20096_20608_21120_21632_14592_0_0_0_18048_18560_19072_0_0_0',	-- 148
	'generated map sheet layer=1&2_z=1_tileset=0_gfxs=0_1_2_3_gfxLayer3=8_anim=6_26880_27392_27904_28416_3840_0_0_0_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_20224_20736_21248_21760_14656_0_0_0_18176_18688_19200_0_0_0',	-- 149
	'generated map sheet layer=1&2_z=1_tileset=0_gfxs=0_1_2_3_gfxLayer3=8_anim=6_27008_27520_28032_28544_3968_0_0_0_14336_14464_22144_22400_22656_22912_23168_23424_23680_23936_20352_20864_21376_21888_14720_0_0_0_18304_18816_19328_0_0_0',	-- 150
	'generated map sheet layer=3_z=0_gfxs=0_1_2_3_gfxLayer3=8_anim=2_0',	-- 151
	'generated map sheet layer=3_z=0_gfxs=0_1_2_3_gfxLayer3=8_anim=2_384',	-- 152
	'generated map sheet layer=3_z=0_gfxs=0_1_2_3_gfxLayer3=8_anim=2_768',	-- 153
	'generated map sheet layer=3_z=0_gfxs=0_1_2_3_gfxLayer3=8_anim=2_1152',	-- 154
	'generated map sheet layer=1&2_z=0_tileset=0_gfxs=0_1_2_3_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 155
	'generated map sheet layer=1&2_z=0_tileset=0_gfxs=0_1_2_3_gfxLayer3=0_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 156
	'generated map sheet layer=1&2_z=0_tileset=0_gfxs=0_1_2_3_gfxLayer3=0_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 157
	'generated map sheet layer=1&2_z=0_tileset=0_gfxs=0_1_2_3_gfxLayer3=0_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 158
	'generated map sheet layer=1&2_z=1_tileset=0_gfxs=0_1_2_3_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 159
	'generated map sheet layer=1&2_z=1_tileset=0_gfxs=0_1_2_3_gfxLayer3=0_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 160
	'generated map sheet layer=1&2_z=1_tileset=0_gfxs=0_1_2_3_gfxLayer3=0_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 161
	'generated map sheet layer=1&2_z=1_tileset=0_gfxs=0_1_2_3_gfxLayer3=0_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 162
	'generated map sheet layer=1&2_z=0_tileset=11_gfxs=15_16_17_18_gfxLayer3=0_anim=11_14848_14976_15104_0_15360_0_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744',	-- 163
	'generated map sheet layer=1&2_z=0_tileset=10_gfxs=15_16_17_18_gfxLayer3=0_anim=11_14848_14976_15104_0_15360_0_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744',	-- 164
	'generated map sheet layer=1&2_z=0_tileset=10_gfxs=15_16_17_18_gfxLayer3=0_anim=11_14848_14976_15104_0_15488_128_26240_26496_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4736_5248_30976_31360_5760_6208_6784_31776',	-- 165
	'generated map sheet layer=1&2_z=0_tileset=10_gfxs=15_16_17_18_gfxLayer3=0_anim=11_14848_14976_15104_0_15616_256_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4864_5376_30848_31488_5888_6272_6720_31808',	-- 166
	'generated map sheet layer=1&2_z=0_tileset=10_gfxs=15_16_17_18_gfxLayer3=0_anim=11_14848_14976_15104_0_15744_384_26240_26496_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4992_5504_30720_31616_6016_6336_6784_31840',	-- 167
	'generated map sheet layer=1&2_z=1_tileset=11_gfxs=15_16_17_18_gfxLayer3=0_anim=11_14848_14976_15104_0_15360_0_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744',	-- 168
	'generated map sheet layer=1&2_z=1_tileset=10_gfxs=15_16_17_18_gfxLayer3=0_anim=11_14848_14976_15104_0_15360_0_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744',	-- 169
	'generated map sheet layer=1&2_z=0_tileset=32_gfxs=15_16_17_18_gfxLayer3=0_anim=11_14848_14976_15104_0_15360_0_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744',	-- 170
	'generated map sheet layer=1&2_z=0_tileset=31_gfxs=15_16_17_18_gfxLayer3=0_anim=11_14848_14976_15104_0_15360_0_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744',	-- 171
	'generated map sheet layer=1&2_z=1_tileset=32_gfxs=15_16_17_18_gfxLayer3=0_anim=11_14848_14976_15104_0_15360_0_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744',	-- 172
	'generated map sheet layer=1&2_z=1_tileset=31_gfxs=15_16_17_18_gfxLayer3=0_anim=11_14848_14976_15104_0_15360_0_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744',	-- 173
	'generated map sheet layer=1&2_z=0_tileset=42_gfxs=0_1_53_64_gfxLayer3=0_anim=6_26624_27136_27648_28160_3584_0_0_0_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0',	-- 174
	'generated map sheet layer=1&2_z=0_tileset=0_gfxs=0_1_53_64_gfxLayer3=0_anim=6_26624_27136_27648_28160_3584_0_0_0_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0',	-- 175
	'generated map sheet layer=1&2_z=0_tileset=0_gfxs=0_1_53_64_gfxLayer3=0_anim=6_26752_27264_27776_28288_3712_0_0_0_14336_14464_22144_22400_22656_22912_23168_23424_23680_23936_20096_20608_21120_21632_14592_0_0_0_18048_18560_19072_0_0_0',	-- 176
	'generated map sheet layer=1&2_z=0_tileset=0_gfxs=0_1_53_64_gfxLayer3=0_anim=6_26880_27392_27904_28416_3840_0_0_0_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_20224_20736_21248_21760_14656_0_0_0_18176_18688_19200_0_0_0',	-- 177
	'generated map sheet layer=1&2_z=0_tileset=0_gfxs=0_1_53_64_gfxLayer3=0_anim=6_27008_27520_28032_28544_3968_0_0_0_14336_14464_22144_22400_22656_22912_23168_23424_23680_23936_20352_20864_21376_21888_14720_0_0_0_18304_18816_19328_0_0_0',	-- 178
	'generated map sheet layer=1&2_z=0_tileset=46_gfxs=14_49_14_14_gfxLayer3=4_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 179
	'generated map sheet layer=1&2_z=0_tileset=46_gfxs=14_49_14_14_gfxLayer3=4_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 180
	'generated map sheet layer=1&2_z=0_tileset=46_gfxs=14_49_14_14_gfxLayer3=4_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 181
	'generated map sheet layer=1&2_z=0_tileset=46_gfxs=14_49_14_14_gfxLayer3=4_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 182
	'generated map sheet layer=1&2_z=1_tileset=46_gfxs=14_49_14_14_gfxLayer3=4_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 183
	'generated map sheet layer=1&2_z=1_tileset=46_gfxs=14_49_14_14_gfxLayer3=4_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 184
	'generated map sheet layer=1&2_z=1_tileset=46_gfxs=14_49_14_14_gfxLayer3=4_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 185
	'generated map sheet layer=1&2_z=1_tileset=46_gfxs=14_49_14_14_gfxLayer3=4_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 186
	'generated map sheet layer=1&2_z=0_tileset=37_gfxs=28_29_47_50_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 187
	'generated map sheet layer=1&2_z=0_tileset=18_gfxs=28_29_47_50_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 188
	'generated map sheet layer=1&2_z=0_tileset=18_gfxs=28_29_47_50_gfxLayer3=0_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 189
	'generated map sheet layer=1&2_z=0_tileset=18_gfxs=28_29_47_50_gfxLayer3=0_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 190
	'generated map sheet layer=1&2_z=0_tileset=18_gfxs=28_29_47_50_gfxLayer3=0_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 191
	'generated map sheet layer=1&2_z=1_tileset=18_gfxs=28_29_47_50_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 192
	'generated map sheet layer=1&2_z=1_tileset=18_gfxs=28_29_47_50_gfxLayer3=0_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 193
	'generated map sheet layer=1&2_z=1_tileset=18_gfxs=28_29_47_50_gfxLayer3=0_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 194
	'generated map sheet layer=1&2_z=1_tileset=18_gfxs=28_29_47_50_gfxLayer3=0_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 195
	'generated map sheet layer=1&2_z=0_tileset=16_gfxs=25_17_27_26_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 196
	'generated map sheet layer=1&2_z=0_tileset=16_gfxs=25_17_27_26_gfxLayer3=0_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 197
	'generated map sheet layer=1&2_z=0_tileset=16_gfxs=25_17_27_26_gfxLayer3=0_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 198
	'generated map sheet layer=1&2_z=0_tileset=16_gfxs=25_17_27_26_gfxLayer3=0_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 199
	'generated map sheet layer=1&2_z=1_tileset=17_gfxs=25_17_27_26_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 200
	'generated map sheet layer=1&2_z=1_tileset=17_gfxs=25_17_27_26_gfxLayer3=0_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 201
	'generated map sheet layer=1&2_z=1_tileset=17_gfxs=25_17_27_26_gfxLayer3=0_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 202
	'generated map sheet layer=1&2_z=1_tileset=17_gfxs=25_17_27_26_gfxLayer3=0_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 203
	'generated map sheet layer=1&2_z=1_tileset=16_gfxs=25_17_27_26_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 204
	'generated map sheet layer=1&2_z=1_tileset=16_gfxs=25_17_27_26_gfxLayer3=0_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 205
	'generated map sheet layer=1&2_z=1_tileset=16_gfxs=25_17_27_26_gfxLayer3=0_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 206
	'generated map sheet layer=1&2_z=1_tileset=16_gfxs=25_17_27_26_gfxLayer3=0_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 207
	'generated map sheet layer=1&2_z=0_tileset=8_gfxs=12_13_8_19_gfxLayer3=0_anim=8_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0_0_0_14848_14976_15104_0_15360_0_26112_26368',	-- 208
	'generated map sheet layer=1&2_z=0_tileset=8_gfxs=12_13_8_19_gfxLayer3=0_anim=8_22144_22400_22656_22912_23168_23424_23680_23936_20096_20608_21120_21632_14592_0_0_0_18048_18560_19072_0_0_0_0_0_14848_14976_15104_0_15488_128_26240_26496',	-- 209
	'generated map sheet layer=1&2_z=0_tileset=7_gfxs=12_13_8_19_gfxLayer3=0_anim=8_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0_0_0_14848_14976_15104_0_15360_0_26112_26368',	-- 210
	'generated map sheet layer=1&2_z=1_tileset=8_gfxs=12_13_8_19_gfxLayer3=0_anim=8_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0_0_0_14848_14976_15104_0_15360_0_26112_26368',	-- 211
	'generated map sheet layer=1&2_z=1_tileset=7_gfxs=12_13_8_19_gfxLayer3=0_anim=8_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0_0_0_14848_14976_15104_0_15360_0_26112_26368',	-- 212
	'generated map sheet layer=1&2_z=0_tileset=2_gfxs=4_5_52_7_gfxLayer3=8_anim=7_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0_0_0_14848_14976_15104_0_15360_0',	-- 213
	'generated map sheet layer=1&2_z=0_tileset=1_gfxs=4_5_52_7_gfxLayer3=8_anim=7_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0_0_0_14848_14976_15104_0_15360_0',	-- 214
	'generated map sheet layer=1&2_z=1_tileset=2_gfxs=4_5_52_7_gfxLayer3=8_anim=7_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0_0_0_14848_14976_15104_0_15360_0',	-- 215
	'generated map sheet layer=1&2_z=1_tileset=1_gfxs=4_5_52_7_gfxLayer3=8_anim=7_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0_0_0_14848_14976_15104_0_15360_0',	-- 216
	'generated map sheet layer=1&2_z=0_tileset=18_gfxs=28_29_47_50_gfxLayer3=0_anim=13_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744_6400_6528_6656_28672_28928_29184_29440_31872',	-- 217
	'generated map sheet layer=1&2_z=1_tileset=18_gfxs=28_29_47_50_gfxLayer3=0_anim=13_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744_6400_6528_6656_28672_28928_29184_29440_31872',	-- 218
	'generated map sheet layer=1&2_z=0_tileset=44_gfxs=28_29_53_50_gfxLayer3=11_anim=13_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744_6400_6528_6656_28672_28928_29184_29440_31872',	-- 219
	'generated map sheet layer=1&2_z=1_tileset=44_gfxs=28_29_53_50_gfxLayer3=11_anim=13_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744_6400_6528_6656_28672_28928_29184_29440_31872',	-- 220
	'generated map sheet layer=1&2_z=1_tileset=18_gfxs=28_29_53_50_gfxLayer3=11_anim=13_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744_6400_6528_6656_28672_28928_29184_29440_31872',	-- 221
	'generated map sheet layer=1&2_z=0_tileset=15_gfxs=23_24_0_17_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 222
	'generated map sheet layer=1&2_z=1_tileset=15_gfxs=23_24_0_17_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 223
	'generated map sheet layer=1&2_z=0_tileset=33_gfxs=14_17_18_5_gfxLayer3=4_anim=19_14848_14976_15104_0_15360_0_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744',	-- 224
	'generated map sheet layer=1&2_z=0_tileset=33_gfxs=14_17_18_5_gfxLayer3=4_anim=19_14848_14976_15104_0_15488_128_26240_26496_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4736_5248_30976_31360_5760_6208_6784_31776',	-- 225
	'generated map sheet layer=1&2_z=0_tileset=33_gfxs=14_17_18_5_gfxLayer3=4_anim=19_14848_14976_15104_0_15616_256_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4864_5376_30848_31488_5888_6272_6720_31808',	-- 226
	'generated map sheet layer=1&2_z=0_tileset=33_gfxs=14_17_18_5_gfxLayer3=4_anim=19_14848_14976_15104_0_15744_384_26240_26496_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4992_5504_30720_31616_6016_6336_6784_31840',	-- 227
	'generated map sheet layer=1&2_z=1_tileset=33_gfxs=14_17_18_5_gfxLayer3=4_anim=19_14848_14976_15104_0_15360_0_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744',	-- 228
	'generated map sheet layer=1&2_z=0_tileset=33_gfxs=14_17_18_5_gfxLayer3=4_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 229
	'generated map sheet layer=1&2_z=0_tileset=33_gfxs=14_17_18_5_gfxLayer3=4_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 230
	'generated map sheet layer=1&2_z=0_tileset=33_gfxs=14_17_18_5_gfxLayer3=4_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 231
	'generated map sheet layer=1&2_z=0_tileset=33_gfxs=14_17_18_5_gfxLayer3=4_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 232
	'generated map sheet layer=3_z=0_gfxs=14_17_18_5_gfxLayer3=4_anim=',	-- 233
	'generated map sheet layer=1&2_z=0_tileset=12_gfxs=20_5_5_5_gfxLayer3=1_anim=1_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824_6912_7040_7168_7680_8192_8704_9216_9728',	-- 234
	'generated map sheet layer=1&2_z=0_tileset=12_gfxs=20_5_5_5_gfxLayer3=1_anim=1_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952_6912_7040_7296_7808_8320_8832_9344_9856',	-- 235
	'generated map sheet layer=1&2_z=0_tileset=12_gfxs=20_5_5_5_gfxLayer3=1_anim=1_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080_6912_7040_7424_7936_8448_8960_9472_9984',	-- 236
	'generated map sheet layer=1&2_z=0_tileset=12_gfxs=20_5_5_5_gfxLayer3=1_anim=1_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208_6912_7040_7552_8064_8576_9088_9600_10112',	-- 237
	'generated map sheet layer=1&2_z=1_tileset=12_gfxs=20_5_5_5_gfxLayer3=1_anim=1_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824_6912_7040_7168_7680_8192_8704_9216_9728',	-- 238
	'generated map sheet layer=3_z=0_gfxs=20_5_5_5_gfxLayer3=1_anim=1_0',	-- 239
	'generated map sheet layer=3_z=0_gfxs=20_5_5_5_gfxLayer3=1_anim=1_896',	-- 240
	'generated map sheet layer=3_z=0_gfxs=20_5_5_5_gfxLayer3=1_anim=1_1792',	-- 241
	'generated map sheet layer=3_z=0_gfxs=20_5_5_5_gfxLayer3=1_anim=1_2688',	-- 242
	'generated map sheet layer=1&2_z=0_tileset=46_gfxs=14_49_14_14_gfxLayer3=1_anim=1_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824_6912_7040_7168_7680_8192_8704_9216_9728',	-- 243
	'generated map sheet layer=1&2_z=0_tileset=46_gfxs=14_49_14_14_gfxLayer3=1_anim=1_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952_6912_7040_7296_7808_8320_8832_9344_9856',	-- 244
	'generated map sheet layer=1&2_z=0_tileset=46_gfxs=14_49_14_14_gfxLayer3=1_anim=1_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080_6912_7040_7424_7936_8448_8960_9472_9984',	-- 245
	'generated map sheet layer=1&2_z=0_tileset=46_gfxs=14_49_14_14_gfxLayer3=1_anim=1_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208_6912_7040_7552_8064_8576_9088_9600_10112',	-- 246
	'generated map sheet layer=1&2_z=0_tileset=9_gfxs=14_49_14_14_gfxLayer3=1_anim=1_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824_6912_7040_7168_7680_8192_8704_9216_9728',	-- 247
	'generated map sheet layer=1&2_z=0_tileset=9_gfxs=14_49_14_14_gfxLayer3=1_anim=1_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952_6912_7040_7296_7808_8320_8832_9344_9856',	-- 248
	'generated map sheet layer=1&2_z=0_tileset=9_gfxs=14_49_14_14_gfxLayer3=1_anim=1_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080_6912_7040_7424_7936_8448_8960_9472_9984',	-- 249
	'generated map sheet layer=1&2_z=0_tileset=9_gfxs=14_49_14_14_gfxLayer3=1_anim=1_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208_6912_7040_7552_8064_8576_9088_9600_10112',	-- 250
	'generated map sheet layer=1&2_z=1_tileset=46_gfxs=14_49_14_14_gfxLayer3=1_anim=1_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824_6912_7040_7168_7680_8192_8704_9216_9728',	-- 251
	'generated map sheet layer=1&2_z=1_tileset=46_gfxs=14_49_14_14_gfxLayer3=1_anim=1_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952_6912_7040_7296_7808_8320_8832_9344_9856',	-- 252
	'generated map sheet layer=1&2_z=1_tileset=46_gfxs=14_49_14_14_gfxLayer3=1_anim=1_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080_6912_7040_7424_7936_8448_8960_9472_9984',	-- 253
	'generated map sheet layer=1&2_z=1_tileset=46_gfxs=14_49_14_14_gfxLayer3=1_anim=1_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208_6912_7040_7552_8064_8576_9088_9600_10112',	-- 254
	'generated map sheet layer=1&2_z=0_tileset=14_gfxs=21_22_17_0_gfxLayer3=11_anim=2_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824_6912_7040_7168_7680_8192_8704_9216_9728_24064_24320_24576_24832_25088_25344_25600_0',	-- 255
	'generated map sheet layer=1&2_z=0_tileset=13_gfxs=21_22_17_0_gfxLayer3=11_anim=2_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824_6912_7040_7168_7680_8192_8704_9216_9728_24064_24320_24576_24832_25088_25344_25600_0',	-- 256
	'generated map sheet layer=1&2_z=0_tileset=13_gfxs=21_22_17_0_gfxLayer3=11_anim=2_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952_6912_7040_7296_7808_8320_8832_9344_9856_24192_24448_24704_24960_25216_25472_25696_0',	-- 257
	'generated map sheet layer=1&2_z=1_tileset=14_gfxs=21_22_17_0_gfxLayer3=11_anim=2_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824_6912_7040_7168_7680_8192_8704_9216_9728_24064_24320_24576_24832_25088_25344_25600_0',	-- 258
	'generated map sheet layer=1&2_z=1_tileset=14_gfxs=21_22_17_0_gfxLayer3=11_anim=2_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952_6912_7040_7296_7808_8320_8832_9344_9856_24192_24448_24704_24960_25216_25472_25696_0',	-- 259
	'generated map sheet layer=1&2_z=1_tileset=13_gfxs=21_22_17_0_gfxLayer3=11_anim=2_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824_6912_7040_7168_7680_8192_8704_9216_9728_24064_24320_24576_24832_25088_25344_25600_0',	-- 260
	'generated map sheet layer=1&2_z=0_tileset=4_gfxs=0_51_9_1_gfxLayer3=0_anim=6_26624_27136_27648_28160_3584_0_0_0_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0',	-- 261
	'generated map sheet layer=1&2_z=0_tileset=4_gfxs=0_51_9_1_gfxLayer3=0_anim=6_26752_27264_27776_28288_3712_0_0_0_14336_14464_22144_22400_22656_22912_23168_23424_23680_23936_20096_20608_21120_21632_14592_0_0_0_18048_18560_19072_0_0_0',	-- 262
	'generated map sheet layer=1&2_z=0_tileset=3_gfxs=0_51_9_1_gfxLayer3=0_anim=6_26624_27136_27648_28160_3584_0_0_0_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0',	-- 263
	'generated map sheet layer=1&2_z=0_tileset=3_gfxs=0_51_9_1_gfxLayer3=0_anim=6_26752_27264_27776_28288_3712_0_0_0_14336_14464_22144_22400_22656_22912_23168_23424_23680_23936_20096_20608_21120_21632_14592_0_0_0_18048_18560_19072_0_0_0',	-- 264
	'generated map sheet layer=1&2_z=0_tileset=3_gfxs=0_51_9_1_gfxLayer3=0_anim=6_26880_27392_27904_28416_3840_0_0_0_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_20224_20736_21248_21760_14656_0_0_0_18176_18688_19200_0_0_0',	-- 265
	'generated map sheet layer=1&2_z=0_tileset=3_gfxs=0_51_9_1_gfxLayer3=0_anim=6_27008_27520_28032_28544_3968_0_0_0_14336_14464_22144_22400_22656_22912_23168_23424_23680_23936_20352_20864_21376_21888_14720_0_0_0_18304_18816_19328_0_0_0',	-- 266
	'generated map sheet layer=1&2_z=1_tileset=4_gfxs=0_51_9_1_gfxLayer3=0_anim=6_26624_27136_27648_28160_3584_0_0_0_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0',	-- 267
	'generated map sheet layer=1&2_z=1_tileset=4_gfxs=0_51_9_1_gfxLayer3=0_anim=6_26752_27264_27776_28288_3712_0_0_0_14336_14464_22144_22400_22656_22912_23168_23424_23680_23936_20096_20608_21120_21632_14592_0_0_0_18048_18560_19072_0_0_0',	-- 268
	'generated map sheet layer=1&2_z=1_tileset=4_gfxs=0_51_9_1_gfxLayer3=0_anim=6_26880_27392_27904_28416_3840_0_0_0_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_20224_20736_21248_21760_14656_0_0_0_18176_18688_19200_0_0_0',	-- 269
	'generated map sheet layer=1&2_z=1_tileset=4_gfxs=0_51_9_1_gfxLayer3=0_anim=6_27008_27520_28032_28544_3968_0_0_0_14336_14464_22144_22400_22656_22912_23168_23424_23680_23936_20352_20864_21376_21888_14720_0_0_0_18304_18816_19328_0_0_0',	-- 270
	'generated map sheet layer=1&2_z=1_tileset=3_gfxs=0_51_9_1_gfxLayer3=0_anim=6_26624_27136_27648_28160_3584_0_0_0_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0',	-- 271
	'generated map sheet layer=1&2_z=1_tileset=3_gfxs=0_51_9_1_gfxLayer3=0_anim=6_26752_27264_27776_28288_3712_0_0_0_14336_14464_22144_22400_22656_22912_23168_23424_23680_23936_20096_20608_21120_21632_14592_0_0_0_18048_18560_19072_0_0_0',	-- 272
	'generated map sheet layer=1&2_z=1_tileset=3_gfxs=0_51_9_1_gfxLayer3=0_anim=6_26880_27392_27904_28416_3840_0_0_0_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_20224_20736_21248_21760_14656_0_0_0_18176_18688_19200_0_0_0',	-- 273
	'generated map sheet layer=1&2_z=1_tileset=3_gfxs=0_51_9_1_gfxLayer3=0_anim=6_27008_27520_28032_28544_3968_0_0_0_14336_14464_22144_22400_22656_22912_23168_23424_23680_23936_20352_20864_21376_21888_14720_0_0_0_18304_18816_19328_0_0_0',	-- 274
	'generated map sheet layer=1&2_z=0_tileset=56_gfxs=65_41_66_18_gfxLayer3=6_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 275
	'generated map sheet layer=1&2_z=0_tileset=55_gfxs=65_41_66_18_gfxLayer3=6_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 276
	'generated map sheet layer=1&2_z=1_tileset=55_gfxs=65_41_66_18_gfxLayer3=6_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 277
	'generated map sheet layer=3_z=0_gfxs=65_41_66_18_gfxLayer3=6_anim=',	-- 278
	'generated map sheet layer=1&2_z=0_tileset=42_gfxs=28_29_53_64_gfxLayer3=15_anim=13_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744_6400_6528_6656_28672_28928_29184_29440_31872',	-- 279
	'generated map sheet layer=3_z=0_gfxs=28_29_53_64_gfxLayer3=15_anim=',	-- 280
	'generated map sheet layer=3_z=0_gfxs=38_39_40_74_gfxLayer3=2_anim=',	-- 281
	'generated map sheet layer=1&2_z=0_tileset=45_gfxs=38_39_40_74_gfxLayer3=2_anim=5_24064_24320_24576_24832_25088_25344_25600_0_26624_27136_27648_28160_3584_0_0_0_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0',	-- 282
	'generated map sheet layer=1&2_z=0_tileset=24_gfxs=38_39_40_74_gfxLayer3=2_anim=5_24064_24320_24576_24832_25088_25344_25600_0_26624_27136_27648_28160_3584_0_0_0_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0',	-- 283
	'generated map sheet layer=1&2_z=0_tileset=24_gfxs=38_39_40_74_gfxLayer3=2_anim=5_24192_24448_24704_24960_25216_25472_25696_0_26752_27264_27776_28288_3712_0_0_0_14336_14464_22144_22400_22656_22912_23168_23424_23680_23936_20096_20608_21120_21632_14592_0',	-- 284
	'generated map sheet layer=1&2_z=1_tileset=45_gfxs=38_39_40_74_gfxLayer3=2_anim=5_24064_24320_24576_24832_25088_25344_25600_0_26624_27136_27648_28160_3584_0_0_0_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0',	-- 285
	'generated map sheet layer=1&2_z=1_tileset=24_gfxs=38_39_40_74_gfxLayer3=2_anim=5_24064_24320_24576_24832_25088_25344_25600_0_26624_27136_27648_28160_3584_0_0_0_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0',	-- 286
	'generated map sheet layer=1&2_z=0_tileset=15_gfxs=23_24_0_0_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 287
	'generated map sheet layer=1&2_z=1_tileset=15_gfxs=23_24_0_0_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 288
	'generated map sheet layer=1&2_z=0_tileset=2_gfxs=4_5_6_7_gfxLayer3=8_anim=7_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0_0_0_14848_14976_15104_0_15360_0',	-- 289
	'generated map sheet layer=1&2_z=0_tileset=1_gfxs=4_5_6_7_gfxLayer3=8_anim=7_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0_0_0_14848_14976_15104_0_15360_0',	-- 290
	'generated map sheet layer=1&2_z=1_tileset=2_gfxs=4_5_6_7_gfxLayer3=8_anim=7_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0_0_0_14848_14976_15104_0_15360_0',	-- 291
	'generated map sheet layer=1&2_z=1_tileset=1_gfxs=4_5_6_7_gfxLayer3=8_anim=7_14336_14464_22016_22272_22528_22784_23040_23296_23552_23808_19968_20480_20992_21504_14528_0_0_0_17920_18432_18944_0_0_0_0_0_14848_14976_15104_0_15360_0',	-- 292
	'generated map sheet layer=1&2_z=1_tileset=18_gfxs=28_29_53_50_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 293
	'generated map sheet layer=1&2_z=1_tileset=18_gfxs=28_29_53_50_gfxLayer3=0_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 294
	'generated map sheet layer=1&2_z=1_tileset=18_gfxs=28_29_53_50_gfxLayer3=0_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 295
	'generated map sheet layer=1&2_z=1_tileset=18_gfxs=28_29_53_50_gfxLayer3=0_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 296
	'generated map sheet layer=1&2_z=0_tileset=40_gfxs=4_5_52_7_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 297
	'generated map sheet layer=1&2_z=0_tileset=40_gfxs=4_5_52_7_gfxLayer3=0_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 298
	'generated map sheet layer=1&2_z=0_tileset=40_gfxs=4_5_52_7_gfxLayer3=0_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 299
	'generated map sheet layer=1&2_z=0_tileset=40_gfxs=4_5_52_7_gfxLayer3=0_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 300
	'generated map sheet layer=1&2_z=0_tileset=6_gfxs=10_11_7_8_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 301
	'generated map sheet layer=1&2_z=1_tileset=6_gfxs=10_11_7_8_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 302
	'generated map sheet layer=1&2_z=1_tileset=6_gfxs=10_11_7_8_gfxLayer3=0_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 303
	'generated map sheet layer=1&2_z=1_tileset=6_gfxs=10_11_7_8_gfxLayer3=0_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 304
	'generated map sheet layer=1&2_z=1_tileset=6_gfxs=10_11_7_8_gfxLayer3=0_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 305
	'generated map sheet layer=1&2_z=1_tileset=5_gfxs=10_11_7_8_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 306
	'generated map sheet layer=1&2_z=1_tileset=5_gfxs=10_11_7_8_gfxLayer3=0_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 307
	'generated map sheet layer=1&2_z=1_tileset=5_gfxs=10_11_7_8_gfxLayer3=0_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 308
	'generated map sheet layer=1&2_z=1_tileset=5_gfxs=10_11_7_8_gfxLayer3=0_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 309
	'generated map sheet layer=1&2_z=0_tileset=28_gfxs=43_44_6_7_gfxLayer3=10_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 310
	'generated map sheet layer=1&2_z=0_tileset=27_gfxs=43_44_6_7_gfxLayer3=10_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 311
	'generated map sheet layer=1&2_z=1_tileset=28_gfxs=43_44_6_7_gfxLayer3=10_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 312
	'generated map sheet layer=1&2_z=1_tileset=27_gfxs=43_44_6_7_gfxLayer3=10_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 313
	'generated map sheet layer=3_z=0_gfxs=43_44_6_7_gfxLayer3=10_anim=3_0',	-- 314
	'generated map sheet layer=3_z=0_gfxs=43_44_6_7_gfxLayer3=10_anim=3_192',	-- 315
	'generated map sheet layer=3_z=0_gfxs=43_44_6_7_gfxLayer3=10_anim=3_384',	-- 316
	'generated map sheet layer=3_z=0_gfxs=43_44_6_7_gfxLayer3=10_anim=3_576',	-- 317
	'generated map sheet layer=3_z=0_gfxs=43_44_6_7_gfxLayer3=10_anim=3_768',	-- 318
	'generated map sheet layer=3_z=0_gfxs=43_44_6_7_gfxLayer3=10_anim=3_960',	-- 319
	'generated map sheet layer=3_z=0_gfxs=43_44_6_7_gfxLayer3=10_anim=3_1152',	-- 320
	'generated map sheet layer=3_z=0_gfxs=43_44_6_7_gfxLayer3=10_anim=3_1344',	-- 321
	'generated map sheet layer=1&2_z=0_tileset=72_gfxs=73_3_15_15_gfxLayer3=0_anim=15_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456_32640_19840_0_0_0_0_20_120_1792_2688_768',	-- 322
	'generated map sheet layer=1&2_z=0_tileset=72_gfxs=73_3_15_15_gfxLayer3=0_anim=15_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32384_19584_32512_19712_0_0_0_0_40_256_2688_256_1152',	-- 323
	'generated map sheet layer=1&2_z=0_tileset=71_gfxs=73_3_15_15_gfxLayer3=0_anim=15_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456_32640_19840_0_0_0_0_20_120_1792_2688_768',	-- 324
	'generated map sheet layer=1&2_z=1_tileset=72_gfxs=73_3_15_15_gfxLayer3=0_anim=15_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456_32640_19840_0_0_0_0_20_120_1792_2688_768',	-- 325
	'generated map sheet layer=1&2_z=1_tileset=71_gfxs=73_3_15_15_gfxLayer3=0_anim=15_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456_32640_19840_0_0_0_0_20_120_1792_2688_768',	-- 326
	'generated map sheet layer=1&2_z=0_tileset=10_gfxs=15_16_17_18_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 327
	'generated map sheet layer=1&2_z=0_tileset=10_gfxs=15_16_17_18_gfxLayer3=0_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 328
	'generated map sheet layer=1&2_z=0_tileset=10_gfxs=15_16_17_18_gfxLayer3=0_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 329
	'generated map sheet layer=1&2_z=0_tileset=10_gfxs=15_16_17_18_gfxLayer3=0_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 330
	'generated map sheet layer=1&2_z=0_tileset=72_gfxs=73_3_75_75_gfxLayer3=0_anim=15_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456_32640_19840_0_0_0_0_20_120_1792_2688_768',	-- 331
	'generated map sheet layer=1&2_z=0_tileset=72_gfxs=73_3_75_75_gfxLayer3=0_anim=15_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32384_19584_32512_19712_0_0_0_0_40_256_2688_256_1152',	-- 332
	'generated map sheet layer=1&2_z=1_tileset=72_gfxs=73_3_75_75_gfxLayer3=0_anim=15_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456_32640_19840_0_0_0_0_20_120_1792_2688_768',	-- 333
	'generated map sheet layer=1&2_z=0_tileset=0_gfxs=0_1_53_64_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 334
	'generated map sheet layer=1&2_z=0_tileset=0_gfxs=0_1_53_64_gfxLayer3=0_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 335
	'generated map sheet layer=1&2_z=0_tileset=0_gfxs=0_1_53_64_gfxLayer3=0_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 336
	'generated map sheet layer=1&2_z=0_tileset=0_gfxs=0_1_53_64_gfxLayer3=0_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 337
	'generated map sheet layer=1&2_z=0_tileset=30_gfxs=45_11_57_8_gfxLayer3=0_anim=16_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456_32640_19840_0_0_0_0_20_120_1792_2688_768_1152_384_1344_0_640_768_2688_1920',	-- 338
	'generated map sheet layer=1&2_z=0_tileset=29_gfxs=45_11_57_8_gfxLayer3=0_anim=16_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456_32640_19840_0_0_0_0_20_120_1792_2688_768_1152_384_1344_0_640_768_2688_1920',	-- 339
	'generated map sheet layer=1&2_z=1_tileset=30_gfxs=45_11_57_8_gfxLayer3=0_anim=16_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456_32640_19840_0_0_0_0_20_120_1792_2688_768_1152_384_1344_0_640_768_2688_1920',	-- 340
	'generated map sheet layer=1&2_z=1_tileset=29_gfxs=45_11_57_8_gfxLayer3=0_anim=16_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456_32640_19840_0_0_0_0_20_120_1792_2688_768_1152_384_1344_0_640_768_2688_1920',	-- 341
	'generated map sheet layer=1&2_z=0_tileset=59_gfxs=67_55_69_70_gfxLayer3=0_anim=16_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456_32640_19840_0_0_0_0_20_120_1792_2688_768_1152_384_1344_0_640_768_2688_1920',	-- 342
	'generated map sheet layer=1&2_z=0_tileset=57_gfxs=67_55_69_70_gfxLayer3=0_anim=16_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456_32640_19840_0_0_0_0_20_120_1792_2688_768_1152_384_1344_0_640_768_2688_1920',	-- 343
	'generated map sheet layer=1&2_z=1_tileset=59_gfxs=67_55_69_70_gfxLayer3=0_anim=16_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456_32640_19840_0_0_0_0_20_120_1792_2688_768_1152_384_1344_0_640_768_2688_1920',	-- 344
	'generated map sheet layer=1&2_z=1_tileset=57_gfxs=67_55_69_70_gfxLayer3=0_anim=16_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456_32640_19840_0_0_0_0_20_120_1792_2688_768_1152_384_1344_0_640_768_2688_1920',	-- 345
	'generated map sheet layer=1&2_z=0_tileset=58_gfxs=67_55_68_57_gfxLayer3=0_anim=16_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456_32640_19840_0_0_0_0_20_120_1792_2688_768_1152_384_1344_0_640_768_2688_1920',	-- 346
	'generated map sheet layer=1&2_z=0_tileset=57_gfxs=67_55_68_57_gfxLayer3=0_anim=16_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456_32640_19840_0_0_0_0_20_120_1792_2688_768_1152_384_1344_0_640_768_2688_1920',	-- 347
	'generated map sheet layer=1&2_z=1_tileset=58_gfxs=67_55_68_57_gfxLayer3=0_anim=16_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456_32640_19840_0_0_0_0_20_120_1792_2688_768_1152_384_1344_0_640_768_2688_1920',	-- 348
	'generated map sheet layer=1&2_z=0_tileset=62_gfxs=72_17_27_18_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 349
	'generated map sheet layer=1&2_z=0_tileset=61_gfxs=72_17_27_18_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 350
	'generated map sheet layer=1&2_z=1_tileset=62_gfxs=72_17_27_18_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 351
	'generated map sheet layer=1&2_z=1_tileset=61_gfxs=72_17_27_18_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 352
	'generated map sheet layer=1&2_z=0_tileset=67_gfxs=54_55_56_58_gfxLayer3=1_anim=14_4608_5120_31104_31232_5632_6144_6720_31744_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456',	-- 353
	'generated map sheet layer=1&2_z=0_tileset=67_gfxs=54_55_56_58_gfxLayer3=1_anim=14_4736_5248_30976_31360_5760_6208_6784_31776_6400_6528_6656_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32384_19584',	-- 354
	'generated map sheet layer=1&2_z=0_tileset=67_gfxs=54_55_56_58_gfxLayer3=1_anim=14_4864_5376_30848_31488_5888_6272_6720_31808_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32512_19712',	-- 355
	'generated map sheet layer=1&2_z=0_tileset=67_gfxs=54_55_56_58_gfxLayer3=1_anim=14_4992_5504_30720_31616_6016_6336_6784_31840_6400_6528_6656_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32640_19840',	-- 356
	'generated map sheet layer=1&2_z=0_tileset=34_gfxs=54_55_56_58_gfxLayer3=1_anim=14_4608_5120_31104_31232_5632_6144_6720_31744_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456',	-- 357
	'generated map sheet layer=1&2_z=0_tileset=34_gfxs=54_55_56_58_gfxLayer3=1_anim=14_4736_5248_30976_31360_5760_6208_6784_31776_6400_6528_6656_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32384_19584',	-- 358
	'generated map sheet layer=1&2_z=0_tileset=34_gfxs=54_55_56_58_gfxLayer3=1_anim=14_4864_5376_30848_31488_5888_6272_6720_31808_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32512_19712',	-- 359
	'generated map sheet layer=1&2_z=0_tileset=34_gfxs=54_55_56_58_gfxLayer3=1_anim=14_4992_5504_30720_31616_6016_6336_6784_31840_6400_6528_6656_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32640_19840',	-- 360
	'generated map sheet layer=1&2_z=1_tileset=67_gfxs=54_55_56_58_gfxLayer3=1_anim=14_4608_5120_31104_31232_5632_6144_6720_31744_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456',	-- 361
	'generated map sheet layer=1&2_z=1_tileset=67_gfxs=54_55_56_58_gfxLayer3=1_anim=14_4736_5248_30976_31360_5760_6208_6784_31776_6400_6528_6656_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32384_19584',	-- 362
	'generated map sheet layer=1&2_z=1_tileset=67_gfxs=54_55_56_58_gfxLayer3=1_anim=14_4864_5376_30848_31488_5888_6272_6720_31808_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32512_19712',	-- 363
	'generated map sheet layer=1&2_z=1_tileset=67_gfxs=54_55_56_58_gfxLayer3=1_anim=14_4992_5504_30720_31616_6016_6336_6784_31840_6400_6528_6656_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32640_19840',	-- 364
	'generated map sheet layer=1&2_z=1_tileset=34_gfxs=54_55_56_58_gfxLayer3=1_anim=14_4608_5120_31104_31232_5632_6144_6720_31744_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456',	-- 365
	'generated map sheet layer=3_z=0_gfxs=54_55_56_58_gfxLayer3=1_anim=',	-- 366
	'generated map sheet layer=1&2_z=0_tileset=41_gfxs=35_36_66_79_gfxLayer3=11_anim=18_32256_19456_32640_19840_0_0_0_0_20_120_1792_2688_768_1152_384_1344_0_640_768_2688_1920_2880_1042_128_0_7872_128_0_3808_128_0_4258',	-- 367
	'generated map sheet layer=1&2_z=0_tileset=43_gfxs=35_36_66_79_gfxLayer3=11_anim=18_32256_19456_32640_19840_0_0_0_0_20_120_1792_2688_768_1152_384_1344_0_640_768_2688_1920_2880_1042_128_0_7872_128_0_3808_128_0_4258',	-- 368
	'generated map sheet layer=1&2_z=0_tileset=43_gfxs=35_36_66_79_gfxLayer3=11_anim=18_32384_19584_32512_19712_0_0_0_0_40_256_2688_256_1152_256_576_512_640_64_1152_128_2880_1041_0_0_128_0_0_6180_384_0_128_0',	-- 369
	'generated map sheet layer=1&2_z=0_tileset=43_gfxs=35_36_66_79_gfxLayer3=11_anim=18_32512_19712_32384_19584_0_0_0_0_60_896_0_384_0_192_768_640_0_384_1536_960_0_1160_2065_0_0_128_0_7840_2065_0_0_2111',	-- 370
	'generated map sheet layer=1&2_z=0_tileset=43_gfxs=35_36_66_79_gfxLayer3=11_anim=18_32640_19840_32256_19456_0_0_0_0_80_0_896_0_384_0_960_0_640_0_1920_0_960_0_3778_2065_0_0_128_256_1042_1087_0_34',	-- 371
	'generated map sheet layer=1&2_z=1_tileset=41_gfxs=35_36_66_79_gfxLayer3=11_anim=18_32256_19456_32640_19840_0_0_0_0_20_120_1792_2688_768_1152_384_1344_0_640_768_2688_1920_2880_1042_128_0_7872_128_0_3808_128_0_4258',	-- 372
	'generated map sheet layer=1&2_z=1_tileset=41_gfxs=35_36_66_79_gfxLayer3=11_anim=18_32384_19584_32512_19712_0_0_0_0_40_256_2688_256_1152_256_576_512_640_64_1152_128_2880_1041_0_0_128_0_0_6180_384_0_128_0',	-- 373
	'generated map sheet layer=1&2_z=1_tileset=41_gfxs=35_36_66_79_gfxLayer3=11_anim=18_32512_19712_32384_19584_0_0_0_0_60_896_0_384_0_192_768_640_0_384_1536_960_0_1160_2065_0_0_128_0_7840_2065_0_0_2111',	-- 374
	'generated map sheet layer=1&2_z=1_tileset=41_gfxs=35_36_66_79_gfxLayer3=11_anim=18_32640_19840_32256_19456_0_0_0_0_80_0_896_0_384_0_960_0_640_0_1920_0_960_0_3778_2065_0_0_128_256_1042_1087_0_34',	-- 375
	'generated map sheet layer=1&2_z=1_tileset=43_gfxs=35_36_66_79_gfxLayer3=11_anim=18_32256_19456_32640_19840_0_0_0_0_20_120_1792_2688_768_1152_384_1344_0_640_768_2688_1920_2880_1042_128_0_7872_128_0_3808_128_0_4258',	-- 376
	'generated map sheet layer=1&2_z=0_tileset=43_gfxs=35_36_66_0_gfxLayer3=1_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 377
	'generated map sheet layer=1&2_z=0_tileset=43_gfxs=35_36_66_0_gfxLayer3=1_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 378
	'generated map sheet layer=1&2_z=0_tileset=43_gfxs=35_36_66_0_gfxLayer3=1_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 379
	'generated map sheet layer=1&2_z=0_tileset=43_gfxs=35_36_66_0_gfxLayer3=1_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 380
	'generated map sheet layer=1&2_z=0_tileset=41_gfxs=35_36_66_0_gfxLayer3=1_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 381
	'generated map sheet layer=1&2_z=0_tileset=41_gfxs=35_36_66_62_gfxLayer3=0_anim=18_32256_19456_32640_19840_0_0_0_0_20_120_1792_2688_768_1152_384_1344_0_640_768_2688_1920_2880_1042_128_0_7872_128_0_3808_128_0_4258',	-- 382
	'generated map sheet layer=1&2_z=0_tileset=48_gfxs=54_55_56_57_gfxLayer3=1_anim=14_4608_5120_31104_31232_5632_6144_6720_31744_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456',	-- 383
	'generated map sheet layer=1&2_z=0_tileset=48_gfxs=54_55_56_57_gfxLayer3=1_anim=14_4736_5248_30976_31360_5760_6208_6784_31776_6400_6528_6656_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32384_19584',	-- 384
	'generated map sheet layer=1&2_z=0_tileset=48_gfxs=54_55_56_57_gfxLayer3=1_anim=14_4864_5376_30848_31488_5888_6272_6720_31808_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32512_19712',	-- 385
	'generated map sheet layer=1&2_z=0_tileset=48_gfxs=54_55_56_57_gfxLayer3=1_anim=14_4992_5504_30720_31616_6016_6336_6784_31840_6400_6528_6656_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32640_19840',	-- 386
	'generated map sheet layer=1&2_z=0_tileset=47_gfxs=54_55_56_57_gfxLayer3=1_anim=14_4608_5120_31104_31232_5632_6144_6720_31744_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456',	-- 387
	'generated map sheet layer=1&2_z=0_tileset=47_gfxs=54_55_56_57_gfxLayer3=1_anim=14_4736_5248_30976_31360_5760_6208_6784_31776_6400_6528_6656_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32384_19584',	-- 388
	'generated map sheet layer=1&2_z=0_tileset=47_gfxs=54_55_56_57_gfxLayer3=1_anim=14_4864_5376_30848_31488_5888_6272_6720_31808_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32512_19712',	-- 389
	'generated map sheet layer=1&2_z=0_tileset=47_gfxs=54_55_56_57_gfxLayer3=1_anim=14_4992_5504_30720_31616_6016_6336_6784_31840_6400_6528_6656_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32640_19840',	-- 390
	'generated map sheet layer=1&2_z=1_tileset=48_gfxs=54_55_56_57_gfxLayer3=1_anim=14_4608_5120_31104_31232_5632_6144_6720_31744_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456',	-- 391
	'generated map sheet layer=1&2_z=1_tileset=48_gfxs=54_55_56_57_gfxLayer3=1_anim=14_4736_5248_30976_31360_5760_6208_6784_31776_6400_6528_6656_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32384_19584',	-- 392
	'generated map sheet layer=1&2_z=1_tileset=48_gfxs=54_55_56_57_gfxLayer3=1_anim=14_4864_5376_30848_31488_5888_6272_6720_31808_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32512_19712',	-- 393
	'generated map sheet layer=1&2_z=1_tileset=48_gfxs=54_55_56_57_gfxLayer3=1_anim=14_4992_5504_30720_31616_6016_6336_6784_31840_6400_6528_6656_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32640_19840',	-- 394
	'generated map sheet layer=1&2_z=1_tileset=47_gfxs=54_55_56_57_gfxLayer3=1_anim=14_4608_5120_31104_31232_5632_6144_6720_31744_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456',	-- 395
	'generated map sheet layer=1&2_z=0_tileset=67_gfxs=54_55_56_78_gfxLayer3=0_anim=14_4608_5120_31104_31232_5632_6144_6720_31744_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456',	-- 396
	'generated map sheet layer=1&2_z=0_tileset=67_gfxs=54_55_56_78_gfxLayer3=0_anim=14_4736_5248_30976_31360_5760_6208_6784_31776_6400_6528_6656_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32384_19584',	-- 397
	'generated map sheet layer=1&2_z=0_tileset=67_gfxs=54_55_56_78_gfxLayer3=0_anim=14_4864_5376_30848_31488_5888_6272_6720_31808_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32512_19712',	-- 398
	'generated map sheet layer=1&2_z=0_tileset=67_gfxs=54_55_56_78_gfxLayer3=0_anim=14_4992_5504_30720_31616_6016_6336_6784_31840_6400_6528_6656_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32640_19840',	-- 399
	'generated map sheet layer=1&2_z=0_tileset=63_gfxs=54_55_56_78_gfxLayer3=0_anim=14_4608_5120_31104_31232_5632_6144_6720_31744_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456',	-- 400
	'generated map sheet layer=1&2_z=0_tileset=63_gfxs=54_55_56_78_gfxLayer3=0_anim=14_4736_5248_30976_31360_5760_6208_6784_31776_6400_6528_6656_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32384_19584',	-- 401
	'generated map sheet layer=1&2_z=0_tileset=63_gfxs=54_55_56_78_gfxLayer3=0_anim=14_4864_5376_30848_31488_5888_6272_6720_31808_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32512_19712',	-- 402
	'generated map sheet layer=1&2_z=0_tileset=63_gfxs=54_55_56_78_gfxLayer3=0_anim=14_4992_5504_30720_31616_6016_6336_6784_31840_6400_6528_6656_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32640_19840',	-- 403
	'generated map sheet layer=1&2_z=1_tileset=67_gfxs=54_55_56_78_gfxLayer3=0_anim=14_4608_5120_31104_31232_5632_6144_6720_31744_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456',	-- 404
	'generated map sheet layer=1&2_z=1_tileset=67_gfxs=54_55_56_78_gfxLayer3=0_anim=14_4736_5248_30976_31360_5760_6208_6784_31776_6400_6528_6656_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32384_19584',	-- 405
	'generated map sheet layer=1&2_z=1_tileset=67_gfxs=54_55_56_78_gfxLayer3=0_anim=14_4864_5376_30848_31488_5888_6272_6720_31808_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32512_19712',	-- 406
	'generated map sheet layer=1&2_z=1_tileset=67_gfxs=54_55_56_78_gfxLayer3=0_anim=14_4992_5504_30720_31616_6016_6336_6784_31840_6400_6528_6656_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32640_19840',	-- 407
	'generated map sheet layer=1&2_z=1_tileset=63_gfxs=54_55_56_78_gfxLayer3=0_anim=14_4608_5120_31104_31232_5632_6144_6720_31744_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456',	-- 408
	'generated map sheet layer=1&2_z=0_tileset=48_gfxs=54_55_56_58_gfxLayer3=0_anim=14_4608_5120_31104_31232_5632_6144_6720_31744_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456',	-- 409
	'generated map sheet layer=1&2_z=0_tileset=48_gfxs=54_55_56_58_gfxLayer3=0_anim=14_4736_5248_30976_31360_5760_6208_6784_31776_6400_6528_6656_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32384_19584',	-- 410
	'generated map sheet layer=1&2_z=0_tileset=48_gfxs=54_55_56_58_gfxLayer3=0_anim=14_4864_5376_30848_31488_5888_6272_6720_31808_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32512_19712',	-- 411
	'generated map sheet layer=1&2_z=0_tileset=48_gfxs=54_55_56_58_gfxLayer3=0_anim=14_4992_5504_30720_31616_6016_6336_6784_31840_6400_6528_6656_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32640_19840',	-- 412
	'generated map sheet layer=1&2_z=0_tileset=47_gfxs=54_55_56_58_gfxLayer3=0_anim=14_4608_5120_31104_31232_5632_6144_6720_31744_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456',	-- 413
	'generated map sheet layer=1&2_z=0_tileset=47_gfxs=54_55_56_58_gfxLayer3=0_anim=14_4736_5248_30976_31360_5760_6208_6784_31776_6400_6528_6656_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32384_19584',	-- 414
	'generated map sheet layer=1&2_z=0_tileset=47_gfxs=54_55_56_58_gfxLayer3=0_anim=14_4864_5376_30848_31488_5888_6272_6720_31808_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32512_19712',	-- 415
	'generated map sheet layer=1&2_z=0_tileset=47_gfxs=54_55_56_58_gfxLayer3=0_anim=14_4992_5504_30720_31616_6016_6336_6784_31840_6400_6528_6656_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32640_19840',	-- 416
	'generated map sheet layer=1&2_z=1_tileset=48_gfxs=54_55_56_58_gfxLayer3=0_anim=14_4608_5120_31104_31232_5632_6144_6720_31744_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456',	-- 417
	'generated map sheet layer=1&2_z=1_tileset=48_gfxs=54_55_56_58_gfxLayer3=0_anim=14_4736_5248_30976_31360_5760_6208_6784_31776_6400_6528_6656_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32384_19584',	-- 418
	'generated map sheet layer=1&2_z=1_tileset=48_gfxs=54_55_56_58_gfxLayer3=0_anim=14_4864_5376_30848_31488_5888_6272_6720_31808_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32512_19712',	-- 419
	'generated map sheet layer=1&2_z=1_tileset=48_gfxs=54_55_56_58_gfxLayer3=0_anim=14_4992_5504_30720_31616_6016_6336_6784_31840_6400_6528_6656_28800_29056_29312_29568_31968_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32640_19840',	-- 420
	'generated map sheet layer=1&2_z=1_tileset=47_gfxs=54_55_56_58_gfxLayer3=0_anim=14_4608_5120_31104_31232_5632_6144_6720_31744_6400_6528_6656_28672_28928_29184_29440_31872_0_0_0_29696_29824_29952_30080_30208_30336_30464_30592_25792_25920_26048_32256_19456',	-- 421
	'generated map sheet layer=3_z=0_gfxs=54_55_56_58_gfxLayer3=14_anim=',	-- 422
	'generated map sheet layer=1&2_z=0_tileset=64_gfxs=14_49_14_14_gfxLayer3=11_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 423
	'generated map sheet layer=1&2_z=1_tileset=64_gfxs=14_49_14_14_gfxLayer3=11_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 424
	'generated map sheet layer=1&2_z=0_tileset=22_gfxs=10_11_33_8_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 425
	'generated map sheet layer=1&2_z=0_tileset=21_gfxs=10_11_33_8_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 426
	'generated map sheet layer=1&2_z=1_tileset=22_gfxs=10_11_33_8_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 427
	'generated map sheet layer=1&2_z=1_tileset=21_gfxs=10_11_33_8_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 428
	'generated map sheet layer=1&2_z=0_tileset=74_gfxs=25_46_81_17_gfxLayer3=12_anim=11_14848_14976_15104_0_15360_0_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744',	-- 429
	'generated map sheet layer=1&2_z=0_tileset=73_gfxs=25_46_81_17_gfxLayer3=12_anim=11_14848_14976_15104_0_15360_0_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744',	-- 430
	'generated map sheet layer=1&2_z=0_tileset=73_gfxs=25_46_81_17_gfxLayer3=12_anim=11_14848_14976_15104_0_15488_128_26240_26496_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4736_5248_30976_31360_5760_6208_6784_31776',	-- 431
	'generated map sheet layer=1&2_z=1_tileset=74_gfxs=25_46_81_17_gfxLayer3=12_anim=11_14848_14976_15104_0_15360_0_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744',	-- 432
	'generated map sheet layer=1&2_z=1_tileset=74_gfxs=25_46_81_17_gfxLayer3=12_anim=11_14848_14976_15104_0_15488_128_26240_26496_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4736_5248_30976_31360_5760_6208_6784_31776',	-- 433
	'generated map sheet layer=1&2_z=1_tileset=74_gfxs=25_46_81_17_gfxLayer3=12_anim=11_14848_14976_15104_0_15616_256_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4864_5376_30848_31488_5888_6272_6720_31808',	-- 434
	'generated map sheet layer=1&2_z=1_tileset=74_gfxs=25_46_81_17_gfxLayer3=12_anim=11_14848_14976_15104_0_15744_384_26240_26496_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4992_5504_30720_31616_6016_6336_6784_31840',	-- 435
	'generated map sheet layer=1&2_z=1_tileset=73_gfxs=25_46_81_17_gfxLayer3=12_anim=11_14848_14976_15104_0_15360_0_26112_26368_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744',	-- 436
	'generated map sheet layer=3_z=0_gfxs=25_46_81_17_gfxLayer3=12_anim=',	-- 437
	'generated map sheet layer=1&2_z=0_tileset=54_gfxs=63_49_0_0_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 438
	'generated map sheet layer=1&2_z=1_tileset=54_gfxs=63_49_0_0_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 439
	'generated map sheet layer=1&2_z=0_tileset=68_gfxs=35_36_66_53_gfxLayer3=11_anim=18_32256_19456_32640_19840_0_0_0_0_20_120_1792_2688_768_1152_384_1344_0_640_768_2688_1920_2880_1042_128_0_7872_128_0_3808_128_0_4258',	-- 440
	'generated map sheet layer=1&2_z=0_tileset=41_gfxs=35_36_66_53_gfxLayer3=11_anim=18_32256_19456_32640_19840_0_0_0_0_20_120_1792_2688_768_1152_384_1344_0_640_768_2688_1920_2880_1042_128_0_7872_128_0_3808_128_0_4258',	-- 441
	'generated map sheet layer=1&2_z=1_tileset=58_gfxs=67_55_68_57_gfxLayer3=1_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 442
	'generated map sheet layer=1&2_z=1_tileset=58_gfxs=67_55_68_57_gfxLayer3=1_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 443
	'generated map sheet layer=1&2_z=1_tileset=58_gfxs=67_55_68_57_gfxLayer3=1_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 444
	'generated map sheet layer=1&2_z=1_tileset=58_gfxs=67_55_68_57_gfxLayer3=1_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 445
	'generated map sheet layer=3_z=0_gfxs=37_5_6_7_gfxLayer3=9_anim=',	-- 446
	'generated map sheet layer=1&2_z=0_tileset=70_gfxs=37_5_6_7_gfxLayer3=9_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 447
	'generated map sheet layer=1&2_z=0_tileset=67_gfxs=54_55_56_58_gfxLayer3=1_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 448
	'generated map sheet layer=1&2_z=0_tileset=67_gfxs=54_55_56_58_gfxLayer3=1_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 449
	'generated map sheet layer=1&2_z=0_tileset=67_gfxs=54_55_56_58_gfxLayer3=1_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 450
	'generated map sheet layer=1&2_z=0_tileset=67_gfxs=54_55_56_58_gfxLayer3=1_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 451
	'generated map sheet layer=1&2_z=0_tileset=34_gfxs=54_55_56_58_gfxLayer3=1_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 452
	'generated map sheet layer=1&2_z=0_tileset=34_gfxs=54_55_56_58_gfxLayer3=1_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 453
	'generated map sheet layer=1&2_z=0_tileset=34_gfxs=54_55_56_58_gfxLayer3=1_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 454
	'generated map sheet layer=1&2_z=0_tileset=34_gfxs=54_55_56_58_gfxLayer3=1_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 455
	'generated map sheet layer=1&2_z=1_tileset=67_gfxs=54_55_56_58_gfxLayer3=1_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 456
	'generated map sheet layer=1&2_z=1_tileset=67_gfxs=54_55_56_58_gfxLayer3=1_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 457
	'generated map sheet layer=1&2_z=1_tileset=67_gfxs=54_55_56_58_gfxLayer3=1_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 458
	'generated map sheet layer=1&2_z=1_tileset=67_gfxs=54_55_56_58_gfxLayer3=1_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 459
	'generated map sheet layer=1&2_z=0_tileset=68_gfxs=35_36_66_64_gfxLayer3=11_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 460
	'generated map sheet layer=1&2_z=0_tileset=41_gfxs=35_36_66_64_gfxLayer3=11_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 461
	'generated map sheet layer=1&2_z=0_tileset=36_gfxs=48_49_0_0_gfxLayer3=11_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 462
	'generated map sheet layer=1&2_z=0_tileset=36_gfxs=48_49_0_0_gfxLayer3=11_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 463
	'generated map sheet layer=1&2_z=0_tileset=36_gfxs=48_49_0_0_gfxLayer3=11_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 464
	'generated map sheet layer=1&2_z=0_tileset=36_gfxs=48_49_0_0_gfxLayer3=11_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 465
	'generated map sheet layer=1&2_z=0_tileset=35_gfxs=48_49_0_0_gfxLayer3=11_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 466
	'generated map sheet layer=1&2_z=1_tileset=35_gfxs=48_49_0_0_gfxLayer3=11_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 467
	'generated map sheet layer=1&2_z=0_tileset=2_gfxs=4_5_6_7_gfxLayer3=11_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 468
	'generated map sheet layer=1&2_z=0_tileset=2_gfxs=4_5_6_7_gfxLayer3=11_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 469
	'generated map sheet layer=1&2_z=0_tileset=2_gfxs=4_5_6_7_gfxLayer3=11_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 470
	'generated map sheet layer=1&2_z=0_tileset=2_gfxs=4_5_6_7_gfxLayer3=11_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 471
	'generated map sheet layer=1&2_z=0_tileset=66_gfxs=75_76_14_77_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 472
	'generated map sheet layer=1&2_z=0_tileset=65_gfxs=75_76_14_77_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 473
	'generated map sheet layer=1&2_z=1_tileset=66_gfxs=75_76_14_77_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 474
	'generated map sheet layer=1&2_z=1_tileset=65_gfxs=75_76_14_77_gfxLayer3=0_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 475
	'generated map sheet layer=1&2_z=0_tileset=2_gfxs=4_5_52_7_gfxLayer3=8_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 476
	'generated map sheet layer=1&2_z=0_tileset=2_gfxs=4_5_52_7_gfxLayer3=8_anim=0_128_10368_10880_11392_11904_12416_12928_640_1152_1664_2176_2688_3200_0_0_0_4224_0_0_0_0_0_0_0_13440_10368_10880_11392_11904_12416_12928_13952',	-- 477
	'generated map sheet layer=1&2_z=0_tileset=2_gfxs=4_5_52_7_gfxLayer3=8_anim=0_256_10496_11008_11520_12032_12544_13056_768_1280_1792_2304_2816_3328_0_0_0_4096_0_0_0_0_0_0_0_13568_10496_11008_11520_12032_12544_13056_14080',	-- 478
	'generated map sheet layer=1&2_z=0_tileset=2_gfxs=4_5_52_7_gfxLayer3=8_anim=0_384_10624_11136_11648_12160_12672_13184_896_1408_1920_2432_2944_3456_0_0_0_4224_0_0_0_0_0_0_0_13696_10624_11136_11648_12160_12672_13184_14208',	-- 479
	'generated map sheet layer=1&2_z=0_tileset=60_gfxs=28_71_0_0_gfxLayer3=7_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 480
	'generated map sheet layer=1&2_z=1_tileset=60_gfxs=28_71_0_0_gfxLayer3=7_anim=0_0_10240_10752_11264_11776_12288_12800_512_1024_1536_2048_2560_3072_0_0_0_4096_0_0_0_0_0_0_0_13312_10240_10752_11264_11776_12288_12800_13824',	-- 481
	'generated map sheet layer=3_z=0_gfxs=28_71_0_0_gfxLayer3=7_anim=5_0',	-- 482
	'generated map sheet layer=3_z=0_gfxs=28_71_0_0_gfxLayer3=7_anim=5_384',	-- 483
	'generated map sheet layer=3_z=0_gfxs=28_71_0_0_gfxLayer3=7_anim=5_768',	-- 484
	'generated map sheet layer=3_z=0_gfxs=28_71_0_0_gfxLayer3=7_anim=5_1152',	-- 485
	'generated map sheet layer=3_z=0_gfxs=28_71_0_0_gfxLayer3=7_anim=5_1536',	-- 486
	'generated map sheet layer=3_z=0_gfxs=28_71_0_0_gfxLayer3=7_anim=5_1920',	-- 487
	'generated map sheet layer=3_z=0_gfxs=28_71_0_0_gfxLayer3=7_anim=5_2304',	-- 488
	'generated map sheet layer=3_z=0_gfxs=28_71_0_0_gfxLayer3=7_anim=5_2688',	-- 489
	'generated map sheet layer=1&2_z=0_tileset=44_gfxs=28_29_80_0_gfxLayer3=0_anim=13_15872_16000_16128_16256_16384_16512_16640_16768_16896_17024_17152_17280_17408_17536_17664_17792_4608_5120_31104_31232_5632_6144_6720_31744_6400_6528_6656_28672_28928_29184_29440_31872',	-- 490
	'generated map sheet layer=3_z=0_gfxs=28_71_0_0_gfxLayer3=7_anim=',	-- 491
	'generated map sheet layer=3_z=0_gfxs=14_49_14_14_gfxLayer3=11_anim=4_0',	-- 492
	'generated map sheet layer=3_z=0_gfxs=14_49_14_14_gfxLayer3=11_anim=4_640',	-- 493

	-- now for animations...
	'BattleAnimEffect0',		-- 494
	'BattleAnimEffect1',		-- 495
	'BattleAnimEffect2',		-- 496
	'BattleAnimEffect3',		-- 497
	'BattleAnimEffect4',		-- 498
	'BattleAnimEffect5',		-- 499
	'BattleAnimEffect6',		-- 500
	'BattleAnimEffect7',		-- 501
	'BattleAnimEffect8',		-- 502
	'BattleAnimEffect9',		-- 503
	'BattleAnimEffect10',		-- 504
	'BattleAnimEffect11',		-- 505
	'BattleAnimEffect12',		-- 506
	'BattleAnimEffect13',		-- 507
	'BattleAnimEffect14',		-- 508
	'BattleAnimEffect15',		-- 509
	'BattleAnimEffect16',		-- 510
	'BattleAnimEffect17',		-- 511
	'BattleAnimEffect18',		-- 512
	'BattleAnimEffect19',		-- 513
	'BattleAnimEffect20',		-- 514
	'BattleAnimEffect21',		-- 515
	'BattleAnimEffect22',		-- 516
	'BattleAnimEffect23',		-- 517
	'BattleAnimEffect24',		-- 518
	'BattleAnimEffect25',		-- 519
	'BattleAnimEffect26',		-- 520
	'BattleAnimEffect27',		-- 521
	'BattleAnimEffect28',		-- 522
	'BattleAnimEffect29',		-- 523
	'BattleAnimEffect30',		-- 524
	'BattleAnimEffect31',		-- 525
	'BattleAnimEffect32',		-- 526
	'BattleAnimEffect33',		-- 527
	'BattleAnimEffect34',		-- 528
	'BattleAnimEffect35',		-- 529
	'BattleAnimEffect36',		-- 530
	'BattleAnimEffect37',		-- 531
	'BattleAnimEffect38',		-- 532
	'BattleAnimEffect39',		-- 533
	'BattleAnimEffect40',		-- 534
	'BattleAnimEffect41',		-- 535
	'BattleAnimEffect42',		-- 536
	'BattleAnimEffect43',		-- 537
	'BattleAnimEffect44',		-- 538
	'BattleAnimEffect45',		-- 539
	'BattleAnimEffect46',		-- 540
	'BattleAnimEffect47',		-- 541
	'BattleAnimEffect48',		-- 542
	'BattleAnimEffect49',		-- 543
	'BattleAnimEffect50',		-- 544
	'BattleAnimEffect51',		-- 545
	'BattleAnimEffect52',		-- 546
	'BattleAnimEffect53',		-- 547
	'BattleAnimEffect54',		-- 548
	'BattleAnimEffect55',		-- 549
	'BattleAnimEffect56',		-- 550
	'BattleAnimEffect57',		-- 551
	'BattleAnimEffect58',		-- 552
	'BattleAnimEffect59',		-- 553
	'BattleAnimEffect60',		-- 554
	'BattleAnimEffect61',		-- 555
	'BattleAnimEffect62',		-- 556
	'BattleAnimEffect63',		-- 557
	'BattleAnimEffect64',		-- 558
	'BattleAnimEffect65',		-- 559
	'BattleAnimEffect66',		-- 560
	'BattleAnimEffect67',		-- 561
	'BattleAnimEffect68',		-- 562
	'BattleAnimEffect69',		-- 563
	'BattleAnimEffect70',		-- 564
	'BattleAnimEffect71',		-- 565
	'BattleAnimEffect72',		-- 566
	'BattleAnimEffect73',		-- 567
	'BattleAnimEffect74',		-- 568
	'BattleAnimEffect75',		-- 569
	'BattleAnimEffect76',		-- 570
	'BattleAnimEffect77',		-- 571
	'BattleAnimEffect78',		-- 572
	'BattleAnimEffect79',		-- 573
	'BattleAnimEffect80',		-- 574
	'BattleAnimEffect81',		-- 575
	'BattleAnimEffect82',		-- 576
	'BattleAnimEffect83',		-- 577
	'BattleAnimEffect84',		-- 578
	'BattleAnimEffect85',		-- 579
	'BattleAnimEffect86',		-- 580
	'BattleAnimEffect87',		-- 581
	'BattleAnimEffect88',		-- 582
	'BattleAnimEffect89',		-- 583
	'BattleAnimEffect90',		-- 584
	'BattleAnimEffect91',		-- 585
	'BattleAnimEffect92',		-- 586
	'BattleAnimEffect93',		-- 587
	'BattleAnimEffect94',		-- 588
	'BattleAnimEffect95',		-- 589
	'BattleAnimEffect96',		-- 590
	'BattleAnimEffect97',		-- 591
	'BattleAnimEffect98',		-- 592
	'BattleAnimEffect99',		-- 593
	'BattleAnimEffect100',		-- 594
	'BattleAnimEffect101',		-- 595
	'BattleAnimEffect102',		-- 596
	'BattleAnimEffect103',		-- 597
	'BattleAnimEffect104',		-- 598
	'BattleAnimEffect105',		-- 599
	'BattleAnimEffect106',		-- 600
	'BattleAnimEffect107',		-- 601
	'BattleAnimEffect108',		-- 602
	'BattleAnimEffect109',		-- 603
	'BattleAnimEffect110',		-- 604
	'BattleAnimEffect111',		-- 605
	'BattleAnimEffect112',		-- 606
	'BattleAnimEffect113',		-- 607
	'BattleAnimEffect114',		-- 608
	'BattleAnimEffect115',		-- 609
	'BattleAnimEffect116',		-- 610
	'BattleAnimEffect117',		-- 611
	'BattleAnimEffect118',		-- 612
	'BattleAnimEffect119',		-- 613
	'BattleAnimEffect120',		-- 614
	'BattleAnimEffect121',		-- 615
	'BattleAnimEffect122',		-- 616
	'BattleAnimEffect123',		-- 617
	'BattleAnimEffect124',		-- 618
	'BattleAnimEffect125',		-- 619
	'BattleAnimEffect126',		-- 620
	'BattleAnimEffect127',		-- 621
	'BattleAnimEffect128',		-- 622
	'BattleAnimEffect129',		-- 623
	'BattleAnimEffect130',		-- 624
	'BattleAnimEffect131',		-- 625
	'BattleAnimEffect132',		-- 626
	'BattleAnimEffect133',		-- 627
	'BattleAnimEffect134',		-- 628
	'BattleAnimEffect135',		-- 629
	'BattleAnimEffect136',		-- 630
	'BattleAnimEffect137',		-- 631
	'BattleAnimEffect138',		-- 632
	'BattleAnimEffect139',		-- 633
	'BattleAnimEffect140',		-- 634
	'BattleAnimEffect141',		-- 635
	'BattleAnimEffect142',		-- 636
	'BattleAnimEffect143',		-- 637
	'BattleAnimEffect144',		-- 638
	'BattleAnimEffect145',		-- 639
	'BattleAnimEffect146',		-- 640
	'BattleAnimEffect147',		-- 641
	'BattleAnimEffect148',		-- 642
	'BattleAnimEffect149',		-- 643
	'BattleAnimEffect150',		-- 644
	'BattleAnimEffect151',		-- 645
	'BattleAnimEffect152',		-- 646
	'BattleAnimEffect153',		-- 647
	'BattleAnimEffect154',		-- 648
	'BattleAnimEffect155',		-- 649
	'BattleAnimEffect156',		-- 650
	'BattleAnimEffect157',		-- 651
	'BattleAnimEffect158',		-- 652
	'BattleAnimEffect159',		-- 653
	'BattleAnimEffect160',		-- 654
	'BattleAnimEffect161',		-- 655
	'BattleAnimEffect162',		-- 656
	'BattleAnimEffect163',		-- 657
	'BattleAnimEffect164',		-- 658
	'BattleAnimEffect165',		-- 659
	'BattleAnimEffect166',		-- 660
	'BattleAnimEffect167',		-- 661
	'BattleAnimEffect168',		-- 662
	'BattleAnimEffect169',		-- 663
	'BattleAnimEffect170',		-- 664
	'BattleAnimEffect171',		-- 665
	'BattleAnimEffect172',		-- 666
	'BattleAnimEffect173',		-- 667
	'BattleAnimEffect174',		-- 668
	'BattleAnimEffect175',		-- 669

	'Character Menu',			-- 670 from ff6.characterMenuImages / ff6.characterMenuImageOffsets / ff6.characterMenuImageTileLayout

	'South Figaro - voxelmap',	-- 671 - goes with palette 39/ofs 128
	'Chocobo Stable - voxelmap',-- 672
	'South Figaro Indoors - voxelmap',-- 673 ... also Chocobo Stable Indoors, probably more
}
local sheetBlobIndexForName = table.map(sheetBlobNameForIndex, |name,i| (i,name)):setmetatable(nil)
assert.eq(493, sheetBlobIndexForName!['generated map sheet layer=3_z=0_gfxs=14_49_14_14_gfxLayer3=11_anim=4_640'])
assert.eq(494, sheetBlobIndexForName!['BattleAnimEffect0'])
assert.eq(669, sheetBlobIndexForName!['BattleAnimEffect175'])

local paletteBlobNameForIndex = {
	[0] = 'generic',			-- 0 = is just a mismash of character and thatch roof cottage stage palettes. I was using for handmade voxelmaps , then I used it in too many places...
	'map_dynamic',				-- 1 = dynamic palette for map for scripted sequences
	'old quantized world map',	-- 2 ... still used by the cube world voxelmaps ... which I'm tempted to get rid of ... unless I make one giant voxel-world ... this is also tempting ...
	'Narshe',					-- 3 ... for voxelmap

	'Battle Animations #1',		-- 4
	'Battle Animations #2',
	'Battle Animations #3',
	'Battle Animations #4',
	'Battle Animations #5',
	'Battle Animations #6',
	'Battle Animations #7',
	'Battle Animations #8',		-- 11

	'Narshe Indoors',			-- 12 .. goes with sheet "Narshe Indoors" used in voxelmaps 13-23

	'Narshe Mines',				-- 13 .. sheet "Narshe Mines", voxelmap-edition
	'Narshe Animations',		-- 14 .. sheet "Narshe Animations": narshe town steam, gears, windmill

	'Characters #1',			-- 15 \_ sheets: "Characters #1"-8 <-> ff6.characterPaletteIndexes[]
	'Characters #2',			-- 16 /

	'Monsters #1',				-- 17
	'Monsters #2',
	'Monsters #3',
	'Monsters #4',				-- 20
	'Monsters #5',
	'Monsters #6',
	'Monsters #7',
	'Monsters #8',
	'Monsters #9',
	'Monsters #10',
	'Monsters #11',
	'Monsters #12',
	'Monsters #13',
	'Monsters #14',				-- 30
	'Monsters #15',
	'Monsters #16',
	'Monsters #17',
	'Monsters #18',
	'Monsters #19',
	'Monsters #20',
	'Monsters #21',				-- 37

	-- generated from scripts/build-stages.lua
	-- each ff6-map-palette has 128 colors to it, so there's 2 ff6-map-palettes per numo9-palette

	-- ff6 palette #0 used by maps 0, 1, 2, 45, 46, 54, 55, 56, 67, 199, 222, 223, 224, 227, 228, 229, 230, 236, 286
	-- ff6 palette #1 used by maps 93, 115, 159, 170, 182, 185, 302, 340, 341, 342, 389
	'generated maps #0',		-- 38

	-- ff6 palette #2 used by maps 120, 121, 125, 210, 285, 407
	-- ff6 palette #3 used by maps 47, 75, 169, 198, 284, 306, 323, 392
	'generated maps #1',		-- 39

	-- ff6 palette #4 used by maps 91, 122, 187, 220, 332
	-- ff6 palette #5 used by maps 37, 44, 51, 52, 53, 68, 69, 70, 72, 73, 90, 92, 114, 315, 316, 353, 358, 382, 383, 401, 402, 404, 405
	'generated maps #2',		-- 40

	-- ff6 palette #6 used by maps 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 89, 123, 124, 126, 232, 237, 238, 406, 408, 413
	-- ff6 palette #7 used by maps 113, 168, 190, 390
	'generated maps #3',

	-- ff6 palette #8 used by maps 117, 118, 119
	-- ff6 palette #9 used by maps 100, 103, 155, 167, 179, 180, 212, 213, 218, 276, 277, 278, 279, 280, 371, 375
	'generated maps #4',

	-- ff6 palette #10 used by maps 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 171, 172, 173, 200, 201, 202, 203, 204, 205, 206, 207, 208, 209, 245, 246, 247, 248, 249, 288, 289, 290, 307, 308, 309, 310, 311, 312, 325, 326, 327, 328, 330, 378, 379
	-- ff6 palette #11 used by maps 231, 233, 235, 239
	'generated maps #5',

	-- ff6 palette #12 used by maps 19, 20, 21, 32, 33, 39
	-- ff6 palette #13 used by maps 18, 22, 23, 34, 35, 211
	'generated maps #6',

	-- ff6 palette #14 used by maps 137, 138, 139, 140, 141, 142, 143
	-- ff6 palette #15 used by maps 3, 4, 5, 9, 144, 145, 146, 147, 149, 151, 152, 153, 321, 322
	'generated maps #7',

	-- ff6 palette #16 used by maps 221
	-- ff6 palette #17 used by maps 240, 242, 253, 377
	'generated maps #8',

	-- ff6 palette #18 used by maps 109, 110, 111, 112, 150, 154, 183, 219
	-- ff6 palette #19 used by maps 376, 380, 393, 394
	'generated maps #9',

	-- ff6 palette #20 used by maps 225, 226, 365, 366, 367, 368, 369, 370
	-- ff6 palette #21 used by maps 36, 38, 40, 41, 42, 43, 48, 49, 50, 175, 281, 282, 283, 319, 320
	'generated maps #10',

	-- ff6 palette #22 used by maps 16, 127, 131, 158, 184, 189, 217, 297, 344, 396, 414
	-- ff6 palette #23 used by maps 71, 95, 96, 97, 98, 99, 101, 102, 108, 129, 136, 156, 166, 176, 177, 178, 181, 318, 372, 373, 374, 381
	'generated maps #11',

	-- ff6 palette #24 used by maps 254, 262, 263, 264, 265, 266, 267, 268, 269, 270, 271, 272, 273, 274, 292, 296, 333, 352, 355, 409, 410
	-- ff6 palette #25 used by maps 6, 10, 13, 215
	'generated maps #12',		-- 50

	-- ff6 palette #26 used by maps 7, 8, 12
	-- ff6 palette #27 used by maps 317
	'generated maps #13',

	-- ff6 palette #28 used by maps 130, 132, 133, 134, 135, 174, 216
	-- ff6 palette #29 used by maps 241, 243, 244, 257, 258, 260, 329, 337
	'generated maps #14',

	-- ff6 palette #30 used by maps 398, 400, 403
	-- ff6 palette #31 used by maps 250, 251, 252, 255, 291, 304, 331, 335, 354, 412
	'generated maps #15',

	-- ff6 palette #32 used by maps 275, 313, 314, 384, 385, 386, 387, 388
	-- ff6 palette #33 used by maps 391
	'generated maps #16',

	-- ff6 palette #34 used by maps 256, 259, 261, 287, 293, 294, 295, 303, 334, 336, 338, 339, 357, 411
	-- ff6 palette #35 used by maps 351
	'generated maps #17',

	-- ff6 palette #36 used by maps 15, 94, 116, 128, 160, 161, 162, 163, 164, 165, 186, 191, 192, 193, 194, 195, 196, 197, 345, 346, 347, 348, 349, 350, 397
	-- ff6 palette #37 used by maps 24, 25, 26, 27, 28, 29, 30, 31, 104, 105, 106, 107
	'generated maps #18',

	-- ff6 palette #38 used by maps 14, 148, 157, 188, 343, 395
	-- ff6 palette #39 used by maps 234
	'generated maps #19',

	-- ff6 palette #40 used by maps 298, 299, 300
	-- ff6 palette #41 used by maps 74, 305, 324
	'generated maps #20',

	-- ff6 palette #42 used by maps 359, 360, 361, 362, 363, 364
	-- ff6 palette #43 used by maps 356
	'generated maps #21',

	-- ff6 palette #44 used by maps 399
	-- ff6 palette #45 used by maps 11, 17
	'generated maps #22',		-- 60

	-- ff6 palette #46 used by maps 301
	-- ff6 palette #47 used by maps 214
	'generated maps #23',		-- 61

	'generated world',			-- 62
	'generated airship',		-- 63
	'generated serpent trench',	-- 64

	'Character Menu #1',		-- 65 from ff6.menuPortraitPalette[]
	'Character Menu #2',		-- 66

	'Figaro Castle',			-- 67 ... combining vanilla map-palette #0 (Figaro Castle Outdoors) & #6 (Figaro Castle Indoors)
}
local paletteBlobIndexForName = table.map(paletteBlobNameForIndex, |name,i| (i,name)):setmetatable(nil)

-- voxelmap name for key
local voxelmapNameForIndex = {
	[0] = "Sabin's House",					-- 0
	"Thamasa",								-- 1
	"Orbonne Monestary",					-- 2 ... maybe I'll get rid of this?
	"Temp Procedural World",				-- 3 ... got rid of this and replaced with a 1x1x1 ... but I'm too lazy to reorder
	"Figaro Castle Library",				-- 4
	"World of Balance Cube",				-- 5 ... I got rid of this ... maybe I should bring it back? idk.
	"World of Balance Cube Side 1",			-- 6
	"World of Balance Cube Side 2",			-- 7
	"World of Balance Cube Side 3",			-- 8
	"World of Balance Cube Side 4",			-- 9
	"World of Balance Cube North Pole",		-- 10
	"World of Balance Cube South Pole",		-- 11
	"Narshe",								-- 12 <-> maps #19, 20, 32
	"Narshe 2",								-- 13 <-> maps #21, 33, 39
	"Narshe Weapon Shop",					-- 14 <-> map #24
	"Narshe Armor Shop",					-- 15 <-> map #25
	"Narshe Item Shop",						-- 16 <-> map #26
	"Narshe Relic Shop",					-- 17 <-> map #27
	"Narshe Inn",							-- 18 <-> map #28
	"Narshe Elder's House",					-- 19 <-> map #30
	"Narshe Treasure House",				-- 20 <-> map #30
	"Narshe Arvis' House",					-- 21 <-> map #30
	"Narshe Old Man's House",				-- 22 <-> map #30
	"Narshe Tutorial House",				-- 23 <-> maps #104, 105, 106, 107
	'Narshe Intro Cliff',					-- 24 <-> map #18
	"Narshe North Caves",					-- 25
	"Narshe West Caves",					-- 26
	"Colosseum",							-- 27
	"World of Balance FlatWorld",			-- 28 <-> map #0
	"Narshe West Caves #1 & #2",			-- 29
	"Narshe Moogle Caves",					-- 30 (use sheet 113 for moogle hay)
	"Figaro Castle",						-- 31 ... sheet 24, palette 67 (vanilla-map-palettes #0 and #6 combined, same as all vanilla Figaro Castle maps use)
	"Figaro Cave Entrance",					-- 32
	"Figaro Cave",							-- 33
	"South Figaro",							-- 34
	"Chocobo Stable",						-- 35
	"Chocobo Stable - Indoors",				-- 36
	"South Figaro - Rich Man's House",		-- 37 ... holds the elixir stairs from ff6-map #86,
	"South Figaro - Stairs Behind Duncan's Wife's House", -- 38 ... which goes to basement
	"South Figaro - Old Man's House",		-- 39
	"South Figaro - Relic Shop, Inn, Cafe",	-- 40
	"South Figaro - Duncan's Wife's House",	-- 41
	"South Figaro - Weapon and Armor Shop",	-- 42
	"South Figaro - Item Shop",				-- 43
}
local voxelmapIndexForName = table.map(voxelmapNameForIndex, |name, i| (i, name)):setmetatable(nil)

return {
	tilemapBlobNameForIndex = tilemapBlobNameForIndex,
	tilemapBlobIndexForName = tilemapBlobIndexForName,
	dataBlobNameForIndex = dataBlobNameForIndex,
	dataBlobIndexForName = dataBlobIndexForName,
	mesh3DNameForIndex = mesh3DNameForIndex,
	mesh3DIndexForName = mesh3DIndexForName,
	sheetBlobIndexForName = sheetBlobIndexForName,
	paletteBlobIndexForName = paletteBlobIndexForName,
	voxelmapNameForIndex = voxelmapNameForIndex,
	voxelmapIndexForName = voxelmapIndexForName,
}
