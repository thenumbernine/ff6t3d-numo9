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

	-- these are uint16_t[256] - tile props table
	-- first two are WorldTileProps format
	-- rest are MapTileProps format
	'generated world 0 tile props',		-- 10
	'generated world 1 tile props',		-- 11
	'generated map tile props 12',		-- 12
	'generated map tile props 13',
	'generated map tile props 14',
	'generated map tile props 15',
	'generated map tile props 16',
	'generated map tile props 17',
	'generated map tile props 18',
	'generated map tile props 19',
	'generated map tile props 20',
	'generated map tile props 21',
	'generated map tile props 22',
	'generated map tile props 23',
	'generated map tile props 24',
	'generated map tile props 25',
	'generated map tile props 26',
	'generated map tile props 27',
	'generated map tile props 28',
	'generated map tile props 29',
	'generated map tile props 30',
	'generated map tile props 31',
	'generated map tile props 32',
	'generated map tile props 33',
	'generated map tile props 34',
	'generated map tile props 35',
	'generated map tile props 36',
	'generated map tile props 37',
	'generated map tile props 38',
	'generated map tile props 39',
	'generated map tile props 40',
	'generated map tile props 41',
	'generated map tile props 42',
	'generated map tile props 43',
	'generated map tile props 44',
	'generated map tile props 45',
	'generated map tile props 46',
	'generated map tile props 47',
	'generated map tile props 48',
	'generated map tile props 49',
	'generated map tile props 50',
	'generated map tile props 51',
	'generated map tile props 52',
	'generated map tile props 53',	-- 53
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
	'World of Ruin',		-- 32 ... identical to generated map sheet 1 but I reserve the right to add things to it

	'Narshe Indoors',		-- 33
	'Vehicles',				-- 34 .. chocobo, magitek, raft, airship ... copied from ff6lib's run-vehicle-sheet.lua to produce its worldgfx/vehicle-sheet.png
	'Narshe Cliff Background',	-- 35
	'Narshe Mines',			-- 36
	'Narshe Animations',	-- 37	steam, smoke, gears

	-- generated from scripts/build-prelim-tilemaps.rua ...

	'generated map sheet world 0',	-- 38
	'generated map sheet world 1',	-- 39
	'generated map sheet world 2',	-- 40
	'generated map sheet 26 z 0 gfxs 42 17 27 0 gfx3 0 anim12 0',	-- 41
	'generated map sheet 25 z 0 gfxs 42 17 27 0 gfx3 0 anim12 0',	-- 42
	'generated map sheet 26 z 1 gfxs 42 17 27 0 gfx3 0 anim12 0',	-- 43
	'generated map sheet 25 z 1 gfxs 42 17 27 0 gfx3 0 anim12 0',	-- 44
	'generated map sheet 51 z 0 gfxs 61 62 79 62 gfx3 0 anim12 10',	-- 45
	'generated map sheet 50 z 0 gfxs 61 62 79 62 gfx3 0 anim12 10',	-- 46
	'generated map sheet 51 z 1 gfxs 61 62 79 62 gfx3 0 anim12 10',	-- 47
	'generated map sheet 50 z 1 gfxs 61 62 79 62 gfx3 0 anim12 10',	-- 48
	'generated map sheet 52 z 0 gfxs 61 59 60 60 gfx3 0 anim12 9',	-- 49
	'generated map sheet 52 z 1 gfxs 61 59 60 60 gfx3 0 anim12 9',	-- 50
	'generated map sheet 52 z 0 gfxs 61 59 60 62 gfx3 0 anim12 9',	-- 51
	'generated map sheet 52 z 1 gfxs 61 59 60 62 gfx3 0 anim12 9',	-- 52
	'generated map sheet 50 z 0 gfxs 61 62 79 62 gfx3 11 anim12 10',	-- 53
	'generated map sheet 50 z 1 gfxs 61 62 79 62 gfx3 11 anim12 10',	-- 54
	'generated map sheet 40 z 0 gfxs 4 5 52 7 gfx3 8 anim12 7',	-- 55
	'generated map sheet 39 z 0 gfxs 4 5 52 7 gfx3 8 anim12 7',	-- 56
	'generated map sheet 40 z 1 gfxs 4 5 52 7 gfx3 8 anim12 7',	-- 57
	'generated map sheet 39 z 1 gfxs 4 5 52 7 gfx3 8 anim12 7',	-- 58
	'generated map sheet 17 z 0 gfxs 25 17 27 26 gfx3 0 anim12 11',	-- 59
	'generated map sheet 16 z 0 gfxs 25 17 27 26 gfx3 0 anim12 11',	-- 60
	'generated map sheet 17 z 1 gfxs 25 17 27 26 gfx3 0 anim12 11',	-- 61
	'generated map sheet 16 z 1 gfxs 25 17 27 26 gfx3 0 anim12 11',	-- 62
	'generated map sheet 49 z 0 gfxs 34 0 31 32 gfx3 0 anim12 0',	-- 63
	'generated map sheet 23 z 0 gfxs 34 0 31 32 gfx3 0 anim12 0',	-- 64
	'generated map sheet 49 z 1 gfxs 34 0 31 32 gfx3 0 anim12 0',	-- 65
	'generated map sheet 23 z 1 gfxs 34 0 31 32 gfx3 0 anim12 0',	-- 66
	'generated map sheet 20 z 0 gfxs 10 30 31 32 gfx3 3 anim12 3',	-- 67
	'generated map sheet 53 z 0 gfxs 10 30 31 32 gfx3 3 anim12 3',	-- 68
	'generated map sheet 20 z 1 gfxs 10 30 31 32 gfx3 3 anim12 3',	-- 69
	'generated map sheet 53 z 1 gfxs 10 30 31 32 gfx3 3 anim12 3',	-- 70
	'generated map sheet 19 z 0 gfxs 10 30 31 32 gfx3 3 anim12 3',	-- 71
	'generated map sheet 19 z 1 gfxs 10 30 31 32 gfx3 3 anim12 3',	-- 72
	'generated map sheet 49 z 0 gfxs 34 0 31 32 gfx3 5 anim12 0',	-- 73
	'generated map sheet 23 z 0 gfxs 34 0 31 32 gfx3 5 anim12 0',	-- 74
	'generated map sheet 49 z 1 gfxs 34 0 31 32 gfx3 5 anim12 0',	-- 75
	'generated map sheet 23 z 1 gfxs 34 0 31 32 gfx3 5 anim12 0',	-- 76
	'generated map sheet 20 z 0 gfxs 10 30 31 32 gfx3 11 anim12 3',	-- 77
	'generated map sheet 19 z 0 gfxs 10 30 31 32 gfx3 11 anim12 3',	-- 78
	'generated map sheet 20 z 1 gfxs 10 30 31 32 gfx3 11 anim12 3',	-- 79
	'generated map sheet 19 z 1 gfxs 10 30 31 32 gfx3 11 anim12 3',	-- 80
	'generated map sheet 38 z 0 gfxs 14 49 14 14 gfx3 4 anim12 0',	-- 81
	'generated map sheet 9 z 0 gfxs 14 49 14 14 gfx3 4 anim12 0',	-- 82
	'generated map sheet 38 z 1 gfxs 14 49 14 14 gfx3 4 anim12 0',	-- 83
	'generated map sheet 9 z 1 gfxs 14 49 14 14 gfx3 4 anim12 0',	-- 84
	'generated map sheet 38 z 0 gfxs 14 49 14 14 gfx3 0 anim12 0',	-- 85
	'generated map sheet 9 z 0 gfxs 14 49 14 14 gfx3 0 anim12 0',	-- 86
	'generated map sheet 38 z 1 gfxs 14 49 14 14 gfx3 0 anim12 0',	-- 87
	'generated map sheet 9 z 1 gfxs 14 49 14 14 gfx3 0 anim12 0',	-- 88
	'generated map sheet 38 z 0 gfxs 14 49 14 14 gfx3 5 anim12 0',	-- 89
	'generated map sheet 9 z 0 gfxs 14 49 14 14 gfx3 5 anim12 0',	-- 90
	'generated map sheet 38 z 1 gfxs 14 49 14 14 gfx3 5 anim12 0',	-- 91
	'generated map sheet 9 z 1 gfxs 14 49 14 14 gfx3 5 anim12 0',	-- 92
	'generated map sheet 0 z 0 gfxs 0 0 0 0 gfx3 0 anim12 0',	-- 93
	'generated map sheet 0 z 1 gfxs 0 0 0 0 gfx3 0 anim12 0',	-- 94
	'generated map sheet 6 z 0 gfxs 10 11 7 8 gfx3 0 anim12 4',	-- 95
	'generated map sheet 5 z 0 gfxs 10 11 7 8 gfx3 0 anim12 4',	-- 96
	'generated map sheet 6 z 1 gfxs 10 11 7 8 gfx3 0 anim12 4',	-- 97
	'generated map sheet 5 z 1 gfxs 10 11 7 8 gfx3 0 anim12 4',	-- 98
	'generated map sheet 0 z 0 gfxs 0 1 2 3 gfx3 8 anim12 6',	-- 99
	'generated map sheet 0 z 1 gfxs 0 1 2 3 gfx3 8 anim12 6',	-- 100
	'generated map sheet 0 z 0 gfxs 0 1 2 3 gfx3 0 anim12 0',	-- 101
	'generated map sheet 0 z 1 gfxs 0 1 2 3 gfx3 0 anim12 0',	-- 102
	'generated map sheet 11 z 0 gfxs 15 16 17 18 gfx3 0 anim12 11',	-- 103
	'generated map sheet 10 z 0 gfxs 15 16 17 18 gfx3 0 anim12 11',	-- 104
	'generated map sheet 11 z 1 gfxs 15 16 17 18 gfx3 0 anim12 11',	-- 105
	'generated map sheet 10 z 1 gfxs 15 16 17 18 gfx3 0 anim12 11',	-- 106
	'generated map sheet 32 z 0 gfxs 15 16 17 18 gfx3 0 anim12 11',	-- 107
	'generated map sheet 31 z 0 gfxs 15 16 17 18 gfx3 0 anim12 11',	-- 108
	'generated map sheet 32 z 1 gfxs 15 16 17 18 gfx3 0 anim12 11',	-- 109
	'generated map sheet 31 z 1 gfxs 15 16 17 18 gfx3 0 anim12 11',	-- 110
	'generated map sheet 32 z 0 gfxs 15 16 17 18 gfx3 0 anim12 0',	-- 111
	'generated map sheet 31 z 0 gfxs 15 16 17 18 gfx3 0 anim12 0',	-- 112
	'generated map sheet 32 z 1 gfxs 15 16 17 18 gfx3 0 anim12 0',	-- 113
	'generated map sheet 31 z 1 gfxs 15 16 17 18 gfx3 0 anim12 0',	-- 114
	'generated map sheet 42 z 0 gfxs 0 1 53 64 gfx3 0 anim12 6',	-- 115
	'generated map sheet 0 z 0 gfxs 0 1 53 64 gfx3 0 anim12 6',	-- 116
	'generated map sheet 42 z 1 gfxs 0 1 53 64 gfx3 0 anim12 6',	-- 117
	'generated map sheet 0 z 1 gfxs 0 1 53 64 gfx3 0 anim12 6',	-- 118
	'generated map sheet 46 z 0 gfxs 14 49 14 14 gfx3 4 anim12 0',	-- 119
	'generated map sheet 46 z 1 gfxs 14 49 14 14 gfx3 4 anim12 0',	-- 120
	'generated map sheet 46 z 0 gfxs 14 49 14 14 gfx3 5 anim12 0',	-- 121
	'generated map sheet 46 z 1 gfxs 14 49 14 14 gfx3 5 anim12 0',	-- 122
	'generated map sheet 37 z 0 gfxs 28 29 47 50 gfx3 0 anim12 0',	-- 123
	'generated map sheet 18 z 0 gfxs 28 29 47 50 gfx3 0 anim12 0',	-- 124
	'generated map sheet 37 z 1 gfxs 28 29 47 50 gfx3 0 anim12 0',	-- 125
	'generated map sheet 18 z 1 gfxs 28 29 47 50 gfx3 0 anim12 0',	-- 126
	'generated map sheet 17 z 0 gfxs 25 17 27 26 gfx3 0 anim12 0',	-- 127
	'generated map sheet 16 z 0 gfxs 25 17 27 26 gfx3 0 anim12 0',	-- 128
	'generated map sheet 17 z 1 gfxs 25 17 27 26 gfx3 0 anim12 0',	-- 129
	'generated map sheet 16 z 1 gfxs 25 17 27 26 gfx3 0 anim12 0',	-- 130
	'generated map sheet 8 z 0 gfxs 12 13 8 19 gfx3 0 anim12 8',	-- 131
	'generated map sheet 7 z 0 gfxs 12 13 8 19 gfx3 0 anim12 8',	-- 132
	'generated map sheet 8 z 1 gfxs 12 13 8 19 gfx3 0 anim12 8',	-- 133
	'generated map sheet 7 z 1 gfxs 12 13 8 19 gfx3 0 anim12 8',	-- 134
	'generated map sheet 2 z 0 gfxs 4 5 52 7 gfx3 8 anim12 7',	-- 135
	'generated map sheet 1 z 0 gfxs 4 5 52 7 gfx3 8 anim12 7',	-- 136
	'generated map sheet 2 z 1 gfxs 4 5 52 7 gfx3 8 anim12 7',	-- 137
	'generated map sheet 1 z 1 gfxs 4 5 52 7 gfx3 8 anim12 7',	-- 138
	'generated map sheet 37 z 0 gfxs 28 29 47 50 gfx3 0 anim12 13',	-- 139
	'generated map sheet 18 z 0 gfxs 28 29 47 50 gfx3 0 anim12 13',	-- 140
	'generated map sheet 37 z 1 gfxs 28 29 47 50 gfx3 0 anim12 13',	-- 141
	'generated map sheet 18 z 1 gfxs 28 29 47 50 gfx3 0 anim12 13',	-- 142
	'generated map sheet 37 z 0 gfxs 28 29 47 50 gfx3 11 anim12 13',	-- 143
	'generated map sheet 18 z 0 gfxs 28 29 47 50 gfx3 11 anim12 13',	-- 144
	'generated map sheet 37 z 1 gfxs 28 29 47 50 gfx3 11 anim12 13',	-- 145
	'generated map sheet 18 z 1 gfxs 28 29 47 50 gfx3 11 anim12 13',	-- 146
	'generated map sheet 44 z 0 gfxs 28 29 53 50 gfx3 11 anim12 13',	-- 147
	'generated map sheet 18 z 0 gfxs 28 29 53 50 gfx3 11 anim12 13',	-- 148
	'generated map sheet 44 z 1 gfxs 28 29 53 50 gfx3 11 anim12 13',	-- 149
	'generated map sheet 18 z 1 gfxs 28 29 53 50 gfx3 11 anim12 13',	-- 150
	'generated map sheet 15 z 0 gfxs 23 24 0 17 gfx3 0 anim12 0',	-- 151
	'generated map sheet 15 z 1 gfxs 23 24 0 17 gfx3 0 anim12 0',	-- 152
	'generated map sheet 33 z 0 gfxs 14 17 18 5 gfx3 4 anim12 19',	-- 153
	'generated map sheet 33 z 1 gfxs 14 17 18 5 gfx3 4 anim12 19',	-- 154
	'generated map sheet 33 z 0 gfxs 14 17 18 5 gfx3 4 anim12 0',	-- 155
	'generated map sheet 33 z 1 gfxs 14 17 18 5 gfx3 4 anim12 0',	-- 156
	'generated map sheet 12 z 0 gfxs 20 5 5 5 gfx3 1 anim12 1',	-- 157
	'generated map sheet 12 z 1 gfxs 20 5 5 5 gfx3 1 anim12 1',	-- 158
	'generated map sheet 46 z 0 gfxs 14 49 14 14 gfx3 1 anim12 1',	-- 159
	'generated map sheet 9 z 0 gfxs 14 49 14 14 gfx3 1 anim12 1',	-- 160
	'generated map sheet 46 z 1 gfxs 14 49 14 14 gfx3 1 anim12 1',	-- 161
	'generated map sheet 9 z 1 gfxs 14 49 14 14 gfx3 1 anim12 1',	-- 162
	'generated map sheet 14 z 0 gfxs 21 22 17 0 gfx3 11 anim12 2',	-- 163
	'generated map sheet 13 z 0 gfxs 21 22 17 0 gfx3 11 anim12 2',	-- 164
	'generated map sheet 14 z 1 gfxs 21 22 17 0 gfx3 11 anim12 2',	-- 165
	'generated map sheet 13 z 1 gfxs 21 22 17 0 gfx3 11 anim12 2',	-- 166
	'generated map sheet 14 z 0 gfxs 21 22 17 0 gfx3 0 anim12 2',	-- 167
	'generated map sheet 13 z 0 gfxs 21 22 17 0 gfx3 0 anim12 2',	-- 168
	'generated map sheet 14 z 1 gfxs 21 22 17 0 gfx3 0 anim12 2',	-- 169
	'generated map sheet 13 z 1 gfxs 21 22 17 0 gfx3 0 anim12 2',	-- 170
	'generated map sheet 4 z 0 gfxs 0 51 9 1 gfx3 0 anim12 6',	-- 171
	'generated map sheet 3 z 0 gfxs 0 51 9 1 gfx3 0 anim12 6',	-- 172
	'generated map sheet 4 z 1 gfxs 0 51 9 1 gfx3 0 anim12 6',	-- 173
	'generated map sheet 3 z 1 gfxs 0 51 9 1 gfx3 0 anim12 6',	-- 174
	'generated map sheet 56 z 0 gfxs 65 41 66 18 gfx3 6 anim12 0',	-- 175
	'generated map sheet 55 z 0 gfxs 65 41 66 18 gfx3 6 anim12 0',	-- 176
	'generated map sheet 56 z 1 gfxs 65 41 66 18 gfx3 6 anim12 0',	-- 177
	'generated map sheet 55 z 1 gfxs 65 41 66 18 gfx3 6 anim12 0',	-- 178
	'generated map sheet 42 z 0 gfxs 28 29 53 64 gfx3 15 anim12 13',	-- 179
	'generated map sheet 18 z 0 gfxs 28 29 53 64 gfx3 15 anim12 13',	-- 180
	'generated map sheet 42 z 1 gfxs 28 29 53 64 gfx3 15 anim12 13',	-- 181
	'generated map sheet 18 z 1 gfxs 28 29 53 64 gfx3 15 anim12 13',	-- 182
	'generated map sheet 45 z 0 gfxs 38 39 40 74 gfx3 2 anim12 5',	-- 183
	'generated map sheet 24 z 0 gfxs 38 39 40 74 gfx3 2 anim12 5',	-- 184
	'generated map sheet 45 z 1 gfxs 38 39 40 74 gfx3 2 anim12 5',	-- 185
	'generated map sheet 24 z 1 gfxs 38 39 40 74 gfx3 2 anim12 5',	-- 186
	'generated map sheet 33 z 0 gfxs 14 17 18 5 gfx3 4 anim12 11',	-- 187
	'generated map sheet 33 z 1 gfxs 14 17 18 5 gfx3 4 anim12 11',	-- 188
	'generated map sheet 15 z 0 gfxs 23 24 0 0 gfx3 0 anim12 0',	-- 189
	'generated map sheet 15 z 1 gfxs 23 24 0 0 gfx3 0 anim12 0',	-- 190
	'generated map sheet 2 z 0 gfxs 4 5 6 7 gfx3 8 anim12 7',	-- 191
	'generated map sheet 1 z 0 gfxs 4 5 6 7 gfx3 8 anim12 7',	-- 192
	'generated map sheet 2 z 1 gfxs 4 5 6 7 gfx3 8 anim12 7',	-- 193
	'generated map sheet 1 z 1 gfxs 4 5 6 7 gfx3 8 anim12 7',	-- 194
	'generated map sheet 44 z 0 gfxs 28 29 53 50 gfx3 0 anim12 0',	-- 195
	'generated map sheet 18 z 0 gfxs 28 29 53 50 gfx3 0 anim12 0',	-- 196
	'generated map sheet 44 z 1 gfxs 28 29 53 50 gfx3 0 anim12 0',	-- 197
	'generated map sheet 18 z 1 gfxs 28 29 53 50 gfx3 0 anim12 0',	-- 198
	'generated map sheet 2 z 0 gfxs 4 5 6 7 gfx3 0 anim12 7',	-- 199
	'generated map sheet 1 z 0 gfxs 4 5 6 7 gfx3 0 anim12 7',	-- 200
	'generated map sheet 2 z 1 gfxs 4 5 6 7 gfx3 0 anim12 7',	-- 201
	'generated map sheet 1 z 1 gfxs 4 5 6 7 gfx3 0 anim12 7',	-- 202
	'generated map sheet 44 z 0 gfxs 28 29 53 50 gfx3 11 anim12 0',	-- 203
	'generated map sheet 18 z 0 gfxs 28 29 53 50 gfx3 11 anim12 0',	-- 204
	'generated map sheet 44 z 1 gfxs 28 29 53 50 gfx3 11 anim12 0',	-- 205
	'generated map sheet 18 z 1 gfxs 28 29 53 50 gfx3 11 anim12 0',	-- 206
	'generated map sheet 37 z 0 gfxs 28 29 47 50 gfx3 11 anim12 0',	-- 207
	'generated map sheet 18 z 0 gfxs 28 29 47 50 gfx3 11 anim12 0',	-- 208
	'generated map sheet 37 z 1 gfxs 28 29 47 50 gfx3 11 anim12 0',	-- 209
	'generated map sheet 18 z 1 gfxs 28 29 47 50 gfx3 11 anim12 0',	-- 210
	'generated map sheet 40 z 0 gfxs 4 5 52 7 gfx3 0 anim12 0',	-- 211
	'generated map sheet 39 z 0 gfxs 4 5 52 7 gfx3 0 anim12 0',	-- 212
	'generated map sheet 40 z 1 gfxs 4 5 52 7 gfx3 0 anim12 0',	-- 213
	'generated map sheet 39 z 1 gfxs 4 5 52 7 gfx3 0 anim12 0',	-- 214
	'generated map sheet 17 z 0 gfxs 25 17 27 26 gfx3 11 anim12 11',	-- 215
	'generated map sheet 16 z 0 gfxs 25 17 27 26 gfx3 11 anim12 11',	-- 216
	'generated map sheet 17 z 1 gfxs 25 17 27 26 gfx3 11 anim12 11',	-- 217
	'generated map sheet 16 z 1 gfxs 25 17 27 26 gfx3 11 anim12 11',	-- 218
	'generated map sheet 6 z 0 gfxs 10 11 7 8 gfx3 0 anim12 0',	-- 219
	'generated map sheet 5 z 0 gfxs 10 11 7 8 gfx3 0 anim12 0',	-- 220
	'generated map sheet 6 z 1 gfxs 10 11 7 8 gfx3 0 anim12 0',	-- 221
	'generated map sheet 5 z 1 gfxs 10 11 7 8 gfx3 0 anim12 0',	-- 222
	'generated map sheet 33 z 0 gfxs 14 17 18 4 gfx3 4 anim12 11',	-- 223
	'generated map sheet 33 z 1 gfxs 14 17 18 4 gfx3 4 anim12 11',	-- 224
	'generated map sheet 28 z 0 gfxs 43 44 6 7 gfx3 10 anim12 0',	-- 225
	'generated map sheet 27 z 0 gfxs 43 44 6 7 gfx3 10 anim12 0',	-- 226
	'generated map sheet 28 z 1 gfxs 43 44 6 7 gfx3 10 anim12 0',	-- 227
	'generated map sheet 27 z 1 gfxs 43 44 6 7 gfx3 10 anim12 0',	-- 228
	'generated map sheet 72 z 0 gfxs 73 3 15 15 gfx3 0 anim12 15',	-- 229
	'generated map sheet 71 z 0 gfxs 73 3 15 15 gfx3 0 anim12 15',	-- 230
	'generated map sheet 72 z 1 gfxs 73 3 15 15 gfx3 0 anim12 15',	-- 231
	'generated map sheet 71 z 1 gfxs 73 3 15 15 gfx3 0 anim12 15',	-- 232
	'generated map sheet 11 z 0 gfxs 15 16 17 18 gfx3 0 anim12 0',	-- 233
	'generated map sheet 10 z 0 gfxs 15 16 17 18 gfx3 0 anim12 0',	-- 234
	'generated map sheet 11 z 1 gfxs 15 16 17 18 gfx3 0 anim12 0',	-- 235
	'generated map sheet 10 z 1 gfxs 15 16 17 18 gfx3 0 anim12 0',	-- 236
	'generated map sheet 72 z 0 gfxs 73 3 75 75 gfx3 0 anim12 15',	-- 237
	'generated map sheet 71 z 0 gfxs 73 3 75 75 gfx3 0 anim12 15',	-- 238
	'generated map sheet 72 z 1 gfxs 73 3 75 75 gfx3 0 anim12 15',	-- 239
	'generated map sheet 71 z 1 gfxs 73 3 75 75 gfx3 0 anim12 15',	-- 240
	'generated map sheet 42 z 0 gfxs 0 1 53 64 gfx3 0 anim12 0',	-- 241
	'generated map sheet 0 z 0 gfxs 0 1 53 64 gfx3 0 anim12 0',	-- 242
	'generated map sheet 42 z 1 gfxs 0 1 53 64 gfx3 0 anim12 0',	-- 243
	'generated map sheet 0 z 1 gfxs 0 1 53 64 gfx3 0 anim12 0',	-- 244
	'generated map sheet 30 z 0 gfxs 45 11 57 8 gfx3 0 anim12 16',	-- 245
	'generated map sheet 29 z 0 gfxs 45 11 57 8 gfx3 0 anim12 16',	-- 246
	'generated map sheet 30 z 1 gfxs 45 11 57 8 gfx3 0 anim12 16',	-- 247
	'generated map sheet 29 z 1 gfxs 45 11 57 8 gfx3 0 anim12 16',	-- 248
	'generated map sheet 59 z 0 gfxs 67 55 69 70 gfx3 0 anim12 16',	-- 249
	'generated map sheet 57 z 0 gfxs 67 55 69 70 gfx3 0 anim12 16',	-- 250
	'generated map sheet 59 z 1 gfxs 67 55 69 70 gfx3 0 anim12 16',	-- 251
	'generated map sheet 57 z 1 gfxs 67 55 69 70 gfx3 0 anim12 16',	-- 252
	'generated map sheet 58 z 0 gfxs 67 55 68 57 gfx3 0 anim12 16',	-- 253
	'generated map sheet 57 z 0 gfxs 67 55 68 57 gfx3 0 anim12 16',	-- 254
	'generated map sheet 58 z 1 gfxs 67 55 68 57 gfx3 0 anim12 16',	-- 255
	'generated map sheet 57 z 1 gfxs 67 55 68 57 gfx3 0 anim12 16',	-- 256
	'generated map sheet 62 z 0 gfxs 72 17 27 18 gfx3 0 anim12 0',	-- 257
	'generated map sheet 61 z 0 gfxs 72 17 27 18 gfx3 0 anim12 0',	-- 258
	'generated map sheet 62 z 1 gfxs 72 17 27 18 gfx3 0 anim12 0',	-- 259
	'generated map sheet 61 z 1 gfxs 72 17 27 18 gfx3 0 anim12 0',	-- 260
	'generated map sheet 30 z 0 gfxs 45 11 57 8 gfx3 8 anim12 16',	-- 261
	'generated map sheet 29 z 0 gfxs 45 11 57 8 gfx3 8 anim12 16',	-- 262
	'generated map sheet 30 z 1 gfxs 45 11 57 8 gfx3 8 anim12 16',	-- 263
	'generated map sheet 29 z 1 gfxs 45 11 57 8 gfx3 8 anim12 16',	-- 264
	'generated map sheet 67 z 0 gfxs 54 55 56 58 gfx3 1 anim12 14',	-- 265
	'generated map sheet 34 z 0 gfxs 54 55 56 58 gfx3 1 anim12 14',	-- 266
	'generated map sheet 67 z 1 gfxs 54 55 56 58 gfx3 1 anim12 14',	-- 267
	'generated map sheet 34 z 1 gfxs 54 55 56 58 gfx3 1 anim12 14',	-- 268
	'generated map sheet 62 z 0 gfxs 72 17 27 18 gfx3 0 anim12 14',	-- 269
	'generated map sheet 61 z 0 gfxs 72 17 27 18 gfx3 0 anim12 14',	-- 270
	'generated map sheet 62 z 1 gfxs 72 17 27 18 gfx3 0 anim12 14',	-- 271
	'generated map sheet 61 z 1 gfxs 72 17 27 18 gfx3 0 anim12 14',	-- 272
	'generated map sheet 41 z 0 gfxs 35 36 66 79 gfx3 11 anim12 18',	-- 273
	'generated map sheet 43 z 0 gfxs 35 36 66 79 gfx3 11 anim12 18',	-- 274
	'generated map sheet 41 z 1 gfxs 35 36 66 79 gfx3 11 anim12 18',	-- 275
	'generated map sheet 43 z 1 gfxs 35 36 66 79 gfx3 11 anim12 18',	-- 276
	'generated map sheet 43 z 0 gfxs 35 36 66 0 gfx3 1 anim12 0',	-- 277
	'generated map sheet 41 z 0 gfxs 35 36 66 0 gfx3 1 anim12 0',	-- 278
	'generated map sheet 43 z 1 gfxs 35 36 66 0 gfx3 1 anim12 0',	-- 279
	'generated map sheet 41 z 1 gfxs 35 36 66 0 gfx3 1 anim12 0',	-- 280
	'generated map sheet 58 z 0 gfxs 67 55 68 57 gfx3 1 anim12 16',	-- 281
	'generated map sheet 57 z 0 gfxs 67 55 68 57 gfx3 1 anim12 16',	-- 282
	'generated map sheet 58 z 1 gfxs 67 55 68 57 gfx3 1 anim12 16',	-- 283
	'generated map sheet 57 z 1 gfxs 67 55 68 57 gfx3 1 anim12 16',	-- 284
	'generated map sheet 41 z 0 gfxs 35 36 66 62 gfx3 0 anim12 18',	-- 285
	'generated map sheet 43 z 0 gfxs 35 36 66 62 gfx3 0 anim12 18',	-- 286
	'generated map sheet 41 z 1 gfxs 35 36 66 62 gfx3 0 anim12 18',	-- 287
	'generated map sheet 43 z 1 gfxs 35 36 66 62 gfx3 0 anim12 18',	-- 288
	'generated map sheet 48 z 0 gfxs 54 55 56 57 gfx3 1 anim12 14',	-- 289
	'generated map sheet 47 z 0 gfxs 54 55 56 57 gfx3 1 anim12 14',	-- 290
	'generated map sheet 48 z 1 gfxs 54 55 56 57 gfx3 1 anim12 14',	-- 291
	'generated map sheet 47 z 1 gfxs 54 55 56 57 gfx3 1 anim12 14',	-- 292
	'generated map sheet 67 z 0 gfxs 54 55 56 78 gfx3 0 anim12 14',	-- 293
	'generated map sheet 63 z 0 gfxs 54 55 56 78 gfx3 0 anim12 14',	-- 294
	'generated map sheet 67 z 1 gfxs 54 55 56 78 gfx3 0 anim12 14',	-- 295
	'generated map sheet 63 z 1 gfxs 54 55 56 78 gfx3 0 anim12 14',	-- 296
	'generated map sheet 48 z 0 gfxs 54 55 56 58 gfx3 0 anim12 14',	-- 297
	'generated map sheet 47 z 0 gfxs 54 55 56 58 gfx3 0 anim12 14',	-- 298
	'generated map sheet 48 z 1 gfxs 54 55 56 58 gfx3 0 anim12 14',	-- 299
	'generated map sheet 47 z 1 gfxs 54 55 56 58 gfx3 0 anim12 14',	-- 300
	'generated map sheet 48 z 0 gfxs 54 55 56 57 gfx3 0 anim12 14',	-- 301
	'generated map sheet 47 z 0 gfxs 54 55 56 57 gfx3 0 anim12 14',	-- 302
	'generated map sheet 48 z 1 gfxs 54 55 56 57 gfx3 0 anim12 14',	-- 303
	'generated map sheet 47 z 1 gfxs 54 55 56 57 gfx3 0 anim12 14',	-- 304
	'generated map sheet 67 z 0 gfxs 54 55 56 58 gfx3 14 anim12 14',	-- 305
	'generated map sheet 34 z 0 gfxs 54 55 56 58 gfx3 14 anim12 14',	-- 306
	'generated map sheet 67 z 1 gfxs 54 55 56 58 gfx3 14 anim12 14',	-- 307
	'generated map sheet 34 z 1 gfxs 54 55 56 58 gfx3 14 anim12 14',	-- 308
	'generated map sheet 67 z 0 gfxs 54 55 56 58 gfx3 0 anim12 14',	-- 309
	'generated map sheet 34 z 0 gfxs 54 55 56 58 gfx3 0 anim12 14',	-- 310
	'generated map sheet 67 z 1 gfxs 54 55 56 58 gfx3 0 anim12 14',	-- 311
	'generated map sheet 34 z 1 gfxs 54 55 56 58 gfx3 0 anim12 14',	-- 312
	'generated map sheet 64 z 0 gfxs 14 49 14 14 gfx3 11 anim12 0',	-- 313
	'generated map sheet 9 z 0 gfxs 14 49 14 14 gfx3 11 anim12 0',	-- 314
	'generated map sheet 64 z 1 gfxs 14 49 14 14 gfx3 11 anim12 0',	-- 315
	'generated map sheet 9 z 1 gfxs 14 49 14 14 gfx3 11 anim12 0',	-- 316
	'generated map sheet 22 z 0 gfxs 10 11 33 8 gfx3 0 anim12 0',	-- 317
	'generated map sheet 21 z 0 gfxs 10 11 33 8 gfx3 0 anim12 0',	-- 318
	'generated map sheet 22 z 1 gfxs 10 11 33 8 gfx3 0 anim12 0',	-- 319
	'generated map sheet 21 z 1 gfxs 10 11 33 8 gfx3 0 anim12 0',	-- 320
	'generated map sheet 74 z 0 gfxs 25 46 81 17 gfx3 12 anim12 11',	-- 321
	'generated map sheet 73 z 0 gfxs 25 46 81 17 gfx3 12 anim12 11',	-- 322
	'generated map sheet 74 z 1 gfxs 25 46 81 17 gfx3 12 anim12 11',	-- 323
	'generated map sheet 73 z 1 gfxs 25 46 81 17 gfx3 12 anim12 11',	-- 324
	'generated map sheet 54 z 0 gfxs 63 49 0 0 gfx3 0 anim12 0',	-- 325
	'generated map sheet 54 z 1 gfxs 63 49 0 0 gfx3 0 anim12 0',	-- 326
	'generated map sheet 41 z 0 gfxs 35 36 66 62 gfx3 11 anim12 18',	-- 327
	'generated map sheet 43 z 0 gfxs 35 36 66 62 gfx3 11 anim12 18',	-- 328
	'generated map sheet 41 z 1 gfxs 35 36 66 62 gfx3 11 anim12 18',	-- 329
	'generated map sheet 43 z 1 gfxs 35 36 66 62 gfx3 11 anim12 18',	-- 330
	'generated map sheet 68 z 0 gfxs 35 36 66 53 gfx3 11 anim12 18',	-- 331
	'generated map sheet 41 z 0 gfxs 35 36 66 53 gfx3 11 anim12 18',	-- 332
	'generated map sheet 68 z 1 gfxs 35 36 66 53 gfx3 11 anim12 18',	-- 333
	'generated map sheet 41 z 1 gfxs 35 36 66 53 gfx3 11 anim12 18',	-- 334
	'generated map sheet 58 z 0 gfxs 67 55 68 57 gfx3 1 anim12 0',	-- 335
	'generated map sheet 57 z 0 gfxs 67 55 68 57 gfx3 1 anim12 0',	-- 336
	'generated map sheet 58 z 1 gfxs 67 55 68 57 gfx3 1 anim12 0',	-- 337
	'generated map sheet 57 z 1 gfxs 67 55 68 57 gfx3 1 anim12 0',	-- 338
	'generated map sheet 70 z 0 gfxs 37 5 6 7 gfx3 9 anim12 0',	-- 339
	'generated map sheet 70 z 1 gfxs 37 5 6 7 gfx3 9 anim12 0',	-- 340
	'generated map sheet 67 z 0 gfxs 54 55 56 58 gfx3 1 anim12 0',	-- 341
	'generated map sheet 34 z 0 gfxs 54 55 56 58 gfx3 1 anim12 0',	-- 342
	'generated map sheet 67 z 1 gfxs 54 55 56 58 gfx3 1 anim12 0',	-- 343
	'generated map sheet 34 z 1 gfxs 54 55 56 58 gfx3 1 anim12 0',	-- 344
	'generated map sheet 68 z 0 gfxs 35 36 66 64 gfx3 11 anim12 0',	-- 345
	'generated map sheet 41 z 0 gfxs 35 36 66 64 gfx3 11 anim12 0',	-- 346
	'generated map sheet 68 z 1 gfxs 35 36 66 64 gfx3 11 anim12 0',	-- 347
	'generated map sheet 41 z 1 gfxs 35 36 66 64 gfx3 11 anim12 0',	-- 348
	'generated map sheet 43 z 0 gfxs 35 36 66 0 gfx3 8 anim12 0',	-- 349
	'generated map sheet 41 z 0 gfxs 35 36 66 0 gfx3 8 anim12 0',	-- 350
	'generated map sheet 43 z 1 gfxs 35 36 66 0 gfx3 8 anim12 0',	-- 351
	'generated map sheet 41 z 1 gfxs 35 36 66 0 gfx3 8 anim12 0',	-- 352
	'generated map sheet 46 z 0 gfxs 14 49 14 14 gfx3 0 anim12 0',	-- 353
	'generated map sheet 46 z 1 gfxs 14 49 14 14 gfx3 0 anim12 0',	-- 354
	'generated map sheet 28 z 0 gfxs 43 44 6 7 gfx3 11 anim12 0',	-- 355
	'generated map sheet 27 z 0 gfxs 43 44 6 7 gfx3 11 anim12 0',	-- 356
	'generated map sheet 28 z 1 gfxs 43 44 6 7 gfx3 11 anim12 0',	-- 357
	'generated map sheet 27 z 1 gfxs 43 44 6 7 gfx3 11 anim12 0',	-- 358
	'generated map sheet 44 z 0 gfxs 28 29 53 50 gfx3 0 anim12 13',	-- 359
	'generated map sheet 18 z 0 gfxs 28 29 53 50 gfx3 0 anim12 13',	-- 360
	'generated map sheet 44 z 1 gfxs 28 29 53 50 gfx3 0 anim12 13',	-- 361
	'generated map sheet 18 z 1 gfxs 28 29 53 50 gfx3 0 anim12 13',	-- 362
	'generated map sheet 42 z 0 gfxs 28 29 53 64 gfx3 15 anim12 0',	-- 363
	'generated map sheet 18 z 0 gfxs 28 29 53 64 gfx3 15 anim12 0',	-- 364
	'generated map sheet 42 z 1 gfxs 28 29 53 64 gfx3 15 anim12 0',	-- 365
	'generated map sheet 18 z 1 gfxs 28 29 53 64 gfx3 15 anim12 0',	-- 366
	'generated map sheet 36 z 0 gfxs 48 49 0 0 gfx3 11 anim12 0',	-- 367
	'generated map sheet 35 z 0 gfxs 48 49 0 0 gfx3 11 anim12 0',	-- 368
	'generated map sheet 36 z 1 gfxs 48 49 0 0 gfx3 11 anim12 0',	-- 369
	'generated map sheet 35 z 1 gfxs 48 49 0 0 gfx3 11 anim12 0',	-- 370
	'generated map sheet 64 z 0 gfxs 14 49 14 14 gfx3 0 anim12 0',	-- 371
	'generated map sheet 64 z 1 gfxs 14 49 14 14 gfx3 0 anim12 0',	-- 372
	'generated map sheet 64 z 0 gfxs 14 49 14 14 gfx3 4 anim12 0',	-- 373
	'generated map sheet 64 z 1 gfxs 14 49 14 14 gfx3 4 anim12 0',	-- 374
	'generated map sheet 2 z 0 gfxs 4 5 6 7 gfx3 11 anim12 0',	-- 375
	'generated map sheet 1 z 0 gfxs 4 5 6 7 gfx3 11 anim12 0',	-- 376
	'generated map sheet 2 z 1 gfxs 4 5 6 7 gfx3 11 anim12 0',	-- 377
	'generated map sheet 1 z 1 gfxs 4 5 6 7 gfx3 11 anim12 0',	-- 378
	'generated map sheet 12 z 0 gfxs 20 5 5 5 gfx3 0 anim12 1',	-- 379
	'generated map sheet 12 z 1 gfxs 20 5 5 5 gfx3 0 anim12 1',	-- 380
	'generated map sheet 66 z 0 gfxs 75 76 14 77 gfx3 0 anim12 0',	-- 381
	'generated map sheet 65 z 0 gfxs 75 76 14 77 gfx3 0 anim12 0',	-- 382
	'generated map sheet 66 z 1 gfxs 75 76 14 77 gfx3 0 anim12 0',	-- 383
	'generated map sheet 65 z 1 gfxs 75 76 14 77 gfx3 0 anim12 0',	-- 384
	'generated map sheet 6 z 0 gfxs 10 11 7 8 gfx3 11 anim12 4',	-- 385
	'generated map sheet 5 z 0 gfxs 10 11 7 8 gfx3 11 anim12 4',	-- 386
	'generated map sheet 6 z 1 gfxs 10 11 7 8 gfx3 11 anim12 4',	-- 387
	'generated map sheet 5 z 1 gfxs 10 11 7 8 gfx3 11 anim12 4',	-- 388
	'generated map sheet 2 z 0 gfxs 4 5 52 7 gfx3 8 anim12 0',	-- 389
	'generated map sheet 1 z 0 gfxs 4 5 52 7 gfx3 8 anim12 0',	-- 390
	'generated map sheet 2 z 1 gfxs 4 5 52 7 gfx3 8 anim12 0',	-- 391
	'generated map sheet 1 z 1 gfxs 4 5 52 7 gfx3 8 anim12 0',	-- 392
	'generated map sheet 60 z 0 gfxs 28 71 0 0 gfx3 7 anim12 0',	-- 393
	'generated map sheet 60 z 1 gfxs 28 71 0 0 gfx3 7 anim12 0',	-- 394
	'generated map sheet 44 z 0 gfxs 28 29 80 0 gfx3 0 anim12 13',	-- 395
	'generated map sheet 44 z 1 gfxs 28 29 80 0 gfx3 0 anim12 13',	-- 396
	'generated map sheet 38 z 0 gfxs 14 49 14 14 gfx3 11 anim12 0',	-- 397
	'generated map sheet 38 z 1 gfxs 14 49 14 14 gfx3 11 anim12 0',	-- 398
	'generated map sheet 41 z 0 gfxs 35 36 66 79 gfx3 0 anim12 18',	-- 399
	'generated map sheet 43 z 0 gfxs 35 36 66 79 gfx3 0 anim12 18',	-- 400
	'generated map sheet 41 z 1 gfxs 35 36 66 79 gfx3 0 anim12 18',	-- 401
	'generated map sheet 43 z 1 gfxs 35 36 66 79 gfx3 0 anim12 18',	-- 402
}
local sheetBlobIndexForName = table.map(sheetBlobNameForIndex, |name,i| (i,name)):setmetatable(nil)

