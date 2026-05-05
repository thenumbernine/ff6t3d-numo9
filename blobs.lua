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
	'Monsters #11 NO LONGER USED TODO DELETEME',	-- 21

	'Battle Animations #1',	-- 22
	'Battle Animations #2',	-- 23
	'Battle Animations #3',	-- 24
	'Battle Animations #4',	-- 25
	'Battle Animations #5',	-- 26
	'Battle Animations #6',	-- 27
	'Battle Animations #7',	-- 28

	'World of Balance',		-- 29
	'World of Ruin',		-- 30

	'Narshe Indoors',		-- 31
	'Vehicles',				-- 32 .. chocobo, magitech, raft
	'Narshe Cliff Background',	-- 33
	'Narshe Mines',			-- 34
	'Narshe Animations',		-- 35	steam, smoke, gears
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

	'OLD TODO DELETEME Monsters #1',	-- 3
	'OLD TODO DELETEME Monsters #2',	-- 4
	'OLD TODO DELETEME Monsters #3',	-- 5
	'OLD TODO DELETEME Monsters #4',	-- 6
	'OLD TODO DELETEME Monsters #5',	-- 7
	'OLD TODO DELETEME Monsters #6',	-- 8
	'OLD TODO DELETEME Monsters #7',	-- 9
	'OLD TODO DELETEME Monsters #8',	-- 10
	'OLD TODO DELETEME Monsters #9',	-- 11
	'OLD TODO DELETEME Monsters #10',	-- 12
	'OLD TODO DELETEME Monsters #11',	-- 13

	'Battle Animations #1',		-- 14
	'Battle Animations #2',		-- 15
	'Battle Animations #3',		-- 16
	'Battle Animations #4',		-- 17
	'Battle Animations #5',		-- 18
	'Battle Animations #6',		-- 19
	'Battle Animations #7',		-- 20
	'Battle Animations #8',		-- 21

	'World of Balance',		-- 22
	'World of Ruin',		-- 23

	'Vehicles',				-- 24 .. chocobo, magitech, raft
	'Narshe Indoors',		-- 25 .. goes with sheet 31 used in voxelmaps 13-23
	'Narshe Cliff Background',	-- 26
	'Narshe Mines',			-- 27 .. sheet 34
	'Narshe Animations',	-- 28 .. sheet 35: narshe town steam, gears, windmill

	'Characters #1',		-- 29 \_ sheets: Characters #1-8
	'Characters #2',		-- 30 /

	'Monsters #1',		-- 31
	'Monsters #2',		-- 32
	'Monsters #3',		-- 33
	'Monsters #4',		-- 34
	'Monsters #5',		-- 35
	'Monsters #6',		-- 36
	'Monsters #7',		-- 37
	'Monsters #8',		-- 38
	'Monsters #9',		-- 39
	'Monsters #10',		-- 40
	'Monsters #11',		-- 41
	'Monsters #12',		-- 42
	'Monsters #13',		-- 43
	'Monsters #14',		-- 44
	'Monsters #15',		-- 45
	'Monsters #16',		-- 46
	'Monsters #17',		-- 47
	'Monsters #18',		-- 48
	'Monsters #19',		-- 49
	'Monsters #20',		-- 50
	'Monsters #21',		-- 51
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
