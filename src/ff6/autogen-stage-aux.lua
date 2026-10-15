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
local colorMaths = {
	{main=23},
	{cm=4, half=true, main=23, sub=19},
	{cm=19, main=19, sub=4},
	{cm=2, main=19, sub=4},
	{cm=2, half=true, main=19, sub=23},
	{cm=4, main=23, sub=19},
	{cm=1, half=true, main=23, sub=22},
	{cm=3, half=true, main=19, sub=23},
	{cm=1, half=true, main=19, sub=23},
	{cm=1, main=19, sub=4, subtract=true},
	{cm=17, half=true, main=19, sub=23},
	{cm=2, main=19, sub=4, subtract=true},
	{cm=32, half=true, main=19, sub=20},
	{cm=3, main=19, sub=4, subtract=true},
	{cm=17, half=true, main=19, sub=4},
	{cm=34, half=true, main=23, sub=19},
	{cm=4, main=19, sub=4, subtract=true},
	{cm=6, main=21, sub=2, subtract=true},
	{cm=20, half=true, main=23, sub=17},
}

local scrolls = {
	{{parallax={16, 16},vel={0, 0}},{parallax={16, 16},vel={0, 0}}},
	{{parallax={8, 0},vel={0, 0}},{parallax={32, 0},vel={0, 0}}},
	{{parallax={4, 4},vel={0, 0}},{parallax={16, 16},vel={8, 8}}},
	{{parallax={8, 16},vel={-48, 0}},{parallax={16, 16},vel={0, 0}}},
	{{parallax={4, 4},vel={0, 0}},{parallax={16, 16},vel={0, 0}}},
	{{parallax={16, 12},vel={0, 0}},{parallax={16, 16},vel={0, 0}}},
	{{parallax={8, 16},vel={0, 4}},{parallax={16, 16},vel={8, 8}}},
	{{parallax={16, 16},vel={0, 0}},{parallax={16, 16},vel={64, 64}}},
	{{parallax={16, 16},vel={-8, 0}},{parallax={16, 16},vel={0, 0}}},
	{{parallax={16, 12},vel={0, 0}},{parallax={16, 16},vel={32, 0}}},
	{{parallax={16, 16},vel={0, 0}},{parallax={16, 16},vel={8, 8}}},
	{{parallax={16, 16},vel={0, 0}},{parallax={16, 16},vel={-48, -48}}},
	{{parallax={16, 16},vel={0, 0}},{parallax={16, 16},vel={0, 8}}},
	{{parallax={16, 16},vel={0, 0}},{parallax={16, 16},vel={2, 4}}},
	{{parallax={16, 16},vel={0, 0}},{parallax={8, 8},vel={32, -2}}},
	{{parallax={0, 12},vel={0, 0}},{parallax={0, 0},vel={32, -8}}},
	{{parallax={0, 12},vel={0, 0}},{parallax={16, 16},vel={0, 0}}},
	{{parallax={8, 8},vel={0, 0}},{parallax={8, 8},vel={0, 0}}},
	{{parallax={16, 16},vel={0, 0}},{parallax={8, 0},vel={8, 0}}},
	{{parallax={16, 16},vel={-16, 0}},{parallax={16, 16},vel={0, 0}}},
	{{parallax={16, 16},vel={0, 0}},{parallax={16, 16},vel={8, 8}}},
}

local palAnims= {
	{{colorCounter=1, type=1, frameCounter=4, firstColor=136, numColors=4, romColorOffset=0},{colorCounter=1, type=1, frameCounter=4, firstColor=18, numColors=4, romColorOffset=0},},
	{{colorCounter=1, type=1, frameCounter=8, firstColor=194, numColors=14, romColorOffset=0},{colorCounter=0, type=8, frameCounter=0, firstColor=0, numColors=0, romColorOffset=0},},
	{{colorCounter=1, type=1, frameCounter=8, firstColor=122, numColors=4, romColorOffset=0},{colorCounter=0, type=8, frameCounter=0, firstColor=0, numColors=0, romColorOffset=0},},
	{{colorCounter=8, type=2, frameCounter=16, firstColor=192, numColors=30, romColorOffset=0},{colorCounter=0, type=8, frameCounter=0, firstColor=0, numColors=0, romColorOffset=0},},
	{{colorCounter=0, type=8, frameCounter=0, firstColor=0, numColors=0, romColorOffset=0},{colorCounter=0, type=8, frameCounter=0, firstColor=0, numColors=0, romColorOffset=0},},
	{{colorCounter=4, type=2, frameCounter=24, firstColor=160, numColors=30, romColorOffset=256},{colorCounter=4, type=2, frameCounter=24, firstColor=224, numColors=14, romColorOffset=384},},
	{{colorCounter=1, type=1, frameCounter=8, firstColor=18, numColors=4, romColorOffset=0},{colorCounter=0, type=8, frameCounter=0, firstColor=0, numColors=0, romColorOffset=0},},
	{{colorCounter=15, type=3, frameCounter=4, firstColor=186, numColors=0, romColorOffset=0},{colorCounter=0, type=8, frameCounter=0, firstColor=0, numColors=0, romColorOffset=0},},
	{{colorCounter=15, type=3, frameCounter=16, firstColor=162, numColors=16, romColorOffset=0},{colorCounter=15, type=3, frameCounter=8, firstColor=34, numColors=0, romColorOffset=0},},
	{{colorCounter=15, type=3, frameCounter=16, firstColor=62, numColors=0, romColorOffset=0},{colorCounter=0, type=8, frameCounter=0, firstColor=0, numColors=0, romColorOffset=0},},
}