local paletteBlobNameForIndex = {
	[0] = 'generic',			-- 0 = I was using for handmade voxelmaps , then I used it in too many places...
	'map_dynamic',				-- 1 = dynamic palette for map for scripted sequences
	'old quantized world map',	-- 2 ... still used by the cube world voxelmaps
	'Narshe',					-- 3

	'Battle Animations #1',		-- 4
	'Battle Animations #2',
	'Battle Animations #3',
	'Battle Animations #4',
	'Battle Animations #5',
	'Battle Animations #6',
	'Battle Animations #7',
	'Battle Animations #8',		-- 11

	'World of Balance',			-- 12 - NO LONGER NEEDED.  this is same as 'generated world'
	'World of Ruin',			-- 13 - NO LONGER NEEDED.  this is same as 'generated world' with offset==0x80)

	'Narshe Cliff Background',	-- 14 - the old Vehicle palette ... still used by Narshe Cliff Background, I switched because vehicle palette is really just 16-color character palette 7 and 11 (0-based)

	'Narshe Indoors',			-- 15 .. goes with sheet "Narshe Indoors" used in voxelmaps 13-23
	'Narshe Cliff Background',	-- 16
	'Narshe Mines',				-- 17 .. sheet "Narshe Mines"
	'Narshe Animations',		-- 18 .. sheet "Narshe Animations": narshe town steam, gears, windmill

	'Characters #1',			-- 19 \_ sheets: "Characters #1"-8
	'Characters #2',			-- 20 /

	'Monsters #1',				-- 21
	'Monsters #2',
	'Monsters #3',
	'Monsters #4',
	'Monsters #5',
	'Monsters #6',
	'Monsters #7',
	'Monsters #8',
	'Monsters #9',
	'Monsters #10',
	'Monsters #11',
	'Monsters #12',
	'Monsters #13',
	'Monsters #14',
	'Monsters #15',
	'Monsters #16',
	'Monsters #17',
	'Monsters #18',
	'Monsters #19',
	'Monsters #20',
	'Monsters #21',				-- 41

	-- generated from scripts/build-stages.lua
	'generated maps #0',		-- 42
	'generated maps #1',
	'generated maps #2',
	'generated maps #3',
	'generated maps #4',
	'generated maps #5',
	'generated maps #6',
	'generated maps #7',
	'generated maps #8',
	'generated maps #9',
	'generated maps #10',
	'generated maps #11',
	'generated maps #12',
	'generated maps #13',
	'generated maps #14',
	'generated maps #15',
	'generated maps #16',
	'generated maps #17',
	'generated maps #18',
	'generated maps #19',
	'generated maps #20',
	'generated maps #21',
	'generated maps #22',
	'generated maps #23',		-- 65
	'generated world',			-- 66
	'generated airship',		-- 67
	'generated serpent trench',	-- 68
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
