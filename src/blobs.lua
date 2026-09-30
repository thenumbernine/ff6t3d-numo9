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
	'generated tilemap #24',
	'generated tilemap #25',
	'generated tilemap #26',
	'generated tilemap #27',
	'generated tilemap #28',
	'generated tilemap #29',
	'generated tilemap #30',
	'generated tilemap #31',
	'generated tilemap #32',
	'generated tilemap #33',
	'generated tilemap #34',
	'generated tilemap #35',
	'generated tilemap #36',
	'generated tilemap #37',
	'generated tilemap #38',
	'generated tilemap #39',
	'generated tilemap #40',
	'generated tilemap #41',
	'generated tilemap #42',
	'generated tilemap #43',
	'generated tilemap #44',
	'generated tilemap #45',
	'generated tilemap #46',
	'generated tilemap #47',
	'generated tilemap #48',
	'generated tilemap #49',
	'generated tilemap #50',
	'generated tilemap #51',
	'generated tilemap #52',
	'generated tilemap #53',
	'generated tilemap #54',
	'generated tilemap #55',
	'generated tilemap #56',
	'generated tilemap #57',
	'generated tilemap #58',
	'generated tilemap #59',
	'generated tilemap #60',
	'generated tilemap #61',
	'generated tilemap #62',
	'generated tilemap #63',
	'generated tilemap #64',
	'generated tilemap #65',
	'generated tilemap #66',
	'generated tilemap #67',
	'generated tilemap #68',
	'generated tilemap #69',
	'generated tilemap #70',
	'generated tilemap #71',
	'generated tilemap #72',
	'generated tilemap #73',
	'generated tilemap #74',
	'generated tilemap #75',
	'generated tilemap #76',
	'generated tilemap #77',
	'generated tilemap #78',
	'generated tilemap #79',
	'generated tilemap #80',
	'generated tilemap #81',
	'generated tilemap #82',
	'generated tilemap #83',
	'generated tilemap #84',
	'generated tilemap #85',
	'generated tilemap #86',
	'generated tilemap #87',
	'generated tilemap #88',
	'generated tilemap #89',
	'generated tilemap #90',
	'generated tilemap #91',
	'generated tilemap #92',
	'generated tilemap #93',
	'generated tilemap #94',
	'generated tilemap #95',
	'generated tilemap #96',
	'generated tilemap #97',
	'generated tilemap #98',
	'generated tilemap #99',
	'generated tilemap #100',
	'generated tilemap #101',
	'generated tilemap #102',
	'generated tilemap #103',
	'generated tilemap #104',
	'generated tilemap #105',
	'generated tilemap #106',
	'generated tilemap #107',
	'generated tilemap #108',
	'generated tilemap #109',
}
local tilemapBlobIndexForName = table.map(tilemapBlobNameForIndex, |name,i| (i,name)):setmetatable(nil)

-- used by the game and by scripts/getblobs.rua
local dataBlobNameForIndex = {
	[0] = 'battleAnimSets',				-- 0
	'battleAnimEffects',				-- 1
	'battleAnimFrame16x16TileOffsets',	-- 2
	'battleAnimGraphicsSets2bpp',		-- 3
	'battleAnimGraphicsSets3bpp',		-- 4
	'battleAnimFrame16x16Tiles',		-- 5
	'battleAnimScriptOffsets',			-- 6
	'battleAnimScripts',				-- 7
	'worldTilePropLayout',				-- 8	-- this is for cube-world's 6 sides 6x144x144xU32
	'monsterSprites',					-- 9
	'map0_tileprops',					-- 10 - map0_tileprops uint16_t[256] - WoB's tile props table
	'map1_tileprops',					-- 11 - map1_tileprops uint16_t[256] - WoR's " " " "
	'map0_layout',						-- 12 - map0_layout uint8_t[256][256] - WoB's 256x256 tile data
	'map1_layout',						-- 13 - map1_layout uint8_t[256][256] - WoR's " " " "
}
local dataBlobIndexForName = table.map(dataBlobNameForIndex, |name,i| (i,name)):setmetatable(nil)

local mesh3DNameForIndex = table{
	[0] = 'cube',
	'slope',	-- 1
	'quad',		-- 2
	'quad uv8',	-- 3
	'cube with top',	-- 4
	'slope with sides',	-- 5
	'cube half high with top',	-- 6
	'slope half high', -- 7
	'solid bottom half, slope top half',	-- 8
	'cube with top and xy edge clipped',	-- 9
	'quad on x+ side',	-- 10
	'barrel',			-- 11
	'half-high wedge for rooftops',	-- 12
	'well',	-- 13
	'half-tile high stairs',	-- 14
	'plus quad', 	-- 15
	'cube without bottom',	-- 16		-- TODO not needed anymore now that I have voxelmap cull faces
	'cube with top, mirrored',	-- 17 ... can't 3D orientations do this?
	'cube mirrored',		-- 18
	'quarter cube',			-- 19
	'Narshe sloped chimney',	-- 20
	'Thamasa square chimney',	-- 21
	'corner 0,0,0,1',	-- 22
	'corner 0,1,0,1',	-- 23
	'corner 0,0,0,1 edgeflip',	-- 24
	'corner 0,1,1,1',	-- 25
	'Thamasa tombstone', 	-- 26
	'offset plus quad',	-- 27, used for world single trees
	'double plus quad',	-- 28 used for world double trees
	'offset double plus quad',	-- 29 used for world forests
}
local mesh3DIndexForName = table.map(mesh3DNameForIndex, |name, i| (i, name)):setmetatable(nil)