local auxs = {
	{
		layerTilemaps={
			{tilemap=0, tilemapOfsX=0, tilemapOfsY=0}
		},
		size={256, 256},
		tilePropsDataRelIndex=0,
		zAndLayers={
			{layer=1, sheetOffset=0, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=1, tilemapOfsX=0, tilemapOfsY=0}
		},
		size={256, 256},
		tilePropsDataRelIndex=1,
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
		tilePropsDataRelIndex=2,
		zAndLayers={
			{layer=3, sheetOffset=3, z=0},
			{layer=2, sheetOffset=4, z=0},
			{layer=1, sheetOffset=5, z=0},
			{layer=2, sheetOffset=6, z=1},
			{layer=1, sheetOffset=7, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=0, tilemapOfsY=0}
		},
		size={16, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{layer=2, sheetOffset=4, z=0},
			{layer=1, sheetOffset=5, z=0},
			{layer=2, sheetOffset=6, z=1},
			{layer=1, sheetOffset=7, z=1},
			{layer=3, sheetOffset=3, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=0, tilemapOfsY=0}
		},
		size={16, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{layer=2, sheetOffset=4, z=0},
			{layer=1, sheetOffset=5, z=0},
			{layer=2, sheetOffset=6, z=1},
			{layer=1, sheetOffset=7, z=1},
			{layer=3, sheetOffset=3, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=4, tilemapOfsX=32, tilemapOfsY=0}
		},
		scroll=8,
		size={32, 32},
		tilePropsDataRelIndex=3,
		zAndLayers={
			{layer=3, sheetOffset=8, z=0},
			{layer=2, sheetOffset=9, z=0},
			{layer=1, sheetOffset=10, z=0},
			{layer=2, sheetOffset=11, z=1},
			{layer=1, sheetOffset=12, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=5, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=5, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		tilePropsDataRelIndex=4,
		zAndLayers={
			{layer=3, sheetOffset=13, z=0},
			{layer=2, sheetOffset=14, z=0},
			{layer=1, sheetOffset=14, z=0},
			{layer=2, sheetOffset=15, z=1},
			{layer=1, sheetOffset=15, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=4,
		zAndLayers={
			{layer=3, sheetOffset=13, z=0},
			{layer=2, sheetOffset=14, z=0},
			{layer=1, sheetOffset=14, z=0},
			{layer=2, sheetOffset=15, z=1},
			{layer=1, sheetOffset=15, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=0, tilemapOfsY=0}
		},
		size={16, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{layer=2, sheetOffset=4, z=0},
			{layer=1, sheetOffset=5, z=0},
			{layer=2, sheetOffset=6, z=1},
			{layer=1, sheetOffset=7, z=1},
			{layer=3, sheetOffset=3, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=4, tilemapOfsX=32, tilemapOfsY=0}
		},
		scroll=8,
		size={32, 32},
		tilePropsDataRelIndex=3,
		zAndLayers={
			{layer=3, sheetOffset=8, z=0},
			{layer=2, sheetOffset=9, z=0},
			{layer=1, sheetOffset=10, z=0},
			{layer=2, sheetOffset=11, z=1},
			{layer=1, sheetOffset=12, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=7, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=7, tilemapOfsX=64, tilemapOfsY=0}
		},
		scroll=8,
		size={64, 32},
		tilePropsDataRelIndex=3,
		zAndLayers={
			{layer=3, sheetOffset=8, z=0},
			{layer=2, sheetOffset=9, z=0},
			{layer=1, sheetOffset=10, z=0},
			{layer=2, sheetOffset=11, z=1},
			{layer=1, sheetOffset=12, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=5, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=5, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		tilePropsDataRelIndex=4,
		zAndLayers={
			{layer=3, sheetOffset=16, z=0},
			{layer=2, sheetOffset=17, z=0},
			{layer=1, sheetOffset=17, z=0},
			{layer=2, sheetOffset=18, z=1},
			{layer=1, sheetOffset=18, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=0, tilemapOfsY=0}
		},
		scroll=12,
		size={32, 32},
		tilePropsDataRelIndex=3,
		zAndLayers={
			{layer=3, sheetOffset=19, z=0},
			{layer=2, sheetOffset=20, z=0},
			{layer=1, sheetOffset=20, z=0},
			{layer=2, sheetOffset=21, z=1},
			{layer=1, sheetOffset=21, z=1}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=3, tilemapOfsX=16, tilemapOfsY=0},
			{tilemap=3, tilemapOfsX=32, tilemapOfsY=0}
		},
		size={16, 16},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{layer=2, sheetOffset=22, z=0},
			{layer=3, sheetOffset=26, z=0},
			{layer=1, sheetOffset=23, z=0},
			{layer=2, sheetOffset=24, z=1},
			{layer=1, sheetOffset=25, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=3, tilemapOfsX=16, tilemapOfsY=0},
			{tilemap=3, tilemapOfsX=32, tilemapOfsY=0}
		},
		size={16, 16},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{layer=2, sheetOffset=22, z=0},
			{layer=3, sheetOffset=26, z=0},
			{layer=1, sheetOffset=23, z=0},
			{layer=2, sheetOffset=24, z=1},
			{layer=1, sheetOffset=25, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=7, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=7, tilemapOfsX=64, tilemapOfsY=0}
		},
		scroll=8,
		size={64, 32},
		tilePropsDataRelIndex=3,
		zAndLayers={
			{layer=3, sheetOffset=8, z=0},
			{layer=2, sheetOffset=9, z=0},
			{layer=1, sheetOffset=10, z=0},
			{layer=2, sheetOffset=11, z=1},
			{layer=1, sheetOffset=12, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=64, tilemapOfsY=0},
			{tilemap=4, tilemapOfsX=96, tilemapOfsY=0}
		},
		scroll=2,
		size={32, 32},
		tilePropsDataRelIndex=7,
		zAndLayers={
			{layer=3, sheetOffset=32, z=0},
			{layer=2, sheetOffset=33, z=0},
			{layer=1, sheetOffset=34, z=0},
			{layer=2, sheetOffset=35, z=1},
			{layer=1, sheetOffset=36, z=1}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=5, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=5, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=5, tilemapOfsX=0, tilemapOfsY=64}
		},
		palAnim=8,
		size={64, 64},
		tilePropsDataRelIndex=8,
		zAndLayers={
			{layer=2, sheetOffset=37, z=0},
			{layer=1, sheetOffset=38, z=0},
			{layer=2, sheetOffset=39, z=1},
			{layer=1, sheetOffset=40, z=1},
			{layer=3, sheetOffset=41, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=5, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=5, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=5, tilemapOfsX=0, tilemapOfsY=64}
		},
		palAnim=8,
		size={64, 64},
		tilePropsDataRelIndex=9,
		zAndLayers={
			{layer=2, sheetOffset=37, z=0},
			{layer=1, sheetOffset=42, z=0},
			{layer=2, sheetOffset=39, z=1},
			{layer=1, sheetOffset=43, z=1},
			{layer=3, sheetOffset=41, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=5, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=5, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=5, tilemapOfsX=192, tilemapOfsY=64}
		},
		palAnim=8,
		size={64, 64},
		tilePropsDataRelIndex=9,
		zAndLayers={
			{layer=2, sheetOffset=37, z=0},
			{layer=1, sheetOffset=42, z=0},
			{layer=2, sheetOffset=39, z=1},
			{layer=1, sheetOffset=43, z=1},
			{layer=3, sheetOffset=41, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=5, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=5, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=7,
		zAndLayers={
			{layer=2, sheetOffset=34, z=0},
			{layer=1, sheetOffset=34, z=0},
			{layer=2, sheetOffset=36, z=1},
			{layer=1, sheetOffset=36, z=1},
			{layer=3, sheetOffset=32, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=4, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=4, tilemapOfsX=96, tilemapOfsY=0},
			{tilemap=4, tilemapOfsX=160, tilemapOfsY=0}
		},
		scroll=4,
		size={32, 32},
		tilePropsDataRelIndex=7,
		zAndLayers={
			{layer=2, sheetOffset=44, z=0},
			{layer=1, sheetOffset=45, z=0},
			{layer=2, sheetOffset=46, z=1},
			{layer=1, sheetOffset=47, z=1},
			{layer=3, sheetOffset=48, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=5, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=5, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=5, tilemapOfsX=128, tilemapOfsY=128}
		},
		scroll=10,
		size={64, 64},
		tilePropsDataRelIndex=9,
		zAndLayers={
			{layer=2, sheetOffset=49, z=0},
			{layer=1, sheetOffset=50, z=0},
			{layer=2, sheetOffset=51, z=1},
			{layer=1, sheetOffset=52, z=1},
			{layer=3, sheetOffset=53, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=5, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=5, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=5, tilemapOfsX=128, tilemapOfsY=128}
		},
		scroll=10,
		size={64, 64},
		tilePropsDataRelIndex=9,
		zAndLayers={
			{layer=2, sheetOffset=49, z=0},
			{layer=1, sheetOffset=50, z=0},
			{layer=2, sheetOffset=51, z=1},
			{layer=1, sheetOffset=52, z=1},
			{layer=3, sheetOffset=53, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=5, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=5, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=7,
		zAndLayers={
			{layer=2, sheetOffset=34, z=0},
			{layer=1, sheetOffset=34, z=0},
			{layer=2, sheetOffset=36, z=1},
			{layer=1, sheetOffset=36, z=1},
			{layer=3, sheetOffset=32, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=4, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=4, tilemapOfsX=96, tilemapOfsY=0},
			{tilemap=4, tilemapOfsX=160, tilemapOfsY=0}
		},
		scroll=4,
		size={32, 32},
		tilePropsDataRelIndex=7,
		zAndLayers={
			{layer=2, sheetOffset=44, z=0},
			{layer=1, sheetOffset=45, z=0},
			{layer=2, sheetOffset=46, z=1},
			{layer=1, sheetOffset=47, z=1},
			{layer=3, sheetOffset=48, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=192}
		},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=54, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=57, z=1},
			{layer=3, sheetOffset=58, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=59, z=0},
			{layer=1, sheetOffset=60, z=0},
			{layer=2, sheetOffset=61, z=1},
			{layer=1, sheetOffset=62, z=1},
			{layer=3, sheetOffset=63, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=54, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=57, z=1},
			{layer=3, sheetOffset=58, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=5, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=5, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=5, tilemapOfsX=192, tilemapOfsY=64}
		},
		palAnim=8,
		size={64, 64},
		tilePropsDataRelIndex=8,
		zAndLayers={
			{layer=2, sheetOffset=37, z=0},
			{layer=1, sheetOffset=38, z=0},
			{layer=2, sheetOffset=39, z=1},
			{layer=1, sheetOffset=40, z=1},
			{layer=3, sheetOffset=41, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=192}
		},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=54, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=57, z=1},
			{layer=3, sheetOffset=58, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=192}
		},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=54, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=57, z=1},
			{layer=3, sheetOffset=58, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=192}
		},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=64, z=0},
			{layer=1, sheetOffset=65, z=0},
			{layer=2, sheetOffset=66, z=1},
			{layer=1, sheetOffset=67, z=1},
			{layer=3, sheetOffset=68, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=192}
		},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=54, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=57, z=1},
			{layer=3, sheetOffset=58, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=59, z=0},
			{layer=1, sheetOffset=60, z=0},
			{layer=2, sheetOffset=61, z=1},
			{layer=1, sheetOffset=62, z=1},
			{layer=3, sheetOffset=63, z=0}
		}
	},
	{
		layerTilemaps={},
		size={16, 16},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{layer=3, sheetOffset=69, z=0},
			{layer=2, sheetOffset=70, z=0},
			{layer=1, sheetOffset=70, z=0},
			{layer=2, sheetOffset=71, z=1},
			{layer=1, sheetOffset=71, z=1}
		}
	},
	{
		layerTilemaps={},
		size={16, 16},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{layer=3, sheetOffset=69, z=0},
			{layer=2, sheetOffset=70, z=0},
			{layer=1, sheetOffset=70, z=0},
			{layer=2, sheetOffset=71, z=1},
			{layer=1, sheetOffset=71, z=1}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=5, tilemapOfsX=192, tilemapOfsY=128},
			{tilemap=5, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=5, tilemapOfsX=64, tilemapOfsY=192}
		},
		size={64, 64},
		tilePropsDataRelIndex=12,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=72, z=0},
			{layer=3, sheetOffset=76, z=0},
			{layer=1, sheetOffset=73, z=0},
			{layer=2, sheetOffset=74, z=1},
			{layer=1, sheetOffset=75, z=1}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=54, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=57, z=1},
			{layer=3, sheetOffset=58, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=59, z=0},
			{layer=1, sheetOffset=60, z=0},
			{layer=2, sheetOffset=61, z=1},
			{layer=1, sheetOffset=62, z=1},
			{layer=3, sheetOffset=63, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=54, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=57, z=1},
			{layer=3, sheetOffset=58, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=59, z=0},
			{layer=1, sheetOffset=60, z=0},
			{layer=2, sheetOffset=61, z=1},
			{layer=1, sheetOffset=62, z=1},
			{layer=3, sheetOffset=63, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=59, z=0},
			{layer=1, sheetOffset=60, z=0},
			{layer=2, sheetOffset=61, z=1},
			{layer=1, sheetOffset=62, z=1},
			{layer=3, sheetOffset=63, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=5, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=5, tilemapOfsX=192, tilemapOfsY=192}
		},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=54, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=57, z=1},
			{layer=3, sheetOffset=58, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=7, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=7, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={64, 32},
		tilePropsDataRelIndex=13,
		zAndLayers={
			{layer=2, sheetOffset=77, z=0},
			{layer=1, sheetOffset=77, z=0},
			{layer=2, sheetOffset=78, z=1},
			{layer=1, sheetOffset=78, z=1},
			{layer=3, sheetOffset=79, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=9, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=9, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		tilePropsDataRelIndex=13,
		zAndLayers={
			{layer=2, sheetOffset=77, z=0},
			{layer=1, sheetOffset=77, z=0},
			{layer=2, sheetOffset=78, z=1},
			{layer=1, sheetOffset=78, z=1},
			{layer=3, sheetOffset=79, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={32, 32},
		tilePropsDataRelIndex=13,
		zAndLayers={
			{layer=3, sheetOffset=80, z=0},
			{layer=2, sheetOffset=81, z=0},
			{layer=1, sheetOffset=81, z=0},
			{layer=2, sheetOffset=82, z=1},
			{layer=1, sheetOffset=82, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=14,
		zAndLayers={
			{layer=3, sheetOffset=83, z=0},
			{layer=2, sheetOffset=84, z=0},
			{layer=1, sheetOffset=85, z=0},
			{layer=2, sheetOffset=86, z=1},
			{layer=1, sheetOffset=87, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=14,
		zAndLayers={
			{layer=3, sheetOffset=83, z=0},
			{layer=2, sheetOffset=84, z=0},
			{layer=1, sheetOffset=85, z=0},
			{layer=2, sheetOffset=86, z=1},
			{layer=1, sheetOffset=87, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=14,
		zAndLayers={
			{layer=3, sheetOffset=83, z=0},
			{layer=2, sheetOffset=84, z=0},
			{layer=1, sheetOffset=85, z=0},
			{layer=2, sheetOffset=86, z=1},
			{layer=1, sheetOffset=87, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=14,
		zAndLayers={
			{layer=3, sheetOffset=83, z=0},
			{layer=2, sheetOffset=84, z=0},
			{layer=1, sheetOffset=85, z=0},
			{layer=2, sheetOffset=86, z=1},
			{layer=1, sheetOffset=87, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		tilePropsDataRelIndex=15,
		zAndLayers={
			{layer=3, sheetOffset=83, z=0},
			{layer=2, sheetOffset=88, z=0},
			{layer=1, sheetOffset=89, z=0},
			{layer=2, sheetOffset=90, z=1},
			{layer=1, sheetOffset=91, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		tilePropsDataRelIndex=15,
		zAndLayers={
			{layer=2, sheetOffset=92, z=0},
			{layer=1, sheetOffset=93, z=0},
			{layer=2, sheetOffset=94, z=1},
			{layer=1, sheetOffset=95, z=1},
			{layer=3, sheetOffset=96, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		tilePropsDataRelIndex=15,
		zAndLayers={
			{layer=2, sheetOffset=92, z=0},
			{layer=1, sheetOffset=93, z=0},
			{layer=2, sheetOffset=94, z=1},
			{layer=1, sheetOffset=95, z=1},
			{layer=3, sheetOffset=96, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		tilePropsDataRelIndex=15,
		zAndLayers={
			{layer=2, sheetOffset=92, z=0},
			{layer=1, sheetOffset=93, z=0},
			{layer=2, sheetOffset=94, z=1},
			{layer=1, sheetOffset=95, z=1},
			{layer=3, sheetOffset=96, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		tilePropsDataRelIndex=15,
		zAndLayers={
			{layer=3, sheetOffset=96, z=0},
			{layer=2, sheetOffset=92, z=0},
			{layer=1, sheetOffset=93, z=0},
			{layer=2, sheetOffset=94, z=1},
			{layer=1, sheetOffset=95, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		tilePropsDataRelIndex=15,
		zAndLayers={
			{layer=3, sheetOffset=96, z=0},
			{layer=2, sheetOffset=92, z=0},
			{layer=1, sheetOffset=93, z=0},
			{layer=2, sheetOffset=94, z=1},
			{layer=1, sheetOffset=95, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=7, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=7, tilemapOfsX=0, tilemapOfsY=32}
		},
		scroll=2,
		size={64, 32},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{layer=3, sheetOffset=97, z=0},
			{layer=2, sheetOffset=98, z=0},
			{layer=1, sheetOffset=99, z=0},
			{layer=2, sheetOffset=100, z=1},
			{layer=1, sheetOffset=101, z=1}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=9, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=9, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=9, tilemapOfsX=0, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=102, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=103, z=1},
			{layer=1, sheetOffset=57, z=1},
			{layer=3, sheetOffset=58, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=9, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=9, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=9, tilemapOfsX=0, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=102, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=103, z=1},
			{layer=1, sheetOffset=57, z=1},
			{layer=3, sheetOffset=58, z=0}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=9, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=9, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=9, tilemapOfsX=0, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=10,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=104, z=0},
			{layer=3, sheetOffset=68, z=0},
			{layer=1, sheetOffset=65, z=0},
			{layer=2, sheetOffset=105, z=1},
			{layer=1, sheetOffset=67, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=9, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=9, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{layer=3, sheetOffset=106, z=0},
			{layer=2, sheetOffset=107, z=0},
			{layer=1, sheetOffset=108, z=0},
			{layer=2, sheetOffset=109, z=1},
			{layer=1, sheetOffset=110, z=1}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=9, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=9, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=9, tilemapOfsX=0, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=102, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=103, z=1},
			{layer=1, sheetOffset=57, z=1},
			{layer=3, sheetOffset=58, z=0}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=9, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=9, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=9, tilemapOfsX=0, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=10,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=104, z=0},
			{layer=3, sheetOffset=68, z=0},
			{layer=1, sheetOffset=65, z=0},
			{layer=2, sheetOffset=105, z=1},
			{layer=1, sheetOffset=67, z=1}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=5, tilemapOfsX=192, tilemapOfsY=128},
			{tilemap=5, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=5, tilemapOfsX=64, tilemapOfsY=192}
		},
		size={64, 64},
		tilePropsDataRelIndex=12,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=72, z=0},
			{layer=3, sheetOffset=76, z=0},
			{layer=1, sheetOffset=73, z=0},
			{layer=2, sheetOffset=74, z=1},
			{layer=1, sheetOffset=75, z=1}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=5, tilemapOfsX=192, tilemapOfsY=128},
			{tilemap=5, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=5, tilemapOfsX=64, tilemapOfsY=192}
		},
		size={64, 64},
		tilePropsDataRelIndex=12,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=72, z=0},
			{layer=3, sheetOffset=76, z=0},
			{layer=1, sheetOffset=73, z=0},
			{layer=2, sheetOffset=74, z=1},
			{layer=1, sheetOffset=75, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=9, tilemapOfsX=192, tilemapOfsY=64},
			{tilemap=9, tilemapOfsX=0, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=9, tilemapOfsX=192, tilemapOfsY=64},
			{tilemap=9, tilemapOfsX=0, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=9, tilemapOfsX=64, tilemapOfsY=128},
			{tilemap=9, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=9, tilemapOfsX=64, tilemapOfsY=128},
			{tilemap=9, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=9, tilemapOfsX=64, tilemapOfsY=128},
			{tilemap=9, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1},
			{layer=3, sheetOffset=27, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=9, tilemapOfsX=192, tilemapOfsY=64},
			{tilemap=9, tilemapOfsX=0, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=111, z=0},
			{layer=2, sheetOffset=112, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=115, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		tilePropsDataRelIndex=15,
		zAndLayers={
			{layer=3, sheetOffset=96, z=0},
			{layer=2, sheetOffset=92, z=0},
			{layer=1, sheetOffset=93, z=0},
			{layer=2, sheetOffset=94, z=1},
			{layer=1, sheetOffset=95, z=1}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=9, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=9, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=9, tilemapOfsX=0, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=10,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=104, z=0},
			{layer=3, sheetOffset=68, z=0},
			{layer=1, sheetOffset=65, z=0},
			{layer=2, sheetOffset=105, z=1},
			{layer=1, sheetOffset=67, z=1}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=3, tilemapOfsX=48, tilemapOfsY=0},
			{tilemap=3, tilemapOfsX=64, tilemapOfsY=0},
			{tilemap=3, tilemapOfsX=80, tilemapOfsY=0}
		},
		size={16, 16},
		tilePropsDataRelIndex=17,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=116, z=0},
			{layer=3, sheetOffset=120, z=0},
			{layer=1, sheetOffset=117, z=0},
			{layer=2, sheetOffset=118, z=1},
			{layer=1, sheetOffset=119, z=1}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=54, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=57, z=1},
			{layer=3, sheetOffset=58, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=96, tilemapOfsY=0},
			{tilemap=3, tilemapOfsX=112, tilemapOfsY=0}
		},
		size={16, 16},
		tilePropsDataRelIndex=18,
		zAndLayers={
			{layer=3, sheetOffset=26, z=0},
			{layer=2, sheetOffset=121, z=0},
			{layer=1, sheetOffset=122, z=0},
			{layer=2, sheetOffset=123, z=1},
			{layer=1, sheetOffset=124, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=9, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=9, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{layer=3, sheetOffset=125, z=0},
			{layer=2, sheetOffset=126, z=0},
			{layer=1, sheetOffset=127, z=0},
			{layer=2, sheetOffset=128, z=1},
			{layer=1, sheetOffset=129, z=1}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=9, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=9, tilemapOfsX=128, tilemapOfsY=64}
		},
		scroll=2,
		size={64, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{layer=2, sheetOffset=130, z=0},
			{layer=1, sheetOffset=131, z=0},
			{layer=2, sheetOffset=132, z=1},
			{layer=1, sheetOffset=133, z=1},
			{layer=3, sheetOffset=134, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=9, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=9, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=5, tilemapOfsX=128, tilemapOfsY=128}
		},
		scroll=2,
		size={64, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{layer=2, sheetOffset=130, z=0},
			{layer=1, sheetOffset=131, z=0},
			{layer=2, sheetOffset=132, z=1},
			{layer=1, sheetOffset=133, z=1},
			{layer=3, sheetOffset=134, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=9, tilemapOfsX=192, tilemapOfsY=128},
			{tilemap=9, tilemapOfsX=0, tilemapOfsY=192}
		},
		size={64, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{layer=2, sheetOffset=135, z=0},
			{layer=1, sheetOffset=136, z=0},
			{layer=2, sheetOffset=137, z=1},
			{layer=1, sheetOffset=138, z=1},
			{layer=3, sheetOffset=139, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=9, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=9, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=5, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{layer=2, sheetOffset=130, z=0},
			{layer=1, sheetOffset=131, z=0},
			{layer=2, sheetOffset=132, z=1},
			{layer=1, sheetOffset=133, z=1},
			{layer=3, sheetOffset=134, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=9, tilemapOfsX=64, tilemapOfsY=192},
			{tilemap=9, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=9, tilemapOfsX=192, tilemapOfsY=192}
		},
		size={64, 64},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{layer=2, sheetOffset=140, z=0},
			{layer=1, sheetOffset=140, z=0},
			{layer=2, sheetOffset=141, z=1},
			{layer=1, sheetOffset=141, z=1},
			{layer=3, sheetOffset=142, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=9, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=9, tilemapOfsX=128, tilemapOfsY=64}
		},
		scroll=2,
		size={64, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{layer=2, sheetOffset=130, z=0},
			{layer=1, sheetOffset=131, z=0},
			{layer=2, sheetOffset=132, z=1},
			{layer=1, sheetOffset=133, z=1},
			{layer=3, sheetOffset=134, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=9, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=9, tilemapOfsX=128, tilemapOfsY=64}
		},
		scroll=2,
		size={64, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{layer=2, sheetOffset=130, z=0},
			{layer=1, sheetOffset=131, z=0},
			{layer=2, sheetOffset=132, z=1},
			{layer=1, sheetOffset=133, z=1},
			{layer=3, sheetOffset=134, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=5, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=5, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=5, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{layer=2, sheetOffset=140, z=0},
			{layer=1, sheetOffset=140, z=0},
			{layer=2, sheetOffset=141, z=1},
			{layer=1, sheetOffset=141, z=1},
			{layer=3, sheetOffset=142, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=10, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=10, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=10, tilemapOfsX=0, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1},
			{layer=3, sheetOffset=27, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=11, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1},
			{layer=3, sheetOffset=27, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=11, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1},
			{layer=3, sheetOffset=27, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=11, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1},
			{layer=3, sheetOffset=27, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=9, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=9, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{layer=3, sheetOffset=106, z=0},
			{layer=2, sheetOffset=107, z=0},
			{layer=1, sheetOffset=108, z=0},
			{layer=2, sheetOffset=109, z=1},
			{layer=1, sheetOffset=110, z=1}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=11, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=11, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=11, tilemapOfsX=0, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=20,
		zAndLayers={
			{layer=2, sheetOffset=143, z=0},
			{layer=1, sheetOffset=143, z=0},
			{layer=2, sheetOffset=144, z=1},
			{layer=1, sheetOffset=144, z=1},
			{layer=3, sheetOffset=145, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=11, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=11, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=11, tilemapOfsX=0, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=20,
		zAndLayers={
			{layer=2, sheetOffset=143, z=0},
			{layer=1, sheetOffset=143, z=0},
			{layer=2, sheetOffset=144, z=1},
			{layer=1, sheetOffset=144, z=1},
			{layer=3, sheetOffset=145, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=20,
		zAndLayers={
			{layer=2, sheetOffset=143, z=0},
			{layer=1, sheetOffset=143, z=0},
			{layer=2, sheetOffset=144, z=1},
			{layer=1, sheetOffset=144, z=1},
			{layer=3, sheetOffset=145, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=11, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=11, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=11, tilemapOfsX=0, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=20,
		zAndLayers={
			{layer=2, sheetOffset=146, z=0},
			{layer=1, sheetOffset=146, z=0},
			{layer=2, sheetOffset=147, z=1},
			{layer=1, sheetOffset=147, z=1},
			{layer=3, sheetOffset=148, z=0}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=10, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=10, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=10, tilemapOfsX=128, tilemapOfsY=128}
		},
		palAnim=1,
		size={128, 64},
		tilePropsDataRelIndex=21,
		zAndLayers={
			{layer=2, sheetOffset=149, z=0},
			{layer=3, sheetOffset=151, z=0},
			{layer=1, sheetOffset=149, z=0},
			{layer=2, sheetOffset=150, z=1},
			{layer=1, sheetOffset=150, z=1}
		}
	},
	{
		colorMath=8,
		layerTilemaps={
			{tilemap=4, tilemapOfsX=224, tilemapOfsY=0},
			{tilemap=4, tilemapOfsX=0, tilemapOfsY=32},
			{tilemap=4, tilemapOfsX=32, tilemapOfsY=32}
		},
		size={32, 32},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=152, z=0},
			{layer=3, sheetOffset=156, z=0},
			{layer=1, sheetOffset=153, z=0},
			{layer=2, sheetOffset=154, z=1},
			{layer=1, sheetOffset=155, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=3, tilemapOfsX=144, tilemapOfsY=0}
		},
		size={16, 16},
		tilePropsDataRelIndex=18,
		zAndLayers={
			{layer=3, sheetOffset=26, z=0},
			{layer=2, sheetOffset=121, z=0},
			{layer=1, sheetOffset=122, z=0},
			{layer=2, sheetOffset=123, z=1},
			{layer=1, sheetOffset=124, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=11, tilemapOfsX=128, tilemapOfsY=64}
		},
		palAnim=3,
		size={64, 64},
		tilePropsDataRelIndex=22,
		zAndLayers={
			{layer=2, sheetOffset=157, z=0},
			{layer=1, sheetOffset=158, z=0},
			{layer=2, sheetOffset=159, z=1},
			{layer=1, sheetOffset=160, z=1},
			{layer=3, sheetOffset=161, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=10, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=10, tilemapOfsX=128, tilemapOfsY=192}
		},
		palAnim=3,
		size={128, 64},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{layer=2, sheetOffset=162, z=0},
			{layer=1, sheetOffset=163, z=0},
			{layer=2, sheetOffset=164, z=1},
			{layer=1, sheetOffset=165, z=1},
			{layer=3, sheetOffset=166, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=192, tilemapOfsY=64},
			{tilemap=11, tilemapOfsX=0, tilemapOfsY=128}
		},
		palAnim=3,
		size={64, 64},
		tilePropsDataRelIndex=22,
		zAndLayers={
			{layer=2, sheetOffset=162, z=0},
			{layer=1, sheetOffset=163, z=0},
			{layer=2, sheetOffset=164, z=1},
			{layer=1, sheetOffset=165, z=1},
			{layer=3, sheetOffset=166, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=64, tilemapOfsY=128},
			{tilemap=11, tilemapOfsX=128, tilemapOfsY=128}
		},
		palAnim=6,
		size={64, 64},
		tilePropsDataRelIndex=23,
		zAndLayers={
			{layer=2, sheetOffset=167, z=0},
			{layer=1, sheetOffset=168, z=0},
			{layer=2, sheetOffset=169, z=1},
			{layer=1, sheetOffset=170, z=1},
			{layer=3, sheetOffset=171, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=64, tilemapOfsY=128},
			{tilemap=11, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=23,
		zAndLayers={
			{layer=2, sheetOffset=167, z=0},
			{layer=1, sheetOffset=168, z=0},
			{layer=2, sheetOffset=169, z=1},
			{layer=1, sheetOffset=170, z=1},
			{layer=3, sheetOffset=171, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=160, tilemapOfsY=0},
			{tilemap=3, tilemapOfsX=176, tilemapOfsY=0}
		},
		size={16, 16},
		tilePropsDataRelIndex=17,
		zAndLayers={
			{layer=3, sheetOffset=120, z=0},
			{layer=2, sheetOffset=116, z=0},
			{layer=1, sheetOffset=117, z=0},
			{layer=2, sheetOffset=118, z=1},
			{layer=1, sheetOffset=119, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=192, tilemapOfsY=128},
			{tilemap=11, tilemapOfsX=0, tilemapOfsY=192}
		},
		size={64, 64},
		tilePropsDataRelIndex=14,
		zAndLayers={
			{layer=3, sheetOffset=83, z=0},
			{layer=2, sheetOffset=84, z=0},
			{layer=1, sheetOffset=85, z=0},
			{layer=2, sheetOffset=86, z=1},
			{layer=1, sheetOffset=87, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=192, tilemapOfsY=128},
			{tilemap=11, tilemapOfsX=0, tilemapOfsY=192}
		},
		size={64, 64},
		tilePropsDataRelIndex=14,
		zAndLayers={
			{layer=3, sheetOffset=83, z=0},
			{layer=2, sheetOffset=84, z=0},
			{layer=1, sheetOffset=85, z=0},
			{layer=2, sheetOffset=86, z=1},
			{layer=1, sheetOffset=87, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=64, tilemapOfsY=128},
			{tilemap=11, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=23,
		zAndLayers={
			{layer=2, sheetOffset=167, z=0},
			{layer=1, sheetOffset=168, z=0},
			{layer=2, sheetOffset=169, z=1},
			{layer=1, sheetOffset=170, z=1},
			{layer=3, sheetOffset=171, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=192, tilemapOfsY=128},
			{tilemap=11, tilemapOfsX=0, tilemapOfsY=192}
		},
		size={64, 64},
		tilePropsDataRelIndex=14,
		zAndLayers={
			{layer=2, sheetOffset=84, z=0},
			{layer=1, sheetOffset=85, z=0},
			{layer=2, sheetOffset=86, z=1},
			{layer=1, sheetOffset=87, z=1},
			{layer=3, sheetOffset=83, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=96, tilemapOfsY=0},
			{tilemap=3, tilemapOfsX=112, tilemapOfsY=0}
		},
		size={16, 16},
		tilePropsDataRelIndex=18,
		zAndLayers={
			{layer=3, sheetOffset=26, z=0},
			{layer=2, sheetOffset=121, z=0},
			{layer=1, sheetOffset=122, z=0},
			{layer=2, sheetOffset=123, z=1},
			{layer=1, sheetOffset=124, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=4, tilemapOfsX=64, tilemapOfsY=32},
			{tilemap=4, tilemapOfsX=96, tilemapOfsY=32}
		},
		scroll=2,
		size={32, 32},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{layer=2, sheetOffset=130, z=0},
			{layer=1, sheetOffset=131, z=0},
			{layer=2, sheetOffset=132, z=1},
			{layer=1, sheetOffset=133, z=1},
			{layer=3, sheetOffset=134, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=12, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=12, tilemapOfsX=32, tilemapOfsY=0},
			{tilemap=12, tilemapOfsX=64, tilemapOfsY=0}
		},
		scroll=1,
		size={32, 16},
		tilePropsDataRelIndex=24,
		zAndLayers={
			{layer=2, sheetOffset=172, z=0},
			{layer=1, sheetOffset=173, z=0},
			{layer=2, sheetOffset=174, z=1},
			{layer=1, sheetOffset=175, z=1},
			{layer=3, sheetOffset=176, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=3, tilemapOfsX=144, tilemapOfsY=0}
		},
		size={16, 16},
		tilePropsDataRelIndex=18,
		zAndLayers={
			{layer=3, sheetOffset=26, z=0},
			{layer=2, sheetOffset=121, z=0},
			{layer=1, sheetOffset=122, z=0},
			{layer=2, sheetOffset=123, z=1},
			{layer=1, sheetOffset=124, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=12, tilemapOfsX=96, tilemapOfsY=0},
			{tilemap=12, tilemapOfsX=32, tilemapOfsY=0},
			{tilemap=12, tilemapOfsX=64, tilemapOfsY=0}
		},
		scroll=1,
		size={32, 16},
		tilePropsDataRelIndex=24,
		zAndLayers={
			{layer=2, sheetOffset=172, z=0},
			{layer=1, sheetOffset=173, z=0},
			{layer=2, sheetOffset=174, z=1},
			{layer=1, sheetOffset=175, z=1},
			{layer=3, sheetOffset=176, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=12, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=12, tilemapOfsX=32, tilemapOfsY=0},
			{tilemap=12, tilemapOfsX=64, tilemapOfsY=0}
		},
		scroll=1,
		size={32, 16},
		tilePropsDataRelIndex=24,
		zAndLayers={
			{layer=2, sheetOffset=172, z=0},
			{layer=1, sheetOffset=173, z=0},
			{layer=2, sheetOffset=174, z=1},
			{layer=1, sheetOffset=175, z=1},
			{layer=3, sheetOffset=176, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=3, tilemapOfsX=208, tilemapOfsY=0},
			{tilemap=3, tilemapOfsX=224, tilemapOfsY=0}
		},
		size={16, 16},
		tilePropsDataRelIndex=24,
		zAndLayers={
			{layer=2, sheetOffset=172, z=0},
			{layer=1, sheetOffset=173, z=0},
			{layer=2, sheetOffset=174, z=1},
			{layer=1, sheetOffset=175, z=1},
			{layer=3, sheetOffset=176, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=12, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=12, tilemapOfsX=32, tilemapOfsY=0},
			{tilemap=12, tilemapOfsX=64, tilemapOfsY=0}
		},
		scroll=1,
		size={32, 16},
		tilePropsDataRelIndex=24,
		zAndLayers={
			{layer=2, sheetOffset=172, z=0},
			{layer=1, sheetOffset=173, z=0},
			{layer=2, sheetOffset=174, z=1},
			{layer=1, sheetOffset=175, z=1},
			{layer=3, sheetOffset=176, z=0}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=9, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=11, tilemapOfsX=64, tilemapOfsY=192},
			{tilemap=11, tilemapOfsX=128, tilemapOfsY=192}
		},
		palAnim=7,
		scroll=17,
		size={64, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{layer=2, sheetOffset=177, z=0},
			{layer=3, sheetOffset=181, z=0},
			{layer=1, sheetOffset=178, z=0},
			{layer=2, sheetOffset=179, z=1},
			{layer=1, sheetOffset=180, z=1}
		}
	},
	{
		layerTilemaps={
			[2]={tilemap=12, tilemapOfsX=160, tilemapOfsY=0}
		},
		size={32, 16},
		tilePropsDataRelIndex=25,
		zAndLayers={
			{layer=3, sheetOffset=182, z=0},
			{layer=2, sheetOffset=183, z=0},
			{layer=1, sheetOffset=184, z=0},
			{layer=2, sheetOffset=185, z=1},
			{layer=1, sheetOffset=186, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=13, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=13, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 16},
		tilePropsDataRelIndex=25,
		zAndLayers={
			{layer=3, sheetOffset=182, z=0},
			{layer=2, sheetOffset=183, z=0},
			{layer=1, sheetOffset=184, z=0},
			{layer=2, sheetOffset=185, z=1},
			{layer=1, sheetOffset=186, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=13, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=13, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 16},
		tilePropsDataRelIndex=25,
		zAndLayers={
			{layer=3, sheetOffset=182, z=0},
			{layer=2, sheetOffset=183, z=0},
			{layer=1, sheetOffset=184, z=0},
			{layer=2, sheetOffset=185, z=1},
			{layer=1, sheetOffset=186, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=13, tilemapOfsX=0, tilemapOfsY=16},
			{tilemap=13, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 16},
		tilePropsDataRelIndex=25,
		zAndLayers={
			{layer=3, sheetOffset=182, z=0},
			{layer=2, sheetOffset=183, z=0},
			{layer=1, sheetOffset=184, z=0},
			{layer=2, sheetOffset=185, z=1},
			{layer=1, sheetOffset=186, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=13, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=13, tilemapOfsX=128, tilemapOfsY=16}
		},
		scroll=3,
		size={128, 16},
		tilePropsDataRelIndex=25,
		zAndLayers={
			{layer=2, sheetOffset=183, z=0},
			{layer=1, sheetOffset=184, z=0},
			{layer=2, sheetOffset=185, z=1},
			{layer=1, sheetOffset=186, z=1},
			{layer=3, sheetOffset=182, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=13, tilemapOfsX=0, tilemapOfsY=16},
			{tilemap=13, tilemapOfsX=128, tilemapOfsY=16}
		},
		scroll=3,
		size={128, 16},
		tilePropsDataRelIndex=25,
		zAndLayers={
			{layer=2, sheetOffset=183, z=0},
			{layer=1, sheetOffset=184, z=0},
			{layer=2, sheetOffset=185, z=1},
			{layer=1, sheetOffset=186, z=1},
			{layer=3, sheetOffset=182, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=13, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=13, tilemapOfsX=0, tilemapOfsY=32}
		},
		scroll=3,
		size={128, 16},
		tilePropsDataRelIndex=25,
		zAndLayers={
			{layer=2, sheetOffset=183, z=0},
			{layer=1, sheetOffset=184, z=0},
			{layer=2, sheetOffset=185, z=1},
			{layer=1, sheetOffset=186, z=1},
			{layer=3, sheetOffset=182, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=12, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=12, tilemapOfsX=224, tilemapOfsY=0}
		},
		size={32, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{layer=2, sheetOffset=4, z=0},
			{layer=1, sheetOffset=5, z=0},
			{layer=2, sheetOffset=6, z=1},
			{layer=1, sheetOffset=7, z=1},
			{layer=3, sheetOffset=3, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=12, tilemapOfsX=0, tilemapOfsY=16},
			{tilemap=12, tilemapOfsX=32, tilemapOfsY=16}
		},
		size={32, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{layer=2, sheetOffset=4, z=0},
			{layer=1, sheetOffset=5, z=0},
			{layer=2, sheetOffset=6, z=1},
			{layer=1, sheetOffset=7, z=1},
			{layer=3, sheetOffset=3, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=12, tilemapOfsX=64, tilemapOfsY=16},
			{tilemap=12, tilemapOfsX=96, tilemapOfsY=16}
		},
		size={32, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{layer=3, sheetOffset=3, z=0},
			{layer=2, sheetOffset=4, z=0},
			{layer=1, sheetOffset=5, z=0},
			{layer=2, sheetOffset=6, z=1},
			{layer=1, sheetOffset=7, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=12, tilemapOfsX=128, tilemapOfsY=16},
			{tilemap=12, tilemapOfsX=160, tilemapOfsY=16}
		},
		size={32, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{layer=3, sheetOffset=3, z=0},
			{layer=2, sheetOffset=4, z=0},
			{layer=1, sheetOffset=5, z=0},
			{layer=2, sheetOffset=6, z=1},
			{layer=1, sheetOffset=7, z=1}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=14, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=14, tilemapOfsX=32, tilemapOfsY=0},
			{tilemap=14, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={32, 64},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{layer=2, sheetOffset=121, z=0},
			{layer=3, sheetOffset=26, z=0},
			{layer=1, sheetOffset=122, z=0},
			{layer=2, sheetOffset=123, z=1},
			{layer=1, sheetOffset=124, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=12, tilemapOfsX=192, tilemapOfsY=16},
			{tilemap=12, tilemapOfsX=224, tilemapOfsY=16}
		},
		size={32, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{layer=2, sheetOffset=4, z=0},
			{layer=1, sheetOffset=5, z=0},
			{layer=2, sheetOffset=6, z=1},
			{layer=1, sheetOffset=7, z=1},
			{layer=3, sheetOffset=3, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=9, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=9, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=9, tilemapOfsX=0, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=20,
		zAndLayers={
			{layer=2, sheetOffset=187, z=0},
			{layer=1, sheetOffset=187, z=0},
			{layer=2, sheetOffset=188, z=1},
			{layer=1, sheetOffset=188, z=1},
			{layer=3, sheetOffset=189, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=12, tilemapOfsX=0, tilemapOfsY=32},
			{tilemap=12, tilemapOfsX=32, tilemapOfsY=32}
		},
		size={32, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{layer=2, sheetOffset=4, z=0},
			{layer=1, sheetOffset=5, z=0},
			{layer=2, sheetOffset=6, z=1},
			{layer=1, sheetOffset=7, z=1},
			{layer=3, sheetOffset=3, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=240, tilemapOfsY=0},
			{tilemap=3, tilemapOfsX=0, tilemapOfsY=16}
		},
		size={16, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{layer=2, sheetOffset=4, z=0},
			{layer=1, sheetOffset=5, z=0},
			{layer=2, sheetOffset=6, z=1},
			{layer=1, sheetOffset=7, z=1},
			{layer=3, sheetOffset=3, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=128, tilemapOfsY=32},
			{tilemap=4, tilemapOfsX=160, tilemapOfsY=32}
		},
		size={32, 32},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{layer=2, sheetOffset=4, z=0},
			{layer=1, sheetOffset=5, z=0},
			{layer=2, sheetOffset=6, z=1},
			{layer=1, sheetOffset=7, z=1},
			{layer=3, sheetOffset=3, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=192}
		},
		size={128, 64},
		tilePropsDataRelIndex=20,
		zAndLayers={
			{layer=2, sheetOffset=187, z=0},
			{layer=1, sheetOffset=187, z=0},
			{layer=2, sheetOffset=188, z=1},
			{layer=1, sheetOffset=188, z=1},
			{layer=3, sheetOffset=189, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=3, tilemapOfsX=16, tilemapOfsY=16},
			{tilemap=3, tilemapOfsX=32, tilemapOfsY=16},
			{tilemap=3, tilemapOfsX=48, tilemapOfsY=16}
		},
		size={16, 16},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{layer=2, sheetOffset=190, z=0},
			{layer=1, sheetOffset=190, z=0},
			{layer=2, sheetOffset=191, z=1},
			{layer=1, sheetOffset=191, z=1},
			{layer=3, sheetOffset=192, z=0}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=4, tilemapOfsX=64, tilemapOfsY=32},
			{tilemap=4, tilemapOfsX=192, tilemapOfsY=32},
			{tilemap=4, tilemapOfsX=224, tilemapOfsY=32}
		},
		palAnim=7,
		scroll=17,
		size={32, 32},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{layer=2, sheetOffset=177, z=0},
			{layer=3, sheetOffset=181, z=0},
			{layer=1, sheetOffset=178, z=0},
			{layer=2, sheetOffset=179, z=1},
			{layer=1, sheetOffset=180, z=1}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=14, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=14, tilemapOfsX=32, tilemapOfsY=0},
			{tilemap=14, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={32, 64},
		tilePropsDataRelIndex=5,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=22, z=0},
			{layer=3, sheetOffset=26, z=0},
			{layer=1, sheetOffset=23, z=0},
			{layer=2, sheetOffset=24, z=1},
			{layer=1, sheetOffset=25, z=1}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=4, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=4, tilemapOfsX=32, tilemapOfsY=64},
			{tilemap=4, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={32, 32},
		tilePropsDataRelIndex=5,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=22, z=0},
			{layer=3, sheetOffset=26, z=0},
			{layer=1, sheetOffset=23, z=0},
			{layer=2, sheetOffset=24, z=1},
			{layer=1, sheetOffset=25, z=1}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=3, tilemapOfsX=64, tilemapOfsY=16},
			{tilemap=3, tilemapOfsX=80, tilemapOfsY=16},
			{tilemap=3, tilemapOfsX=96, tilemapOfsY=16}
		},
		size={16, 16},
		tilePropsDataRelIndex=18,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=193, z=0},
			{layer=3, sheetOffset=197, z=0},
			{layer=1, sheetOffset=194, z=0},
			{layer=2, sheetOffset=195, z=1},
			{layer=1, sheetOffset=196, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=192, tilemapOfsY=192},
			{tilemap=16, tilemapOfsX=0, tilemapOfsY=0}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=192, tilemapOfsY=192},
			{tilemap=16, tilemapOfsX=0, tilemapOfsY=0}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=192, tilemapOfsY=192},
			{tilemap=16, tilemapOfsX=0, tilemapOfsY=0}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=192, tilemapOfsY=192},
			{tilemap=16, tilemapOfsX=0, tilemapOfsY=0}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=112, tilemapOfsY=16},
			{tilemap=3, tilemapOfsX=128, tilemapOfsY=16}
		},
		size={16, 16},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{layer=3, sheetOffset=198, z=0},
			{layer=2, sheetOffset=199, z=0},
			{layer=1, sheetOffset=200, z=0},
			{layer=2, sheetOffset=201, z=1},
			{layer=1, sheetOffset=202, z=1}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=4, tilemapOfsX=96, tilemapOfsY=64},
			{tilemap=4, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={32, 32},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{layer=2, sheetOffset=140, z=0},
			{layer=1, sheetOffset=140, z=0},
			{layer=2, sheetOffset=141, z=1},
			{layer=1, sheetOffset=141, z=1},
			{layer=3, sheetOffset=142, z=0}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=4, tilemapOfsX=160, tilemapOfsY=64},
			{tilemap=4, tilemapOfsX=192, tilemapOfsY=64},
			{tilemap=4, tilemapOfsX=224, tilemapOfsY=64}
		},
		palAnim=1,
		size={32, 32},
		tilePropsDataRelIndex=21,
		zAndLayers={
			{layer=2, sheetOffset=149, z=0},
			{layer=3, sheetOffset=151, z=0},
			{layer=1, sheetOffset=149, z=0},
			{layer=2, sheetOffset=150, z=1},
			{layer=1, sheetOffset=150, z=1}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=14, tilemapOfsX=96, tilemapOfsY=0},
			{tilemap=14, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=14, tilemapOfsX=160, tilemapOfsY=0}
		},
		size={32, 64},
		tilePropsDataRelIndex=12,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=72, z=0},
			{layer=3, sheetOffset=76, z=0},
			{layer=1, sheetOffset=73, z=0},
			{layer=2, sheetOffset=74, z=1},
			{layer=1, sheetOffset=75, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=64, tilemapOfsY=16},
			{tilemap=3, tilemapOfsX=80, tilemapOfsY=16}
		},
		size={16, 16},
		tilePropsDataRelIndex=18,
		zAndLayers={
			{layer=2, sheetOffset=203, z=0},
			{layer=1, sheetOffset=204, z=0},
			{layer=2, sheetOffset=205, z=1},
			{layer=1, sheetOffset=206, z=1},
			{layer=3, sheetOffset=207, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=9, tilemapOfsX=192, tilemapOfsY=64},
			{tilemap=9, tilemapOfsX=0, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=9, tilemapOfsX=192, tilemapOfsY=64},
			{tilemap=9, tilemapOfsX=0, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=12, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=12, tilemapOfsX=32, tilemapOfsY=0},
			{tilemap=12, tilemapOfsX=64, tilemapOfsY=0}
		},
		scroll=1,
		size={32, 16},
		tilePropsDataRelIndex=24,
		zAndLayers={
			{layer=2, sheetOffset=172, z=0},
			{layer=1, sheetOffset=173, z=0},
			{layer=2, sheetOffset=174, z=1},
			{layer=1, sheetOffset=175, z=1},
			{layer=3, sheetOffset=176, z=0}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=5, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=5, tilemapOfsX=192, tilemapOfsY=192},
			{tilemap=16, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		tilePropsDataRelIndex=10,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=104, z=0},
			{layer=3, sheetOffset=68, z=0},
			{layer=1, sheetOffset=65, z=0},
			{layer=2, sheetOffset=105, z=1},
			{layer=1, sheetOffset=67, z=1}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=7, tilemapOfsX=64, tilemapOfsY=32},
			{tilemap=7, tilemapOfsX=128, tilemapOfsY=32},
			{tilemap=7, tilemapOfsX=192, tilemapOfsY=32}
		},
		scroll=2,
		size={64, 32},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{layer=2, sheetOffset=130, z=0},
			{layer=1, sheetOffset=131, z=0},
			{layer=2, sheetOffset=132, z=1},
			{layer=1, sheetOffset=133, z=1},
			{layer=3, sheetOffset=134, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=3, tilemapOfsX=144, tilemapOfsY=16},
			{tilemap=3, tilemapOfsX=160, tilemapOfsY=16},
			{tilemap=3, tilemapOfsX=176, tilemapOfsY=16}
		},
		scroll=20,
		size={16, 16},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{layer=2, sheetOffset=208, z=0},
			{layer=1, sheetOffset=209, z=0},
			{layer=2, sheetOffset=210, z=1},
			{layer=1, sheetOffset=211, z=1},
			{layer=3, sheetOffset=212, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=14, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=14, tilemapOfsX=224, tilemapOfsY=0},
			{tilemap=14, tilemapOfsX=0, tilemapOfsY=64}
		},
		scroll=2,
		size={32, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{layer=2, sheetOffset=213, z=0},
			{layer=1, sheetOffset=214, z=0},
			{layer=2, sheetOffset=215, z=1},
			{layer=1, sheetOffset=216, z=1},
			{layer=3, sheetOffset=217, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=16, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=16, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=16, tilemapOfsX=0, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{layer=2, sheetOffset=140, z=0},
			{layer=1, sheetOffset=140, z=0},
			{layer=2, sheetOffset=141, z=1},
			{layer=1, sheetOffset=141, z=1},
			{layer=3, sheetOffset=142, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=16, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=16, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=16, tilemapOfsX=0, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{layer=2, sheetOffset=140, z=0},
			{layer=1, sheetOffset=140, z=0},
			{layer=2, sheetOffset=141, z=1},
			{layer=1, sheetOffset=141, z=1},
			{layer=3, sheetOffset=142, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=4, tilemapOfsX=64, tilemapOfsY=32},
			{tilemap=4, tilemapOfsX=96, tilemapOfsY=32}
		},
		scroll=2,
		size={32, 32},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{layer=2, sheetOffset=130, z=0},
			{layer=1, sheetOffset=131, z=0},
			{layer=2, sheetOffset=132, z=1},
			{layer=1, sheetOffset=133, z=1},
			{layer=3, sheetOffset=134, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=16, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=16, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{layer=3, sheetOffset=218, z=0},
			{layer=2, sheetOffset=219, z=0},
			{layer=1, sheetOffset=220, z=0},
			{layer=2, sheetOffset=221, z=1},
			{layer=1, sheetOffset=222, z=1}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=192}
		},
		size={128, 64},
		tilePropsDataRelIndex=20,
		zAndLayers={
			{layer=2, sheetOffset=187, z=0},
			{layer=1, sheetOffset=187, z=0},
			{layer=2, sheetOffset=188, z=1},
			{layer=1, sheetOffset=188, z=1},
			{layer=3, sheetOffset=189, z=0}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=4, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=4, tilemapOfsX=32, tilemapOfsY=64},
			{tilemap=4, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={32, 32},
		tilePropsDataRelIndex=5,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=22, z=0},
			{layer=3, sheetOffset=26, z=0},
			{layer=1, sheetOffset=23, z=0},
			{layer=2, sheetOffset=24, z=1},
			{layer=1, sheetOffset=25, z=1}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=3, tilemapOfsX=192, tilemapOfsY=16},
			{tilemap=3, tilemapOfsX=208, tilemapOfsY=16},
			{tilemap=3, tilemapOfsX=224, tilemapOfsY=16}
		},
		size={16, 16},
		tilePropsDataRelIndex=18,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=121, z=0},
			{layer=3, sheetOffset=26, z=0},
			{layer=1, sheetOffset=122, z=0},
			{layer=2, sheetOffset=123, z=1},
			{layer=1, sheetOffset=124, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=111, z=0},
			{layer=2, sheetOffset=112, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=115, z=1}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=4, tilemapOfsX=0, tilemapOfsY=96},
			{tilemap=4, tilemapOfsX=32, tilemapOfsY=96},
			{tilemap=4, tilemapOfsX=64, tilemapOfsY=96}
		},
		size={32, 32},
		tilePropsDataRelIndex=17,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=116, z=0},
			{layer=3, sheetOffset=120, z=0},
			{layer=1, sheetOffset=117, z=0},
			{layer=2, sheetOffset=118, z=1},
			{layer=1, sheetOffset=119, z=1}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=4, tilemapOfsX=96, tilemapOfsY=96},
			{tilemap=4, tilemapOfsX=128, tilemapOfsY=96},
			{tilemap=4, tilemapOfsX=160, tilemapOfsY=96}
		},
		size={32, 32},
		tilePropsDataRelIndex=5,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=22, z=0},
			{layer=3, sheetOffset=26, z=0},
			{layer=1, sheetOffset=23, z=0},
			{layer=2, sheetOffset=24, z=1},
			{layer=1, sheetOffset=25, z=1}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=4, tilemapOfsX=96, tilemapOfsY=96},
			{tilemap=4, tilemapOfsX=128, tilemapOfsY=96},
			{tilemap=4, tilemapOfsX=160, tilemapOfsY=96}
		},
		size={32, 32},
		tilePropsDataRelIndex=5,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=22, z=0},
			{layer=3, sheetOffset=26, z=0},
			{layer=1, sheetOffset=23, z=0},
			{layer=2, sheetOffset=24, z=1},
			{layer=1, sheetOffset=25, z=1}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=10, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=10, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=10, tilemapOfsX=128, tilemapOfsY=128}
		},
		palAnim=1,
		size={128, 64},
		tilePropsDataRelIndex=21,
		zAndLayers={
			{layer=2, sheetOffset=149, z=0},
			{layer=3, sheetOffset=151, z=0},
			{layer=1, sheetOffset=149, z=0},
			{layer=2, sheetOffset=150, z=1},
			{layer=1, sheetOffset=150, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=11, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=11, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=11, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=11, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=11, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=11, tilemapOfsX=64, tilemapOfsY=0},
			{tilemap=16, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=2, sheetOffset=223, z=0},
			{layer=1, sheetOffset=224, z=0},
			{layer=2, sheetOffset=225, z=1},
			{layer=1, sheetOffset=226, z=1},
			{layer=3, sheetOffset=227, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=11, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=11, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=14, tilemapOfsX=32, tilemapOfsY=64},
			{tilemap=14, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={32, 64},
		tilePropsDataRelIndex=12,
		zAndLayers={
			{layer=3, sheetOffset=228, z=0},
			{layer=2, sheetOffset=229, z=0},
			{layer=1, sheetOffset=230, z=0},
			{layer=2, sheetOffset=231, z=1},
			{layer=1, sheetOffset=232, z=1}
		}
	},
	{
		layerTilemaps={},
		size={16, 16},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{layer=3, sheetOffset=69, z=0},
			{layer=2, sheetOffset=70, z=0},
			{layer=1, sheetOffset=70, z=0},
			{layer=2, sheetOffset=71, z=1},
			{layer=1, sheetOffset=71, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1},
			{layer=3, sheetOffset=27, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1},
			{layer=3, sheetOffset=27, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=64, tilemapOfsY=128},
			{tilemap=11, tilemapOfsX=128, tilemapOfsY=128}
		},
		palAnim=6,
		size={64, 64},
		tilePropsDataRelIndex=23,
		zAndLayers={
			{layer=2, sheetOffset=167, z=0},
			{layer=1, sheetOffset=168, z=0},
			{layer=2, sheetOffset=169, z=1},
			{layer=1, sheetOffset=170, z=1},
			{layer=3, sheetOffset=171, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=4, tilemapOfsX=96, tilemapOfsY=0}
		},
		scroll=4,
		size={32, 32},
		tilePropsDataRelIndex=7,
		zAndLayers={
			{layer=3, sheetOffset=48, z=0},
			{layer=2, sheetOffset=44, z=0},
			{layer=1, sheetOffset=45, z=0},
			{layer=2, sheetOffset=46, z=1},
			{layer=1, sheetOffset=47, z=1}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=16, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=16, tilemapOfsX=64, tilemapOfsY=128},
			{tilemap=16, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{layer=2, sheetOffset=140, z=0},
			{layer=1, sheetOffset=140, z=0},
			{layer=2, sheetOffset=141, z=1},
			{layer=1, sheetOffset=141, z=1},
			{layer=3, sheetOffset=142, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=4, tilemapOfsX=96, tilemapOfsY=64},
			{tilemap=4, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={32, 32},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{layer=2, sheetOffset=140, z=0},
			{layer=1, sheetOffset=140, z=0},
			{layer=2, sheetOffset=141, z=1},
			{layer=1, sheetOffset=141, z=1},
			{layer=3, sheetOffset=142, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=7, tilemapOfsX=64, tilemapOfsY=32},
			{tilemap=7, tilemapOfsX=128, tilemapOfsY=32}
		},
		scroll=2,
		size={64, 32},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{layer=2, sheetOffset=130, z=0},
			{layer=1, sheetOffset=131, z=0},
			{layer=2, sheetOffset=132, z=1},
			{layer=1, sheetOffset=133, z=1},
			{layer=3, sheetOffset=134, z=0}
		}
	},
	{
		layerTilemaps={
			[2]={tilemap=4, tilemapOfsX=32, tilemapOfsY=0}
		},
		scroll=8,
		size={32, 32},
		tilePropsDataRelIndex=3,
		zAndLayers={
			{layer=3, sheetOffset=8, z=0},
			{layer=2, sheetOffset=9, z=0},
			{layer=1, sheetOffset=10, z=0},
			{layer=2, sheetOffset=11, z=1},
			{layer=1, sheetOffset=12, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=12, tilemapOfsX=64, tilemapOfsY=32},
			{tilemap=12, tilemapOfsX=32, tilemapOfsY=0},
			{tilemap=12, tilemapOfsX=96, tilemapOfsY=32}
		},
		size={32, 16},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{layer=2, sheetOffset=172, z=0},
			{layer=1, sheetOffset=173, z=0},
			{layer=2, sheetOffset=174, z=1},
			{layer=1, sheetOffset=175, z=1},
			{layer=3, sheetOffset=176, z=0}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=16, tilemapOfsX=192, tilemapOfsY=128},
			{tilemap=16, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=16, tilemapOfsX=64, tilemapOfsY=192}
		},
		size={64, 64},
		tilePropsDataRelIndex=18,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=121, z=0},
			{layer=3, sheetOffset=26, z=0},
			{layer=1, sheetOffset=122, z=0},
			{layer=2, sheetOffset=123, z=1},
			{layer=1, sheetOffset=124, z=1}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=5, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=5, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=5, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{layer=2, sheetOffset=140, z=0},
			{layer=1, sheetOffset=140, z=0},
			{layer=2, sheetOffset=141, z=1},
			{layer=1, sheetOffset=141, z=1},
			{layer=3, sheetOffset=142, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=16, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=16, tilemapOfsX=192, tilemapOfsY=192},
			{tilemap=17, tilemapOfsX=0, tilemapOfsY=0}
		},
		size={64, 64},
		tilePropsDataRelIndex=20,
		zAndLayers={
			{layer=2, sheetOffset=233, z=0},
			{layer=1, sheetOffset=233, z=0},
			{layer=2, sheetOffset=234, z=1},
			{layer=1, sheetOffset=234, z=1},
			{layer=3, sheetOffset=235, z=0}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=3, tilemapOfsX=48, tilemapOfsY=0},
			{tilemap=3, tilemapOfsX=64, tilemapOfsY=0},
			{tilemap=3, tilemapOfsX=80, tilemapOfsY=0}
		},
		size={16, 16},
		tilePropsDataRelIndex=17,
		zAndLayers={
			{layer=3, sheetOffset=120, z=0},
			{layer=2, sheetOffset=116, z=0},
			{layer=1, sheetOffset=117, z=0},
			{layer=2, sheetOffset=118, z=1},
			{layer=1, sheetOffset=119, z=1}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=17, tilemapOfsX=64, tilemapOfsY=0},
			{tilemap=17, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=17, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={64, 64},
		tilePropsDataRelIndex=26,
		zAndLayers={
			{layer=2, sheetOffset=236, z=0},
			{layer=1, sheetOffset=237, z=0},
			{layer=2, sheetOffset=238, z=1},
			{layer=1, sheetOffset=239, z=1},
			{layer=3, sheetOffset=240, z=0}
		}
	},
	{
		layerTilemaps={},
		size={16, 16},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{layer=3, sheetOffset=69, z=0},
			{layer=2, sheetOffset=70, z=0},
			{layer=1, sheetOffset=70, z=0},
			{layer=2, sheetOffset=71, z=1},
			{layer=1, sheetOffset=71, z=1}
		}
	},
	{
		layerTilemaps={},
		size={16, 16},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{layer=3, sheetOffset=69, z=0},
			{layer=2, sheetOffset=70, z=0},
			{layer=1, sheetOffset=70, z=0},
			{layer=2, sheetOffset=71, z=1},
			{layer=1, sheetOffset=71, z=1}
		}
	},
	{
		layerTilemaps={},
		size={16, 16},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{layer=3, sheetOffset=69, z=0},
			{layer=2, sheetOffset=70, z=0},
			{layer=1, sheetOffset=70, z=0},
			{layer=2, sheetOffset=71, z=1},
			{layer=1, sheetOffset=71, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1},
			{layer=3, sheetOffset=27, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={},
		size={16, 16},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{layer=3, sheetOffset=69, z=0},
			{layer=2, sheetOffset=70, z=0},
			{layer=1, sheetOffset=70, z=0},
			{layer=2, sheetOffset=71, z=1},
			{layer=1, sheetOffset=71, z=1}
		}
	},
	{
		layerTilemaps={},
		size={16, 16},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{layer=3, sheetOffset=69, z=0},
			{layer=2, sheetOffset=70, z=0},
			{layer=1, sheetOffset=70, z=0},
			{layer=2, sheetOffset=71, z=1},
			{layer=1, sheetOffset=71, z=1}
		}
	},
	{
		layerTilemaps={},
		size={16, 16},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{layer=3, sheetOffset=69, z=0},
			{layer=2, sheetOffset=70, z=0},
			{layer=1, sheetOffset=70, z=0},
			{layer=2, sheetOffset=71, z=1},
			{layer=1, sheetOffset=71, z=1}
		}
	},
	{
		layerTilemaps={},
		size={16, 16},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{layer=3, sheetOffset=69, z=0},
			{layer=2, sheetOffset=70, z=0},
			{layer=1, sheetOffset=70, z=0},
			{layer=2, sheetOffset=71, z=1},
			{layer=1, sheetOffset=71, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=14, tilemapOfsX=96, tilemapOfsY=64},
			{tilemap=14, tilemapOfsX=128, tilemapOfsY=64}
		},
		scroll=5,
		size={32, 64},
		tilePropsDataRelIndex=27,
		zAndLayers={
			{layer=2, sheetOffset=241, z=0},
			{layer=1, sheetOffset=242, z=0},
			{layer=2, sheetOffset=243, z=1},
			{layer=1, sheetOffset=244, z=1},
			{layer=3, sheetOffset=245, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		tilePropsDataRelIndex=14,
		zAndLayers={
			{layer=3, sheetOffset=96, z=0},
			{layer=2, sheetOffset=246, z=0},
			{layer=1, sheetOffset=247, z=0},
			{layer=2, sheetOffset=248, z=1},
			{layer=1, sheetOffset=249, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=14, tilemapOfsX=96, tilemapOfsY=64},
			{tilemap=14, tilemapOfsX=128, tilemapOfsY=64}
		},
		scroll=5,
		size={32, 64},
		tilePropsDataRelIndex=27,
		zAndLayers={
			{layer=2, sheetOffset=241, z=0},
			{layer=1, sheetOffset=242, z=0},
			{layer=2, sheetOffset=243, z=1},
			{layer=1, sheetOffset=244, z=1},
			{layer=3, sheetOffset=245, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=14, tilemapOfsX=96, tilemapOfsY=64},
			{tilemap=14, tilemapOfsX=128, tilemapOfsY=64}
		},
		scroll=5,
		size={32, 64},
		tilePropsDataRelIndex=27,
		zAndLayers={
			{layer=2, sheetOffset=250, z=0},
			{layer=1, sheetOffset=251, z=0},
			{layer=2, sheetOffset=252, z=1},
			{layer=1, sheetOffset=253, z=1},
			{layer=3, sheetOffset=254, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=14, tilemapOfsX=96, tilemapOfsY=64},
			{tilemap=14, tilemapOfsX=128, tilemapOfsY=64}
		},
		scroll=5,
		size={32, 64},
		tilePropsDataRelIndex=27,
		zAndLayers={
			{layer=2, sheetOffset=241, z=0},
			{layer=1, sheetOffset=242, z=0},
			{layer=2, sheetOffset=243, z=1},
			{layer=1, sheetOffset=244, z=1},
			{layer=3, sheetOffset=245, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=18, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=18, tilemapOfsX=16, tilemapOfsY=0}
		},
		scroll=2,
		size={16, 32},
		tilePropsDataRelIndex=28,
		zAndLayers={
			{layer=2, sheetOffset=255, z=0},
			{layer=1, sheetOffset=256, z=0},
			{layer=2, sheetOffset=257, z=1},
			{layer=1, sheetOffset=258, z=1},
			{layer=3, sheetOffset=259, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		tilePropsDataRelIndex=14,
		zAndLayers={
			{layer=2, sheetOffset=246, z=0},
			{layer=1, sheetOffset=247, z=0},
			{layer=2, sheetOffset=248, z=1},
			{layer=1, sheetOffset=249, z=1},
			{layer=3, sheetOffset=96, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={128, 64},
		tilePropsDataRelIndex=14,
		zAndLayers={
			{layer=3, sheetOffset=96, z=0},
			{layer=2, sheetOffset=246, z=0},
			{layer=1, sheetOffset=247, z=0},
			{layer=2, sheetOffset=248, z=1},
			{layer=1, sheetOffset=249, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=14, tilemapOfsX=96, tilemapOfsY=64},
			{tilemap=14, tilemapOfsX=128, tilemapOfsY=64}
		},
		scroll=5,
		size={32, 64},
		tilePropsDataRelIndex=27,
		zAndLayers={
			{layer=2, sheetOffset=241, z=0},
			{layer=1, sheetOffset=242, z=0},
			{layer=2, sheetOffset=243, z=1},
			{layer=1, sheetOffset=244, z=1},
			{layer=3, sheetOffset=245, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=17, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=29,
		zAndLayers={
			{layer=2, sheetOffset=260, z=0},
			{layer=1, sheetOffset=261, z=0},
			{layer=2, sheetOffset=262, z=1},
			{layer=1, sheetOffset=263, z=1},
			{layer=3, sheetOffset=264, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=17, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=30,
		zAndLayers={
			{layer=2, sheetOffset=265, z=0},
			{layer=1, sheetOffset=266, z=0},
			{layer=2, sheetOffset=267, z=1},
			{layer=1, sheetOffset=268, z=1},
			{layer=3, sheetOffset=269, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=17, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=29,
		zAndLayers={
			{layer=2, sheetOffset=260, z=0},
			{layer=1, sheetOffset=261, z=0},
			{layer=2, sheetOffset=262, z=1},
			{layer=1, sheetOffset=263, z=1},
			{layer=3, sheetOffset=264, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=192, tilemapOfsY=96},
			{tilemap=4, tilemapOfsX=224, tilemapOfsY=96}
		},
		size={32, 32},
		tilePropsDataRelIndex=30,
		zAndLayers={
			{layer=2, sheetOffset=270, z=0},
			{layer=1, sheetOffset=271, z=0},
			{layer=2, sheetOffset=272, z=1},
			{layer=1, sheetOffset=273, z=1},
			{layer=3, sheetOffset=274, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=17, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=30,
		zAndLayers={
			{layer=2, sheetOffset=265, z=0},
			{layer=1, sheetOffset=266, z=0},
			{layer=2, sheetOffset=267, z=1},
			{layer=1, sheetOffset=268, z=1},
			{layer=3, sheetOffset=269, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=17, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1},
			{layer=3, sheetOffset=27, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=17, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1},
			{layer=3, sheetOffset=27, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=17, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1},
			{layer=3, sheetOffset=27, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=17, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1},
			{layer=3, sheetOffset=27, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=17, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1},
			{layer=3, sheetOffset=27, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		tilePropsDataRelIndex=31,
		zAndLayers={
			{layer=2, sheetOffset=275, z=0},
			{layer=1, sheetOffset=276, z=0},
			{layer=2, sheetOffset=277, z=1},
			{layer=1, sheetOffset=278, z=1},
			{layer=3, sheetOffset=279, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		tilePropsDataRelIndex=31,
		zAndLayers={
			{layer=2, sheetOffset=275, z=0},
			{layer=1, sheetOffset=276, z=0},
			{layer=2, sheetOffset=277, z=1},
			{layer=1, sheetOffset=278, z=1},
			{layer=3, sheetOffset=279, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		tilePropsDataRelIndex=31,
		zAndLayers={
			{layer=2, sheetOffset=275, z=0},
			{layer=1, sheetOffset=276, z=0},
			{layer=2, sheetOffset=277, z=1},
			{layer=1, sheetOffset=278, z=1},
			{layer=3, sheetOffset=279, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=17, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=17, tilemapOfsX=192, tilemapOfsY=128},
			{tilemap=17, tilemapOfsX=0, tilemapOfsY=192}
		},
		size={64, 64},
		tilePropsDataRelIndex=29,
		zAndLayers={
			{layer=2, sheetOffset=280, z=0},
			{layer=1, sheetOffset=281, z=0},
			{layer=2, sheetOffset=282, z=1},
			{layer=1, sheetOffset=283, z=1},
			{layer=3, sheetOffset=284, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=32,
		zAndLayers={
			{layer=2, sheetOffset=285, z=0},
			{layer=1, sheetOffset=286, z=0},
			{layer=2, sheetOffset=287, z=1},
			{layer=1, sheetOffset=288, z=1},
			{layer=3, sheetOffset=289, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=31,
		zAndLayers={
			{layer=2, sheetOffset=290, z=0},
			{layer=1, sheetOffset=291, z=0},
			{layer=2, sheetOffset=292, z=1},
			{layer=1, sheetOffset=293, z=1},
			{layer=3, sheetOffset=294, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=64, tilemapOfsY=192},
			{tilemap=17, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={64, 64},
		tilePropsDataRelIndex=33,
		zAndLayers={
			{layer=2, sheetOffset=295, z=0},
			{layer=1, sheetOffset=296, z=0},
			{layer=2, sheetOffset=297, z=1},
			{layer=1, sheetOffset=298, z=1},
			{layer=3, sheetOffset=299, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=30,
		zAndLayers={
			{layer=2, sheetOffset=270, z=0},
			{layer=1, sheetOffset=271, z=0},
			{layer=2, sheetOffset=272, z=1},
			{layer=1, sheetOffset=273, z=1},
			{layer=3, sheetOffset=274, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=240, tilemapOfsY=16},
			{tilemap=3, tilemapOfsX=0, tilemapOfsY=32}
		},
		size={16, 16},
		tilePropsDataRelIndex=30,
		zAndLayers={
			{layer=2, sheetOffset=270, z=0},
			{layer=1, sheetOffset=271, z=0},
			{layer=2, sheetOffset=272, z=1},
			{layer=1, sheetOffset=273, z=1},
			{layer=3, sheetOffset=274, z=0}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=3, tilemapOfsX=16, tilemapOfsY=32},
			{tilemap=3, tilemapOfsX=32, tilemapOfsY=32},
			{tilemap=3, tilemapOfsX=48, tilemapOfsY=32}
		},
		size={16, 16},
		tilePropsDataRelIndex=34,
		zAndLayers={
			{layer=2, sheetOffset=300, z=0},
			{layer=3, sheetOffset=304, z=0},
			{layer=1, sheetOffset=301, z=0},
			{layer=2, sheetOffset=302, z=1},
			{layer=1, sheetOffset=303, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=64, tilemapOfsY=32},
			{tilemap=3, tilemapOfsX=80, tilemapOfsY=32}
		},
		size={16, 16},
		tilePropsDataRelIndex=30,
		zAndLayers={
			{layer=2, sheetOffset=305, z=0},
			{layer=1, sheetOffset=306, z=0},
			{layer=2, sheetOffset=307, z=1},
			{layer=1, sheetOffset=308, z=1},
			{layer=3, sheetOffset=309, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=192, tilemapOfsY=192},
			{tilemap=20, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=5, tilemapOfsX=128, tilemapOfsY=128}
		},
		scroll=18,
		size={64, 64},
		tilePropsDataRelIndex=33,
		zAndLayers={
			{layer=3, sheetOffset=310, z=0},
			{layer=2, sheetOffset=311, z=0},
			{layer=1, sheetOffset=312, z=0},
			{layer=2, sheetOffset=313, z=1},
			{layer=1, sheetOffset=314, z=1}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=14, tilemapOfsX=160, tilemapOfsY=64},
			{tilemap=14, tilemapOfsX=192, tilemapOfsY=64},
			{tilemap=14, tilemapOfsX=224, tilemapOfsY=64}
		},
		size={32, 64},
		tilePropsDataRelIndex=35,
		zAndLayers={
			{layer=2, sheetOffset=315, z=0},
			{layer=1, sheetOffset=316, z=0},
			{layer=2, sheetOffset=317, z=1},
			{layer=1, sheetOffset=318, z=1},
			{layer=3, sheetOffset=319, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=20, tilemapOfsX=64, tilemapOfsY=0},
			{tilemap=20, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=20, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={64, 64},
		tilePropsDataRelIndex=35,
		zAndLayers={
			{layer=2, sheetOffset=315, z=0},
			{layer=1, sheetOffset=316, z=0},
			{layer=2, sheetOffset=317, z=1},
			{layer=1, sheetOffset=318, z=1},
			{layer=3, sheetOffset=319, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=20, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=20, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=36,
		zAndLayers={
			{layer=2, sheetOffset=320, z=0},
			{layer=1, sheetOffset=321, z=0},
			{layer=2, sheetOffset=322, z=1},
			{layer=1, sheetOffset=323, z=1},
			{layer=3, sheetOffset=324, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=20, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=20, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=35,
		zAndLayers={
			{layer=2, sheetOffset=325, z=0},
			{layer=1, sheetOffset=326, z=0},
			{layer=2, sheetOffset=327, z=1},
			{layer=1, sheetOffset=328, z=1},
			{layer=3, sheetOffset=329, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=96, tilemapOfsY=32},
			{tilemap=3, tilemapOfsX=112, tilemapOfsY=32}
		},
		size={16, 16},
		tilePropsDataRelIndex=35,
		zAndLayers={
			{layer=2, sheetOffset=330, z=0},
			{layer=1, sheetOffset=331, z=0},
			{layer=2, sheetOffset=332, z=1},
			{layer=1, sheetOffset=333, z=1},
			{layer=3, sheetOffset=334, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=20, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=20, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=20, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=32,
		zAndLayers={
			{layer=2, sheetOffset=335, z=0},
			{layer=1, sheetOffset=336, z=0},
			{layer=2, sheetOffset=337, z=1},
			{layer=1, sheetOffset=338, z=1},
			{layer=3, sheetOffset=339, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=20, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=20, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=20, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=32,
		zAndLayers={
			{layer=2, sheetOffset=335, z=0},
			{layer=1, sheetOffset=336, z=0},
			{layer=2, sheetOffset=337, z=1},
			{layer=1, sheetOffset=338, z=1},
			{layer=3, sheetOffset=339, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=20, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=20, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=20, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=32,
		zAndLayers={
			{layer=2, sheetOffset=335, z=0},
			{layer=1, sheetOffset=336, z=0},
			{layer=2, sheetOffset=337, z=1},
			{layer=1, sheetOffset=338, z=1},
			{layer=3, sheetOffset=339, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=20, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=20, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=32,
		zAndLayers={
			{layer=2, sheetOffset=340, z=0},
			{layer=1, sheetOffset=341, z=0},
			{layer=2, sheetOffset=342, z=1},
			{layer=1, sheetOffset=343, z=1},
			{layer=3, sheetOffset=329, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=20, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=20, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=20, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=32,
		zAndLayers={
			{layer=2, sheetOffset=335, z=0},
			{layer=1, sheetOffset=336, z=0},
			{layer=2, sheetOffset=337, z=1},
			{layer=1, sheetOffset=338, z=1},
			{layer=3, sheetOffset=339, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=20, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=20, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=32,
		zAndLayers={
			{layer=2, sheetOffset=340, z=0},
			{layer=1, sheetOffset=341, z=0},
			{layer=2, sheetOffset=342, z=1},
			{layer=1, sheetOffset=343, z=1},
			{layer=3, sheetOffset=329, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=20, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=20, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=32,
		zAndLayers={
			{layer=2, sheetOffset=340, z=0},
			{layer=1, sheetOffset=341, z=0},
			{layer=2, sheetOffset=342, z=1},
			{layer=1, sheetOffset=343, z=1},
			{layer=3, sheetOffset=329, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=4, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=4, tilemapOfsX=32, tilemapOfsY=128},
			{tilemap=4, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={32, 32},
		tilePropsDataRelIndex=32,
		zAndLayers={
			{layer=2, sheetOffset=335, z=0},
			{layer=1, sheetOffset=336, z=0},
			{layer=2, sheetOffset=337, z=1},
			{layer=1, sheetOffset=338, z=1},
			{layer=3, sheetOffset=339, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=3, tilemapOfsX=128, tilemapOfsY=32},
			{tilemap=3, tilemapOfsX=144, tilemapOfsY=32},
			{tilemap=3, tilemapOfsX=160, tilemapOfsY=32}
		},
		size={16, 16},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=344, z=0},
			{layer=1, sheetOffset=345, z=0},
			{layer=2, sheetOffset=346, z=1},
			{layer=1, sheetOffset=347, z=1},
			{layer=3, sheetOffset=348, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=16, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=16, tilemapOfsX=64, tilemapOfsY=128},
			{tilemap=16, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{layer=2, sheetOffset=140, z=0},
			{layer=1, sheetOffset=140, z=0},
			{layer=2, sheetOffset=141, z=1},
			{layer=1, sheetOffset=141, z=1},
			{layer=3, sheetOffset=142, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=9, tilemapOfsX=64, tilemapOfsY=128},
			{tilemap=9, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{layer=2, sheetOffset=140, z=0},
			{layer=1, sheetOffset=140, z=0},
			{layer=2, sheetOffset=141, z=1},
			{layer=1, sheetOffset=141, z=1},
			{layer=3, sheetOffset=142, z=0}
		}
	},
	{
		colorMath=3,
		layerTilemaps={
			{tilemap=3, tilemapOfsX=176, tilemapOfsY=32},
			{tilemap=3, tilemapOfsX=192, tilemapOfsY=32},
			{tilemap=3, tilemapOfsX=208, tilemapOfsY=32}
		},
		size={16, 16},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{layer=2, sheetOffset=140, z=0},
			{layer=3, sheetOffset=142, z=0},
			{layer=1, sheetOffset=140, z=0},
			{layer=2, sheetOffset=141, z=1},
			{layer=1, sheetOffset=141, z=1}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=16, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=16, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{layer=2, sheetOffset=140, z=0},
			{layer=1, sheetOffset=140, z=0},
			{layer=2, sheetOffset=141, z=1},
			{layer=1, sheetOffset=141, z=1},
			{layer=3, sheetOffset=142, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=16, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=16, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{layer=2, sheetOffset=140, z=0},
			{layer=1, sheetOffset=140, z=0},
			{layer=2, sheetOffset=141, z=1},
			{layer=1, sheetOffset=141, z=1},
			{layer=3, sheetOffset=142, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=20, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=20, tilemapOfsX=64, tilemapOfsY=128},
			{tilemap=20, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=54, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=57, z=1},
			{layer=3, sheetOffset=58, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=20, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=20, tilemapOfsX=64, tilemapOfsY=128},
			{tilemap=20, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=54, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=57, z=1},
			{layer=3, sheetOffset=58, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=20, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=20, tilemapOfsX=64, tilemapOfsY=128},
			{tilemap=20, tilemapOfsX=128, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=54, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=57, z=1},
			{layer=3, sheetOffset=58, z=0}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=4, tilemapOfsX=96, tilemapOfsY=128},
			{tilemap=4, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=4, tilemapOfsX=160, tilemapOfsY=128}
		},
		size={32, 32},
		tilePropsDataRelIndex=37,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=349, z=0},
			{layer=3, sheetOffset=353, z=0},
			{layer=1, sheetOffset=350, z=0},
			{layer=2, sheetOffset=351, z=1},
			{layer=1, sheetOffset=352, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=11, tilemapOfsX=64, tilemapOfsY=128},
			{tilemap=11, tilemapOfsX=128, tilemapOfsY=128}
		},
		palAnim=6,
		size={64, 64},
		tilePropsDataRelIndex=23,
		zAndLayers={
			{layer=2, sheetOffset=167, z=0},
			{layer=1, sheetOffset=168, z=0},
			{layer=2, sheetOffset=169, z=1},
			{layer=1, sheetOffset=170, z=1},
			{layer=3, sheetOffset=171, z=0}
		}
	},
	{
		layerTilemaps={},
		size={16, 16},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{layer=3, sheetOffset=69, z=0},
			{layer=2, sheetOffset=70, z=0},
			{layer=1, sheetOffset=70, z=0},
			{layer=2, sheetOffset=71, z=1},
			{layer=1, sheetOffset=71, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=64, tilemapOfsY=192},
			{tilemap=17, tilemapOfsX=128, tilemapOfsY=192}
		},
		palAnim=9,
		size={64, 64},
		tilePropsDataRelIndex=33,
		zAndLayers={
			{layer=2, sheetOffset=295, z=0},
			{layer=1, sheetOffset=296, z=0},
			{layer=2, sheetOffset=297, z=1},
			{layer=1, sheetOffset=298, z=1},
			{layer=3, sheetOffset=299, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=9, tilemapOfsX=192, tilemapOfsY=64},
			{tilemap=9, tilemapOfsX=0, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=31,
		zAndLayers={
			{layer=2, sheetOffset=290, z=0},
			{layer=1, sheetOffset=291, z=0},
			{layer=2, sheetOffset=292, z=1},
			{layer=1, sheetOffset=293, z=1},
			{layer=3, sheetOffset=294, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=32,
		zAndLayers={
			{layer=2, sheetOffset=285, z=0},
			{layer=1, sheetOffset=286, z=0},
			{layer=2, sheetOffset=287, z=1},
			{layer=1, sheetOffset=288, z=1},
			{layer=3, sheetOffset=289, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=64, tilemapOfsY=192},
			{tilemap=17, tilemapOfsX=128, tilemapOfsY=192}
		},
		palAnim=9,
		size={64, 64},
		tilePropsDataRelIndex=33,
		zAndLayers={
			{layer=2, sheetOffset=295, z=0},
			{layer=1, sheetOffset=296, z=0},
			{layer=2, sheetOffset=297, z=1},
			{layer=1, sheetOffset=298, z=1},
			{layer=3, sheetOffset=299, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=64, tilemapOfsY=192},
			{tilemap=17, tilemapOfsX=128, tilemapOfsY=192}
		},
		palAnim=9,
		size={64, 64},
		tilePropsDataRelIndex=33,
		zAndLayers={
			{layer=2, sheetOffset=295, z=0},
			{layer=1, sheetOffset=296, z=0},
			{layer=2, sheetOffset=297, z=1},
			{layer=1, sheetOffset=298, z=1},
			{layer=3, sheetOffset=299, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=64, tilemapOfsY=192},
			{tilemap=17, tilemapOfsX=128, tilemapOfsY=192}
		},
		palAnim=9,
		size={64, 64},
		tilePropsDataRelIndex=33,
		zAndLayers={
			{layer=2, sheetOffset=295, z=0},
			{layer=1, sheetOffset=296, z=0},
			{layer=2, sheetOffset=297, z=1},
			{layer=1, sheetOffset=298, z=1},
			{layer=3, sheetOffset=299, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=20, tilemapOfsX=192, tilemapOfsY=128},
			{tilemap=20, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=20, tilemapOfsX=64, tilemapOfsY=192}
		},
		size={64, 64},
		tilePropsDataRelIndex=35,
		zAndLayers={
			{layer=2, sheetOffset=315, z=0},
			{layer=1, sheetOffset=316, z=0},
			{layer=2, sheetOffset=317, z=1},
			{layer=1, sheetOffset=318, z=1},
			{layer=3, sheetOffset=319, z=0}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=3, tilemapOfsX=160, tilemapOfsY=0},
			{tilemap=3, tilemapOfsX=176, tilemapOfsY=0}
		},
		size={16, 16},
		tilePropsDataRelIndex=18,
		zAndLayers={
			{layer=2, sheetOffset=121, z=0},
			{layer=3, sheetOffset=26, z=0},
			{layer=1, sheetOffset=122, z=0},
			{layer=2, sheetOffset=123, z=1},
			{layer=1, sheetOffset=124, z=1}
		}
	},
	{
		colorMath=15,
		layerTilemaps={
			{tilemap=10, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=10, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=10, tilemapOfsX=0, tilemapOfsY=64}
		},
		palAnim=10,
		size={128, 64},
		tilePropsDataRelIndex=38,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=354, z=0},
			{layer=3, sheetOffset=358, z=0},
			{layer=1, sheetOffset=355, z=0},
			{layer=2, sheetOffset=356, z=1},
			{layer=1, sheetOffset=357, z=1}
		}
	},
	{
		colorMath=8,
		layerTilemaps={
			{tilemap=10, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=10, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=10, tilemapOfsX=0, tilemapOfsY=64}
		},
		palAnim=10,
		size={128, 64},
		tilePropsDataRelIndex=38,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=354, z=0},
			{layer=3, sheetOffset=358, z=0},
			{layer=1, sheetOffset=355, z=0},
			{layer=2, sheetOffset=356, z=1},
			{layer=1, sheetOffset=357, z=1}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=10, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=10, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=10, tilemapOfsX=0, tilemapOfsY=64}
		},
		palAnim=10,
		size={128, 64},
		tilePropsDataRelIndex=38,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=354, z=0},
			{layer=3, sheetOffset=358, z=0},
			{layer=1, sheetOffset=355, z=0},
			{layer=2, sheetOffset=356, z=1},
			{layer=1, sheetOffset=357, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=192, tilemapOfsY=128},
			{tilemap=4, tilemapOfsX=224, tilemapOfsY=128}
		},
		size={32, 32},
		tilePropsDataRelIndex=38,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=354, z=0},
			{layer=1, sheetOffset=355, z=0},
			{layer=2, sheetOffset=356, z=1},
			{layer=1, sheetOffset=357, z=1},
			{layer=3, sheetOffset=358, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=16, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=16, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{layer=3, sheetOffset=218, z=0},
			{layer=2, sheetOffset=219, z=0},
			{layer=1, sheetOffset=220, z=0},
			{layer=2, sheetOffset=221, z=1},
			{layer=1, sheetOffset=222, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=64, tilemapOfsY=192},
			{tilemap=17, tilemapOfsX=128, tilemapOfsY=192}
		},
		palAnim=9,
		size={64, 64},
		tilePropsDataRelIndex=33,
		zAndLayers={
			{layer=2, sheetOffset=295, z=0},
			{layer=1, sheetOffset=296, z=0},
			{layer=2, sheetOffset=297, z=1},
			{layer=1, sheetOffset=298, z=1},
			{layer=3, sheetOffset=299, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=31,
		zAndLayers={
			{layer=2, sheetOffset=290, z=0},
			{layer=1, sheetOffset=291, z=0},
			{layer=2, sheetOffset=292, z=1},
			{layer=1, sheetOffset=293, z=1},
			{layer=3, sheetOffset=294, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=0, tilemapOfsY=160},
			{tilemap=4, tilemapOfsX=32, tilemapOfsY=160}
		},
		size={32, 32},
		tilePropsDataRelIndex=37,
		zAndLayers={
			{layer=3, sheetOffset=353, z=0},
			{layer=2, sheetOffset=349, z=0},
			{layer=1, sheetOffset=350, z=0},
			{layer=2, sheetOffset=351, z=1},
			{layer=1, sheetOffset=352, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=0, tilemapOfsY=160},
			{tilemap=4, tilemapOfsX=32, tilemapOfsY=160}
		},
		size={32, 32},
		tilePropsDataRelIndex=37,
		zAndLayers={
			{layer=3, sheetOffset=353, z=0},
			{layer=2, sheetOffset=349, z=0},
			{layer=1, sheetOffset=350, z=0},
			{layer=2, sheetOffset=351, z=1},
			{layer=1, sheetOffset=352, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=111, z=0},
			{layer=2, sheetOffset=112, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=115, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=111, z=0},
			{layer=2, sheetOffset=112, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=115, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=111, z=0},
			{layer=2, sheetOffset=112, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=115, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=111, z=0},
			{layer=2, sheetOffset=112, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=115, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1},
			{layer=3, sheetOffset=27, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=111, z=0},
			{layer=2, sheetOffset=112, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=115, z=1}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=20, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=20, tilemapOfsX=192, tilemapOfsY=192},
			{tilemap=21, tilemapOfsX=0, tilemapOfsY=0}
		},
		palAnim=2,
		scroll=13,
		size={64, 64},
		tilePropsDataRelIndex=10,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=344, z=0},
			{layer=1, sheetOffset=345, z=0},
			{layer=2, sheetOffset=346, z=1},
			{layer=1, sheetOffset=347, z=1},
			{layer=3, sheetOffset=348, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=20, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=20, tilemapOfsX=192, tilemapOfsY=192},
			{tilemap=21, tilemapOfsX=0, tilemapOfsY=0}
		},
		palAnim=2,
		scroll=13,
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=344, z=0},
			{layer=1, sheetOffset=345, z=0},
			{layer=2, sheetOffset=346, z=1},
			{layer=1, sheetOffset=347, z=1},
			{layer=3, sheetOffset=348, z=0}
		}
	},
	{
		colorMath=3,
		layerTilemaps={
			{tilemap=21, tilemapOfsX=64, tilemapOfsY=0},
			{tilemap=21, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=21, tilemapOfsX=192, tilemapOfsY=0}
		},
		size={64, 64},
		tilePropsDataRelIndex=10,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=64, z=0},
			{layer=3, sheetOffset=68, z=0},
			{layer=1, sheetOffset=65, z=0},
			{layer=2, sheetOffset=66, z=1},
			{layer=1, sheetOffset=67, z=1}
		}
	},
	{
		colorMath=3,
		layerTilemaps={
			{tilemap=21, tilemapOfsX=64, tilemapOfsY=0},
			{tilemap=21, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=21, tilemapOfsX=192, tilemapOfsY=0}
		},
		palAnim=2,
		size={64, 64},
		tilePropsDataRelIndex=10,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=64, z=0},
			{layer=3, sheetOffset=68, z=0},
			{layer=1, sheetOffset=65, z=0},
			{layer=2, sheetOffset=66, z=1},
			{layer=1, sheetOffset=67, z=1}
		}
	},
	{
		colorMath=6,
		layerTilemaps={
			{tilemap=21, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=21, tilemapOfsX=64, tilemapOfsY=64}
		},
		palAnim=2,
		size={64, 64},
		tilePropsDataRelIndex=39,
		wavyLayerFlags=2,
		zAndLayers={
			{layer=2, sheetOffset=359, z=0},
			{layer=1, sheetOffset=359, z=0},
			{layer=2, sheetOffset=360, z=1},
			{layer=1, sheetOffset=360, z=1},
			{layer=3, sheetOffset=361, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=144, tilemapOfsY=16},
			{tilemap=3, tilemapOfsX=160, tilemapOfsY=16}
		},
		size={16, 16},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{layer=3, sheetOffset=198, z=0},
			{layer=2, sheetOffset=199, z=0},
			{layer=1, sheetOffset=200, z=0},
			{layer=2, sheetOffset=201, z=1},
			{layer=1, sheetOffset=202, z=1}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=4, tilemapOfsX=64, tilemapOfsY=160},
			{tilemap=4, tilemapOfsX=96, tilemapOfsY=160}
		},
		size={32, 32},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=54, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=57, z=1},
			{layer=3, sheetOffset=58, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=4, tilemapOfsX=128, tilemapOfsY=160},
			{tilemap=4, tilemapOfsX=160, tilemapOfsY=160},
			{tilemap=4, tilemapOfsX=192, tilemapOfsY=160}
		},
		size={32, 32},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=54, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=57, z=1},
			{layer=3, sheetOffset=58, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=12, tilemapOfsX=128, tilemapOfsY=32},
			{tilemap=12, tilemapOfsX=160, tilemapOfsY=32}
		},
		size={32, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{layer=2, sheetOffset=4, z=0},
			{layer=1, sheetOffset=5, z=0},
			{layer=2, sheetOffset=6, z=1},
			{layer=1, sheetOffset=7, z=1},
			{layer=3, sheetOffset=3, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=12, tilemapOfsX=0, tilemapOfsY=16},
			{tilemap=12, tilemapOfsX=32, tilemapOfsY=16}
		},
		size={32, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{layer=2, sheetOffset=4, z=0},
			{layer=1, sheetOffset=5, z=0},
			{layer=2, sheetOffset=6, z=1},
			{layer=1, sheetOffset=7, z=1},
			{layer=3, sheetOffset=3, z=0}
		}
	},
	{
		colorMath=8,
		layerTilemaps={
			{tilemap=7, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=7, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=7, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={64, 32},
		tilePropsDataRelIndex=37,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=349, z=0},
			{layer=3, sheetOffset=353, z=0},
			{layer=1, sheetOffset=350, z=0},
			{layer=2, sheetOffset=351, z=1},
			{layer=1, sheetOffset=352, z=1}
		}
	},
	{
		colorMath=8,
		layerTilemaps={
			{tilemap=7, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=7, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=7, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={64, 32},
		tilePropsDataRelIndex=37,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=349, z=0},
			{layer=3, sheetOffset=353, z=0},
			{layer=1, sheetOffset=350, z=0},
			{layer=2, sheetOffset=351, z=1},
			{layer=1, sheetOffset=352, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=30,
		zAndLayers={
			{layer=2, sheetOffset=270, z=0},
			{layer=1, sheetOffset=271, z=0},
			{layer=2, sheetOffset=272, z=1},
			{layer=1, sheetOffset=273, z=1},
			{layer=3, sheetOffset=274, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		tilePropsDataRelIndex=31,
		zAndLayers={
			{layer=2, sheetOffset=275, z=0},
			{layer=1, sheetOffset=276, z=0},
			{layer=2, sheetOffset=277, z=1},
			{layer=1, sheetOffset=278, z=1},
			{layer=3, sheetOffset=279, z=0}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=4, tilemapOfsX=224, tilemapOfsY=160},
			{tilemap=4, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=4, tilemapOfsX=32, tilemapOfsY=192}
		},
		size={32, 32},
		tilePropsDataRelIndex=17,
		wavyLayerFlags=4,
		zAndLayers={
			{layer=2, sheetOffset=116, z=0},
			{layer=3, sheetOffset=120, z=0},
			{layer=1, sheetOffset=117, z=0},
			{layer=2, sheetOffset=118, z=1},
			{layer=1, sheetOffset=119, z=1}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=4, tilemapOfsX=64, tilemapOfsY=192},
			{tilemap=4, tilemapOfsX=96, tilemapOfsY=192},
			{tilemap=4, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={32, 32},
		tilePropsDataRelIndex=35,
		zAndLayers={
			{layer=2, sheetOffset=315, z=0},
			{layer=1, sheetOffset=316, z=0},
			{layer=2, sheetOffset=317, z=1},
			{layer=1, sheetOffset=318, z=1},
			{layer=3, sheetOffset=319, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=17, tilemapOfsX=192, tilemapOfsY=192},
			{tilemap=20, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=5, tilemapOfsX=128, tilemapOfsY=128}
		},
		palAnim=9,
		scroll=18,
		size={64, 64},
		tilePropsDataRelIndex=33,
		zAndLayers={
			{layer=2, sheetOffset=362, z=0},
			{layer=1, sheetOffset=363, z=0},
			{layer=2, sheetOffset=364, z=1},
			{layer=1, sheetOffset=365, z=1},
			{layer=3, sheetOffset=366, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=31,
		zAndLayers={
			{layer=2, sheetOffset=290, z=0},
			{layer=1, sheetOffset=291, z=0},
			{layer=2, sheetOffset=292, z=1},
			{layer=1, sheetOffset=293, z=1},
			{layer=3, sheetOffset=294, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=4, tilemapOfsX=160, tilemapOfsY=192},
			{tilemap=4, tilemapOfsX=192, tilemapOfsY=192},
			{tilemap=4, tilemapOfsX=224, tilemapOfsY=192}
		},
		scroll=15,
		size={32, 32},
		tilePropsDataRelIndex=33,
		zAndLayers={
			{layer=2, sheetOffset=367, z=0},
			{layer=1, sheetOffset=368, z=0},
			{layer=2, sheetOffset=369, z=1},
			{layer=1, sheetOffset=370, z=1},
			{layer=3, sheetOffset=371, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=18, tilemapOfsX=32, tilemapOfsY=0},
			{tilemap=18, tilemapOfsX=48, tilemapOfsY=0},
			{tilemap=18, tilemapOfsX=64, tilemapOfsY=0}
		},
		size={16, 32},
		tilePropsDataRelIndex=30,
		zAndLayers={
			{layer=2, sheetOffset=372, z=0},
			{layer=1, sheetOffset=373, z=0},
			{layer=2, sheetOffset=374, z=1},
			{layer=1, sheetOffset=375, z=1},
			{layer=3, sheetOffset=376, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=64, tilemapOfsY=192},
			{tilemap=17, tilemapOfsX=128, tilemapOfsY=192}
		},
		palAnim=9,
		size={64, 64},
		tilePropsDataRelIndex=33,
		zAndLayers={
			{layer=2, sheetOffset=295, z=0},
			{layer=1, sheetOffset=296, z=0},
			{layer=2, sheetOffset=297, z=1},
			{layer=1, sheetOffset=298, z=1},
			{layer=3, sheetOffset=299, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=64, tilemapOfsY=192},
			{tilemap=17, tilemapOfsX=128, tilemapOfsY=192}
		},
		palAnim=9,
		size={64, 64},
		tilePropsDataRelIndex=33,
		zAndLayers={
			{layer=2, sheetOffset=295, z=0},
			{layer=1, sheetOffset=296, z=0},
			{layer=2, sheetOffset=297, z=1},
			{layer=1, sheetOffset=298, z=1},
			{layer=3, sheetOffset=299, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=16, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=16, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{layer=3, sheetOffset=218, z=0},
			{layer=2, sheetOffset=219, z=0},
			{layer=1, sheetOffset=220, z=0},
			{layer=2, sheetOffset=221, z=1},
			{layer=1, sheetOffset=222, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=16, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=16, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{layer=2, sheetOffset=219, z=0},
			{layer=1, sheetOffset=220, z=0},
			{layer=2, sheetOffset=221, z=1},
			{layer=1, sheetOffset=222, z=1},
			{layer=3, sheetOffset=218, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=16, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=16, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{layer=3, sheetOffset=218, z=0},
			{layer=2, sheetOffset=219, z=0},
			{layer=1, sheetOffset=220, z=0},
			{layer=2, sheetOffset=221, z=1},
			{layer=1, sheetOffset=222, z=1}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=16, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=16, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=21, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{layer=2, sheetOffset=22, z=0},
			{layer=1, sheetOffset=23, z=0},
			{layer=2, sheetOffset=24, z=1},
			{layer=1, sheetOffset=25, z=1},
			{layer=3, sheetOffset=26, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=16, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=16, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{layer=3, sheetOffset=218, z=0},
			{layer=2, sheetOffset=219, z=0},
			{layer=1, sheetOffset=220, z=0},
			{layer=2, sheetOffset=221, z=1},
			{layer=1, sheetOffset=222, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=111, z=0},
			{layer=2, sheetOffset=112, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=115, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=111, z=0},
			{layer=2, sheetOffset=112, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=115, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=111, z=0},
			{layer=2, sheetOffset=112, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=115, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=111, z=0},
			{layer=2, sheetOffset=112, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=115, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=6, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=6, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=27, z=0},
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1}
		}
	},
	{
		colorMath=17,
		layerTilemaps={
			{tilemap=21, tilemapOfsX=192, tilemapOfsY=64},
			{tilemap=21, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=21, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=40,
		wavyLayerFlags=3,
		zAndLayers={
			{layer=3, sheetOffset=377, z=0},
			{layer=2, sheetOffset=378, z=0},
			{layer=1, sheetOffset=378, z=0},
			{layer=2, sheetOffset=379, z=1},
			{layer=1, sheetOffset=379, z=1}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=20, tilemapOfsX=0, tilemapOfsY=64},
			{tilemap=20, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=20, tilemapOfsX=192, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=32,
		zAndLayers={
			{layer=2, sheetOffset=335, z=0},
			{layer=1, sheetOffset=336, z=0},
			{layer=2, sheetOffset=337, z=1},
			{layer=1, sheetOffset=338, z=1},
			{layer=3, sheetOffset=339, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=21, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=21, tilemapOfsX=192, tilemapOfsY=128},
			{tilemap=21, tilemapOfsX=0, tilemapOfsY=192}
		},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=102, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=103, z=1},
			{layer=1, sheetOffset=57, z=1},
			{layer=3, sheetOffset=58, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=31,
		zAndLayers={
			{layer=2, sheetOffset=290, z=0},
			{layer=1, sheetOffset=291, z=0},
			{layer=2, sheetOffset=292, z=1},
			{layer=1, sheetOffset=293, z=1},
			{layer=3, sheetOffset=294, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=32,
		zAndLayers={
			{layer=2, sheetOffset=380, z=0},
			{layer=1, sheetOffset=381, z=0},
			{layer=2, sheetOffset=382, z=1},
			{layer=1, sheetOffset=383, z=1},
			{layer=3, sheetOffset=384, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=4, tilemapOfsX=160, tilemapOfsY=192},
			{tilemap=4, tilemapOfsX=0, tilemapOfsY=224},
			{tilemap=4, tilemapOfsX=224, tilemapOfsY=192}
		},
		scroll=15,
		size={32, 32},
		tilePropsDataRelIndex=34,
		zAndLayers={
			{layer=2, sheetOffset=385, z=0},
			{layer=1, sheetOffset=386, z=0},
			{layer=2, sheetOffset=387, z=1},
			{layer=1, sheetOffset=388, z=1},
			{layer=3, sheetOffset=389, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=4, tilemapOfsX=160, tilemapOfsY=192},
			{tilemap=4, tilemapOfsX=32, tilemapOfsY=224},
			{tilemap=4, tilemapOfsX=32, tilemapOfsY=224}
		},
		size={32, 32},
		tilePropsDataRelIndex=34,
		zAndLayers={
			{layer=2, sheetOffset=390, z=0},
			{layer=1, sheetOffset=391, z=0},
			{layer=2, sheetOffset=392, z=1},
			{layer=1, sheetOffset=393, z=1},
			{layer=3, sheetOffset=394, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=3, tilemapOfsX=224, tilemapOfsY=32},
			{tilemap=3, tilemapOfsX=240, tilemapOfsY=32},
			{tilemap=3, tilemapOfsX=0, tilemapOfsY=48}
		},
		size={16, 16},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=395, z=0},
			{layer=1, sheetOffset=60, z=0},
			{layer=2, sheetOffset=396, z=1},
			{layer=1, sheetOffset=62, z=1},
			{layer=3, sheetOffset=63, z=0}
		}
	},
	{
		colorMath=12,
		layerTilemaps={
			{tilemap=18, tilemapOfsX=80, tilemapOfsY=0},
			{tilemap=18, tilemapOfsX=96, tilemapOfsY=0},
			{tilemap=18, tilemapOfsX=112, tilemapOfsY=0}
		},
		scroll=14,
		size={16, 32},
		tilePropsDataRelIndex=26,
		zAndLayers={
			{layer=2, sheetOffset=397, z=0},
			{layer=1, sheetOffset=398, z=0},
			{layer=2, sheetOffset=399, z=1},
			{layer=1, sheetOffset=400, z=1},
			{layer=3, sheetOffset=401, z=0}
		}
	},
	{
		colorMath=12,
		layerTilemaps={
			{tilemap=18, tilemapOfsX=80, tilemapOfsY=0},
			{tilemap=18, tilemapOfsX=96, tilemapOfsY=0},
			{tilemap=18, tilemapOfsX=112, tilemapOfsY=0}
		},
		scroll=14,
		size={16, 32},
		tilePropsDataRelIndex=26,
		zAndLayers={
			{layer=2, sheetOffset=397, z=0},
			{layer=1, sheetOffset=398, z=0},
			{layer=2, sheetOffset=399, z=1},
			{layer=1, sheetOffset=400, z=1},
			{layer=3, sheetOffset=401, z=0}
		}
	},
	{
		colorMath=12,
		layerTilemaps={
			{tilemap=18, tilemapOfsX=80, tilemapOfsY=0},
			{tilemap=18, tilemapOfsX=96, tilemapOfsY=0},
			{tilemap=18, tilemapOfsX=112, tilemapOfsY=0}
		},
		scroll=14,
		size={16, 32},
		tilePropsDataRelIndex=26,
		zAndLayers={
			{layer=2, sheetOffset=397, z=0},
			{layer=1, sheetOffset=398, z=0},
			{layer=2, sheetOffset=399, z=1},
			{layer=1, sheetOffset=400, z=1},
			{layer=3, sheetOffset=401, z=0}
		}
	},
	{
		colorMath=12,
		layerTilemaps={
			{tilemap=18, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=18, tilemapOfsX=144, tilemapOfsY=0},
			{tilemap=18, tilemapOfsX=112, tilemapOfsY=0}
		},
		scroll=14,
		size={16, 32},
		tilePropsDataRelIndex=26,
		zAndLayers={
			{layer=2, sheetOffset=397, z=0},
			{layer=1, sheetOffset=398, z=0},
			{layer=2, sheetOffset=399, z=1},
			{layer=1, sheetOffset=400, z=1},
			{layer=3, sheetOffset=401, z=0}
		}
	},
	{
		colorMath=12,
		layerTilemaps={
			{tilemap=18, tilemapOfsX=80, tilemapOfsY=0},
			{tilemap=18, tilemapOfsX=96, tilemapOfsY=0},
			{tilemap=18, tilemapOfsX=112, tilemapOfsY=0}
		},
		scroll=14,
		size={16, 32},
		tilePropsDataRelIndex=26,
		zAndLayers={
			{layer=2, sheetOffset=397, z=0},
			{layer=1, sheetOffset=398, z=0},
			{layer=2, sheetOffset=399, z=1},
			{layer=1, sheetOffset=400, z=1},
			{layer=3, sheetOffset=401, z=0}
		}
	},
	{
		colorMath=12,
		layerTilemaps={
			{tilemap=18, tilemapOfsX=160, tilemapOfsY=0},
			{tilemap=18, tilemapOfsX=176, tilemapOfsY=0},
			{tilemap=18, tilemapOfsX=112, tilemapOfsY=0}
		},
		scroll=14,
		size={16, 32},
		tilePropsDataRelIndex=26,
		zAndLayers={
			{layer=2, sheetOffset=397, z=0},
			{layer=1, sheetOffset=398, z=0},
			{layer=2, sheetOffset=399, z=1},
			{layer=1, sheetOffset=400, z=1},
			{layer=3, sheetOffset=401, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=16, tilemapOfsY=48},
			{tilemap=3, tilemapOfsX=32, tilemapOfsY=48}
		},
		size={16, 16},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1},
			{layer=3, sheetOffset=27, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=48, tilemapOfsY=48},
			{tilemap=3, tilemapOfsX=64, tilemapOfsY=48}
		},
		size={16, 16},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1},
			{layer=3, sheetOffset=27, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=16, tilemapOfsY=48},
			{tilemap=3, tilemapOfsX=32, tilemapOfsY=48}
		},
		size={16, 16},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1},
			{layer=3, sheetOffset=27, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=16, tilemapOfsY=48},
			{tilemap=3, tilemapOfsX=32, tilemapOfsY=48}
		},
		size={16, 16},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1},
			{layer=3, sheetOffset=27, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=16, tilemapOfsY=48},
			{tilemap=3, tilemapOfsX=32, tilemapOfsY=48}
		},
		size={16, 16},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1},
			{layer=3, sheetOffset=27, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=16, tilemapOfsY=48},
			{tilemap=3, tilemapOfsX=32, tilemapOfsY=48}
		},
		size={16, 16},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1},
			{layer=3, sheetOffset=27, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=21, tilemapOfsX=64, tilemapOfsY=192},
			{tilemap=21, tilemapOfsX=128, tilemapOfsY=192},
			{tilemap=21, tilemapOfsX=192, tilemapOfsY=192}
		},
		size={64, 64},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{layer=2, sheetOffset=140, z=0},
			{layer=1, sheetOffset=140, z=0},
			{layer=2, sheetOffset=141, z=1},
			{layer=1, sheetOffset=141, z=1},
			{layer=3, sheetOffset=142, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=21, tilemapOfsX=64, tilemapOfsY=192},
			{tilemap=21, tilemapOfsX=128, tilemapOfsY=192}
		},
		scroll=20,
		size={64, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{layer=2, sheetOffset=402, z=0},
			{layer=1, sheetOffset=403, z=0},
			{layer=2, sheetOffset=404, z=1},
			{layer=1, sheetOffset=405, z=1},
			{layer=3, sheetOffset=406, z=0}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=4, tilemapOfsX=64, tilemapOfsY=224},
			{tilemap=4, tilemapOfsX=192, tilemapOfsY=32},
			{tilemap=4, tilemapOfsX=224, tilemapOfsY=32}
		},
		palAnim=7,
		scroll=17,
		size={32, 32},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{layer=2, sheetOffset=407, z=0},
			{layer=3, sheetOffset=411, z=0},
			{layer=1, sheetOffset=408, z=0},
			{layer=2, sheetOffset=409, z=1},
			{layer=1, sheetOffset=410, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=96, tilemapOfsY=224},
			{tilemap=4, tilemapOfsX=96, tilemapOfsY=32}
		},
		scroll=2,
		size={32, 32},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{layer=2, sheetOffset=107, z=0},
			{layer=1, sheetOffset=108, z=0},
			{layer=2, sheetOffset=109, z=1},
			{layer=1, sheetOffset=110, z=1},
			{layer=3, sheetOffset=106, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=22, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=22, tilemapOfsX=64, tilemapOfsY=0},
			{tilemap=22, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={64, 64},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{layer=2, sheetOffset=140, z=0},
			{layer=1, sheetOffset=140, z=0},
			{layer=2, sheetOffset=141, z=1},
			{layer=1, sheetOffset=141, z=1},
			{layer=3, sheetOffset=142, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=128}
		},
		scroll=2,
		size={128, 64},
		tilePropsDataRelIndex=41,
		zAndLayers={
			{layer=2, sheetOffset=412, z=0},
			{layer=1, sheetOffset=413, z=0},
			{layer=2, sheetOffset=414, z=1},
			{layer=1, sheetOffset=415, z=1},
			{layer=3, sheetOffset=416, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=128, tilemapOfsY=224},
			{tilemap=4, tilemapOfsX=160, tilemapOfsY=224}
		},
		size={32, 32},
		tilePropsDataRelIndex=29,
		zAndLayers={
			{layer=2, sheetOffset=260, z=0},
			{layer=1, sheetOffset=261, z=0},
			{layer=2, sheetOffset=262, z=1},
			{layer=1, sheetOffset=263, z=1},
			{layer=3, sheetOffset=264, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=17, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1},
			{layer=3, sheetOffset=27, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=17, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=17, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=2, sheetOffset=28, z=0},
			{layer=1, sheetOffset=29, z=0},
			{layer=2, sheetOffset=30, z=1},
			{layer=1, sheetOffset=31, z=1},
			{layer=3, sheetOffset=27, z=0}
		}
	},
	{
		layerTilemaps={
			[2]={tilemap=19, tilemapOfsX=0, tilemapOfsY=128}
		},
		size={128, 64},
		tilePropsDataRelIndex=41,
		zAndLayers={
			{layer=2, sheetOffset=412, z=0},
			{layer=1, sheetOffset=413, z=0},
			{layer=2, sheetOffset=414, z=1},
			{layer=1, sheetOffset=415, z=1},
			{layer=3, sheetOffset=416, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=9, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=9, tilemapOfsX=64, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{layer=2, sheetOffset=131, z=0},
			{layer=1, sheetOffset=131, z=0},
			{layer=2, sheetOffset=133, z=1},
			{layer=1, sheetOffset=133, z=1},
			{layer=3, sheetOffset=134, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=192}
		},
		palAnim=2,
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=417, z=0},
			{layer=1, sheetOffset=60, z=0},
			{layer=2, sheetOffset=418, z=1},
			{layer=1, sheetOffset=62, z=1},
			{layer=3, sheetOffset=63, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=192}
		},
		palAnim=2,
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=417, z=0},
			{layer=1, sheetOffset=60, z=0},
			{layer=2, sheetOffset=418, z=1},
			{layer=1, sheetOffset=62, z=1},
			{layer=3, sheetOffset=63, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=192}
		},
		palAnim=2,
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=419, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=420, z=1},
			{layer=1, sheetOffset=57, z=1},
			{layer=3, sheetOffset=58, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=192}
		},
		palAnim=2,
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=419, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=420, z=1},
			{layer=1, sheetOffset=57, z=1},
			{layer=3, sheetOffset=58, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=192}
		},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=417, z=0},
			{layer=1, sheetOffset=60, z=0},
			{layer=2, sheetOffset=418, z=1},
			{layer=1, sheetOffset=62, z=1},
			{layer=3, sheetOffset=63, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=192}
		},
		palAnim=2,
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=417, z=0},
			{layer=1, sheetOffset=60, z=0},
			{layer=2, sheetOffset=418, z=1},
			{layer=1, sheetOffset=62, z=1},
			{layer=3, sheetOffset=63, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=128},
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=192}
		},
		palAnim=2,
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=417, z=0},
			{layer=1, sheetOffset=60, z=0},
			{layer=2, sheetOffset=418, z=1},
			{layer=1, sheetOffset=62, z=1},
			{layer=3, sheetOffset=63, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=18, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=18, tilemapOfsX=208, tilemapOfsY=0},
			{tilemap=18, tilemapOfsX=112, tilemapOfsY=0}
		},
		scroll=11,
		size={16, 32},
		tilePropsDataRelIndex=20,
		zAndLayers={
			{layer=2, sheetOffset=421, z=0},
			{layer=1, sheetOffset=422, z=0},
			{layer=2, sheetOffset=423, z=1},
			{layer=1, sheetOffset=424, z=1},
			{layer=3, sheetOffset=425, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=4, tilemapOfsX=192, tilemapOfsY=224},
			{tilemap=4, tilemapOfsX=224, tilemapOfsY=224}
		},
		size={32, 32},
		tilePropsDataRelIndex=21,
		zAndLayers={
			{layer=3, sheetOffset=426, z=0},
			{layer=2, sheetOffset=427, z=0},
			{layer=1, sheetOffset=427, z=0},
			{layer=2, sheetOffset=428, z=1},
			{layer=1, sheetOffset=428, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=18, tilemapOfsX=224, tilemapOfsY=0},
			{tilemap=18, tilemapOfsX=240, tilemapOfsY=0}
		},
		scroll=9,
		size={16, 32},
		tilePropsDataRelIndex=42,
		zAndLayers={
			{layer=2, sheetOffset=429, z=0},
			{layer=1, sheetOffset=430, z=0},
			{layer=2, sheetOffset=431, z=1},
			{layer=1, sheetOffset=432, z=1},
			{layer=3, sheetOffset=433, z=0}
		}
	},
	{
		colorMath=13,
		layerTilemaps={
			{tilemap=14, tilemapOfsX=32, tilemapOfsY=64},
			{tilemap=14, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=14, tilemapOfsX=0, tilemapOfsY=128}
		},
		size={32, 64},
		tilePropsDataRelIndex=12,
		zAndLayers={
			{layer=2, sheetOffset=434, z=0},
			{layer=1, sheetOffset=435, z=0},
			{layer=2, sheetOffset=436, z=1},
			{layer=1, sheetOffset=437, z=1},
			{layer=3, sheetOffset=438, z=0}
		}
	},
	{
		colorMath=12,
		layerTilemaps={
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=64},
			nil,
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=192}
		},
		scroll=10,
		size={128, 64},
		tilePropsDataRelIndex=41,
		zAndLayers={
			{layer=3, sheetOffset=416, z=0},
			{layer=2, sheetOffset=413, z=0},
			{layer=1, sheetOffset=413, z=0},
			{layer=2, sheetOffset=415, z=1},
			{layer=1, sheetOffset=415, z=1}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=64},
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=128},
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=192}
		},
		scroll=6,
		size={128, 64},
		tilePropsDataRelIndex=41,
		zAndLayers={
			{layer=2, sheetOffset=412, z=0},
			{layer=3, sheetOffset=416, z=0},
			{layer=1, sheetOffset=413, z=0},
			{layer=2, sheetOffset=414, z=1},
			{layer=1, sheetOffset=415, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=18, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=18, tilemapOfsX=208, tilemapOfsY=0}
		},
		size={16, 32},
		tilePropsDataRelIndex=20,
		zAndLayers={
			{layer=3, sheetOffset=439, z=0},
			{layer=2, sheetOffset=440, z=0},
			{layer=1, sheetOffset=441, z=0},
			{layer=2, sheetOffset=442, z=1},
			{layer=1, sheetOffset=443, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=80, tilemapOfsY=48},
			{tilemap=3, tilemapOfsX=96, tilemapOfsY=48}
		},
		size={16, 16},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{layer=3, sheetOffset=218, z=0},
			{layer=2, sheetOffset=219, z=0},
			{layer=1, sheetOffset=220, z=0},
			{layer=2, sheetOffset=221, z=1},
			{layer=1, sheetOffset=222, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=8, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=8, tilemapOfsX=128, tilemapOfsY=192}
		},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{layer=3, sheetOffset=111, z=0},
			{layer=2, sheetOffset=112, z=0},
			{layer=1, sheetOffset=113, z=0},
			{layer=2, sheetOffset=114, z=1},
			{layer=1, sheetOffset=115, z=1}
		}
	},
	{
		colorMath=14,
		layerTilemaps={
			{tilemap=3, tilemapOfsX=112, tilemapOfsY=48},
			{tilemap=3, tilemapOfsX=128, tilemapOfsY=48},
			{tilemap=3, tilemapOfsX=144, tilemapOfsY=48}
		},
		palAnim=4,
		size={16, 16},
		tilePropsDataRelIndex=43,
		zAndLayers={
			{layer=2, sheetOffset=444, z=0},
			{layer=1, sheetOffset=444, z=0},
			{layer=2, sheetOffset=445, z=1},
			{layer=1, sheetOffset=445, z=1},
			{layer=3, sheetOffset=446, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=18, tilemapOfsX=0, tilemapOfsY=32},
			{tilemap=18, tilemapOfsX=16, tilemapOfsY=32}
		},
		scroll=2,
		size={16, 32},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{layer=3, sheetOffset=447, z=0},
			{layer=2, sheetOffset=448, z=0},
			{layer=1, sheetOffset=448, z=0},
			{layer=2, sheetOffset=449, z=1},
			{layer=1, sheetOffset=449, z=1}
		}
	},
	{
		colorMath=7,
		layerTilemaps={
			{tilemap=3, tilemapOfsX=112, tilemapOfsY=48},
			{tilemap=3, tilemapOfsX=128, tilemapOfsY=48},
			{tilemap=3, tilemapOfsX=144, tilemapOfsY=48}
		},
		palAnim=4,
		size={16, 16},
		tilePropsDataRelIndex=43,
		zAndLayers={
			{layer=2, sheetOffset=444, z=0},
			{layer=1, sheetOffset=444, z=0},
			{layer=2, sheetOffset=445, z=1},
			{layer=1, sheetOffset=445, z=1},
			{layer=3, sheetOffset=446, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=22, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=22, tilemapOfsX=0, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=417, z=0},
			{layer=1, sheetOffset=60, z=0},
			{layer=2, sheetOffset=418, z=1},
			{layer=1, sheetOffset=62, z=1},
			{layer=3, sheetOffset=63, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=22, tilemapOfsX=192, tilemapOfsY=0},
			{tilemap=22, tilemapOfsX=0, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=3, sheetOffset=63, z=0},
			{layer=2, sheetOffset=417, z=0},
			{layer=1, sheetOffset=60, z=0},
			{layer=2, sheetOffset=418, z=1},
			{layer=1, sheetOffset=62, z=1}
		}
	},
	{
		colorMath=8,
		layerTilemaps={
			{tilemap=3, tilemapOfsX=112, tilemapOfsY=48},
			{tilemap=3, tilemapOfsX=128, tilemapOfsY=48},
			{tilemap=3, tilemapOfsX=144, tilemapOfsY=48}
		},
		size={16, 16},
		tilePropsDataRelIndex=43,
		zAndLayers={
			{layer=2, sheetOffset=444, z=0},
			{layer=3, sheetOffset=446, z=0},
			{layer=1, sheetOffset=444, z=0},
			{layer=2, sheetOffset=445, z=1},
			{layer=1, sheetOffset=445, z=1}
		}
	},
	{
		layerTilemaps={
			{tilemap=23, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=23, tilemapOfsX=32, tilemapOfsY=0}
		},
		size={32, 32},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=450, z=0},
			{layer=1, sheetOffset=345, z=0},
			{layer=2, sheetOffset=451, z=1},
			{layer=1, sheetOffset=347, z=1},
			{layer=3, sheetOffset=348, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=23, tilemapOfsX=64, tilemapOfsY=0},
			{tilemap=23, tilemapOfsX=96, tilemapOfsY=0}
		},
		size={32, 32},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{layer=2, sheetOffset=54, z=0},
			{layer=1, sheetOffset=55, z=0},
			{layer=2, sheetOffset=56, z=1},
			{layer=1, sheetOffset=57, z=1},
			{layer=3, sheetOffset=58, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=22, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=22, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=15,
		zAndLayers={
			{layer=2, sheetOffset=92, z=0},
			{layer=1, sheetOffset=93, z=0},
			{layer=2, sheetOffset=94, z=1},
			{layer=1, sheetOffset=95, z=1},
			{layer=3, sheetOffset=96, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=14, tilemapOfsX=32, tilemapOfsY=128},
			{tilemap=14, tilemapOfsX=64, tilemapOfsY=128}
		},
		size={32, 64},
		tilePropsDataRelIndex=23,
		zAndLayers={
			{layer=2, sheetOffset=167, z=0},
			{layer=1, sheetOffset=168, z=0},
			{layer=2, sheetOffset=169, z=1},
			{layer=1, sheetOffset=170, z=1},
			{layer=3, sheetOffset=171, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=22, tilemapOfsX=64, tilemapOfsY=64},
			{tilemap=22, tilemapOfsX=128, tilemapOfsY=64}
		},
		size={64, 64},
		tilePropsDataRelIndex=15,
		zAndLayers={
			{layer=2, sheetOffset=92, z=0},
			{layer=1, sheetOffset=93, z=0},
			{layer=2, sheetOffset=94, z=1},
			{layer=1, sheetOffset=95, z=1},
			{layer=3, sheetOffset=96, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=3, tilemapOfsX=160, tilemapOfsY=48},
			{tilemap=3, tilemapOfsX=176, tilemapOfsY=48}
		},
		size={16, 16},
		tilePropsDataRelIndex=35,
		zAndLayers={
			{layer=2, sheetOffset=315, z=0},
			{layer=1, sheetOffset=316, z=0},
			{layer=2, sheetOffset=317, z=1},
			{layer=1, sheetOffset=318, z=1},
			{layer=3, sheetOffset=319, z=0}
		}
	},
	{
		colorMath=1,
		layerTilemaps={
			{tilemap=20, tilemapOfsX=192, tilemapOfsY=128},
			{tilemap=20, tilemapOfsX=0, tilemapOfsY=192},
			{tilemap=20, tilemapOfsX=64, tilemapOfsY=192}
		},
		size={64, 64},
		tilePropsDataRelIndex=35,
		zAndLayers={
			{layer=2, sheetOffset=315, z=0},
			{layer=1, sheetOffset=316, z=0},
			{layer=2, sheetOffset=317, z=1},
			{layer=1, sheetOffset=318, z=1},
			{layer=3, sheetOffset=319, z=0}
		}
	},
	{
		colorMath=5,
		layerTilemaps={
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=19, tilemapOfsX=128, tilemapOfsY=0},
			{tilemap=19, tilemapOfsX=0, tilemapOfsY=64}
		},
		size={128, 64},
		tilePropsDataRelIndex=33,
		zAndLayers={
			{layer=2, sheetOffset=452, z=0},
			{layer=1, sheetOffset=453, z=0},
			{layer=2, sheetOffset=454, z=1},
			{layer=1, sheetOffset=455, z=1},
			{layer=3, sheetOffset=456, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=15, tilemapOfsX=0, tilemapOfsY=0},
			{tilemap=15, tilemapOfsX=128, tilemapOfsY=0}
		},
		size={128, 64},
		tilePropsDataRelIndex=31,
		zAndLayers={
			{layer=2, sheetOffset=290, z=0},
			{layer=1, sheetOffset=291, z=0},
			{layer=2, sheetOffset=292, z=1},
			{layer=1, sheetOffset=293, z=1},
			{layer=3, sheetOffset=294, z=0}
		}
	},
	{
		layerTilemaps={
			{tilemap=7, tilemapOfsX=192, tilemapOfsY=64},
			{tilemap=7, tilemapOfsX=0, tilemapOfsY=96}
		},
		size={64, 32},
		tilePropsDataRelIndex=14,
		zAndLayers={
			{layer=3, sheetOffset=83, z=0},
			{layer=2, sheetOffset=84, z=0},
			{layer=1, sheetOffset=85, z=0},
			{layer=2, sheetOffset=86, z=1},
			{layer=1, sheetOffset=87, z=1}
		}
	},
	{
		colorMath=4,
		layerTilemaps={
			{tilemap=18, tilemapOfsX=176, tilemapOfsY=0},
			{tilemap=18, tilemapOfsX=32, tilemapOfsY=32}
		},
		size={16, 32},
		tilePropsDataRelIndex=18,
		zAndLayers={
			{layer=2, sheetOffset=121, z=0},
			{layer=3, sheetOffset=26, z=0},
			{layer=1, sheetOffset=122, z=0},
			{layer=2, sheetOffset=123, z=1},
			{layer=1, sheetOffset=124, z=1}
		}
	}
}

for _,aux in ipairs(auxs) do
	aux.colorMath = aux.colorMath and colorMaths[1+aux.colorMath]
	aux.scroll = aux.scroll and scrolls[1+aux.scroll]
	aux.palAnim = aux.palAnim and palAnims[aux.palAnim]
end
return auxs
