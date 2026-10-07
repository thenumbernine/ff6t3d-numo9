--[[
index is 1+ vanilla map index
keys: sheets = per-ff6-layer which tile sheet to use
	value = table of tables, should be in render order
		each with...
		layer = vanilla layer (1-2)
		z = vanilla z (0-1)
		sheet = sheet blob #
		tilemap = tilemap blob #
--]]
return {
	{
		layerTilemaps={
			{tilemap=0, tilemapOfsX=0, tilemapOfsY=0}
		},
		size={256, 256},
		zAndLayers={
			{layer=1, sheetOffset=0, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=1, tilemapOfsX=0, tilemapOfsY=0}
		},
		size={256, 256},
		zAndLayers={
			{layer=1, sheetOffset=1, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=2, tilemapOfsX=0, tilemapOfsY=0}
		},
		size={128, 128},
		zAndLayers={
			{layer=1, sheetOffset=2, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=0, tilemapOfsY=0}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=3, z=0},
			{layer=1, sheetOffset=4, z=0},
			{layer=2, sheetOffset=5, z=1},
			{layer=1, sheetOffset=6, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=16, tilemapOfsY=0}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=3, z=0},
			{layer=1, sheetOffset=4, z=0},
			{layer=2, sheetOffset=5, z=1},
			{layer=1, sheetOffset=6, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=32, tilemapOfsY=0}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=3, z=0},
			{layer=1, sheetOffset=4, z=0},
			{layer=2, sheetOffset=5, z=1},
			{layer=1, sheetOffset=6, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=4, tilemapOfsX=32, tilemapOfsY=0}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=7, z=0},
			{layer=1, sheetOffset=8, z=0},
			{layer=2, sheetOffset=9, z=1},
			{layer=1, sheetOffset=10, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=5, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=5, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=11, z=0},
			{layer=1, sheetOffset=11, z=0},
			{layer=2, sheetOffset=12, z=1},
			{layer=1, sheetOffset=12, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=11, z=0},
			{layer=1, sheetOffset=11, z=0},
			{layer=2, sheetOffset=12, z=1},
			{layer=1, sheetOffset=12, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=48, tilemapOfsY=0}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=3, z=0},
			{layer=1, sheetOffset=4, z=0},
			{layer=2, sheetOffset=5, z=1},
			{layer=1, sheetOffset=6, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=64, tilemapOfsY=0},
			{tilemap=4, tilemapOfsX=96, tilemapOfsY=0}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=7, z=0},
			{layer=1, sheetOffset=8, z=0},
			{layer=2, sheetOffset=9, z=1},
			{layer=1, sheetOffset=10, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=7, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=7, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 32},
		zAndLayers={
			{layer=2, sheetOffset=7, z=0},
			{layer=1, sheetOffset=8, z=0},
			{layer=2, sheetOffset=9, z=1},
			{layer=1, sheetOffset=10, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=5, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=5, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=13, z=0},
			{layer=1, sheetOffset=13, z=0},
			{layer=2, sheetOffset=14, z=1},
			{layer=1, sheetOffset=14, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=15, z=0},
			{layer=1, sheetOffset=15, z=0},
			{layer=2, sheetOffset=16, z=1},
			{layer=1, sheetOffset=16, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=64, tilemapOfsY=0},
			{tilemap=3, tilemapOfsX=80, tilemapOfsY=0}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=17, z=0},
			{layer=1, sheetOffset=18, z=0},
			{layer=2, sheetOffset=19, z=1},
			{layer=1, sheetOffset=20, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=96, tilemapOfsY=0},
			{tilemap=3, tilemapOfsX=112, tilemapOfsY=0}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=17, z=0},
			{layer=1, sheetOffset=18, z=0},
			{layer=2, sheetOffset=19, z=1},
			{layer=1, sheetOffset=20, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=7, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=7, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={64, 32},
		zAndLayers={
			{layer=2, sheetOffset=7, z=0},
			{layer=1, sheetOffset=8, z=0},
			{layer=2, sheetOffset=9, z=1},
			{layer=1, sheetOffset=10, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=160, tilemapOfsY=0},
			{tilemap=4, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=25, z=0},
			{layer=1, sheetOffset=26, z=0},
			{layer=2, sheetOffset=27, z=1},
			{layer=1, sheetOffset=28, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=5, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=5, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=29, z=0},
			{layer=1, sheetOffset=30, z=0},
			{layer=2, sheetOffset=31, z=1},
			{layer=1, sheetOffset=32, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=5, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=5, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=29, z=0},
			{layer=1, sheetOffset=33, z=0},
			{layer=2, sheetOffset=31, z=1},
			{layer=1, sheetOffset=34, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=5, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=5, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=29, z=0},
			{layer=1, sheetOffset=33, z=0},
			{layer=2, sheetOffset=31, z=1},
			{layer=1, sheetOffset=34, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=5, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=5, tilemapOfsX=192, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=26, z=0},
			{layer=1, sheetOffset=26, z=0},
			{layer=2, sheetOffset=28, z=1},
			{layer=1, sheetOffset=28, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=224, tilemapOfsY=0},
			{tilemap=4, tilemapOfsX=0, tilemapOfsY=32}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=35, z=0},
			{layer=1, sheetOffset=36, z=0},
			{layer=2, sheetOffset=37, z=1},
			{layer=1, sheetOffset=38, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=9, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=9, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=9, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=9, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=5, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=5, tilemapOfsX=64, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=39, z=0},
			{layer=1, sheetOffset=40, z=0},
			{layer=2, sheetOffset=41, z=1},
			{layer=1, sheetOffset=42, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=5, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=5, tilemapOfsX=192, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=39, z=0},
			{layer=1, sheetOffset=40, z=0},
			{layer=2, sheetOffset=41, z=1},
			{layer=1, sheetOffset=42, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=10, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=10, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=26, z=0},
			{layer=1, sheetOffset=26, z=0},
			{layer=2, sheetOffset=28, z=1},
			{layer=1, sheetOffset=28, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=32, tilemapOfsY=32},
			{tilemap=4, tilemapOfsX=64, tilemapOfsY=32}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=35, z=0},
			{layer=1, sheetOffset=36, z=0},
			{layer=2, sheetOffset=37, z=1},
			{layer=1, sheetOffset=38, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=9, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=9, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=43, z=0},
			{layer=1, sheetOffset=44, z=0},
			{layer=2, sheetOffset=45, z=1},
			{layer=1, sheetOffset=46, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=9, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=9, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=47, z=0},
			{layer=1, sheetOffset=48, z=0},
			{layer=2, sheetOffset=49, z=1},
			{layer=1, sheetOffset=50, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=11, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=43, z=0},
			{layer=1, sheetOffset=44, z=0},
			{layer=2, sheetOffset=45, z=1},
			{layer=1, sheetOffset=46, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=10, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=10, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=29, z=0},
			{layer=1, sheetOffset=30, z=0},
			{layer=2, sheetOffset=31, z=1},
			{layer=1, sheetOffset=32, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=11, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=43, z=0},
			{layer=1, sheetOffset=44, z=0},
			{layer=2, sheetOffset=45, z=1},
			{layer=1, sheetOffset=46, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=11, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=43, z=0},
			{layer=1, sheetOffset=44, z=0},
			{layer=2, sheetOffset=45, z=1},
			{layer=1, sheetOffset=46, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=11, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=51, z=0},
			{layer=1, sheetOffset=52, z=0},
			{layer=2, sheetOffset=53, z=1},
			{layer=1, sheetOffset=54, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=12, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=12, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=43, z=0},
			{layer=1, sheetOffset=44, z=0},
			{layer=2, sheetOffset=45, z=1},
			{layer=1, sheetOffset=46, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=12, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=12, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=47, z=0},
			{layer=1, sheetOffset=48, z=0},
			{layer=2, sheetOffset=49, z=1},
			{layer=1, sheetOffset=50, z=1}
		}
	},
	{
		layerTilemaps={},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=55, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=56, z=1}
		}
	},
	{
		layerTilemaps={},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=55, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=56, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=10, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=10, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=57, z=0},
			{layer=1, sheetOffset=58, z=0},
			{layer=2, sheetOffset=59, z=1},
			{layer=1, sheetOffset=60, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=12, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=12, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=43, z=0},
			{layer=1, sheetOffset=44, z=0},
			{layer=2, sheetOffset=45, z=1},
			{layer=1, sheetOffset=46, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=12, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=12, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=47, z=0},
			{layer=1, sheetOffset=48, z=0},
			{layer=2, sheetOffset=49, z=1},
			{layer=1, sheetOffset=50, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=13, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=13, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=43, z=0},
			{layer=1, sheetOffset=44, z=0},
			{layer=2, sheetOffset=45, z=1},
			{layer=1, sheetOffset=46, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=13, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=13, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=47, z=0},
			{layer=1, sheetOffset=48, z=0},
			{layer=2, sheetOffset=49, z=1},
			{layer=1, sheetOffset=50, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=13, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=13, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=47, z=0},
			{layer=1, sheetOffset=48, z=0},
			{layer=2, sheetOffset=49, z=1},
			{layer=1, sheetOffset=50, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=10, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=10, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=43, z=0},
			{layer=1, sheetOffset=44, z=0},
			{layer=2, sheetOffset=45, z=1},
			{layer=1, sheetOffset=46, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=7, tilemapOfsX=0, tilemapOfsY=32},
			{tilemap=7, tilemapOfsX=64, tilemapOfsY=32}
		},
		size={64, 32},
		zAndLayers={
			{layer=2, sheetOffset=61, z=0},
			{layer=1, sheetOffset=61, z=0},
			{layer=2, sheetOffset=62, z=1},
			{layer=1, sheetOffset=62, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=10, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=10, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=61, z=0},
			{layer=1, sheetOffset=61, z=0},
			{layer=2, sheetOffset=62, z=1},
			{layer=1, sheetOffset=62, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=96, tilemapOfsY=32}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=63, z=0},
			{layer=1, sheetOffset=63, z=0},
			{layer=2, sheetOffset=64, z=1},
			{layer=1, sheetOffset=64, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=13, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=13, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=65, z=0},
			{layer=1, sheetOffset=66, z=0},
			{layer=2, sheetOffset=67, z=1},
			{layer=1, sheetOffset=68, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=14, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=14, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=65, z=0},
			{layer=1, sheetOffset=66, z=0},
			{layer=2, sheetOffset=67, z=1},
			{layer=1, sheetOffset=68, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=14, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=14, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=65, z=0},
			{layer=1, sheetOffset=66, z=0},
			{layer=2, sheetOffset=67, z=1},
			{layer=1, sheetOffset=68, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=14, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=14, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=65, z=0},
			{layer=1, sheetOffset=66, z=0},
			{layer=2, sheetOffset=67, z=1},
			{layer=1, sheetOffset=68, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=14, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=14, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=69, z=0},
			{layer=1, sheetOffset=70, z=0},
			{layer=2, sheetOffset=71, z=1},
			{layer=1, sheetOffset=72, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=73, z=0},
			{layer=1, sheetOffset=74, z=0},
			{layer=2, sheetOffset=75, z=1},
			{layer=1, sheetOffset=76, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=73, z=0},
			{layer=1, sheetOffset=74, z=0},
			{layer=2, sheetOffset=75, z=1},
			{layer=1, sheetOffset=76, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=73, z=0},
			{layer=1, sheetOffset=74, z=0},
			{layer=2, sheetOffset=75, z=1},
			{layer=1, sheetOffset=76, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=73, z=0},
			{layer=1, sheetOffset=74, z=0},
			{layer=2, sheetOffset=75, z=1},
			{layer=1, sheetOffset=76, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=16, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=16, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=73, z=0},
			{layer=1, sheetOffset=74, z=0},
			{layer=2, sheetOffset=75, z=1},
			{layer=1, sheetOffset=76, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=7, tilemapOfsX=128, tilemapOfsY=32},
			{tilemap=7, tilemapOfsX=192, tilemapOfsY=32}
		},
		size={64, 32},
		zAndLayers={
			{layer=2, sheetOffset=77, z=0},
			{layer=1, sheetOffset=78, z=0},
			{layer=2, sheetOffset=79, z=1},
			{layer=1, sheetOffset=80, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=10, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=10, tilemapOfsX=192, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=81, z=0},
			{layer=1, sheetOffset=44, z=0},
			{layer=2, sheetOffset=82, z=1},
			{layer=1, sheetOffset=46, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=10, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=10, tilemapOfsX=64, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=81, z=0},
			{layer=1, sheetOffset=44, z=0},
			{layer=2, sheetOffset=82, z=1},
			{layer=1, sheetOffset=46, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=10, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=10, tilemapOfsX=192, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=83, z=0},
			{layer=1, sheetOffset=52, z=0},
			{layer=2, sheetOffset=84, z=1},
			{layer=1, sheetOffset=54, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=17, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=85, z=0},
			{layer=1, sheetOffset=86, z=0},
			{layer=2, sheetOffset=87, z=1},
			{layer=1, sheetOffset=88, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=17, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=81, z=0},
			{layer=1, sheetOffset=44, z=0},
			{layer=2, sheetOffset=82, z=1},
			{layer=1, sheetOffset=46, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=17, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=83, z=0},
			{layer=1, sheetOffset=52, z=0},
			{layer=2, sheetOffset=84, z=1},
			{layer=1, sheetOffset=54, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=17, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=57, z=0},
			{layer=1, sheetOffset=58, z=0},
			{layer=2, sheetOffset=59, z=1},
			{layer=1, sheetOffset=60, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=17, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=57, z=0},
			{layer=1, sheetOffset=58, z=0},
			{layer=2, sheetOffset=59, z=1},
			{layer=1, sheetOffset=60, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=16, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=16, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=16, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=16, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=16, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=16, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=18, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=18, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=18, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=18, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=17, tilemapOfsX=192, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=17, tilemapOfsX=64, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=17, tilemapOfsX=192, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=19, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=18, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=18, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=18, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=18, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=19, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=19, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=89, z=0},
			{layer=1, sheetOffset=90, z=0},
			{layer=2, sheetOffset=91, z=1},
			{layer=1, sheetOffset=92, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=20, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=20, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=73, z=0},
			{layer=1, sheetOffset=74, z=0},
			{layer=2, sheetOffset=75, z=1},
			{layer=1, sheetOffset=76, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=19, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=83, z=0},
			{layer=1, sheetOffset=52, z=0},
			{layer=2, sheetOffset=84, z=1},
			{layer=1, sheetOffset=54, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=3, tilemapOfsX=144, tilemapOfsY=0}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=93, z=0},
			{layer=1, sheetOffset=94, z=0},
			{layer=2, sheetOffset=95, z=1},
			{layer=1, sheetOffset=96, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=20, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=20, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=43, z=0},
			{layer=1, sheetOffset=44, z=0},
			{layer=2, sheetOffset=45, z=1},
			{layer=1, sheetOffset=46, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=160, tilemapOfsY=0},
			{tilemap=3, tilemapOfsX=176, tilemapOfsY=0}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=97, z=0},
			{layer=1, sheetOffset=98, z=0},
			{layer=2, sheetOffset=99, z=1},
			{layer=1, sheetOffset=100, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=20, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=20, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=19, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=101, z=0},
			{layer=1, sheetOffset=102, z=0},
			{layer=2, sheetOffset=103, z=1},
			{layer=1, sheetOffset=104, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=19, tilemapOfsX=192, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=105, z=0},
			{layer=1, sheetOffset=106, z=0},
			{layer=2, sheetOffset=107, z=1},
			{layer=1, sheetOffset=108, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=19, tilemapOfsX=64, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=105, z=0},
			{layer=1, sheetOffset=106, z=0},
			{layer=2, sheetOffset=107, z=1},
			{layer=1, sheetOffset=108, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=19, tilemapOfsX=192, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=109, z=0},
			{layer=1, sheetOffset=110, z=0},
			{layer=2, sheetOffset=111, z=1},
			{layer=1, sheetOffset=112, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=21, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=21, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=105, z=0},
			{layer=1, sheetOffset=106, z=0},
			{layer=2, sheetOffset=107, z=1},
			{layer=1, sheetOffset=108, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=21, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=21, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=113, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=114, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=21, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=21, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=105, z=0},
			{layer=1, sheetOffset=106, z=0},
			{layer=2, sheetOffset=107, z=1},
			{layer=1, sheetOffset=108, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=21, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=21, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=105, z=0},
			{layer=1, sheetOffset=106, z=0},
			{layer=2, sheetOffset=107, z=1},
			{layer=1, sheetOffset=108, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=21, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=21, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=113, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=114, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=20, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=20, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=21, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=21, tilemapOfsX=192, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=21, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=21, tilemapOfsX=64, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=21, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=21, tilemapOfsX=192, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=22, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=22, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=85, z=0},
			{layer=1, sheetOffset=86, z=0},
			{layer=2, sheetOffset=87, z=1},
			{layer=1, sheetOffset=88, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=22, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=22, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=115, z=0},
			{layer=1, sheetOffset=115, z=0},
			{layer=2, sheetOffset=116, z=1},
			{layer=1, sheetOffset=116, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=22, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=22, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=115, z=0},
			{layer=1, sheetOffset=115, z=0},
			{layer=2, sheetOffset=116, z=1},
			{layer=1, sheetOffset=116, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=23, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=23, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=115, z=0},
			{layer=1, sheetOffset=115, z=0},
			{layer=2, sheetOffset=116, z=1},
			{layer=1, sheetOffset=116, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=22, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=22, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=117, z=0},
			{layer=1, sheetOffset=117, z=0},
			{layer=2, sheetOffset=118, z=1},
			{layer=1, sheetOffset=118, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=23, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=23, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=119, z=0},
			{layer=1, sheetOffset=119, z=0},
			{layer=2, sheetOffset=120, z=1},
			{layer=1, sheetOffset=120, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=128, tilemapOfsY=32},
			{tilemap=4, tilemapOfsX=160, tilemapOfsY=32}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=121, z=0},
			{layer=1, sheetOffset=122, z=0},
			{layer=2, sheetOffset=123, z=1},
			{layer=1, sheetOffset=124, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=3, tilemapOfsX=208, tilemapOfsY=0}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=97, z=0},
			{layer=1, sheetOffset=98, z=0},
			{layer=2, sheetOffset=99, z=1},
			{layer=1, sheetOffset=100, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=23, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=23, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=22, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=22, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=125, z=0},
			{layer=1, sheetOffset=126, z=0},
			{layer=2, sheetOffset=127, z=1},
			{layer=1, sheetOffset=128, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=23, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=23, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=129, z=0},
			{layer=1, sheetOffset=130, z=0},
			{layer=2, sheetOffset=131, z=1},
			{layer=1, sheetOffset=132, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=22, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=22, tilemapOfsX=192, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=129, z=0},
			{layer=1, sheetOffset=130, z=0},
			{layer=2, sheetOffset=131, z=1},
			{layer=1, sheetOffset=132, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=22, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=22, tilemapOfsX=64, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=133, z=0},
			{layer=1, sheetOffset=134, z=0},
			{layer=2, sheetOffset=135, z=1},
			{layer=1, sheetOffset=136, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=22, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=22, tilemapOfsX=192, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=133, z=0},
			{layer=1, sheetOffset=134, z=0},
			{layer=2, sheetOffset=135, z=1},
			{layer=1, sheetOffset=136, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=224, tilemapOfsY=0},
			{tilemap=3, tilemapOfsX=240, tilemapOfsY=0}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=93, z=0},
			{layer=1, sheetOffset=94, z=0},
			{layer=2, sheetOffset=95, z=1},
			{layer=1, sheetOffset=96, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=24, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=24, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=65, z=0},
			{layer=1, sheetOffset=66, z=0},
			{layer=2, sheetOffset=67, z=1},
			{layer=1, sheetOffset=68, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=24, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=24, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=65, z=0},
			{layer=1, sheetOffset=66, z=0},
			{layer=2, sheetOffset=67, z=1},
			{layer=1, sheetOffset=68, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=24, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=24, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=133, z=0},
			{layer=1, sheetOffset=134, z=0},
			{layer=2, sheetOffset=135, z=1},
			{layer=1, sheetOffset=136, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=24, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=24, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=65, z=0},
			{layer=1, sheetOffset=66, z=0},
			{layer=2, sheetOffset=67, z=1},
			{layer=1, sheetOffset=68, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=0, tilemapOfsY=16},
			{tilemap=3, tilemapOfsX=16, tilemapOfsY=16}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=97, z=0},
			{layer=1, sheetOffset=98, z=0},
			{layer=2, sheetOffset=99, z=1},
			{layer=1, sheetOffset=100, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=25, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=25, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=192, tilemapOfsY=32},
			{tilemap=4, tilemapOfsX=224, tilemapOfsY=32}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=105, z=0},
			{layer=1, sheetOffset=106, z=0},
			{layer=2, sheetOffset=107, z=1},
			{layer=1, sheetOffset=108, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=26, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=26, tilemapOfsX=32, tilemapOfsY=0}
		},
		size={32, 16},
		zAndLayers={
			{layer=2, sheetOffset=137, z=0},
			{layer=1, sheetOffset=138, z=0},
			{layer=2, sheetOffset=139, z=1},
			{layer=1, sheetOffset=140, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=32, tilemapOfsY=16},
			{tilemap=3, tilemapOfsX=48, tilemapOfsY=16}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=97, z=0},
			{layer=1, sheetOffset=98, z=0},
			{layer=2, sheetOffset=99, z=1},
			{layer=1, sheetOffset=100, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=26, tilemapOfsX=64, tilemapOfsY=0},
			{tilemap=26, tilemapOfsX=96, tilemapOfsY=0}
		},
		size={32, 16},
		zAndLayers={
			{layer=2, sheetOffset=137, z=0},
			{layer=1, sheetOffset=138, z=0},
			{layer=2, sheetOffset=139, z=1},
			{layer=1, sheetOffset=140, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=26, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=26, tilemapOfsX=160, tilemapOfsY=0}
		},
		size={32, 16},
		zAndLayers={
			{layer=2, sheetOffset=137, z=0},
			{layer=1, sheetOffset=138, z=0},
			{layer=2, sheetOffset=139, z=1},
			{layer=1, sheetOffset=140, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=64, tilemapOfsY=16},
			{tilemap=3, tilemapOfsX=80, tilemapOfsY=16}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=137, z=0},
			{layer=1, sheetOffset=138, z=0},
			{layer=2, sheetOffset=139, z=1},
			{layer=1, sheetOffset=140, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=26, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=26, tilemapOfsX=224, tilemapOfsY=0}
		},
		size={32, 16},
		zAndLayers={
			{layer=2, sheetOffset=137, z=0},
			{layer=1, sheetOffset=138, z=0},
			{layer=2, sheetOffset=139, z=1},
			{layer=1, sheetOffset=140, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=24, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=24, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=141, z=0},
			{layer=1, sheetOffset=142, z=0},
			{layer=2, sheetOffset=143, z=1},
			{layer=1, sheetOffset=144, z=1}
		}
	},
	{
		layerTilemaps={
			[2]={tilemap=26, tilemapOfsX=0, tilemapOfsY=16}
		},
		size={32, 16},
		zAndLayers={
			{layer=2, sheetOffset=145, z=0},
			{layer=1, sheetOffset=146, z=0},
			{layer=2, sheetOffset=147, z=1},
			{layer=1, sheetOffset=148, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=27, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=27, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 16},
		zAndLayers={
			{layer=2, sheetOffset=145, z=0},
			{layer=1, sheetOffset=146, z=0},
			{layer=2, sheetOffset=147, z=1},
			{layer=1, sheetOffset=148, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=27, tilemapOfsX=0, tilemapOfsY=16},
			{tilemap=27, tilemapOfsX=128, tilemapOfsY=16}
		},
		size={128, 16},
		zAndLayers={
			{layer=2, sheetOffset=145, z=0},
			{layer=1, sheetOffset=146, z=0},
			{layer=2, sheetOffset=147, z=1},
			{layer=1, sheetOffset=148, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=27, tilemapOfsX=0, tilemapOfsY=32},
			{tilemap=27, tilemapOfsX=128, tilemapOfsY=32}
		},
		size={128, 16},
		zAndLayers={
			{layer=2, sheetOffset=145, z=0},
			{layer=1, sheetOffset=146, z=0},
			{layer=2, sheetOffset=147, z=1},
			{layer=1, sheetOffset=148, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=27, tilemapOfsX=0, tilemapOfsY=48},
			{tilemap=27, tilemapOfsX=128, tilemapOfsY=48}
		},
		size={128, 16},
		zAndLayers={
			{layer=2, sheetOffset=145, z=0},
			{layer=1, sheetOffset=146, z=0},
			{layer=2, sheetOffset=147, z=1},
			{layer=1, sheetOffset=148, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=27, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=27, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 16},
		zAndLayers={
			{layer=2, sheetOffset=145, z=0},
			{layer=1, sheetOffset=146, z=0},
			{layer=2, sheetOffset=147, z=1},
			{layer=1, sheetOffset=148, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=27, tilemapOfsX=0, tilemapOfsY=80},
			{tilemap=27, tilemapOfsX=128, tilemapOfsY=80}
		},
		size={128, 16},
		zAndLayers={
			{layer=2, sheetOffset=145, z=0},
			{layer=1, sheetOffset=146, z=0},
			{layer=2, sheetOffset=147, z=1},
			{layer=1, sheetOffset=148, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=26, tilemapOfsX=32, tilemapOfsY=16},
			{tilemap=26, tilemapOfsX=64, tilemapOfsY=16}
		},
		size={32, 16},
		zAndLayers={
			{layer=2, sheetOffset=3, z=0},
			{layer=1, sheetOffset=4, z=0},
			{layer=2, sheetOffset=5, z=1},
			{layer=1, sheetOffset=6, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=26, tilemapOfsX=96, tilemapOfsY=16},
			{tilemap=26, tilemapOfsX=128, tilemapOfsY=16}
		},
		size={32, 16},
		zAndLayers={
			{layer=2, sheetOffset=3, z=0},
			{layer=1, sheetOffset=4, z=0},
			{layer=2, sheetOffset=5, z=1},
			{layer=1, sheetOffset=6, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=26, tilemapOfsX=160, tilemapOfsY=16},
			{tilemap=26, tilemapOfsX=192, tilemapOfsY=16}
		},
		size={32, 16},
		zAndLayers={
			{layer=2, sheetOffset=3, z=0},
			{layer=1, sheetOffset=4, z=0},
			{layer=2, sheetOffset=5, z=1},
			{layer=1, sheetOffset=6, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=26, tilemapOfsX=224, tilemapOfsY=16},
			{tilemap=26, tilemapOfsX=0, tilemapOfsY=32}
		},
		size={32, 16},
		zAndLayers={
			{layer=2, sheetOffset=3, z=0},
			{layer=1, sheetOffset=4, z=0},
			{layer=2, sheetOffset=5, z=1},
			{layer=1, sheetOffset=6, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=28, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=28, tilemapOfsX=32, tilemapOfsY=0}
		},
		size={32, 64},
		zAndLayers={
			{layer=2, sheetOffset=97, z=0},
			{layer=1, sheetOffset=98, z=0},
			{layer=2, sheetOffset=99, z=1},
			{layer=1, sheetOffset=100, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=26, tilemapOfsX=32, tilemapOfsY=32},
			{tilemap=26, tilemapOfsX=64, tilemapOfsY=32}
		},
		size={32, 16},
		zAndLayers={
			{layer=2, sheetOffset=3, z=0},
			{layer=1, sheetOffset=4, z=0},
			{layer=2, sheetOffset=5, z=1},
			{layer=1, sheetOffset=6, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=24, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=24, tilemapOfsX=192, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=149, z=0},
			{layer=1, sheetOffset=149, z=0},
			{layer=2, sheetOffset=150, z=1},
			{layer=1, sheetOffset=150, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=26, tilemapOfsX=96, tilemapOfsY=32},
			{tilemap=26, tilemapOfsX=128, tilemapOfsY=32}
		},
		size={32, 16},
		zAndLayers={
			{layer=2, sheetOffset=3, z=0},
			{layer=1, sheetOffset=4, z=0},
			{layer=2, sheetOffset=5, z=1},
			{layer=1, sheetOffset=6, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=96, tilemapOfsY=16},
			{tilemap=3, tilemapOfsX=112, tilemapOfsY=16}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=3, z=0},
			{layer=1, sheetOffset=4, z=0},
			{layer=2, sheetOffset=5, z=1},
			{layer=1, sheetOffset=6, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=4, tilemapOfsX=32, tilemapOfsY=64}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=3, z=0},
			{layer=1, sheetOffset=4, z=0},
			{layer=2, sheetOffset=5, z=1},
			{layer=1, sheetOffset=6, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=25, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=25, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=149, z=0},
			{layer=1, sheetOffset=149, z=0},
			{layer=2, sheetOffset=150, z=1},
			{layer=1, sheetOffset=150, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=128, tilemapOfsY=16},
			{tilemap=3, tilemapOfsX=144, tilemapOfsY=16}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=151, z=0},
			{layer=1, sheetOffset=151, z=0},
			{layer=2, sheetOffset=152, z=1},
			{layer=1, sheetOffset=152, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=4, tilemapOfsX=96, tilemapOfsY=64}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=141, z=0},
			{layer=1, sheetOffset=142, z=0},
			{layer=2, sheetOffset=143, z=1},
			{layer=1, sheetOffset=144, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=28, tilemapOfsX=64, tilemapOfsY=0},
			{tilemap=28, tilemapOfsX=96, tilemapOfsY=0}
		},
		size={32, 64},
		zAndLayers={
			{layer=2, sheetOffset=17, z=0},
			{layer=1, sheetOffset=18, z=0},
			{layer=2, sheetOffset=19, z=1},
			{layer=1, sheetOffset=20, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=4, tilemapOfsX=160, tilemapOfsY=64}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=17, z=0},
			{layer=1, sheetOffset=18, z=0},
			{layer=2, sheetOffset=19, z=1},
			{layer=1, sheetOffset=20, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=160, tilemapOfsY=16},
			{tilemap=3, tilemapOfsX=176, tilemapOfsY=16}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=153, z=0},
			{layer=1, sheetOffset=154, z=0},
			{layer=2, sheetOffset=155, z=1},
			{layer=1, sheetOffset=156, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=25, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=25, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=25, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=25, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=24, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=24, tilemapOfsX=64, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=24, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=24, tilemapOfsX=192, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=29, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=29, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=29, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=29, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=192, tilemapOfsY=16},
			{tilemap=3, tilemapOfsX=208, tilemapOfsY=16}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=157, z=0},
			{layer=1, sheetOffset=158, z=0},
			{layer=2, sheetOffset=159, z=1},
			{layer=1, sheetOffset=160, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=192, tilemapOfsY=64},
			{tilemap=4, tilemapOfsX=224, tilemapOfsY=64}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=113, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=114, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=0, tilemapOfsY=96},
			{tilemap=4, tilemapOfsX=32, tilemapOfsY=96}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=119, z=0},
			{layer=1, sheetOffset=119, z=0},
			{layer=2, sheetOffset=120, z=1},
			{layer=1, sheetOffset=120, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=28, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=28, tilemapOfsX=160, tilemapOfsY=0}
		},
		size={32, 64},
		zAndLayers={
			{layer=2, sheetOffset=57, z=0},
			{layer=1, sheetOffset=58, z=0},
			{layer=2, sheetOffset=59, z=1},
			{layer=1, sheetOffset=60, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=224, tilemapOfsY=16},
			{tilemap=3, tilemapOfsX=240, tilemapOfsY=16}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=161, z=0},
			{layer=1, sheetOffset=162, z=0},
			{layer=2, sheetOffset=163, z=1},
			{layer=1, sheetOffset=164, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=29, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=29, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=29, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=29, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=30, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=30, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=26, tilemapOfsX=160, tilemapOfsY=32},
			{tilemap=26, tilemapOfsX=192, tilemapOfsY=32}
		},
		size={32, 16},
		zAndLayers={
			{layer=2, sheetOffset=137, z=0},
			{layer=1, sheetOffset=138, z=0},
			{layer=2, sheetOffset=139, z=1},
			{layer=1, sheetOffset=140, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=29, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=29, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=83, z=0},
			{layer=1, sheetOffset=52, z=0},
			{layer=2, sheetOffset=84, z=1},
			{layer=1, sheetOffset=54, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=7, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=7, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 32},
		zAndLayers={
			{layer=2, sheetOffset=105, z=0},
			{layer=1, sheetOffset=106, z=0},
			{layer=2, sheetOffset=107, z=1},
			{layer=1, sheetOffset=108, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=0, tilemapOfsY=32},
			{tilemap=3, tilemapOfsX=16, tilemapOfsY=32}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=165, z=0},
			{layer=1, sheetOffset=166, z=0},
			{layer=2, sheetOffset=167, z=1},
			{layer=1, sheetOffset=168, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=28, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=28, tilemapOfsX=224, tilemapOfsY=0}
		},
		size={32, 64},
		zAndLayers={
			{layer=2, sheetOffset=169, z=0},
			{layer=1, sheetOffset=170, z=0},
			{layer=2, sheetOffset=171, z=1},
			{layer=1, sheetOffset=172, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=29, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=29, tilemapOfsX=192, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=113, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=114, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=29, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=29, tilemapOfsX=64, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=113, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=114, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=64, tilemapOfsY=96},
			{tilemap=4, tilemapOfsX=96, tilemapOfsY=96}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=105, z=0},
			{layer=1, sheetOffset=106, z=0},
			{layer=2, sheetOffset=107, z=1},
			{layer=1, sheetOffset=108, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=29, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=29, tilemapOfsX=192, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=173, z=0},
			{layer=1, sheetOffset=174, z=0},
			{layer=2, sheetOffset=175, z=1},
			{layer=1, sheetOffset=176, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=30, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=30, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=149, z=0},
			{layer=1, sheetOffset=149, z=0},
			{layer=2, sheetOffset=150, z=1},
			{layer=1, sheetOffset=150, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=128, tilemapOfsY=96},
			{tilemap=4, tilemapOfsX=160, tilemapOfsY=96}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=17, z=0},
			{layer=1, sheetOffset=18, z=0},
			{layer=2, sheetOffset=19, z=1},
			{layer=1, sheetOffset=20, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=32, tilemapOfsY=32},
			{tilemap=3, tilemapOfsX=48, tilemapOfsY=32}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=97, z=0},
			{layer=1, sheetOffset=98, z=0},
			{layer=2, sheetOffset=99, z=1},
			{layer=1, sheetOffset=100, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=30, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=30, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=89, z=0},
			{layer=1, sheetOffset=90, z=0},
			{layer=2, sheetOffset=91, z=1},
			{layer=1, sheetOffset=92, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=192, tilemapOfsY=96},
			{tilemap=4, tilemapOfsX=224, tilemapOfsY=96}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=93, z=0},
			{layer=1, sheetOffset=94, z=0},
			{layer=2, sheetOffset=95, z=1},
			{layer=1, sheetOffset=96, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=4, tilemapOfsX=32, tilemapOfsY=128}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=17, z=0},
			{layer=1, sheetOffset=18, z=0},
			{layer=2, sheetOffset=19, z=1},
			{layer=1, sheetOffset=20, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=64, tilemapOfsY=128},
			{tilemap=4, tilemapOfsX=96, tilemapOfsY=128}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=17, z=0},
			{layer=1, sheetOffset=18, z=0},
			{layer=2, sheetOffset=19, z=1},
			{layer=1, sheetOffset=20, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=30, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=30, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=119, z=0},
			{layer=1, sheetOffset=119, z=0},
			{layer=2, sheetOffset=120, z=1},
			{layer=1, sheetOffset=120, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=31, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=31, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=31, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=31, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=31, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=31, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=31, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=31, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=31, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=31, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=177, z=0},
			{layer=1, sheetOffset=178, z=0},
			{layer=2, sheetOffset=179, z=1},
			{layer=1, sheetOffset=180, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=31, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=31, tilemapOfsX=192, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=31, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=31, tilemapOfsX=64, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=28, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=28, tilemapOfsX=32, tilemapOfsY=64}
		},
		size={32, 64},
		zAndLayers={
			{layer=2, sheetOffset=181, z=0},
			{layer=1, sheetOffset=182, z=0},
			{layer=2, sheetOffset=183, z=1},
			{layer=1, sheetOffset=184, z=1}
		}
	},
	{
		layerTilemaps={},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=55, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=56, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=32, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=32, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=32, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=32, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=32, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=32, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=32, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=32, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=33, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=33, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=33, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=33, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=33, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=33, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=33, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=33, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=34, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=34, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=34, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=34, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=31, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=31, tilemapOfsX=192, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=133, z=0},
			{layer=1, sheetOffset=134, z=0},
			{layer=2, sheetOffset=135, z=1},
			{layer=1, sheetOffset=136, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=4, tilemapOfsX=160, tilemapOfsY=128}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=35, z=0},
			{layer=1, sheetOffset=36, z=0},
			{layer=2, sheetOffset=37, z=1},
			{layer=1, sheetOffset=38, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=35, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=35, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=113, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=114, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=192, tilemapOfsY=128},
			{tilemap=4, tilemapOfsX=224, tilemapOfsY=128}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=113, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=114, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=7, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=7, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 32},
		zAndLayers={
			{layer=2, sheetOffset=105, z=0},
			{layer=1, sheetOffset=106, z=0},
			{layer=2, sheetOffset=107, z=1},
			{layer=1, sheetOffset=108, z=1}
		}
	},
	{
		layerTilemaps={
			[2]={tilemap=4, tilemapOfsX=0, tilemapOfsY=160}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=7, z=0},
			{layer=1, sheetOffset=8, z=0},
			{layer=2, sheetOffset=9, z=1},
			{layer=1, sheetOffset=10, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=26, tilemapOfsX=224, tilemapOfsY=32},
			{tilemap=26, tilemapOfsX=0, tilemapOfsY=48}
		},
		size={32, 16},
		zAndLayers={
			{layer=2, sheetOffset=137, z=0},
			{layer=1, sheetOffset=138, z=0},
			{layer=2, sheetOffset=139, z=1},
			{layer=1, sheetOffset=140, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=35, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=35, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=97, z=0},
			{layer=1, sheetOffset=98, z=0},
			{layer=2, sheetOffset=99, z=1},
			{layer=1, sheetOffset=100, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=35, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=35, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=113, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=114, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=35, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=35, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=185, z=0},
			{layer=1, sheetOffset=185, z=0},
			{layer=2, sheetOffset=186, z=1},
			{layer=1, sheetOffset=186, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=64, tilemapOfsY=32},
			{tilemap=3, tilemapOfsX=80, tilemapOfsY=32}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=93, z=0},
			{layer=1, sheetOffset=94, z=0},
			{layer=2, sheetOffset=95, z=1},
			{layer=1, sheetOffset=96, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=35, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=35, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=187, z=0},
			{layer=1, sheetOffset=188, z=0},
			{layer=2, sheetOffset=189, z=1},
			{layer=1, sheetOffset=190, z=1}
		}
	},
	{
		layerTilemaps={},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=55, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=56, z=1}
		}
	},
	{
		layerTilemaps={},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=55, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=56, z=1}
		}
	},
	{
		layerTilemaps={},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=55, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=56, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=34, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=34, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=34, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=34, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=55, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=56, z=1}
		}
	},
	{
		layerTilemaps={},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=55, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=56, z=1}
		}
	},
	{
		layerTilemaps={},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=55, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=56, z=1}
		}
	},
	{
		layerTilemaps={},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=55, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=56, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=28, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=28, tilemapOfsX=96, tilemapOfsY=64}
		},
		size={32, 64},
		zAndLayers={
			{layer=2, sheetOffset=191, z=0},
			{layer=1, sheetOffset=192, z=0},
			{layer=2, sheetOffset=193, z=1},
			{layer=1, sheetOffset=194, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=36, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=36, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=195, z=0},
			{layer=1, sheetOffset=196, z=0},
			{layer=2, sheetOffset=197, z=1},
			{layer=1, sheetOffset=198, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=28, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=28, tilemapOfsX=160, tilemapOfsY=64}
		},
		size={32, 64},
		zAndLayers={
			{layer=2, sheetOffset=191, z=0},
			{layer=1, sheetOffset=192, z=0},
			{layer=2, sheetOffset=193, z=1},
			{layer=1, sheetOffset=194, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=28, tilemapOfsX=192, tilemapOfsY=64},
			{tilemap=28, tilemapOfsX=224, tilemapOfsY=64}
		},
		size={32, 64},
		zAndLayers={
			{layer=2, sheetOffset=199, z=0},
			{layer=1, sheetOffset=200, z=0},
			{layer=2, sheetOffset=201, z=1},
			{layer=1, sheetOffset=202, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=28, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=28, tilemapOfsX=32, tilemapOfsY=128}
		},
		size={32, 64},
		zAndLayers={
			{layer=2, sheetOffset=191, z=0},
			{layer=1, sheetOffset=192, z=0},
			{layer=2, sheetOffset=193, z=1},
			{layer=1, sheetOffset=194, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=37, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=37, tilemapOfsX=16, tilemapOfsY=0}
		},
		size={16, 32},
		zAndLayers={
			{layer=2, sheetOffset=203, z=0},
			{layer=1, sheetOffset=204, z=0},
			{layer=2, sheetOffset=205, z=1},
			{layer=1, sheetOffset=206, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=36, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=36, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=195, z=0},
			{layer=1, sheetOffset=196, z=0},
			{layer=2, sheetOffset=197, z=1},
			{layer=1, sheetOffset=198, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=36, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=36, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=195, z=0},
			{layer=1, sheetOffset=196, z=0},
			{layer=2, sheetOffset=197, z=1},
			{layer=1, sheetOffset=198, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=28, tilemapOfsX=64, tilemapOfsY=128},
			{tilemap=28, tilemapOfsX=96, tilemapOfsY=128}
		},
		size={32, 64},
		zAndLayers={
			{layer=2, sheetOffset=191, z=0},
			{layer=1, sheetOffset=192, z=0},
			{layer=2, sheetOffset=193, z=1},
			{layer=1, sheetOffset=194, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=35, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=35, tilemapOfsX=192, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=207, z=0},
			{layer=1, sheetOffset=208, z=0},
			{layer=2, sheetOffset=209, z=1},
			{layer=1, sheetOffset=210, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=35, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=35, tilemapOfsX=64, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=211, z=0},
			{layer=1, sheetOffset=212, z=0},
			{layer=2, sheetOffset=213, z=1},
			{layer=1, sheetOffset=214, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=35, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=35, tilemapOfsX=192, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=207, z=0},
			{layer=1, sheetOffset=208, z=0},
			{layer=2, sheetOffset=209, z=1},
			{layer=1, sheetOffset=210, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=32, tilemapOfsY=160},
			{tilemap=4, tilemapOfsX=64, tilemapOfsY=160}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=215, z=0},
			{layer=1, sheetOffset=216, z=0},
			{layer=2, sheetOffset=217, z=1},
			{layer=1, sheetOffset=218, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=38, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=38, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=211, z=0},
			{layer=1, sheetOffset=212, z=0},
			{layer=2, sheetOffset=213, z=1},
			{layer=1, sheetOffset=214, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=38, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=38, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=38, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=38, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=38, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=38, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=38, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=38, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=38, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=38, tilemapOfsX=192, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=36, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=36, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=219, z=0},
			{layer=1, sheetOffset=220, z=0},
			{layer=2, sheetOffset=221, z=1},
			{layer=1, sheetOffset=222, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=39, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=39, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=219, z=0},
			{layer=1, sheetOffset=220, z=0},
			{layer=2, sheetOffset=221, z=1},
			{layer=1, sheetOffset=222, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=39, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=39, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=219, z=0},
			{layer=1, sheetOffset=220, z=0},
			{layer=2, sheetOffset=221, z=1},
			{layer=1, sheetOffset=222, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=38, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=38, tilemapOfsX=64, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=223, z=0},
			{layer=1, sheetOffset=224, z=0},
			{layer=2, sheetOffset=225, z=1},
			{layer=1, sheetOffset=226, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=39, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=39, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=227, z=0},
			{layer=1, sheetOffset=228, z=0},
			{layer=2, sheetOffset=229, z=1},
			{layer=1, sheetOffset=230, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=39, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=39, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=231, z=0},
			{layer=1, sheetOffset=232, z=0},
			{layer=2, sheetOffset=233, z=1},
			{layer=1, sheetOffset=234, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=38, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=38, tilemapOfsX=192, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=235, z=0},
			{layer=1, sheetOffset=236, z=0},
			{layer=2, sheetOffset=237, z=1},
			{layer=1, sheetOffset=238, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=40, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=40, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=215, z=0},
			{layer=1, sheetOffset=216, z=0},
			{layer=2, sheetOffset=217, z=1},
			{layer=1, sheetOffset=218, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=96, tilemapOfsY=32},
			{tilemap=3, tilemapOfsX=112, tilemapOfsY=32}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=215, z=0},
			{layer=1, sheetOffset=216, z=0},
			{layer=2, sheetOffset=217, z=1},
			{layer=1, sheetOffset=218, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=128, tilemapOfsY=32},
			{tilemap=3, tilemapOfsX=144, tilemapOfsY=32}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=239, z=0},
			{layer=1, sheetOffset=240, z=0},
			{layer=2, sheetOffset=241, z=1},
			{layer=1, sheetOffset=242, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=160, tilemapOfsY=32},
			{tilemap=3, tilemapOfsX=176, tilemapOfsY=32}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=243, z=0},
			{layer=1, sheetOffset=244, z=0},
			{layer=2, sheetOffset=245, z=1},
			{layer=1, sheetOffset=246, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=41, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=41, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=247, z=0},
			{layer=1, sheetOffset=248, z=0},
			{layer=2, sheetOffset=249, z=1},
			{layer=1, sheetOffset=250, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=28, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=28, tilemapOfsX=160, tilemapOfsY=128}
		},
		size={32, 64},
		zAndLayers={
			{layer=2, sheetOffset=251, z=0},
			{layer=1, sheetOffset=252, z=0},
			{layer=2, sheetOffset=253, z=1},
			{layer=1, sheetOffset=254, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=41, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=41, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=251, z=0},
			{layer=1, sheetOffset=252, z=0},
			{layer=2, sheetOffset=253, z=1},
			{layer=1, sheetOffset=254, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=41, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=41, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=255, z=0},
			{layer=1, sheetOffset=256, z=0},
			{layer=2, sheetOffset=257, z=1},
			{layer=1, sheetOffset=258, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=41, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=41, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=259, z=0},
			{layer=1, sheetOffset=260, z=0},
			{layer=2, sheetOffset=261, z=1},
			{layer=1, sheetOffset=262, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=192, tilemapOfsY=32},
			{tilemap=3, tilemapOfsX=208, tilemapOfsY=32}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=263, z=0},
			{layer=1, sheetOffset=264, z=0},
			{layer=2, sheetOffset=265, z=1},
			{layer=1, sheetOffset=266, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=41, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=41, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=267, z=0},
			{layer=1, sheetOffset=268, z=0},
			{layer=2, sheetOffset=269, z=1},
			{layer=1, sheetOffset=270, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=41, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=41, tilemapOfsX=192, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=267, z=0},
			{layer=1, sheetOffset=268, z=0},
			{layer=2, sheetOffset=269, z=1},
			{layer=1, sheetOffset=270, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=41, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=41, tilemapOfsX=64, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=267, z=0},
			{layer=1, sheetOffset=268, z=0},
			{layer=2, sheetOffset=269, z=1},
			{layer=1, sheetOffset=270, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=41, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=41, tilemapOfsX=192, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=271, z=0},
			{layer=1, sheetOffset=272, z=0},
			{layer=2, sheetOffset=273, z=1},
			{layer=1, sheetOffset=274, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=42, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=42, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=267, z=0},
			{layer=1, sheetOffset=268, z=0},
			{layer=2, sheetOffset=269, z=1},
			{layer=1, sheetOffset=270, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=42, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=42, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=271, z=0},
			{layer=1, sheetOffset=272, z=0},
			{layer=2, sheetOffset=273, z=1},
			{layer=1, sheetOffset=274, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=42, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=42, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=271, z=0},
			{layer=1, sheetOffset=272, z=0},
			{layer=2, sheetOffset=273, z=1},
			{layer=1, sheetOffset=274, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=96, tilemapOfsY=160},
			{tilemap=4, tilemapOfsX=128, tilemapOfsY=160}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=267, z=0},
			{layer=1, sheetOffset=268, z=0},
			{layer=2, sheetOffset=269, z=1},
			{layer=1, sheetOffset=270, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=224, tilemapOfsY=32},
			{tilemap=3, tilemapOfsX=240, tilemapOfsY=32}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=275, z=0},
			{layer=1, sheetOffset=276, z=0},
			{layer=2, sheetOffset=277, z=1},
			{layer=1, sheetOffset=278, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=42, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=42, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=113, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=114, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=42, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=42, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=113, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=114, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=0, tilemapOfsY=48},
			{tilemap=3, tilemapOfsX=16, tilemapOfsY=48}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=113, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=114, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=42, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=42, tilemapOfsX=192, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=113, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=114, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=42, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=42, tilemapOfsX=64, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=113, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=114, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=42, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=42, tilemapOfsX=192, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=43, z=0},
			{layer=1, sheetOffset=44, z=0},
			{layer=2, sheetOffset=45, z=1},
			{layer=1, sheetOffset=46, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=43, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=43, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=43, z=0},
			{layer=1, sheetOffset=44, z=0},
			{layer=2, sheetOffset=45, z=1},
			{layer=1, sheetOffset=46, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=43, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=43, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=43, z=0},
			{layer=1, sheetOffset=44, z=0},
			{layer=2, sheetOffset=45, z=1},
			{layer=1, sheetOffset=46, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=160, tilemapOfsY=160},
			{tilemap=4, tilemapOfsX=192, tilemapOfsY=160}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=279, z=0},
			{layer=1, sheetOffset=280, z=0},
			{layer=2, sheetOffset=281, z=1},
			{layer=1, sheetOffset=282, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=43, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=43, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=133, z=0},
			{layer=1, sheetOffset=134, z=0},
			{layer=2, sheetOffset=135, z=1},
			{layer=1, sheetOffset=136, z=1}
		}
	},
	{
		layerTilemaps={},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=55, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=56, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=43, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=43, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=235, z=0},
			{layer=1, sheetOffset=236, z=0},
			{layer=2, sheetOffset=237, z=1},
			{layer=1, sheetOffset=238, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=43, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=43, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=40, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=40, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=40, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=40, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=40, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=40, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=231, z=0},
			{layer=1, sheetOffset=232, z=0},
			{layer=2, sheetOffset=233, z=1},
			{layer=1, sheetOffset=234, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=44, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=44, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=227, z=0},
			{layer=1, sheetOffset=228, z=0},
			{layer=2, sheetOffset=229, z=1},
			{layer=1, sheetOffset=230, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=43, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=43, tilemapOfsX=192, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=235, z=0},
			{layer=1, sheetOffset=236, z=0},
			{layer=2, sheetOffset=237, z=1},
			{layer=1, sheetOffset=238, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=43, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=43, tilemapOfsX=64, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=235, z=0},
			{layer=1, sheetOffset=236, z=0},
			{layer=2, sheetOffset=237, z=1},
			{layer=1, sheetOffset=238, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=43, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=43, tilemapOfsX=192, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=235, z=0},
			{layer=1, sheetOffset=236, z=0},
			{layer=2, sheetOffset=237, z=1},
			{layer=1, sheetOffset=238, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=45, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=45, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=251, z=0},
			{layer=1, sheetOffset=252, z=0},
			{layer=2, sheetOffset=253, z=1},
			{layer=1, sheetOffset=254, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=32, tilemapOfsY=48},
			{tilemap=3, tilemapOfsX=48, tilemapOfsY=48}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=97, z=0},
			{layer=1, sheetOffset=98, z=0},
			{layer=2, sheetOffset=99, z=1},
			{layer=1, sheetOffset=100, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=44, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=44, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=283, z=0},
			{layer=1, sheetOffset=284, z=0},
			{layer=2, sheetOffset=285, z=1},
			{layer=1, sheetOffset=286, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=44, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=44, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=283, z=0},
			{layer=1, sheetOffset=284, z=0},
			{layer=2, sheetOffset=285, z=1},
			{layer=1, sheetOffset=286, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=44, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=44, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=283, z=0},
			{layer=1, sheetOffset=284, z=0},
			{layer=2, sheetOffset=285, z=1},
			{layer=1, sheetOffset=286, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=224, tilemapOfsY=160},
			{tilemap=4, tilemapOfsX=0, tilemapOfsY=192}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=283, z=0},
			{layer=1, sheetOffset=284, z=0},
			{layer=2, sheetOffset=285, z=1},
			{layer=1, sheetOffset=286, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=45, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=45, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=173, z=0},
			{layer=1, sheetOffset=174, z=0},
			{layer=2, sheetOffset=175, z=1},
			{layer=1, sheetOffset=176, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=45, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=45, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=235, z=0},
			{layer=1, sheetOffset=236, z=0},
			{layer=2, sheetOffset=237, z=1},
			{layer=1, sheetOffset=238, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=46, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=46, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=231, z=0},
			{layer=1, sheetOffset=232, z=0},
			{layer=2, sheetOffset=233, z=1},
			{layer=1, sheetOffset=234, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=32, tilemapOfsY=192},
			{tilemap=4, tilemapOfsX=64, tilemapOfsY=192}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=279, z=0},
			{layer=1, sheetOffset=280, z=0},
			{layer=2, sheetOffset=281, z=1},
			{layer=1, sheetOffset=282, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=96, tilemapOfsY=192},
			{tilemap=4, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=279, z=0},
			{layer=1, sheetOffset=280, z=0},
			{layer=2, sheetOffset=281, z=1},
			{layer=1, sheetOffset=282, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=46, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=46, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=89, z=0},
			{layer=1, sheetOffset=90, z=0},
			{layer=2, sheetOffset=91, z=1},
			{layer=1, sheetOffset=92, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=46, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=46, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=89, z=0},
			{layer=1, sheetOffset=90, z=0},
			{layer=2, sheetOffset=91, z=1},
			{layer=1, sheetOffset=92, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=46, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=46, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=89, z=0},
			{layer=1, sheetOffset=90, z=0},
			{layer=2, sheetOffset=91, z=1},
			{layer=1, sheetOffset=92, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=47, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=47, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=89, z=0},
			{layer=1, sheetOffset=90, z=0},
			{layer=2, sheetOffset=91, z=1},
			{layer=1, sheetOffset=92, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=47, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=47, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=47, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=47, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=89, z=0},
			{layer=1, sheetOffset=90, z=0},
			{layer=2, sheetOffset=91, z=1},
			{layer=1, sheetOffset=92, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=45, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=45, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=275, z=0},
			{layer=1, sheetOffset=276, z=0},
			{layer=2, sheetOffset=277, z=1},
			{layer=1, sheetOffset=278, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=45, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=45, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=275, z=0},
			{layer=1, sheetOffset=276, z=0},
			{layer=2, sheetOffset=277, z=1},
			{layer=1, sheetOffset=278, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=45, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=45, tilemapOfsX=192, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=51, z=0},
			{layer=1, sheetOffset=52, z=0},
			{layer=2, sheetOffset=53, z=1},
			{layer=1, sheetOffset=54, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=45, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=45, tilemapOfsX=64, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=51, z=0},
			{layer=1, sheetOffset=52, z=0},
			{layer=2, sheetOffset=53, z=1},
			{layer=1, sheetOffset=54, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=45, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=45, tilemapOfsX=192, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=287, z=0},
			{layer=1, sheetOffset=287, z=0},
			{layer=2, sheetOffset=288, z=1},
			{layer=1, sheetOffset=288, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=64, tilemapOfsY=48},
			{tilemap=3, tilemapOfsX=80, tilemapOfsY=48}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=157, z=0},
			{layer=1, sheetOffset=158, z=0},
			{layer=2, sheetOffset=159, z=1},
			{layer=1, sheetOffset=160, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=160, tilemapOfsY=192},
			{tilemap=4, tilemapOfsX=192, tilemapOfsY=192}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=43, z=0},
			{layer=1, sheetOffset=44, z=0},
			{layer=2, sheetOffset=45, z=1},
			{layer=1, sheetOffset=46, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=224, tilemapOfsY=192},
			{tilemap=4, tilemapOfsX=0, tilemapOfsY=224}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=43, z=0},
			{layer=1, sheetOffset=44, z=0},
			{layer=2, sheetOffset=45, z=1},
			{layer=1, sheetOffset=46, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=26, tilemapOfsX=32, tilemapOfsY=48},
			{tilemap=26, tilemapOfsX=64, tilemapOfsY=48}
		},
		size={32, 16},
		zAndLayers={
			{layer=2, sheetOffset=3, z=0},
			{layer=1, sheetOffset=4, z=0},
			{layer=2, sheetOffset=5, z=1},
			{layer=1, sheetOffset=6, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=26, tilemapOfsX=96, tilemapOfsY=48},
			{tilemap=26, tilemapOfsX=128, tilemapOfsY=48}
		},
		size={32, 16},
		zAndLayers={
			{layer=2, sheetOffset=3, z=0},
			{layer=1, sheetOffset=4, z=0},
			{layer=2, sheetOffset=5, z=1},
			{layer=1, sheetOffset=6, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=7, tilemapOfsX=0, tilemapOfsY=96},
			{tilemap=7, tilemapOfsX=64, tilemapOfsY=96}
		},
		size={64, 32},
		zAndLayers={
			{layer=2, sheetOffset=279, z=0},
			{layer=1, sheetOffset=280, z=0},
			{layer=2, sheetOffset=281, z=1},
			{layer=1, sheetOffset=282, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=7, tilemapOfsX=128, tilemapOfsY=96},
			{tilemap=7, tilemapOfsX=192, tilemapOfsY=96}
		},
		size={64, 32},
		zAndLayers={
			{layer=2, sheetOffset=279, z=0},
			{layer=1, sheetOffset=280, z=0},
			{layer=2, sheetOffset=281, z=1},
			{layer=1, sheetOffset=282, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=47, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=47, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=48, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=48, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=48, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=48, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=48, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=48, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=48, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=48, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=215, z=0},
			{layer=1, sheetOffset=216, z=0},
			{layer=2, sheetOffset=217, z=1},
			{layer=1, sheetOffset=218, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=49, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=49, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=49, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=49, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=219, z=0},
			{layer=1, sheetOffset=220, z=0},
			{layer=2, sheetOffset=221, z=1},
			{layer=1, sheetOffset=222, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=32, tilemapOfsY=224},
			{tilemap=4, tilemapOfsX=64, tilemapOfsY=224}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=93, z=0},
			{layer=1, sheetOffset=94, z=0},
			{layer=2, sheetOffset=95, z=1},
			{layer=1, sheetOffset=96, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=96, tilemapOfsY=224},
			{tilemap=4, tilemapOfsX=128, tilemapOfsY=224}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=251, z=0},
			{layer=1, sheetOffset=252, z=0},
			{layer=2, sheetOffset=253, z=1},
			{layer=1, sheetOffset=254, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=50, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=50, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=289, z=0},
			{layer=1, sheetOffset=290, z=0},
			{layer=2, sheetOffset=291, z=1},
			{layer=1, sheetOffset=292, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=49, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=49, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=231, z=0},
			{layer=1, sheetOffset=232, z=0},
			{layer=2, sheetOffset=233, z=1},
			{layer=1, sheetOffset=234, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=160, tilemapOfsY=224},
			{tilemap=4, tilemapOfsX=192, tilemapOfsY=224}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=293, z=0},
			{layer=1, sheetOffset=294, z=0},
			{layer=2, sheetOffset=295, z=1},
			{layer=1, sheetOffset=296, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=37, tilemapOfsX=32, tilemapOfsY=0},
			{tilemap=37, tilemapOfsX=48, tilemapOfsY=0}
		},
		size={16, 32},
		zAndLayers={
			{layer=2, sheetOffset=297, z=0},
			{layer=1, sheetOffset=298, z=0},
			{layer=2, sheetOffset=299, z=1},
			{layer=1, sheetOffset=300, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=50, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=50, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=235, z=0},
			{layer=1, sheetOffset=236, z=0},
			{layer=2, sheetOffset=237, z=1},
			{layer=1, sheetOffset=238, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=50, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=50, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=235, z=0},
			{layer=1, sheetOffset=236, z=0},
			{layer=2, sheetOffset=237, z=1},
			{layer=1, sheetOffset=238, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=50, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=50, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=173, z=0},
			{layer=1, sheetOffset=174, z=0},
			{layer=2, sheetOffset=175, z=1},
			{layer=1, sheetOffset=176, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=50, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=50, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=173, z=0},
			{layer=1, sheetOffset=174, z=0},
			{layer=2, sheetOffset=175, z=1},
			{layer=1, sheetOffset=176, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=50, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=50, tilemapOfsX=192, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=173, z=0},
			{layer=1, sheetOffset=174, z=0},
			{layer=2, sheetOffset=175, z=1},
			{layer=1, sheetOffset=176, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=50, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=50, tilemapOfsX=64, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=17, z=0},
			{layer=1, sheetOffset=18, z=0},
			{layer=2, sheetOffset=19, z=1},
			{layer=1, sheetOffset=20, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=50, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=50, tilemapOfsX=192, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=173, z=0},
			{layer=1, sheetOffset=174, z=0},
			{layer=2, sheetOffset=175, z=1},
			{layer=1, sheetOffset=176, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=49, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=49, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=89, z=0},
			{layer=1, sheetOffset=90, z=0},
			{layer=2, sheetOffset=91, z=1},
			{layer=1, sheetOffset=92, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=51, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=51, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=89, z=0},
			{layer=1, sheetOffset=90, z=0},
			{layer=2, sheetOffset=91, z=1},
			{layer=1, sheetOffset=92, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=51, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=51, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=89, z=0},
			{layer=1, sheetOffset=90, z=0},
			{layer=2, sheetOffset=91, z=1},
			{layer=1, sheetOffset=92, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=51, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=51, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=51, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=51, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=89, z=0},
			{layer=1, sheetOffset=90, z=0},
			{layer=2, sheetOffset=91, z=1},
			{layer=1, sheetOffset=92, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=52, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=52, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=53, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=53, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=301, z=0},
			{layer=1, sheetOffset=301, z=0},
			{layer=2, sheetOffset=302, z=1},
			{layer=1, sheetOffset=302, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=53, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=53, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=267, z=0},
			{layer=1, sheetOffset=268, z=0},
			{layer=2, sheetOffset=269, z=1},
			{layer=1, sheetOffset=270, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=53, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=53, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=81, z=0},
			{layer=1, sheetOffset=44, z=0},
			{layer=2, sheetOffset=82, z=1},
			{layer=1, sheetOffset=46, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=52, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=52, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=231, z=0},
			{layer=1, sheetOffset=232, z=0},
			{layer=2, sheetOffset=233, z=1},
			{layer=1, sheetOffset=234, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=52, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=52, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=303, z=0},
			{layer=1, sheetOffset=304, z=0},
			{layer=2, sheetOffset=305, z=1},
			{layer=1, sheetOffset=306, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=224, tilemapOfsY=224},
			{tilemap=54, tilemapOfsX=0, tilemapOfsY=0}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=307, z=0},
			{layer=1, sheetOffset=308, z=0},
			{layer=2, sheetOffset=309, z=1},
			{layer=1, sheetOffset=310, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=54, tilemapOfsX=32, tilemapOfsY=0},
			{tilemap=54, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=311, z=0},
			{layer=1, sheetOffset=312, z=0},
			{layer=2, sheetOffset=313, z=1},
			{layer=1, sheetOffset=314, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=96, tilemapOfsY=48},
			{tilemap=3, tilemapOfsX=112, tilemapOfsY=48}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=315, z=0},
			{layer=1, sheetOffset=48, z=0},
			{layer=2, sheetOffset=316, z=1},
			{layer=1, sheetOffset=50, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=37, tilemapOfsX=64, tilemapOfsY=0},
			{tilemap=37, tilemapOfsX=80, tilemapOfsY=0}
		},
		size={16, 32},
		zAndLayers={
			{layer=2, sheetOffset=317, z=0},
			{layer=1, sheetOffset=318, z=0},
			{layer=2, sheetOffset=319, z=1},
			{layer=1, sheetOffset=320, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=37, tilemapOfsX=96, tilemapOfsY=0},
			{tilemap=37, tilemapOfsX=112, tilemapOfsY=0}
		},
		size={16, 32},
		zAndLayers={
			{layer=2, sheetOffset=317, z=0},
			{layer=1, sheetOffset=318, z=0},
			{layer=2, sheetOffset=319, z=1},
			{layer=1, sheetOffset=320, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=37, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=37, tilemapOfsX=144, tilemapOfsY=0}
		},
		size={16, 32},
		zAndLayers={
			{layer=2, sheetOffset=317, z=0},
			{layer=1, sheetOffset=318, z=0},
			{layer=2, sheetOffset=319, z=1},
			{layer=1, sheetOffset=320, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=37, tilemapOfsX=160, tilemapOfsY=0},
			{tilemap=37, tilemapOfsX=176, tilemapOfsY=0}
		},
		size={16, 32},
		zAndLayers={
			{layer=2, sheetOffset=317, z=0},
			{layer=1, sheetOffset=318, z=0},
			{layer=2, sheetOffset=319, z=1},
			{layer=1, sheetOffset=320, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=37, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=37, tilemapOfsX=208, tilemapOfsY=0}
		},
		size={16, 32},
		zAndLayers={
			{layer=2, sheetOffset=317, z=0},
			{layer=1, sheetOffset=318, z=0},
			{layer=2, sheetOffset=319, z=1},
			{layer=1, sheetOffset=320, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=37, tilemapOfsX=224, tilemapOfsY=0},
			{tilemap=37, tilemapOfsX=240, tilemapOfsY=0}
		},
		size={16, 32},
		zAndLayers={
			{layer=2, sheetOffset=317, z=0},
			{layer=1, sheetOffset=318, z=0},
			{layer=2, sheetOffset=319, z=1},
			{layer=1, sheetOffset=320, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=128, tilemapOfsY=48},
			{tilemap=3, tilemapOfsX=144, tilemapOfsY=48}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=160, tilemapOfsY=48},
			{tilemap=3, tilemapOfsX=176, tilemapOfsY=48}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=192, tilemapOfsY=48},
			{tilemap=3, tilemapOfsX=208, tilemapOfsY=48}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=224, tilemapOfsY=48},
			{tilemap=3, tilemapOfsX=240, tilemapOfsY=48}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=3, tilemapOfsX=16, tilemapOfsY=64}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=32, tilemapOfsY=64},
			{tilemap=3, tilemapOfsX=48, tilemapOfsY=64}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=53, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=53, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=113, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=114, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=53, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=53, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=321, z=0},
			{layer=1, sheetOffset=322, z=0},
			{layer=2, sheetOffset=323, z=1},
			{layer=1, sheetOffset=324, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=54, tilemapOfsX=96, tilemapOfsY=0},
			{tilemap=54, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=325, z=0},
			{layer=1, sheetOffset=326, z=0},
			{layer=2, sheetOffset=327, z=1},
			{layer=1, sheetOffset=328, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=54, tilemapOfsX=160, tilemapOfsY=0},
			{tilemap=54, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=85, z=0},
			{layer=1, sheetOffset=86, z=0},
			{layer=2, sheetOffset=87, z=1},
			{layer=1, sheetOffset=88, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=53, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=53, tilemapOfsX=192, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=113, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=114, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=52, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=52, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=329, z=0},
			{layer=1, sheetOffset=330, z=0},
			{layer=2, sheetOffset=331, z=1},
			{layer=1, sheetOffset=332, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=54, tilemapOfsX=224, tilemapOfsY=0},
			{tilemap=54, tilemapOfsX=0, tilemapOfsY=32}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=207, z=0},
			{layer=1, sheetOffset=208, z=0},
			{layer=2, sheetOffset=209, z=1},
			{layer=1, sheetOffset=210, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=53, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=53, tilemapOfsX=64, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=53, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=53, tilemapOfsX=192, tilemapOfsY=192}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=21, z=0},
			{layer=1, sheetOffset=22, z=0},
			{layer=2, sheetOffset=23, z=1},
			{layer=1, sheetOffset=24, z=1}
		}
	},
	{
		layerTilemaps={
			[2]={tilemap=55, tilemapOfsX=0, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=329, z=0},
			{layer=1, sheetOffset=330, z=0},
			{layer=2, sheetOffset=331, z=1},
			{layer=1, sheetOffset=332, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=56, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=56, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=106, z=0},
			{layer=1, sheetOffset=106, z=0},
			{layer=2, sheetOffset=108, z=1},
			{layer=1, sheetOffset=108, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=55, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=55, tilemapOfsX=0, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=333, z=0},
			{layer=1, sheetOffset=48, z=0},
			{layer=2, sheetOffset=334, z=1},
			{layer=1, sheetOffset=50, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=55, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=55, tilemapOfsX=0, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=333, z=0},
			{layer=1, sheetOffset=48, z=0},
			{layer=2, sheetOffset=334, z=1},
			{layer=1, sheetOffset=50, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=55, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=55, tilemapOfsX=0, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=335, z=0},
			{layer=1, sheetOffset=44, z=0},
			{layer=2, sheetOffset=336, z=1},
			{layer=1, sheetOffset=46, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=55, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=57, tilemapOfsX=0, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=335, z=0},
			{layer=1, sheetOffset=44, z=0},
			{layer=2, sheetOffset=336, z=1},
			{layer=1, sheetOffset=46, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=57, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=57, tilemapOfsX=0, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=333, z=0},
			{layer=1, sheetOffset=48, z=0},
			{layer=2, sheetOffset=334, z=1},
			{layer=1, sheetOffset=50, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=57, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=57, tilemapOfsX=0, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=333, z=0},
			{layer=1, sheetOffset=48, z=0},
			{layer=2, sheetOffset=334, z=1},
			{layer=1, sheetOffset=50, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=57, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=57, tilemapOfsX=0, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=333, z=0},
			{layer=1, sheetOffset=48, z=0},
			{layer=2, sheetOffset=334, z=1},
			{layer=1, sheetOffset=50, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=37, tilemapOfsX=0, tilemapOfsY=32},
			{tilemap=37, tilemapOfsX=16, tilemapOfsY=32}
		},
		size={16, 32},
		zAndLayers={
			{layer=2, sheetOffset=337, z=0},
			{layer=1, sheetOffset=338, z=0},
			{layer=2, sheetOffset=339, z=1},
			{layer=1, sheetOffset=340, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=54, tilemapOfsX=32, tilemapOfsY=32},
			{tilemap=54, tilemapOfsX=64, tilemapOfsY=32}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=341, z=0},
			{layer=1, sheetOffset=341, z=0},
			{layer=2, sheetOffset=342, z=1},
			{layer=1, sheetOffset=342, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=37, tilemapOfsX=32, tilemapOfsY=32},
			{tilemap=37, tilemapOfsX=48, tilemapOfsY=32}
		},
		size={16, 32},
		zAndLayers={
			{layer=2, sheetOffset=343, z=0},
			{layer=1, sheetOffset=344, z=0},
			{layer=2, sheetOffset=345, z=1},
			{layer=1, sheetOffset=346, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=28, tilemapOfsX=192, tilemapOfsY=128},
			{tilemap=28, tilemapOfsX=224, tilemapOfsY=128}
		},
		size={32, 64},
		zAndLayers={
			{layer=2, sheetOffset=347, z=0},
			{layer=1, sheetOffset=348, z=0},
			{layer=2, sheetOffset=349, z=1},
			{layer=1, sheetOffset=350, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=57, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=330, z=0},
			{layer=1, sheetOffset=330, z=0},
			{layer=2, sheetOffset=332, z=1},
			{layer=1, sheetOffset=332, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=58, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=58, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=329, z=0},
			{layer=1, sheetOffset=330, z=0},
			{layer=2, sheetOffset=331, z=1},
			{layer=1, sheetOffset=332, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=37, tilemapOfsX=64, tilemapOfsY=32},
			{tilemap=37, tilemapOfsX=80, tilemapOfsY=32}
		},
		size={16, 32},
		zAndLayers={
			{layer=2, sheetOffset=351, z=0},
			{layer=1, sheetOffset=352, z=0},
			{layer=2, sheetOffset=353, z=1},
			{layer=1, sheetOffset=354, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=3, tilemapOfsX=80, tilemapOfsY=64}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=173, z=0},
			{layer=1, sheetOffset=174, z=0},
			{layer=2, sheetOffset=175, z=1},
			{layer=1, sheetOffset=176, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=58, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=58, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=89, z=0},
			{layer=1, sheetOffset=90, z=0},
			{layer=2, sheetOffset=91, z=1},
			{layer=1, sheetOffset=92, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=96, tilemapOfsY=64},
			{tilemap=3, tilemapOfsX=112, tilemapOfsY=64}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=355, z=0},
			{layer=1, sheetOffset=355, z=0},
			{layer=2, sheetOffset=356, z=1},
			{layer=1, sheetOffset=356, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=37, tilemapOfsX=96, tilemapOfsY=32},
			{tilemap=37, tilemapOfsX=112, tilemapOfsY=32}
		},
		size={16, 32},
		zAndLayers={
			{layer=2, sheetOffset=357, z=0},
			{layer=1, sheetOffset=357, z=0},
			{layer=2, sheetOffset=358, z=1},
			{layer=1, sheetOffset=358, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=3, tilemapOfsX=144, tilemapOfsY=64}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=355, z=0},
			{layer=1, sheetOffset=355, z=0},
			{layer=2, sheetOffset=356, z=1},
			{layer=1, sheetOffset=356, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=56, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=56, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=333, z=0},
			{layer=1, sheetOffset=48, z=0},
			{layer=2, sheetOffset=334, z=1},
			{layer=1, sheetOffset=50, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=56, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=56, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=333, z=0},
			{layer=1, sheetOffset=48, z=0},
			{layer=2, sheetOffset=334, z=1},
			{layer=1, sheetOffset=50, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=160, tilemapOfsY=64},
			{tilemap=3, tilemapOfsX=176, tilemapOfsY=64}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=355, z=0},
			{layer=1, sheetOffset=355, z=0},
			{layer=2, sheetOffset=356, z=1},
			{layer=1, sheetOffset=356, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=54, tilemapOfsX=96, tilemapOfsY=32},
			{tilemap=54, tilemapOfsX=128, tilemapOfsY=32}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=359, z=0},
			{layer=1, sheetOffset=276, z=0},
			{layer=2, sheetOffset=360, z=1},
			{layer=1, sheetOffset=278, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=54, tilemapOfsX=160, tilemapOfsY=32},
			{tilemap=54, tilemapOfsX=192, tilemapOfsY=32}
		},
		size={32, 32},
		zAndLayers={
			{layer=2, sheetOffset=43, z=0},
			{layer=1, sheetOffset=44, z=0},
			{layer=2, sheetOffset=45, z=1},
			{layer=1, sheetOffset=46, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=56, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=56, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=73, z=0},
			{layer=1, sheetOffset=74, z=0},
			{layer=2, sheetOffset=75, z=1},
			{layer=1, sheetOffset=76, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=28, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=28, tilemapOfsX=32, tilemapOfsY=192}
		},
		size={32, 64},
		zAndLayers={
			{layer=2, sheetOffset=133, z=0},
			{layer=1, sheetOffset=134, z=0},
			{layer=2, sheetOffset=135, z=1},
			{layer=1, sheetOffset=136, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=56, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=56, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=73, z=0},
			{layer=1, sheetOffset=74, z=0},
			{layer=2, sheetOffset=75, z=1},
			{layer=1, sheetOffset=76, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=192, tilemapOfsY=64},
			{tilemap=3, tilemapOfsX=208, tilemapOfsY=64}
		},
		size={16, 16},
		zAndLayers={
			{layer=2, sheetOffset=251, z=0},
			{layer=1, sheetOffset=252, z=0},
			{layer=2, sheetOffset=253, z=1},
			{layer=1, sheetOffset=254, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=56, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=56, tilemapOfsX=192, tilemapOfsY=128}
		},
		size={64, 64},
		zAndLayers={
			{layer=2, sheetOffset=251, z=0},
			{layer=1, sheetOffset=252, z=0},
			{layer=2, sheetOffset=253, z=1},
			{layer=1, sheetOffset=254, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=58, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=58, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=361, z=0},
			{layer=1, sheetOffset=362, z=0},
			{layer=2, sheetOffset=363, z=1},
			{layer=1, sheetOffset=364, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=58, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=58, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		zAndLayers={
			{layer=2, sheetOffset=231, z=0},
			{layer=1, sheetOffset=232, z=0},
			{layer=2, sheetOffset=233, z=1},
			{layer=1, sheetOffset=234, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=7, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=7, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 32},
		zAndLayers={
			{layer=2, sheetOffset=65, z=0},
			{layer=1, sheetOffset=66, z=0},
			{layer=2, sheetOffset=67, z=1},
			{layer=1, sheetOffset=68, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=37, tilemapOfsX=128, tilemapOfsY=32},
			{tilemap=37, tilemapOfsX=144, tilemapOfsY=32}
		},
		size={16, 32},
		zAndLayers={
			{layer=2, sheetOffset=97, z=0},
			{layer=1, sheetOffset=98, z=0},
			{layer=2, sheetOffset=99, z=1},
			{layer=1, sheetOffset=100, z=1}
		}
	}
}