local sheetBlobNameForIndex = {
	[0] = 'Characters #1',	-- 0
	'Characters #2',
	'Characters #3',
	'Characters #4',
	'Characters #5',
	'Characters #6',
	'Characters #7',
	'Characters #8',
	'Characters #9',
	'Characters #10',
	'Characters #11',		-- 10

	'generic',				-- 11 goes with palette "generic"
	'old quantized world map',	-- 12
	'Narshe',				-- 13

	'Monsters #1',			-- 14
	'Monsters #2',
	'Monsters #3',
	'Monsters #4',
	'Monsters #5',
	'Monsters #6',
	'Monsters #7',
	'Monsters #8',
	'Monsters #9',
	'Monsters #10',			-- 23

	'Battle Animations #1',	-- 24
	'Battle Animations #2',
	'Battle Animations #3',
	'Battle Animations #4',
	'Battle Animations #5',
	'Battle Animations #6',
	'Battle Animations #7',	-- 30

	'World of Balance',		-- 31 ... very similar to genearted tileset 0, but with extra billboards for 3D voxel popups
	'World of Ruin',		-- 32 ... identical to generated tileset 1 but I reserve the right to add things to it

	'Narshe Indoors',		-- 33
	'Vehicles',				-- 34 .. chocobo, magitek, raft ... copied from ff6lib's run-vehicle-gfx.lua / vehicle-sheet.png
	'Narshe Cliff Background',	-- 35
	'Narshe Mines',			-- 36
	'Narshe Animations',	-- 37	steam, smoke, gears

	-- generated from scripts/build-prelim-tilemaps.rua ...

	'generated tileset world 0',	-- 38
	'generated tileset world 1',
	'generated tileset world 2',
	'generated tileset 25 z 0 gfxs 42 17 27 0 gfx3 0 anim12 0',
	'generated tileset 25 z 1 gfxs 42 17 27 0 gfx3 0 anim12 0',
	'generated tileset 26 z 0 gfxs 42 17 27 0 gfx3 0 anim12 0',
	'generated tileset 26 z 1 gfxs 42 17 27 0 gfx3 0 anim12 0',
	'generated tileset 50 z 0 gfxs 61 62 79 62 gfx3 0 anim12 10',
	'generated tileset 50 z 1 gfxs 61 62 79 62 gfx3 0 anim12 10',
	'generated tileset 51 z 0 gfxs 61 62 79 62 gfx3 0 anim12 10',
	'generated tileset 51 z 1 gfxs 61 62 79 62 gfx3 0 anim12 10',
	'generated tileset 52 z 0 gfxs 61 59 60 60 gfx3 0 anim12 9',
	'generated tileset 52 z 1 gfxs 61 59 60 60 gfx3 0 anim12 9',
	'generated tileset 52 z 0 gfxs 61 59 60 62 gfx3 0 anim12 9',
	'generated tileset 52 z 1 gfxs 61 59 60 62 gfx3 0 anim12 9',
	'generated tileset 50 z 0 gfxs 61 62 79 62 gfx3 11 anim12 10',
	'generated tileset 50 z 1 gfxs 61 62 79 62 gfx3 11 anim12 10',
	'generated tileset 39 z 0 gfxs 4 5 52 7 gfx3 8 anim12 7',
	'generated tileset 39 z 1 gfxs 4 5 52 7 gfx3 8 anim12 7',
	'generated tileset 40 z 0 gfxs 4 5 52 7 gfx3 8 anim12 7',
	'generated tileset 40 z 1 gfxs 4 5 52 7 gfx3 8 anim12 7',
	'generated tileset 16 z 0 gfxs 25 17 27 26 gfx3 0 anim12 11',
	'generated tileset 16 z 1 gfxs 25 17 27 26 gfx3 0 anim12 11',
	'generated tileset 17 z 0 gfxs 25 17 27 26 gfx3 0 anim12 11',
	'generated tileset 17 z 1 gfxs 25 17 27 26 gfx3 0 anim12 11',
	'generated tileset 23 z 0 gfxs 34 0 31 32 gfx3 0 anim12 0',
	'generated tileset 23 z 1 gfxs 34 0 31 32 gfx3 0 anim12 0',
	'generated tileset 49 z 0 gfxs 34 0 31 32 gfx3 0 anim12 0',
	'generated tileset 49 z 1 gfxs 34 0 31 32 gfx3 0 anim12 0',
	'generated tileset 53 z 0 gfxs 10 30 31 32 gfx3 3 anim12 3',
	'generated tileset 53 z 1 gfxs 10 30 31 32 gfx3 3 anim12 3',
	'generated tileset 20 z 0 gfxs 10 30 31 32 gfx3 3 anim12 3',
	'generated tileset 20 z 1 gfxs 10 30 31 32 gfx3 3 anim12 3',
	'generated tileset 19 z 0 gfxs 10 30 31 32 gfx3 3 anim12 3',
	'generated tileset 19 z 1 gfxs 10 30 31 32 gfx3 3 anim12 3',
	'generated tileset 23 z 0 gfxs 34 0 31 32 gfx3 5 anim12 0',
	'generated tileset 23 z 1 gfxs 34 0 31 32 gfx3 5 anim12 0',
	'generated tileset 49 z 0 gfxs 34 0 31 32 gfx3 5 anim12 0',
	'generated tileset 49 z 1 gfxs 34 0 31 32 gfx3 5 anim12 0',
	'generated tileset 19 z 0 gfxs 10 30 31 32 gfx3 11 anim12 3',
	'generated tileset 19 z 1 gfxs 10 30 31 32 gfx3 11 anim12 3',
	'generated tileset 20 z 0 gfxs 10 30 31 32 gfx3 11 anim12 3',
	'generated tileset 20 z 1 gfxs 10 30 31 32 gfx3 11 anim12 3',
	'generated tileset 9 z 0 gfxs 14 49 14 14 gfx3 4 anim12 0',
	'generated tileset 9 z 1 gfxs 14 49 14 14 gfx3 4 anim12 0',
	'generated tileset 38 z 0 gfxs 14 49 14 14 gfx3 4 anim12 0',
	'generated tileset 38 z 1 gfxs 14 49 14 14 gfx3 4 anim12 0',
	'generated tileset 9 z 0 gfxs 14 49 14 14 gfx3 0 anim12 0',
	'generated tileset 9 z 1 gfxs 14 49 14 14 gfx3 0 anim12 0',
	'generated tileset 38 z 0 gfxs 14 49 14 14 gfx3 0 anim12 0',
	'generated tileset 38 z 1 gfxs 14 49 14 14 gfx3 0 anim12 0',
	'generated tileset 9 z 0 gfxs 14 49 14 14 gfx3 5 anim12 0',
	'generated tileset 9 z 1 gfxs 14 49 14 14 gfx3 5 anim12 0',
	'generated tileset 38 z 0 gfxs 14 49 14 14 gfx3 5 anim12 0',
	'generated tileset 38 z 1 gfxs 14 49 14 14 gfx3 5 anim12 0',
	'generated tileset 0 z 0 gfxs 0 0 0 0 gfx3 0 anim12 0',
	'generated tileset 0 z 1 gfxs 0 0 0 0 gfx3 0 anim12 0',
	'generated tileset 5 z 0 gfxs 10 11 7 8 gfx3 0 anim12 4',
	'generated tileset 5 z 1 gfxs 10 11 7 8 gfx3 0 anim12 4',
	'generated tileset 6 z 0 gfxs 10 11 7 8 gfx3 0 anim12 4',
	'generated tileset 6 z 1 gfxs 10 11 7 8 gfx3 0 anim12 4',
	'generated tileset 0 z 0 gfxs 0 1 2 3 gfx3 8 anim12 6',
	'generated tileset 0 z 1 gfxs 0 1 2 3 gfx3 8 anim12 6',
	'generated tileset 0 z 0 gfxs 0 1 2 3 gfx3 0 anim12 0',
	'generated tileset 0 z 1 gfxs 0 1 2 3 gfx3 0 anim12 0',
	'generated tileset 10 z 0 gfxs 15 16 17 18 gfx3 0 anim12 11',
	'generated tileset 10 z 1 gfxs 15 16 17 18 gfx3 0 anim12 11',
	'generated tileset 11 z 0 gfxs 15 16 17 18 gfx3 0 anim12 11',
	'generated tileset 11 z 1 gfxs 15 16 17 18 gfx3 0 anim12 11',
	'generated tileset 31 z 0 gfxs 15 16 17 18 gfx3 0 anim12 11',
	'generated tileset 31 z 1 gfxs 15 16 17 18 gfx3 0 anim12 11',
	'generated tileset 32 z 0 gfxs 15 16 17 18 gfx3 0 anim12 11',
	'generated tileset 32 z 1 gfxs 15 16 17 18 gfx3 0 anim12 11',
	'generated tileset 31 z 0 gfxs 15 16 17 18 gfx3 0 anim12 0',
	'generated tileset 31 z 1 gfxs 15 16 17 18 gfx3 0 anim12 0',
	'generated tileset 32 z 0 gfxs 15 16 17 18 gfx3 0 anim12 0',
	'generated tileset 32 z 1 gfxs 15 16 17 18 gfx3 0 anim12 0',
	'generated tileset 0 z 0 gfxs 0 1 53 64 gfx3 0 anim12 6',
	'generated tileset 0 z 1 gfxs 0 1 53 64 gfx3 0 anim12 6',
	'generated tileset 42 z 0 gfxs 0 1 53 64 gfx3 0 anim12 6',
	'generated tileset 42 z 1 gfxs 0 1 53 64 gfx3 0 anim12 6',
	'generated tileset 46 z 0 gfxs 14 49 14 14 gfx3 4 anim12 0',
	'generated tileset 46 z 1 gfxs 14 49 14 14 gfx3 4 anim12 0',
	'generated tileset 46 z 0 gfxs 14 49 14 14 gfx3 5 anim12 0',
	'generated tileset 46 z 1 gfxs 14 49 14 14 gfx3 5 anim12 0',
	'generated tileset 18 z 0 gfxs 28 29 47 50 gfx3 0 anim12 0',
	'generated tileset 18 z 1 gfxs 28 29 47 50 gfx3 0 anim12 0',
	'generated tileset 37 z 0 gfxs 28 29 47 50 gfx3 0 anim12 0',
	'generated tileset 37 z 1 gfxs 28 29 47 50 gfx3 0 anim12 0',
	'generated tileset 16 z 0 gfxs 25 17 27 26 gfx3 0 anim12 0',
	'generated tileset 16 z 1 gfxs 25 17 27 26 gfx3 0 anim12 0',
	'generated tileset 17 z 0 gfxs 25 17 27 26 gfx3 0 anim12 0',
	'generated tileset 17 z 1 gfxs 25 17 27 26 gfx3 0 anim12 0',
	'generated tileset 7 z 0 gfxs 12 13 8 19 gfx3 0 anim12 8',
	'generated tileset 7 z 1 gfxs 12 13 8 19 gfx3 0 anim12 8',
	'generated tileset 8 z 0 gfxs 12 13 8 19 gfx3 0 anim12 8',
	'generated tileset 8 z 1 gfxs 12 13 8 19 gfx3 0 anim12 8',
	'generated tileset 1 z 0 gfxs 4 5 52 7 gfx3 8 anim12 7',
	'generated tileset 1 z 1 gfxs 4 5 52 7 gfx3 8 anim12 7',
	'generated tileset 2 z 0 gfxs 4 5 52 7 gfx3 8 anim12 7',
	'generated tileset 2 z 1 gfxs 4 5 52 7 gfx3 8 anim12 7',
	'generated tileset 18 z 0 gfxs 28 29 47 50 gfx3 0 anim12 13',
	'generated tileset 18 z 1 gfxs 28 29 47 50 gfx3 0 anim12 13',
	'generated tileset 37 z 0 gfxs 28 29 47 50 gfx3 0 anim12 13',
	'generated tileset 37 z 1 gfxs 28 29 47 50 gfx3 0 anim12 13',
	'generated tileset 18 z 0 gfxs 28 29 47 50 gfx3 11 anim12 13',
	'generated tileset 18 z 1 gfxs 28 29 47 50 gfx3 11 anim12 13',
	'generated tileset 37 z 0 gfxs 28 29 47 50 gfx3 11 anim12 13',
	'generated tileset 37 z 1 gfxs 28 29 47 50 gfx3 11 anim12 13',
	'generated tileset 18 z 0 gfxs 28 29 53 50 gfx3 11 anim12 13',
	'generated tileset 18 z 1 gfxs 28 29 53 50 gfx3 11 anim12 13',
	'generated tileset 44 z 0 gfxs 28 29 53 50 gfx3 11 anim12 13',
	'generated tileset 44 z 1 gfxs 28 29 53 50 gfx3 11 anim12 13',
	'generated tileset 15 z 0 gfxs 23 24 0 17 gfx3 0 anim12 0',
	'generated tileset 15 z 1 gfxs 23 24 0 17 gfx3 0 anim12 0',
	'generated tileset 33 z 0 gfxs 14 17 18 5 gfx3 4 anim12 19',
	'generated tileset 33 z 1 gfxs 14 17 18 5 gfx3 4 anim12 19',
	'generated tileset 33 z 0 gfxs 14 17 18 5 gfx3 4 anim12 0',
	'generated tileset 33 z 1 gfxs 14 17 18 5 gfx3 4 anim12 0',
	'generated tileset 12 z 0 gfxs 20 5 5 5 gfx3 1 anim12 1',
	'generated tileset 12 z 1 gfxs 20 5 5 5 gfx3 1 anim12 1',
	'generated tileset 9 z 0 gfxs 14 49 14 14 gfx3 1 anim12 1',
	'generated tileset 9 z 1 gfxs 14 49 14 14 gfx3 1 anim12 1',
	'generated tileset 46 z 0 gfxs 14 49 14 14 gfx3 1 anim12 1',
	'generated tileset 46 z 1 gfxs 14 49 14 14 gfx3 1 anim12 1',
	'generated tileset 13 z 0 gfxs 21 22 17 0 gfx3 11 anim12 2',
	'generated tileset 13 z 1 gfxs 21 22 17 0 gfx3 11 anim12 2',
	'generated tileset 14 z 0 gfxs 21 22 17 0 gfx3 11 anim12 2',
	'generated tileset 14 z 1 gfxs 21 22 17 0 gfx3 11 anim12 2',
	'generated tileset 13 z 0 gfxs 21 22 17 0 gfx3 0 anim12 2',
	'generated tileset 13 z 1 gfxs 21 22 17 0 gfx3 0 anim12 2',
	'generated tileset 14 z 0 gfxs 21 22 17 0 gfx3 0 anim12 2',
	'generated tileset 14 z 1 gfxs 21 22 17 0 gfx3 0 anim12 2',
	'generated tileset 3 z 0 gfxs 0 51 9 1 gfx3 0 anim12 6',
	'generated tileset 3 z 1 gfxs 0 51 9 1 gfx3 0 anim12 6',
	'generated tileset 4 z 0 gfxs 0 51 9 1 gfx3 0 anim12 6',
	'generated tileset 4 z 1 gfxs 0 51 9 1 gfx3 0 anim12 6',
	'generated tileset 55 z 0 gfxs 65 41 66 18 gfx3 6 anim12 0',
	'generated tileset 55 z 1 gfxs 65 41 66 18 gfx3 6 anim12 0',
	'generated tileset 56 z 0 gfxs 65 41 66 18 gfx3 6 anim12 0',
	'generated tileset 56 z 1 gfxs 65 41 66 18 gfx3 6 anim12 0',
	'generated tileset 18 z 0 gfxs 28 29 53 64 gfx3 15 anim12 13',
	'generated tileset 18 z 1 gfxs 28 29 53 64 gfx3 15 anim12 13',
	'generated tileset 42 z 0 gfxs 28 29 53 64 gfx3 15 anim12 13',
	'generated tileset 42 z 1 gfxs 28 29 53 64 gfx3 15 anim12 13',
	'generated tileset 24 z 0 gfxs 38 39 40 74 gfx3 2 anim12 5',
	'generated tileset 24 z 1 gfxs 38 39 40 74 gfx3 2 anim12 5',
	'generated tileset 45 z 0 gfxs 38 39 40 74 gfx3 2 anim12 5',
	'generated tileset 45 z 1 gfxs 38 39 40 74 gfx3 2 anim12 5',
	'generated tileset 33 z 0 gfxs 14 17 18 5 gfx3 4 anim12 11',
	'generated tileset 33 z 1 gfxs 14 17 18 5 gfx3 4 anim12 11',
	'generated tileset 15 z 0 gfxs 23 24 0 0 gfx3 0 anim12 0',
	'generated tileset 15 z 1 gfxs 23 24 0 0 gfx3 0 anim12 0',
	'generated tileset 1 z 0 gfxs 4 5 6 7 gfx3 8 anim12 7',
	'generated tileset 1 z 1 gfxs 4 5 6 7 gfx3 8 anim12 7',
	'generated tileset 2 z 0 gfxs 4 5 6 7 gfx3 8 anim12 7',
	'generated tileset 2 z 1 gfxs 4 5 6 7 gfx3 8 anim12 7',
	'generated tileset 18 z 0 gfxs 28 29 53 50 gfx3 0 anim12 0',
	'generated tileset 18 z 1 gfxs 28 29 53 50 gfx3 0 anim12 0',
	'generated tileset 44 z 0 gfxs 28 29 53 50 gfx3 0 anim12 0',
	'generated tileset 44 z 1 gfxs 28 29 53 50 gfx3 0 anim12 0',
	'generated tileset 1 z 0 gfxs 4 5 6 7 gfx3 0 anim12 7',
	'generated tileset 1 z 1 gfxs 4 5 6 7 gfx3 0 anim12 7',
	'generated tileset 2 z 0 gfxs 4 5 6 7 gfx3 0 anim12 7',
	'generated tileset 2 z 1 gfxs 4 5 6 7 gfx3 0 anim12 7',
	'generated tileset 18 z 0 gfxs 28 29 53 50 gfx3 11 anim12 0',
	'generated tileset 18 z 1 gfxs 28 29 53 50 gfx3 11 anim12 0',
	'generated tileset 44 z 0 gfxs 28 29 53 50 gfx3 11 anim12 0',
	'generated tileset 44 z 1 gfxs 28 29 53 50 gfx3 11 anim12 0',
	'generated tileset 18 z 0 gfxs 28 29 47 50 gfx3 11 anim12 0',
	'generated tileset 18 z 1 gfxs 28 29 47 50 gfx3 11 anim12 0',
	'generated tileset 37 z 0 gfxs 28 29 47 50 gfx3 11 anim12 0',
	'generated tileset 37 z 1 gfxs 28 29 47 50 gfx3 11 anim12 0',
	'generated tileset 39 z 0 gfxs 4 5 52 7 gfx3 0 anim12 0',
	'generated tileset 39 z 1 gfxs 4 5 52 7 gfx3 0 anim12 0',
	'generated tileset 40 z 0 gfxs 4 5 52 7 gfx3 0 anim12 0',
	'generated tileset 40 z 1 gfxs 4 5 52 7 gfx3 0 anim12 0',
	'generated tileset 16 z 0 gfxs 25 17 27 26 gfx3 11 anim12 11',
	'generated tileset 16 z 1 gfxs 25 17 27 26 gfx3 11 anim12 11',
	'generated tileset 17 z 0 gfxs 25 17 27 26 gfx3 11 anim12 11',
	'generated tileset 17 z 1 gfxs 25 17 27 26 gfx3 11 anim12 11',
	'generated tileset 5 z 0 gfxs 10 11 7 8 gfx3 0 anim12 0',
	'generated tileset 5 z 1 gfxs 10 11 7 8 gfx3 0 anim12 0',
	'generated tileset 6 z 0 gfxs 10 11 7 8 gfx3 0 anim12 0',
	'generated tileset 6 z 1 gfxs 10 11 7 8 gfx3 0 anim12 0',
	'generated tileset 33 z 0 gfxs 14 17 18 4 gfx3 4 anim12 11',
	'generated tileset 33 z 1 gfxs 14 17 18 4 gfx3 4 anim12 11',
	'generated tileset 27 z 0 gfxs 43 44 6 7 gfx3 10 anim12 0',
	'generated tileset 27 z 1 gfxs 43 44 6 7 gfx3 10 anim12 0',
	'generated tileset 28 z 0 gfxs 43 44 6 7 gfx3 10 anim12 0',
	'generated tileset 28 z 1 gfxs 43 44 6 7 gfx3 10 anim12 0',
	'generated tileset 71 z 0 gfxs 73 3 15 15 gfx3 0 anim12 15',
	'generated tileset 71 z 1 gfxs 73 3 15 15 gfx3 0 anim12 15',
	'generated tileset 72 z 0 gfxs 73 3 15 15 gfx3 0 anim12 15',
	'generated tileset 72 z 1 gfxs 73 3 15 15 gfx3 0 anim12 15',
	'generated tileset 10 z 0 gfxs 15 16 17 18 gfx3 0 anim12 0',
	'generated tileset 10 z 1 gfxs 15 16 17 18 gfx3 0 anim12 0',
	'generated tileset 11 z 0 gfxs 15 16 17 18 gfx3 0 anim12 0',
	'generated tileset 11 z 1 gfxs 15 16 17 18 gfx3 0 anim12 0',
	'generated tileset 71 z 0 gfxs 73 3 75 75 gfx3 0 anim12 15',
	'generated tileset 71 z 1 gfxs 73 3 75 75 gfx3 0 anim12 15',
	'generated tileset 72 z 0 gfxs 73 3 75 75 gfx3 0 anim12 15',
	'generated tileset 72 z 1 gfxs 73 3 75 75 gfx3 0 anim12 15',
	'generated tileset 0 z 0 gfxs 0 1 53 64 gfx3 0 anim12 0',
	'generated tileset 0 z 1 gfxs 0 1 53 64 gfx3 0 anim12 0',
	'generated tileset 42 z 0 gfxs 0 1 53 64 gfx3 0 anim12 0',
	'generated tileset 42 z 1 gfxs 0 1 53 64 gfx3 0 anim12 0',
	'generated tileset 29 z 0 gfxs 45 11 57 8 gfx3 0 anim12 16',
	'generated tileset 29 z 1 gfxs 45 11 57 8 gfx3 0 anim12 16',
	'generated tileset 30 z 0 gfxs 45 11 57 8 gfx3 0 anim12 16',
	'generated tileset 30 z 1 gfxs 45 11 57 8 gfx3 0 anim12 16',
	'generated tileset 57 z 0 gfxs 67 55 69 70 gfx3 0 anim12 16',
	'generated tileset 57 z 1 gfxs 67 55 69 70 gfx3 0 anim12 16',
	'generated tileset 59 z 0 gfxs 67 55 69 70 gfx3 0 anim12 16',
	'generated tileset 59 z 1 gfxs 67 55 69 70 gfx3 0 anim12 16',
	'generated tileset 57 z 0 gfxs 67 55 68 57 gfx3 0 anim12 16',
	'generated tileset 57 z 1 gfxs 67 55 68 57 gfx3 0 anim12 16',
	'generated tileset 58 z 0 gfxs 67 55 68 57 gfx3 0 anim12 16',
	'generated tileset 58 z 1 gfxs 67 55 68 57 gfx3 0 anim12 16',
	'generated tileset 61 z 0 gfxs 72 17 27 18 gfx3 0 anim12 0',
	'generated tileset 61 z 1 gfxs 72 17 27 18 gfx3 0 anim12 0',
	'generated tileset 62 z 0 gfxs 72 17 27 18 gfx3 0 anim12 0',
	'generated tileset 62 z 1 gfxs 72 17 27 18 gfx3 0 anim12 0',
	'generated tileset 29 z 0 gfxs 45 11 57 8 gfx3 8 anim12 16',
	'generated tileset 29 z 1 gfxs 45 11 57 8 gfx3 8 anim12 16',
	'generated tileset 30 z 0 gfxs 45 11 57 8 gfx3 8 anim12 16',
	'generated tileset 30 z 1 gfxs 45 11 57 8 gfx3 8 anim12 16',
	'generated tileset 34 z 0 gfxs 54 55 56 58 gfx3 1 anim12 14',
	'generated tileset 34 z 1 gfxs 54 55 56 58 gfx3 1 anim12 14',
	'generated tileset 67 z 0 gfxs 54 55 56 58 gfx3 1 anim12 14',
	'generated tileset 67 z 1 gfxs 54 55 56 58 gfx3 1 anim12 14',
	'generated tileset 61 z 0 gfxs 72 17 27 18 gfx3 0 anim12 14',
	'generated tileset 61 z 1 gfxs 72 17 27 18 gfx3 0 anim12 14',
	'generated tileset 62 z 0 gfxs 72 17 27 18 gfx3 0 anim12 14',
	'generated tileset 62 z 1 gfxs 72 17 27 18 gfx3 0 anim12 14',
	'generated tileset 43 z 0 gfxs 35 36 66 79 gfx3 11 anim12 18',
	'generated tileset 43 z 1 gfxs 35 36 66 79 gfx3 11 anim12 18',
	'generated tileset 41 z 0 gfxs 35 36 66 79 gfx3 11 anim12 18',
	'generated tileset 41 z 1 gfxs 35 36 66 79 gfx3 11 anim12 18',
	'generated tileset 41 z 0 gfxs 35 36 66 0 gfx3 1 anim12 0',
	'generated tileset 41 z 1 gfxs 35 36 66 0 gfx3 1 anim12 0',
	'generated tileset 43 z 0 gfxs 35 36 66 0 gfx3 1 anim12 0',
	'generated tileset 43 z 1 gfxs 35 36 66 0 gfx3 1 anim12 0',
	'generated tileset 57 z 0 gfxs 67 55 68 57 gfx3 1 anim12 16',
	'generated tileset 57 z 1 gfxs 67 55 68 57 gfx3 1 anim12 16',
	'generated tileset 58 z 0 gfxs 67 55 68 57 gfx3 1 anim12 16',
	'generated tileset 58 z 1 gfxs 67 55 68 57 gfx3 1 anim12 16',
	'generated tileset 43 z 0 gfxs 35 36 66 62 gfx3 0 anim12 18',
	'generated tileset 43 z 1 gfxs 35 36 66 62 gfx3 0 anim12 18',
	'generated tileset 41 z 0 gfxs 35 36 66 62 gfx3 0 anim12 18',
	'generated tileset 41 z 1 gfxs 35 36 66 62 gfx3 0 anim12 18',
	'generated tileset 47 z 0 gfxs 54 55 56 57 gfx3 1 anim12 14',
	'generated tileset 47 z 1 gfxs 54 55 56 57 gfx3 1 anim12 14',
	'generated tileset 48 z 0 gfxs 54 55 56 57 gfx3 1 anim12 14',
	'generated tileset 48 z 1 gfxs 54 55 56 57 gfx3 1 anim12 14',
	'generated tileset 63 z 0 gfxs 54 55 56 78 gfx3 0 anim12 14',
	'generated tileset 63 z 1 gfxs 54 55 56 78 gfx3 0 anim12 14',
	'generated tileset 67 z 0 gfxs 54 55 56 78 gfx3 0 anim12 14',
	'generated tileset 67 z 1 gfxs 54 55 56 78 gfx3 0 anim12 14',
	'generated tileset 47 z 0 gfxs 54 55 56 58 gfx3 0 anim12 14',
	'generated tileset 47 z 1 gfxs 54 55 56 58 gfx3 0 anim12 14',
	'generated tileset 48 z 0 gfxs 54 55 56 58 gfx3 0 anim12 14',
	'generated tileset 48 z 1 gfxs 54 55 56 58 gfx3 0 anim12 14',
	'generated tileset 47 z 0 gfxs 54 55 56 57 gfx3 0 anim12 14',
	'generated tileset 47 z 1 gfxs 54 55 56 57 gfx3 0 anim12 14',
	'generated tileset 48 z 0 gfxs 54 55 56 57 gfx3 0 anim12 14',
	'generated tileset 48 z 1 gfxs 54 55 56 57 gfx3 0 anim12 14',
	'generated tileset 34 z 0 gfxs 54 55 56 58 gfx3 14 anim12 14',
	'generated tileset 34 z 1 gfxs 54 55 56 58 gfx3 14 anim12 14',
	'generated tileset 67 z 0 gfxs 54 55 56 58 gfx3 14 anim12 14',
	'generated tileset 67 z 1 gfxs 54 55 56 58 gfx3 14 anim12 14',
	'generated tileset 34 z 0 gfxs 54 55 56 58 gfx3 0 anim12 14',
	'generated tileset 34 z 1 gfxs 54 55 56 58 gfx3 0 anim12 14',
	'generated tileset 67 z 0 gfxs 54 55 56 58 gfx3 0 anim12 14',
	'generated tileset 67 z 1 gfxs 54 55 56 58 gfx3 0 anim12 14',
	'generated tileset 9 z 0 gfxs 14 49 14 14 gfx3 11 anim12 0',
	'generated tileset 9 z 1 gfxs 14 49 14 14 gfx3 11 anim12 0',
	'generated tileset 64 z 0 gfxs 14 49 14 14 gfx3 11 anim12 0',
	'generated tileset 64 z 1 gfxs 14 49 14 14 gfx3 11 anim12 0',
	'generated tileset 21 z 0 gfxs 10 11 33 8 gfx3 0 anim12 0',
	'generated tileset 21 z 1 gfxs 10 11 33 8 gfx3 0 anim12 0',
	'generated tileset 22 z 0 gfxs 10 11 33 8 gfx3 0 anim12 0',
	'generated tileset 22 z 1 gfxs 10 11 33 8 gfx3 0 anim12 0',
	'generated tileset 73 z 0 gfxs 25 46 81 17 gfx3 12 anim12 11',
	'generated tileset 73 z 1 gfxs 25 46 81 17 gfx3 12 anim12 11',
	'generated tileset 74 z 0 gfxs 25 46 81 17 gfx3 12 anim12 11',
	'generated tileset 74 z 1 gfxs 25 46 81 17 gfx3 12 anim12 11',
	'generated tileset 54 z 0 gfxs 63 49 0 0 gfx3 0 anim12 0',
	'generated tileset 54 z 1 gfxs 63 49 0 0 gfx3 0 anim12 0',
	'generated tileset 43 z 0 gfxs 35 36 66 62 gfx3 11 anim12 18',
	'generated tileset 43 z 1 gfxs 35 36 66 62 gfx3 11 anim12 18',
	'generated tileset 41 z 0 gfxs 35 36 66 62 gfx3 11 anim12 18',
	'generated tileset 41 z 1 gfxs 35 36 66 62 gfx3 11 anim12 18',
	'generated tileset 41 z 0 gfxs 35 36 66 53 gfx3 11 anim12 18',
	'generated tileset 41 z 1 gfxs 35 36 66 53 gfx3 11 anim12 18',
	'generated tileset 68 z 0 gfxs 35 36 66 53 gfx3 11 anim12 18',
	'generated tileset 68 z 1 gfxs 35 36 66 53 gfx3 11 anim12 18',
	'generated tileset 57 z 0 gfxs 67 55 68 57 gfx3 1 anim12 0',
	'generated tileset 57 z 1 gfxs 67 55 68 57 gfx3 1 anim12 0',
	'generated tileset 58 z 0 gfxs 67 55 68 57 gfx3 1 anim12 0',
	'generated tileset 58 z 1 gfxs 67 55 68 57 gfx3 1 anim12 0',
	'generated tileset 70 z 0 gfxs 37 5 6 7 gfx3 9 anim12 0',
	'generated tileset 70 z 1 gfxs 37 5 6 7 gfx3 9 anim12 0',
	'generated tileset 34 z 0 gfxs 54 55 56 58 gfx3 1 anim12 0',
	'generated tileset 34 z 1 gfxs 54 55 56 58 gfx3 1 anim12 0',
	'generated tileset 67 z 0 gfxs 54 55 56 58 gfx3 1 anim12 0',
	'generated tileset 67 z 1 gfxs 54 55 56 58 gfx3 1 anim12 0',
	'generated tileset 41 z 0 gfxs 35 36 66 64 gfx3 11 anim12 0',
	'generated tileset 41 z 1 gfxs 35 36 66 64 gfx3 11 anim12 0',
	'generated tileset 68 z 0 gfxs 35 36 66 64 gfx3 11 anim12 0',
	'generated tileset 68 z 1 gfxs 35 36 66 64 gfx3 11 anim12 0',
	'generated tileset 41 z 0 gfxs 35 36 66 0 gfx3 8 anim12 0',
	'generated tileset 41 z 1 gfxs 35 36 66 0 gfx3 8 anim12 0',
	'generated tileset 43 z 0 gfxs 35 36 66 0 gfx3 8 anim12 0',
	'generated tileset 43 z 1 gfxs 35 36 66 0 gfx3 8 anim12 0',
	'generated tileset 46 z 0 gfxs 14 49 14 14 gfx3 0 anim12 0',
	'generated tileset 46 z 1 gfxs 14 49 14 14 gfx3 0 anim12 0',
	'generated tileset 27 z 0 gfxs 43 44 6 7 gfx3 11 anim12 0',
	'generated tileset 27 z 1 gfxs 43 44 6 7 gfx3 11 anim12 0',
	'generated tileset 28 z 0 gfxs 43 44 6 7 gfx3 11 anim12 0',
	'generated tileset 28 z 1 gfxs 43 44 6 7 gfx3 11 anim12 0',
	'generated tileset 18 z 0 gfxs 28 29 53 50 gfx3 0 anim12 13',
	'generated tileset 18 z 1 gfxs 28 29 53 50 gfx3 0 anim12 13',
	'generated tileset 44 z 0 gfxs 28 29 53 50 gfx3 0 anim12 13',
	'generated tileset 44 z 1 gfxs 28 29 53 50 gfx3 0 anim12 13',
	'generated tileset 18 z 0 gfxs 28 29 53 64 gfx3 15 anim12 0',
	'generated tileset 18 z 1 gfxs 28 29 53 64 gfx3 15 anim12 0',
	'generated tileset 42 z 0 gfxs 28 29 53 64 gfx3 15 anim12 0',
	'generated tileset 42 z 1 gfxs 28 29 53 64 gfx3 15 anim12 0',
	'generated tileset 35 z 0 gfxs 48 49 0 0 gfx3 11 anim12 0',
	'generated tileset 35 z 1 gfxs 48 49 0 0 gfx3 11 anim12 0',
	'generated tileset 36 z 0 gfxs 48 49 0 0 gfx3 11 anim12 0',
	'generated tileset 36 z 1 gfxs 48 49 0 0 gfx3 11 anim12 0',
	'generated tileset 64 z 0 gfxs 14 49 14 14 gfx3 0 anim12 0',
	'generated tileset 64 z 1 gfxs 14 49 14 14 gfx3 0 anim12 0',
	'generated tileset 64 z 0 gfxs 14 49 14 14 gfx3 4 anim12 0',
	'generated tileset 64 z 1 gfxs 14 49 14 14 gfx3 4 anim12 0',
	'generated tileset 1 z 0 gfxs 4 5 6 7 gfx3 11 anim12 0',
	'generated tileset 1 z 1 gfxs 4 5 6 7 gfx3 11 anim12 0',
	'generated tileset 2 z 0 gfxs 4 5 6 7 gfx3 11 anim12 0',
	'generated tileset 2 z 1 gfxs 4 5 6 7 gfx3 11 anim12 0',
	'generated tileset 12 z 0 gfxs 20 5 5 5 gfx3 0 anim12 1',
	'generated tileset 12 z 1 gfxs 20 5 5 5 gfx3 0 anim12 1',
	'generated tileset 65 z 0 gfxs 75 76 14 77 gfx3 0 anim12 0',
	'generated tileset 65 z 1 gfxs 75 76 14 77 gfx3 0 anim12 0',
	'generated tileset 66 z 0 gfxs 75 76 14 77 gfx3 0 anim12 0',
	'generated tileset 66 z 1 gfxs 75 76 14 77 gfx3 0 anim12 0',
	'generated tileset 5 z 0 gfxs 10 11 7 8 gfx3 11 anim12 4',
	'generated tileset 5 z 1 gfxs 10 11 7 8 gfx3 11 anim12 4',
	'generated tileset 6 z 0 gfxs 10 11 7 8 gfx3 11 anim12 4',
	'generated tileset 6 z 1 gfxs 10 11 7 8 gfx3 11 anim12 4',
	'generated tileset 1 z 0 gfxs 4 5 52 7 gfx3 8 anim12 0',
	'generated tileset 1 z 1 gfxs 4 5 52 7 gfx3 8 anim12 0',
	'generated tileset 2 z 0 gfxs 4 5 52 7 gfx3 8 anim12 0',
	'generated tileset 2 z 1 gfxs 4 5 52 7 gfx3 8 anim12 0',
	'generated tileset 60 z 0 gfxs 28 71 0 0 gfx3 7 anim12 0',
	'generated tileset 60 z 1 gfxs 28 71 0 0 gfx3 7 anim12 0',
	'generated tileset 44 z 0 gfxs 28 29 80 0 gfx3 0 anim12 13',
	'generated tileset 44 z 1 gfxs 28 29 80 0 gfx3 0 anim12 13',
	'generated tileset 38 z 0 gfxs 14 49 14 14 gfx3 11 anim12 0',
	'generated tileset 38 z 1 gfxs 14 49 14 14 gfx3 11 anim12 0',
	'generated tileset 43 z 0 gfxs 35 36 66 79 gfx3 0 anim12 18',
	'generated tileset 43 z 1 gfxs 35 36 66 79 gfx3 0 anim12 18',
	'generated tileset 41 z 0 gfxs 35 36 66 79 gfx3 0 anim12 18',
	'generated tileset 41 z 1 gfxs 35 36 66 79 gfx3 0 anim12 18',	-- 402
}
local sheetBlobIndexForName = table.map(sheetBlobNameForIndex, |name,i| (i,name)):setmetatable(nil)

