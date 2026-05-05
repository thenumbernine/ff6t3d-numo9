-- TODO this is data-blobs, maybe I should put all the other blobs in here as well?

local sheetBlobNameForIndex = {
	[0] = 'Characters #1',	-- 0
	'Characters #2',
	'Characters #3',
	'Characters #4',
	'Characters #5',
	'Characters #6',		-- 5
	'Characters #7',
	'Characters #8',		-- 7

	'generic',				-- 8, goes with palette "generic"
	'old quantized world map',	-- 9
	'Narshe',				-- 10

	'Monsters #1',			-- 11
	'Monsters #2',			-- 12
	'Monsters #3',			-- 13
	'Monsters #4',			-- 14
	'Monsters #5',			-- 15
	'Monsters #6',			-- 16
	'Monsters #7',			-- 17
	'Monsters #8',			-- 18
	'Monsters #9',			-- 19
	'Monsters #10',			-- 20

	'Battle Animations #1',	-- 21
	'Battle Animations #2',	-- 22
	'Battle Animations #3',	-- 23
	'Battle Animations #4',	-- 24
	'Battle Animations #5',	-- 25
	'Battle Animations #6',	-- 26
	'Battle Animations #7',	-- 27

	'World of Balance',		-- 28
	'World of Ruin',		-- 29

	'Narshe Indoors',		-- 30
	'Vehicles',				-- 31 .. chocobo, magitech, raft
	'Narshe Cliff Background',	-- 32
	'Narshe Mines',			-- 33
	'Narshe Animations',	-- 34	steam, smoke, gears
}
sheetBlobIndexForName = table.map(sheetBlobNameForIndex, |name,i| (i,name)):setmetatable(nil)

local tilemapBlobNameForIndex = {
	[0] = 'World of Balance',
	'World of Ruin',		-- 1
}
tilemapBlobIndexForName = table.map(tilemapBlobNameForIndex, |name,i| (i,name)):setmetatable(nil)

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

	'World of Balance',			-- 11
	'World of Ruin',			-- 12

	'Vehicles',					-- 13 .. chocobo, magitech, raft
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
}
paletteBlobIndexForName = table.map(paletteBlobNameForIndex, |name,i| (i,name)):setmetatable(nil)

-- used by the game and by scripts/getblobs.rua
dataBlobNameForIndex = {
	[0] = 'monsters',
	'monsterItems',
	'monsterSpells',
	'monsterSketches',
	'monsterRages',
	'monsterNames',
	'monsterAttackNames',
	'monsterMetamorphSets',

	'items',			-- 8
	'colosseumInfo',
	'itemNames',
	'spellEsperDanceNames',

	'spells',			-- 12

	'characterNames',	-- 13
	'characterStats',
	'skillMenuNames',
	'swdtechNames',

	'battleAnimSets',	-- 17
	'battleAnimEffects',
	'battleAnimFrame16x16TileOffsets',
	'battleAnimGraphicsSets2bpp',
	'battleAnimGraphicsSets3bpp',
	'battleAnimFrame16x16Tiles',
	'battleAnimScriptOffsets',
	'battleAnimScripts',	-- 24

	'worldTilePropLayout',	-- 25

	'monsterBattleFormations',		-- 26 ... this is world-specific and map tile specific stuff, so meh it goes here?
	'monsterBattleFormation2s',
	'monsterBattleFormationMPGiven',
	'monsterRandomBattles',			-- 29

	'monsterSprites',				-- 30 (belongs up with monsterStats)
}
dataBlobIndexForName = table.map(dataBlobNameForIndex, |name,i| (i,name)):setmetatable(nil)

mesh3DNameForIndex = table{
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
mesh3DIndexForName = table.map(mesh3DNameForIndex, |name, i| (i, name)):setmetatable(nil)

-- voxelmap name for key
voxelmapNameForIndex = {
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
}
voxelmapIndexForName = table.map(voxelmapNameForIndex, |name, i| (i, name)):setmetatable(nil)