local paletteBlobNameForIndex = {
	[0] = 'generic',
	'old quantized world map',	-- 1
	'Narshe',	-- 2

	'Battle Animations #1',		-- 3
	'Battle Animations #2',		-- 4
	'Battle Animations #3',		-- 5
	'Battle Animations #4',		-- 6
	'Battle Animations #5',		-- 7
	'Battle Animations #6',		-- 8
	'Battle Animations #7',		-- 9
	'Battle Animations #8',		-- 10

	'World of Balance',			-- 11 - NO LONGER NEEDED.  this is same as 'generated world'
	'World of Ruin',			-- 12 - NO LONGER NEEDED.  this is same as 'generated world' with offset==0x80)

	'Narshe Cliff Background',	-- 13 - the old Vehicle palette ... still used by Narshe Cliff Background, I switched because vehicle palette is really just 16-color character palette 7 and 11 (0-based)

	'Narshe Indoors',			-- 14 .. goes with sheet "Narshe Indoors" used in voxelmaps 13-23
	'Narshe Cliff Background',	-- 15
	'Narshe Mines',				-- 16 .. sheet "Narshe Mines"
	'Narshe Animations',		-- 17 .. sheet "Narshe Animations": narshe town steam, gears, windmill

	'Characters #1',			-- 18 \_ sheets: "Characters #1"-8
	'Characters #2',			-- 19 /

	'Monsters #1',				-- 20
	'Monsters #2',				-- 21
	'Monsters #3',				-- 22
	'Monsters #4',				-- 23
	'Monsters #5',				-- 24
	'Monsters #6',				-- 25
	'Monsters #7',				-- 26
	'Monsters #8',				-- 27
	'Monsters #9',				-- 28
	'Monsters #10',				-- 29
	'Monsters #11',				-- 30
	'Monsters #12',				-- 31
	'Monsters #13',				-- 32
	'Monsters #14',				-- 33
	'Monsters #15',				-- 34
	'Monsters #16',				-- 35
	'Monsters #17',				-- 36
	'Monsters #18',				-- 37
	'Monsters #19',				-- 38
	'Monsters #20',				-- 39
	'Monsters #21',				-- 40

	-- generated from scripts/build-stages.lua
	'generated maps #0',		-- 41
	'generated maps #1',		-- 42
	'generated maps #2',		-- 43
	'generated maps #3',		-- 44
	'generated maps #4',		-- 45
	'generated maps #5',		-- 46
	'generated maps #6',		-- 47
	'generated maps #7',		-- 48
	'generated maps #8',		-- 49
	'generated maps #9',		-- 50
	'generated maps #10',		-- 51
	'generated maps #11',		-- 52
	'generated maps #12',		-- 53
	'generated maps #13',		-- 54
	'generated maps #14',		-- 55
	'generated maps #15',		-- 56
	'generated maps #16',		-- 57
	'generated maps #17',		-- 58
	'generated maps #18',		-- 59
	'generated maps #19',		-- 60
	'generated maps #20',		-- 61
	'generated maps #21',		-- 62
	'generated maps #22',		-- 63
	'generated maps #23',		-- 64
	'generated world',			-- 65
	'generated airship',		-- 66
	'generated serpent trench',	-- 67
}
local paletteBlobIndexForName = table.map(paletteBlobNameForIndex, |name,i| (i,name)):setmetatable(nil)

-- voxelmap name for key
local voxelmapNameForIndex = {
	[0] = "Sabin's House",
	"Thamasa",
	"Orbonne Monestary",
	"Temp Procedural World",
	"Figaro Castle Library",
	"World of Balance Cube",			-- 5
	"World of Balance Cube Side 1",
	"World of Balance Cube Side 2",
	"World of Balance Cube Side 3",
	"World of Balance Cube Side 4",
	"World of Balance Cube North Pole",	-- 10
	"World of Balance Cube South Pole",
	"Narshe",
	"Narshe 2",
	"Narshe Weapon Shop",
	"Narshe Armor Shop",				-- 15
	"Narshe Item Shop",
	"Narshe Relic Shop",
	"Narshe Inn",
	"Narshe Elder's House",
	"Narshe Treasure House",		-- 20
	"Narshe Arvis' House",
	"Narshe Old Man's House",
	"Narshe Tutorial House",		-- 23
	'Narshe Intro Cliff',
	"Narshe North Caves",			-- 25
	"Narshe West Caves",			-- 26
	"Colosseum",					-- 27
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
