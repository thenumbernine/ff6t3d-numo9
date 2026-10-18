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

local palAnimPulseData = {7, 8, 9, 10, 11, 12, 13, 14, 15, 14, 13, 12, 11, 10, 9, 8, 7, 6}

local palAnims= {
	{
		{
			frameDelay=4,
			firstColor=68,
			numColors=3,
		},
		{
			frameDelay=4,
			firstColor=9,
			numColors=3,
		},
	},
	{
		{
			frameDelay=8,
			firstColor=97,
			numColors=8,
		},
		nil,
	},
	{
		{
			frameDelay=8,
			firstColor=61,
			numColors=3,
		},
		nil,
	},
	{
		{
			frameDelay=16,
			firstColor=96,
			numColors=16,
			frames={
				{0x0000, 0x21b0, 0x1d8e, 0x194c, 0x194c, 0x152b, 0x150a, 0x194c, 0x152b, 0x150a, 0x152b, 0x150a, 0x14e9, 0x150a, 0x14e9, 0x10c8},
				{0x0000, 0x21b0, 0x1d8e, 0x194c, 0x1d8e, 0x194c, 0x152b, 0x194c, 0x152b, 0x150a, 0x150a, 0x14e9, 0x10c8, 0x150a, 0x14e9, 0x10c8},
				{0x0000, 0x21b0, 0x1d8e, 0x194c, 0x1d8e, 0x194c, 0x152b, 0x150a, 0x14e9, 0x10c8, 0x150a, 0x14e9, 0x10c8, 0x150a, 0x14e9, 0x10c8},
				{0x0000, 0x21b0, 0x1d8e, 0x194c, 0x150a, 0x14e9, 0x10c8, 0x150a, 0x14e9, 0x10c8, 0x150a, 0x14e9, 0x10c8, 0x150a, 0x14e9, 0x10c8},
				{0x0000, 0x21b0, 0x1d8e, 0x194c, 0x150a, 0x14e9, 0x10c8, 0x150a, 0x14e9, 0x10c8, 0x150a, 0x14e9, 0x10c8, 0x150a, 0x14e9, 0x10c8},
				{0x0000, 0x21b0, 0x1d8e, 0x194c, 0x152b, 0x150a, 0x14e9, 0x150a, 0x14e9, 0x10c8, 0x150a, 0x14e9, 0x10c8, 0x150a, 0x14e9, 0x10c8},
				{0x0000, 0x21b0, 0x1d8e, 0x194c, 0x152b, 0x150a, 0x14e9, 0x152b, 0x150a, 0x14e9, 0x150a, 0x14e9, 0x10c8, 0x150a, 0x14e9, 0x10c8},
				{0x0000, 0x21b0, 0x1d8e, 0x194c, 0x194c, 0x152b, 0x150a, 0x152b, 0x150a, 0x14e9, 0x152b, 0x150a, 0x14e9, 0x150a, 0x14e9, 0x10c8},
			},
		},
		nil,
	},
	{
		nil,
		nil,
	},
	{
		{
			frameDelay=24,
			firstColor=80,
			numColors=16,
			frames={
				{0x0000, 0x1a4c, 0x15cb, 0x1569, 0x0d47, 0x15a9, 0x0842, 0x14a6, 0x218d, 0x1d2b, 0x10c8, 0x0c85, 0x20a5, 0x20a5, 0x20a5, 0x398a},
				{0x0000, 0x1a4c, 0x15cb, 0x1569, 0x0d47, 0x15a9, 0x0842, 0x14a6, 0x218d, 0x1d2b, 0x10c8, 0x0c85, 0x20a5, 0x398a, 0x20a5, 0x0c85},
				{0x0000, 0x1a4c, 0x15cb, 0x1569, 0x0d47, 0x15a9, 0x0842, 0x14a6, 0x218d, 0x1d2b, 0x10c8, 0x0c85, 0x398a, 0x0c85, 0x20a5, 0x10c8},
				{0x0000, 0x1a4c, 0x15cb, 0x1569, 0x0d47, 0x15a9, 0x0842, 0x14a6, 0x218d, 0x1d2b, 0x10c8, 0x0c85, 0x20a5, 0x398a, 0x20a5, 0x10c8},
			},
		},
		{
			frameDelay=24,
			firstColor=112,
			numColors=8,
			frames={
				{0x0000, 0x0842, 0x0c85, 0x20a5, 0x20a5, 0x20a5, 0x398a, 0x7c1f},
				{0x0000, 0x0842, 0x0c85, 0x20a5, 0x20a5, 0x398a, 0x0842, 0x7c1f},
				{0x0000, 0x0842, 0x0c85, 0x20a5, 0x398a, 0x0842, 0x0c85, 0x7c1f},
				{0x0000, 0x0842, 0x0c85, 0x20a5, 0x20a5, 0x398a, 0x0c85, 0x7c1f},
			},
		},
	},
	{
		{
			frameDelay=8,
			firstColor=9,
			numColors=3,
		},
		nil,
	},
	{
		{
			frameDelay=4,
			firstColor=93,
			numColors=1,
			pulseData=palAnimPulseData,
		},
		nil,
	},
	{
		{
			frameDelay=16,
			firstColor=81,
			numColors=9,
			pulseData=palAnimPulseData,
		},
		{
			frameDelay=8,
			firstColor=17,
			numColors=1,
			pulseData=palAnimPulseData,
		},
	},
	{
		{
			frameDelay=16,
			firstColor=31,
			numColors=1,
			pulseData=palAnimPulseData,
		},
		nil,
	},
}

local auxs = {
	-- 0
	{
		layers={
			{
				pos={0, 0},
				size={256, 256},
				tilemap=0,
				tilemapOfsX=0,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={256, 256},
		tilePropsDataRelIndex=0,
		zAndLayers={
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={0, 0, 0, 0},
				z=0
			}
		}
	},
	-- 1
	{
		layers={
			{
				pos={0, 0},
				size={256, 256},
				tilemap=1,
				tilemapOfsX=0,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={256, 256},
		tilePropsDataRelIndex=1,
		zAndLayers={
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={1, 1, 1, 1},
				z=0
			}
		}
	},
	-- 2
	{
		layers={
			{
				pos={0, 0},
				size={128, 128},
				tilemap=2,
				tilemapOfsX=0,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 128},
		zAndLayers={
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={2, 2, 2, 2},
				z=0
			}
		}
	},
	-- 3
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=0,
				tilemapOfsY=0
			}
		},
		origSize={31, 14},
		size={16, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={4, 5, 6, 7},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={8, 8, 8, 8},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={9, 9, 9, 9},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={10, 10, 10, 10},
				z=1
			}
		}
	},
	-- 4
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=0,
				tilemapOfsY=0
			}
		},
		origSize={31, 14},
		size={16, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={4, 5, 6, 7},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={8, 8, 8, 8},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={9, 9, 9, 9},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={10, 10, 10, 10},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 5
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=0,
				tilemapOfsY=0
			}
		},
		origSize={31, 14},
		size={16, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={4, 5, 6, 7},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={8, 8, 8, 8},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={9, 9, 9, 9},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={10, 10, 10, 10},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 6
	{
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=4,
				tilemapOfsX=32,
				tilemapOfsY=0
			}
		},
		origSize={31, 15},
		scroll=8,
		size={32, 32},
		tilePropsDataRelIndex=3,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={11, 11, 11, 11},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={12, 12, 12, 12},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={14, 15, 16, 17},
				z=1
			}
		}
	},
	-- 7
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=64,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=4,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={18, 19, 20, 21},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={18, 19, 20, 21},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={22, 22, 22, 22},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={22, 22, 22, 22},
				z=1
			}
		}
	},
	-- 8
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=4,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={18, 19, 20, 21},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={18, 19, 20, 21},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={22, 22, 22, 22},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={22, 22, 22, 22},
				z=1
			}
		}
	},
	-- 9
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=0,
				tilemapOfsY=0
			}
		},
		origSize={15, 14},
		size={16, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={4, 5, 6, 7},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={8, 8, 8, 8},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={9, 9, 9, 9},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={10, 10, 10, 10},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 10
	{
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=4,
				tilemapOfsX=32,
				tilemapOfsY=0
			}
		},
		origSize={31, 15},
		scroll=8,
		size={32, 32},
		tilePropsDataRelIndex=3,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={11, 11, 11, 11},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={12, 12, 12, 12},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={14, 15, 16, 17},
				z=1
			}
		}
	},
	-- 11
	{
		layers={
			{
				pos={0, 0},
				size={64, 32},
				tilemap=7,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, -2},
				size={16, 16},
				tilemap=7,
				tilemapOfsX=64,
				tilemapOfsY=0
			}
		},
		origSize={31, 16},
		scroll=8,
		size={64, 32},
		tilePropsDataRelIndex=3,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={11, 11, 11, 11},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={12, 12, 12, 12},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={14, 15, 16, 17},
				z=1
			}
		}
	},
	-- 12
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=64,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=4,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={18, 19, 20, 21},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={18, 19, 20, 21},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={22, 22, 22, 22},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={22, 22, 22, 22},
				z=1
			}
		}
	},
	-- 13
	{
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=0,
				tilemapOfsY=0
			}
		},
		origSize={31, 15},
		scroll=12,
		size={32, 32},
		tilePropsDataRelIndex=3,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={12, 12, 12, 12},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={12, 12, 12, 12},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={14, 15, 16, 17},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={14, 15, 16, 17},
				z=1
			}
		}
	},
	-- 14
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=16,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=32,
				tilemapOfsY=0
			}
		},
		origSize={15, 14},
		size={16, 16},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={24, 24, 24, 24},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={28},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={25, 25, 25, 25},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={26, 26, 26, 26},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={27, 27, 27, 27},
				z=1
			}
		}
	},
	-- 15
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 16
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=16,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=32,
				tilemapOfsY=0
			}
		},
		origSize={15, 14},
		size={16, 16},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={24, 24, 24, 24},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={28},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={25, 25, 25, 25},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={26, 26, 26, 26},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={27, 27, 27, 27},
				z=1
			}
		}
	},
	-- 17
	{
		layers={
			{
				pos={0, 0},
				size={64, 32},
				tilemap=7,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, -2},
				size={16, 16},
				tilemap=7,
				tilemapOfsX=64,
				tilemapOfsY=0
			}
		},
		origSize={31, 16},
		scroll=8,
		size={64, 32},
		tilePropsDataRelIndex=3,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={11, 11, 11, 11},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={12, 12, 12, 12},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={14, 15, 16, 17},
				z=1
			}
		}
	},
	-- 18
	{
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=64,
				tilemapOfsY=0
			},
			{
				pos={7, 7},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=96,
				tilemapOfsY=0
			}
		},
		origSize={0, 23},
		scroll=2,
		size={32, 32},
		tilePropsDataRelIndex=7,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={36, 37, 38, 39},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={40, 41, 42, 43},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={44, 45, 46, 47},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={48, 48, 48, 48},
				z=1
			}
		}
	},
	-- 19
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=192,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=0,
				tilemapOfsY=64
			}
		},
		origSize={61, 62},
		palAnim=8,
		size={64, 64},
		tilePropsDataRelIndex=8,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={49, 49, 49, 49},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={50, 51, 52, 53},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={54, 55, 56, 57},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={58, 59, 60, 61},
				z=1
			},
			{
				animSpeed=128,
				layer=3,
				sheetBlobIndexOffsets={62, 63, 64, 65, 62, 63, 64, 65},
				z=0
			}
		}
	},
	-- 20
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=192,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=0,
				tilemapOfsY=64
			}
		},
		origSize={61, 62},
		palAnim=8,
		size={64, 64},
		tilePropsDataRelIndex=9,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={49, 49, 49, 49},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={66, 67, 68, 69},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={54, 55, 56, 57},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={70, 71, 72, 73},
				z=1
			},
			{
				animSpeed=128,
				layer=3,
				sheetBlobIndexOffsets={62, 63, 64, 65, 62, 63, 64, 65},
				z=0
			}
		}
	},
	-- 21
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=128,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=192,
				tilemapOfsY=64
			}
		},
		origSize={44, 52},
		palAnim=8,
		size={64, 64},
		tilePropsDataRelIndex=9,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={49, 49, 49, 49},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={66, 67, 68, 69},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={54, 55, 56, 57},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={70, 71, 72, 73},
				z=1
			},
			{
				animSpeed=128,
				layer=3,
				sheetBlobIndexOffsets={62, 63, 64, 65, 62, 63, 64, 65},
				z=0
			}
		}
	},
	-- 22
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=64,
				tilemapOfsY=128
			}
		},
		origSize={41, 41},
		size={64, 64},
		tilePropsDataRelIndex=7,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={40, 41, 42, 43},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={40, 41, 42, 43},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={48, 48, 48, 48},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={48, 48, 48, 48},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 23
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={7, 7},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=96,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=160,
				tilemapOfsY=0
			}
		},
		origSize={31, 32},
		scroll=4,
		size={32, 32},
		tilePropsDataRelIndex=7,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={36, 37, 38, 39},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={40, 41, 42, 43},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={44, 45, 46, 47},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={48, 48, 48, 48},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={74},
				z=0
			}
		}
	},
	-- 24
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 25
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 26
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 27
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 28
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 29
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 30
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 31
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 32
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=192,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=5,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={61, 62},
		scroll=10,
		size={64, 64},
		tilePropsDataRelIndex=9,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={49, 49, 49, 49},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={66, 67, 68, 69},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={54, 55, 56, 57},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={70, 71, 72, 73},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 33
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=128,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=5,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={44, 52},
		scroll=10,
		size={64, 64},
		tilePropsDataRelIndex=9,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={49, 49, 49, 49},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={66, 67, 68, 69},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={54, 55, 56, 57},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={70, 71, 72, 73},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 34
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=64,
				tilemapOfsY=128
			}
		},
		origSize={41, 41},
		size={64, 64},
		tilePropsDataRelIndex=7,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={40, 41, 42, 43},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={40, 41, 42, 43},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={48, 48, 48, 48},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={48, 48, 48, 48},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 35
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={7, 7},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=96,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=160,
				tilemapOfsY=0
			}
		},
		origSize={31, 32},
		scroll=4,
		size={32, 32},
		tilePropsDataRelIndex=7,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={36, 37, 38, 39},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={40, 41, 42, 43},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={44, 45, 46, 47},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={48, 48, 48, 48},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={74},
				z=0
			}
		}
	},
	-- 36
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={75, 75, 75, 75},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={80, 81, 82, 83},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 37
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={75, 75, 75, 75},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={80, 81, 82, 83},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 38
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={75, 75, 75, 75},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={80, 81, 82, 83},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 39
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=128,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=192,
				tilemapOfsY=64
			}
		},
		origSize={63, 53},
		palAnim=8,
		size={64, 64},
		tilePropsDataRelIndex=8,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={49, 49, 49, 49},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={50, 51, 52, 53},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={54, 55, 56, 57},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={58, 59, 60, 61},
				z=1
			},
			{
				animSpeed=128,
				layer=3,
				sheetBlobIndexOffsets={62, 63, 64, 65, 62, 63, 64, 65},
				z=0
			}
		}
	},
	-- 40
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={75, 75, 75, 75},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={80, 81, 82, 83},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 41
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={75, 75, 75, 75},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={80, 81, 82, 83},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 42
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={75, 75, 75, 75},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={80, 81, 82, 83},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={74},
				z=0
			}
		}
	},
	-- 43
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={75, 75, 75, 75},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={80, 81, 82, 83},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 44
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={75, 75, 75, 75},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={80, 81, 82, 83},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 45
	{
		layers={},
		origSize={0, 0},
		size={16, 16},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={87, 88, 89, 90},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={87, 88, 89, 90},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={91, 92, 93, 94},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={91, 92, 93, 94},
				z=1
			}
		}
	},
	-- 46
	{
		layers={},
		origSize={0, 0},
		size={16, 16},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={87, 88, 89, 90},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={87, 88, 89, 90},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={91, 92, 93, 94},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={91, 92, 93, 94},
				z=1
			}
		}
	},
	-- 47
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=192,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=0,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=64,
				tilemapOfsY=192,
				wavy=true
			}
		},
		origSize={55, 55},
		size={64, 64},
		tilePropsDataRelIndex=12,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={95, 95, 95, 95},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={105},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={96, 96, 96, 96},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={97, 98, 99, 100},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={101, 102, 103, 104},
				z=1
			}
		}
	},
	-- 48
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={75, 75, 75, 75},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={80, 81, 82, 83},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 49
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={75, 75, 75, 75},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={80, 81, 82, 83},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 50
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={75, 75, 75, 75},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={80, 81, 82, 83},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 51
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={75, 75, 75, 75},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={80, 81, 82, 83},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 52
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={75, 75, 75, 75},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={80, 81, 82, 83},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 53
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=128,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=192,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={75, 75, 75, 75},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={80, 81, 82, 83},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 54
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 32},
				tilemap=7,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 32},
				tilemap=7,
				tilemapOfsX=192,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={64, 32},
		tilePropsDataRelIndex=13,
		zAndLayers={
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={106, 107, 108, 109},
				z=0
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={106, 107, 108, 109},
				z=0
			},
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={110, 111, 112, 113},
				z=1
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={110, 111, 112, 113},
				z=1
			},
			{
				animSpeed=256,
				layer=3,
				sheetBlobIndexOffsets={114, 115, 116, 117, 114, 115, 116, 117},
				z=0
			}
		}
	},
	-- 55
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=64,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=13,
		zAndLayers={
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={106, 107, 108, 109},
				z=0
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={106, 107, 108, 109},
				z=0
			},
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={110, 111, 112, 113},
				z=1
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={110, 111, 112, 113},
				z=1
			},
			{
				animSpeed=256,
				layer=3,
				sheetBlobIndexOffsets={114, 115, 116, 117, 114, 115, 116, 117},
				z=0
			}
		}
	},
	-- 56
	{
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=192,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={32, 32},
		tilePropsDataRelIndex=13,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={118, 119, 120, 121},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={118, 119, 120, 121},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={122, 123, 124, 125},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={122, 123, 124, 125},
				z=1
			}
		}
	},
	-- 57
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=14,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={126, 126, 126, 126},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={127, 128, 129, 130},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={131, 131, 131, 131},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={132, 132, 132, 132},
				z=1
			}
		}
	},
	-- 58
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=14,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={126, 126, 126, 126},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={127, 128, 129, 130},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={131, 131, 131, 131},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={132, 132, 132, 132},
				z=1
			}
		}
	},
	-- 59
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=14,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={126, 126, 126, 126},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={127, 128, 129, 130},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={131, 131, 131, 131},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={132, 132, 132, 132},
				z=1
			}
		}
	},
	-- 60
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=14,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={126, 126, 126, 126},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={127, 128, 129, 130},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={131, 131, 131, 131},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={132, 132, 132, 132},
				z=1
			}
		}
	},
	-- 61
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=15,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={133, 133, 133, 133},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={134, 134, 134, 134},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={135, 135, 135, 135},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={136, 136, 136, 136},
				z=1
			}
		}
	},
	-- 62
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=15,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={133, 133, 133, 133},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={134, 134, 134, 134},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={135, 135, 135, 135},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={136, 136, 136, 136},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 63
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=15,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={133, 133, 133, 133},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={134, 134, 134, 134},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={135, 135, 135, 135},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={136, 136, 136, 136},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 64
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=15,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={133, 133, 133, 133},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={134, 134, 134, 134},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={135, 135, 135, 135},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={136, 136, 136, 136},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 65
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=15,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={133, 133, 133, 133},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={134, 134, 134, 134},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={135, 135, 135, 135},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={136, 136, 136, 136},
				z=1
			}
		}
	},
	-- 66
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=15,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={133, 133, 133, 133},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={134, 134, 134, 134},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={135, 135, 135, 135},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={136, 136, 136, 136},
				z=1
			}
		}
	},
	-- 67
	{
		layers={
			{
				pos={0, 0},
				size={64, 32},
				tilemap=7,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, -21},
				size={16, 32},
				tilemap=7,
				tilemapOfsX=0,
				tilemapOfsY=32
			}
		},
		origSize={0, 0},
		scroll=2,
		size={64, 32},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={137, 137, 137, 137},
				z=0
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={138, 139, 140, 141},
				z=0
			},
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={110, 111, 112, 113},
				z=1
			}
		}
	},
	-- 68
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=192,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=0,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={142, 143, 144, 145},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={146, 147, 148, 149},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 69
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=192,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=0,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={142, 143, 144, 145},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={146, 147, 148, 149},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 70
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=192,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=0,
				tilemapOfsY=64,
				wavy=true
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={142, 143, 144, 145},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={74},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={146, 147, 148, 149},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			}
		}
	},
	-- 71
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={23, 56},
		size={64, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={150, 150, 150, 150},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={151, 152, 153, 154},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={155, 156, 157, 158},
				z=1
			}
		}
	},
	-- 72
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=192,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=0,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={142, 143, 144, 145},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={146, 147, 148, 149},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 73
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=192,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=0,
				tilemapOfsY=64,
				wavy=true
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={142, 143, 144, 145},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={74},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={146, 147, 148, 149},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			}
		}
	},
	-- 74
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=192,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=0,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=64,
				tilemapOfsY=192,
				wavy=true
			}
		},
		origSize={55, 55},
		size={64, 64},
		tilePropsDataRelIndex=12,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={95, 95, 95, 95},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={105},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={96, 96, 96, 96},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={97, 98, 99, 100},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={101, 102, 103, 104},
				z=1
			}
		}
	},
	-- 75
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=192,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=0,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=64,
				tilemapOfsY=192,
				wavy=true
			}
		},
		origSize={55, 55},
		size={64, 64},
		tilePropsDataRelIndex=12,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={95, 95, 95, 95},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={105},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={96, 96, 96, 96},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={97, 98, 99, 100},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={101, 102, 103, 104},
				z=1
			}
		}
	},
	-- 76
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 77
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 78
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 79
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 80
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 81
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=192,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=0,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 82
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=192,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=0,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 83
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=64,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 84
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=64,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 85
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 86
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 87
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=64,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 88
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=192,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=0,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={159, 160, 161, 162},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={163, 164, 165, 166},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={167, 168, 169, 170},
				z=1
			}
		}
	},
	-- 89
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=15,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={133, 133, 133, 133},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={134, 134, 134, 134},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={135, 135, 135, 135},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={136, 136, 136, 136},
				z=1
			}
		}
	},
	-- 90
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=192,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=0,
				tilemapOfsY=64,
				wavy=true
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={142, 143, 144, 145},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={74},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={146, 147, 148, 149},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			}
		}
	},
	-- 91
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=48,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=64,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=80,
				tilemapOfsY=0,
				wavy=true
			}
		},
		origSize={15, 15},
		size={16, 16},
		tilePropsDataRelIndex=17,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={171, 172, 171, 172},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={105},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={173, 173, 173, 173},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={174, 174, 174, 174},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={175, 175, 175, 175},
				z=1
			}
		}
	},
	-- 92
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={75, 75, 75, 75},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={80, 81, 82, 83},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 93
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=96,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=112,
				tilemapOfsY=0
			}
		},
		origSize={15, 15},
		size={16, 16},
		tilePropsDataRelIndex=18,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={28},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={176, 176, 176, 176},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={177, 177, 177, 177},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={178, 178, 178, 178},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={179, 179, 179, 179},
				z=1
			}
		}
	},
	-- 94
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 95
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=9,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={27, 37},
		size={64, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={150, 150, 150, 150},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={180, 180, 180, 180},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={181, 181, 181, 181},
				z=1
			}
		}
	},
	-- 96
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=9,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		scroll=2,
		size={64, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={150, 150, 150, 150},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={180, 180, 180, 180},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={181, 181, 181, 181},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 97
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=9,
				tilemapOfsX=128,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=5,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		scroll=2,
		size={64, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={150, 150, 150, 150},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={180, 180, 180, 180},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={181, 181, 181, 181},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 98
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=192,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=0,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={182, 182, 182, 182},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={180, 180, 180, 180},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={183, 183, 183, 183},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={184, 184, 184, 184},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 99
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=9,
				tilemapOfsX=128,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=5,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={24, 56},
		size={64, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={150, 150, 150, 150},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={180, 180, 180, 180},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={181, 181, 181, 181},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 100
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=64,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=128,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=192,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 101
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=9,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={22, 57},
		scroll=2,
		size={64, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={150, 150, 150, 150},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={180, 180, 180, 180},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={181, 181, 181, 181},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 102
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=9,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		scroll=2,
		size={64, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={150, 150, 150, 150},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={180, 180, 180, 180},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={181, 181, 181, 181},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 103
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=128,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=192,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 104
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=10,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=10,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=10,
				tilemapOfsX=0,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 105
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=64,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 106
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=64,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 107
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=64,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 108
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={22, 57},
		size={64, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={150, 150, 150, 150},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={151, 152, 153, 154},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={155, 156, 157, 158},
				z=1
			}
		}
	},
	-- 109
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=192,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=0,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=20,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={187, 188, 189, 190},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={187, 188, 189, 190},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={191, 191, 191, 191},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={191, 191, 191, 191},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 110
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=192,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=0,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=20,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={187, 188, 189, 190},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={187, 188, 189, 190},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={191, 191, 191, 191},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={191, 191, 191, 191},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 111
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=20,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={187, 188, 189, 190},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={187, 188, 189, 190},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={191, 191, 191, 191},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={191, 191, 191, 191},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 112
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=192,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=0,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=20,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={192, 193, 194, 195},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={192, 193, 194, 195},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={191, 191, 191, 191},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={191, 191, 191, 191},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={196},
				z=0
			}
		}
	},
	-- 113
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=10,
				tilemapOfsX=128,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=10,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=10,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		palAnim=1,
		size={128, 64},
		tilePropsDataRelIndex=21,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={197, 198, 199, 200},
				z=0
			},
			{
				animSpeed=256,
				layer=3,
				sheetBlobIndexOffsets={202, 203, 204, 205, 202, 203, 204, 205},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={197, 198, 199, 200},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={201, 201, 201, 201},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={201, 201, 201, 201},
				z=1
			}
		}
	},
	-- 114
	{
		colorMath=8,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=224,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=0,
				tilemapOfsY=32
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=32,
				tilemapOfsY=32
			}
		},
		origSize={0, 0},
		size={32, 32},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={206, 207, 208, 209},
				z=0
			},
			{
				animSpeed=256,
				layer=3,
				sheetBlobIndexOffsets={202, 203, 204, 205, 202, 203, 204, 205},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={210, 211, 212, 213},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={214, 215, 216, 217},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			}
		}
	},
	-- 115
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=144,
				tilemapOfsY=0
			}
		},
		origSize={15, 15},
		size={16, 16},
		tilePropsDataRelIndex=18,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={28},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={176, 176, 176, 176},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={177, 177, 177, 177},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={178, 178, 178, 178},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={179, 179, 179, 179},
				z=1
			}
		}
	},
	-- 116
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 117
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={47, 48},
		palAnim=3,
		size={64, 64},
		tilePropsDataRelIndex=22,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={218, 218, 218, 218},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={219, 220, 219, 220},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={221, 222, 221, 222},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={223, 223, 223, 223},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 118
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=10,
				tilemapOfsX=0,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=10,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		palAnim=3,
		size={128, 64},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={218, 218, 218, 218},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={219, 220, 219, 220},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={221, 222, 221, 222},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={223, 223, 223, 223},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 119
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=192,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=0,
				tilemapOfsY=128
			}
		},
		origSize={47, 48},
		palAnim=3,
		size={64, 64},
		tilePropsDataRelIndex=22,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={218, 218, 218, 218},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={219, 220, 219, 220},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={221, 222, 221, 222},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={223, 223, 223, 223},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 120
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=64,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={63, 63},
		palAnim=6,
		size={64, 64},
		tilePropsDataRelIndex=23,
		zAndLayers={
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={224, 225, 224, 225},
				z=0
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={226, 227, 228, 229},
				z=0
			},
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={230, 231, 232, 233},
				z=1
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={234, 235, 236, 237},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 121
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=64,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={63, 63},
		size={64, 64},
		tilePropsDataRelIndex=23,
		zAndLayers={
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={224, 225, 224, 225},
				z=0
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={226, 227, 228, 229},
				z=0
			},
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={230, 231, 232, 233},
				z=1
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={234, 235, 236, 237},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 122
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=160,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=176,
				tilemapOfsY=0
			}
		},
		origSize={14, 15},
		size={16, 16},
		tilePropsDataRelIndex=17,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={171, 172, 171, 172},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={173, 173, 173, 173},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={174, 174, 174, 174},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={175, 175, 175, 175},
				z=1
			}
		}
	},
	-- 123
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=192,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=0,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=14,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={126, 126, 126, 126},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={127, 128, 129, 130},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={131, 131, 131, 131},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={132, 132, 132, 132},
				z=1
			}
		}
	},
	-- 124
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=192,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=0,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=14,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={126, 126, 126, 126},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={127, 128, 129, 130},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={131, 131, 131, 131},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={132, 132, 132, 132},
				z=1
			}
		}
	},
	-- 125
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=64,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={63, 63},
		size={64, 64},
		tilePropsDataRelIndex=23,
		zAndLayers={
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={224, 225, 224, 225},
				z=0
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={226, 227, 228, 229},
				z=0
			},
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={230, 231, 232, 233},
				z=1
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={234, 235, 236, 237},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 126
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=192,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=0,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=14,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={126, 126, 126, 126},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={127, 128, 129, 130},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={131, 131, 131, 131},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={132, 132, 132, 132},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 127
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=96,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=112,
				tilemapOfsY=0
			}
		},
		origSize={15, 15},
		size={16, 16},
		tilePropsDataRelIndex=18,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={28},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={176, 176, 176, 176},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={177, 177, 177, 177},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={178, 178, 178, 178},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={179, 179, 179, 179},
				z=1
			}
		}
	},
	-- 128
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 129
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=64,
				tilemapOfsY=32
			},
			{
				pos={10, 7},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=96,
				tilemapOfsY=32
			}
		},
		origSize={21, 21},
		scroll=2,
		size={32, 32},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={150, 150, 150, 150},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={180, 180, 180, 180},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={181, 181, 181, 181},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 130
	{
		layers={
			{
				pos={0, 0},
				size={32, 16},
				tilemap=12,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={4, 7},
				size={64, 16},
				tilemap=12,
				tilemapOfsX=32,
				tilemapOfsY=0
			},
			{
				pos={-5, 9},
				size={64, 16},
				tilemap=12,
				tilemapOfsX=64,
				tilemapOfsY=0
			}
		},
		origSize={23, 14},
		scroll=1,
		size={32, 16},
		tilePropsDataRelIndex=24,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={238, 238, 238, 238},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={239, 239, 239, 239},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={240, 240, 240, 240},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={241},
				z=0
			}
		}
	},
	-- 131
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=144,
				tilemapOfsY=0
			}
		},
		origSize={15, 15},
		size={16, 16},
		tilePropsDataRelIndex=18,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={28},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={176, 176, 176, 176},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={177, 177, 177, 177},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={178, 178, 178, 178},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={179, 179, 179, 179},
				z=1
			}
		}
	},
	-- 132
	{
		layers={
			{
				pos={0, 0},
				size={32, 16},
				tilemap=12,
				tilemapOfsX=96,
				tilemapOfsY=0
			},
			{
				pos={4, 7},
				size={64, 16},
				tilemap=12,
				tilemapOfsX=32,
				tilemapOfsY=0
			},
			{
				pos={-5, 9},
				size={64, 16},
				tilemap=12,
				tilemapOfsX=64,
				tilemapOfsY=0
			}
		},
		origSize={31, 14},
		scroll=1,
		size={32, 16},
		tilePropsDataRelIndex=24,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={238, 238, 238, 238},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={239, 239, 239, 239},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={240, 240, 240, 240},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={241},
				z=0
			}
		}
	},
	-- 133
	{
		layers={
			{
				pos={0, 0},
				size={32, 16},
				tilemap=12,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={4, 7},
				size={64, 16},
				tilemap=12,
				tilemapOfsX=32,
				tilemapOfsY=0
			},
			{
				pos={-5, 9},
				size={64, 16},
				tilemap=12,
				tilemapOfsX=64,
				tilemapOfsY=0
			}
		},
		origSize={23, 14},
		scroll=1,
		size={32, 16},
		tilePropsDataRelIndex=24,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={238, 238, 238, 238},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={239, 239, 239, 239},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={240, 240, 240, 240},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={241},
				z=0
			}
		}
	},
	-- 134
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=192,
				tilemapOfsY=0
			},
			{
				pos={-30, 0},
				size={64, 16},
				tilemap=3,
				tilemapOfsX=208,
				tilemapOfsY=0
			},
			{
				pos={-30, 0},
				size={64, 16},
				tilemap=3,
				tilemapOfsX=224,
				tilemapOfsY=0
			}
		},
		origSize={15, 14},
		size={16, 16},
		tilePropsDataRelIndex=24,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={238, 238, 238, 238},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={239, 239, 239, 239},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={240, 240, 240, 240},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={241},
				z=0
			}
		}
	},
	-- 135
	{
		layers={
			{
				pos={0, 0},
				size={32, 16},
				tilemap=12,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={4, 7},
				size={64, 16},
				tilemap=12,
				tilemapOfsX=32,
				tilemapOfsY=0
			},
			{
				pos={-5, 9},
				size={64, 16},
				tilemap=12,
				tilemapOfsX=64,
				tilemapOfsY=0
			}
		},
		origSize={31, 14},
		scroll=1,
		size={32, 16},
		tilePropsDataRelIndex=24,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={238, 238, 238, 238},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={239, 239, 239, 239},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={240, 240, 240, 240},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={241},
				z=0
			}
		}
	},
	-- 136
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={-8, 3},
				size={32, 32},
				tilemap=11,
				tilemapOfsX=64,
				tilemapOfsY=192
			},
			{
				pos={-8, 3},
				size={32, 32},
				tilemap=11,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		palAnim=7,
		scroll=17,
		size={64, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={242, 242, 242, 242},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={243},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={180, 180, 180, 180},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={184, 184, 184, 184},
				z=1
			}
		}
	},
	-- 137
	{
		layers={
			[2]={
				pos={-2, -1},
				size={32, 16},
				tilemap=12,
				tilemapOfsX=160,
				tilemapOfsY=0
			}
		},
		origSize={31, 15},
		size={32, 16},
		tilePropsDataRelIndex=25,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={244},
				z=0
			},
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={245, 245, 245, 245},
				z=0
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={246, 247, 246, 247},
				z=0
			},
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={248, 248, 248, 248},
				z=1
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={249, 249, 249, 249},
				z=1
			}
		}
	},
	-- 138
	{
		layers={
			{
				pos={0, 0},
				size={128, 16},
				tilemap=13,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={-10, -1},
				size={32, 16},
				tilemap=13,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 16},
		tilePropsDataRelIndex=25,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={244},
				z=0
			},
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={245, 245, 245, 245},
				z=0
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={246, 247, 246, 247},
				z=0
			},
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={248, 248, 248, 248},
				z=1
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={249, 249, 249, 249},
				z=1
			}
		}
	},
	-- 139
	{
		layers={
			{
				pos={0, 0},
				size={128, 16},
				tilemap=13,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={-10, -1},
				size={32, 16},
				tilemap=13,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 16},
		tilePropsDataRelIndex=25,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={244},
				z=0
			},
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={245, 245, 245, 245},
				z=0
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={246, 247, 246, 247},
				z=0
			},
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={248, 248, 248, 248},
				z=1
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={249, 249, 249, 249},
				z=1
			}
		}
	},
	-- 140
	{
		layers={
			{
				pos={0, 0},
				size={128, 16},
				tilemap=13,
				tilemapOfsX=0,
				tilemapOfsY=16
			},
			{
				pos={-10, -1},
				size={32, 16},
				tilemap=13,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={87, 15},
		size={128, 16},
		tilePropsDataRelIndex=25,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={244},
				z=0
			},
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={245, 245, 245, 245},
				z=0
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={246, 247, 246, 247},
				z=0
			},
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={248, 248, 248, 248},
				z=1
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={249, 249, 249, 249},
				z=1
			}
		}
	},
	-- 141
	{
		layers={
			{
				pos={0, 0},
				size={128, 16},
				tilemap=13,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, -1},
				size={16, 16},
				tilemap=13,
				tilemapOfsX=128,
				tilemapOfsY=16
			}
		},
		origSize={128, 14},
		scroll=3,
		size={128, 16},
		tilePropsDataRelIndex=25,
		zAndLayers={
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={245, 245, 245, 245},
				z=0
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={246, 247, 246, 247},
				z=0
			},
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={248, 248, 248, 248},
				z=1
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={249, 249, 249, 249},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={244},
				z=0
			}
		}
	},
	-- 142
	{
		layers={
			{
				pos={0, 0},
				size={128, 16},
				tilemap=13,
				tilemapOfsX=0,
				tilemapOfsY=16
			},
			{
				pos={0, -1},
				size={16, 16},
				tilemap=13,
				tilemapOfsX=128,
				tilemapOfsY=16
			}
		},
		origSize={128, 14},
		scroll=3,
		size={128, 16},
		tilePropsDataRelIndex=25,
		zAndLayers={
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={245, 245, 245, 245},
				z=0
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={246, 247, 246, 247},
				z=0
			},
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={248, 248, 248, 248},
				z=1
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={249, 249, 249, 249},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={244},
				z=0
			}
		}
	},
	-- 143
	{
		layers={
			{
				pos={0, 0},
				size={128, 16},
				tilemap=13,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, -1},
				size={16, 16},
				tilemap=13,
				tilemapOfsX=0,
				tilemapOfsY=32
			}
		},
		origSize={128, 14},
		scroll=3,
		size={128, 16},
		tilePropsDataRelIndex=25,
		zAndLayers={
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={245, 245, 245, 245},
				z=0
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={246, 247, 246, 247},
				z=0
			},
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={248, 248, 248, 248},
				z=1
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={249, 249, 249, 249},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={244},
				z=0
			}
		}
	},
	-- 144
	{
		layers={
			{
				pos={0, 0},
				size={32, 16},
				tilemap=12,
				tilemapOfsX=192,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={32, 16},
				tilemap=12,
				tilemapOfsX=224,
				tilemapOfsY=0
			}
		},
		origSize={30, 14},
		size={32, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={4, 5, 6, 7},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={8, 8, 8, 8},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={9, 9, 9, 9},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={10, 10, 10, 10},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 145
	{
		layers={
			{
				pos={0, 0},
				size={32, 16},
				tilemap=12,
				tilemapOfsX=0,
				tilemapOfsY=16
			},
			{
				pos={0, 0},
				size={32, 16},
				tilemap=12,
				tilemapOfsX=32,
				tilemapOfsY=16
			}
		},
		origSize={30, 14},
		size={32, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={4, 5, 6, 7},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={8, 8, 8, 8},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={9, 9, 9, 9},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={10, 10, 10, 10},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 146
	{
		layers={
			{
				pos={0, 0},
				size={32, 16},
				tilemap=12,
				tilemapOfsX=64,
				tilemapOfsY=16
			},
			{
				pos={0, 0},
				size={32, 16},
				tilemap=12,
				tilemapOfsX=96,
				tilemapOfsY=16
			}
		},
		origSize={32, 14},
		size={32, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={4, 5, 6, 7},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={8, 8, 8, 8},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={9, 9, 9, 9},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={10, 10, 10, 10},
				z=1
			}
		}
	},
	-- 147
	{
		layers={
			{
				pos={0, 0},
				size={32, 16},
				tilemap=12,
				tilemapOfsX=128,
				tilemapOfsY=16
			},
			{
				pos={0, 0},
				size={32, 16},
				tilemap=12,
				tilemapOfsX=160,
				tilemapOfsY=16
			}
		},
		origSize={26, 14},
		size={32, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={4, 5, 6, 7},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={8, 8, 8, 8},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={9, 9, 9, 9},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={10, 10, 10, 10},
				z=1
			}
		}
	},
	-- 148
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=32,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=64,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={32, 64},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={176, 176, 176, 176},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={28},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={177, 177, 177, 177},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={178, 178, 178, 178},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={179, 179, 179, 179},
				z=1
			}
		}
	},
	-- 149
	{
		layers={
			{
				pos={0, 0},
				size={32, 16},
				tilemap=12,
				tilemapOfsX=192,
				tilemapOfsY=16
			},
			{
				pos={0, 0},
				size={32, 16},
				tilemap=12,
				tilemapOfsX=224,
				tilemapOfsY=16
			}
		},
		origSize={31, 14},
		size={32, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={4, 5, 6, 7},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={8, 8, 8, 8},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={9, 9, 9, 9},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={10, 10, 10, 10},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 150
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=192,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=0,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=20,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={187, 188, 189, 190},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={187, 188, 189, 190},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={191, 191, 191, 191},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={191, 191, 191, 191},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 151
	{
		layers={
			{
				pos={0, 0},
				size={32, 16},
				tilemap=12,
				tilemapOfsX=0,
				tilemapOfsY=32
			},
			{
				pos={0, 0},
				size={32, 16},
				tilemap=12,
				tilemapOfsX=32,
				tilemapOfsY=32
			}
		},
		origSize={28, 14},
		size={32, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={4, 5, 6, 7},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={8, 8, 8, 8},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={9, 9, 9, 9},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={10, 10, 10, 10},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 152
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=240,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=0,
				tilemapOfsY=16
			}
		},
		origSize={14, 14},
		size={16, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={4, 5, 6, 7},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={8, 8, 8, 8},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={9, 9, 9, 9},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={10, 10, 10, 10},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 153
	{
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=128,
				tilemapOfsY=32
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=160,
				tilemapOfsY=32
			}
		},
		origSize={0, 0},
		size={32, 32},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={4, 5, 6, 7},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={8, 8, 8, 8},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={9, 9, 9, 9},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={10, 10, 10, 10},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 154
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=20,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={187, 188, 189, 190},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={187, 188, 189, 190},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={191, 191, 191, 191},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={191, 191, 191, 191},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 155
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=16,
				tilemapOfsY=16
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=32,
				tilemapOfsY=16
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=48,
				tilemapOfsY=16
			}
		},
		origSize={240, 14},
		size={16, 16},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={250, 250, 250, 250},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={250, 250, 250, 250},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={251, 251, 251, 251},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={251, 251, 251, 251},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 156
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=64,
				tilemapOfsY=32
			},
			{
				pos={8, 3},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=192,
				tilemapOfsY=32
			},
			{
				pos={8, 3},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=224,
				tilemapOfsY=32
			}
		},
		origSize={21, 21},
		palAnim=7,
		scroll=17,
		size={32, 32},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={242, 242, 242, 242},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={243},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={180, 180, 180, 180},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={184, 184, 184, 184},
				z=1
			}
		}
	},
	-- 157
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=32,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=64,
				tilemapOfsY=0,
				wavy=true
			}
		},
		origSize={31, 42},
		size={32, 64},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={24, 24, 24, 24},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={28},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={25, 25, 25, 25},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={26, 26, 26, 26},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={27, 27, 27, 27},
				z=1
			}
		}
	},
	-- 158
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=32,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=64,
				tilemapOfsY=64,
				wavy=true
			}
		},
		origSize={31, 31},
		size={32, 32},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={24, 24, 24, 24},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={28},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={25, 25, 25, 25},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={26, 26, 26, 26},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={27, 27, 27, 27},
				z=1
			}
		}
	},
	-- 159
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=64,
				tilemapOfsY=16
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=80,
				tilemapOfsY=16
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=96,
				tilemapOfsY=16,
				wavy=true
			}
		},
		origSize={14, 14},
		size={16, 16},
		tilePropsDataRelIndex=18,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={252, 252, 252, 252},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={28},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={253, 253, 253, 253},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={254, 254, 254, 254},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={255, 255, 255, 255},
				z=1
			}
		}
	},
	-- 160
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 161
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 162
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=192,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=0,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 163
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=192,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=0,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 164
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=192,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=0,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 165
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=192,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=0,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 166
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=112,
				tilemapOfsY=16
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=128,
				tilemapOfsY=16
			}
		},
		origSize={15, 15},
		size={16, 16},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={182, 182, 182, 182},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={151, 152, 153, 154},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={183, 183, 183, 183},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={256, 257, 258, 259},
				z=1
			}
		}
	},
	-- 167
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=96,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={32, 32},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 168
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=160,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=192,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=224,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		palAnim=1,
		size={32, 32},
		tilePropsDataRelIndex=21,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={197, 198, 199, 200},
				z=0
			},
			{
				animSpeed=256,
				layer=3,
				sheetBlobIndexOffsets={202, 203, 204, 205, 202, 203, 204, 205},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={197, 198, 199, 200},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={201, 201, 201, 201},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={201, 201, 201, 201},
				z=1
			}
		}
	},
	-- 169
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=96,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=160,
				tilemapOfsY=0,
				wavy=true
			}
		},
		origSize={30, 63},
		size={32, 64},
		tilePropsDataRelIndex=12,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={95, 95, 95, 95},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={105},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={96, 96, 96, 96},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={97, 98, 99, 100},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={101, 102, 103, 104},
				z=1
			}
		}
	},
	-- 170
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=64,
				tilemapOfsY=16
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=80,
				tilemapOfsY=16
			}
		},
		origSize={14, 15},
		size={16, 16},
		tilePropsDataRelIndex=18,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={252, 252, 252, 252},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={253, 253, 253, 253},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={254, 254, 254, 254},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={255, 255, 255, 255},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={105},
				z=0
			}
		}
	},
	-- 171
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=192,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=0,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 172
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=192,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=0,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 173
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 174
	{
		layers={
			{
				pos={0, 0},
				size={32, 16},
				tilemap=12,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={4, 7},
				size={64, 16},
				tilemap=12,
				tilemapOfsX=32,
				tilemapOfsY=0
			},
			{
				pos={-5, 9},
				size={64, 16},
				tilemap=12,
				tilemapOfsX=64,
				tilemapOfsY=0
			}
		},
		origSize={31, 14},
		scroll=1,
		size={32, 16},
		tilePropsDataRelIndex=24,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={238, 238, 238, 238},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={239, 239, 239, 239},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={240, 240, 240, 240},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={241},
				z=0
			}
		}
	},
	-- 175
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=128,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=192,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=64,
				tilemapOfsY=0,
				wavy=true
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={142, 143, 144, 145},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={74},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={146, 147, 148, 149},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			}
		}
	},
	-- 176
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 32},
				tilemap=7,
				tilemapOfsX=64,
				tilemapOfsY=32
			},
			{
				pos={9, 6},
				size={32, 32},
				tilemap=7,
				tilemapOfsX=128,
				tilemapOfsY=32
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=7,
				tilemapOfsX=192,
				tilemapOfsY=32
			}
		},
		origSize={0, 0},
		scroll=2,
		size={64, 32},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={150, 150, 150, 150},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={180, 180, 180, 180},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={181, 181, 181, 181},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 177
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=144,
				tilemapOfsY=16
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=160,
				tilemapOfsY=16
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=3,
				tilemapOfsX=176,
				tilemapOfsY=16
			}
		},
		origSize={14, 14},
		scroll=20,
		size={16, 16},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={182, 182, 182, 182},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={151, 152, 153, 154},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={183, 183, 183, 183},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={256, 257, 258, 259},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 178
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=192,
				tilemapOfsY=0
			},
			{
				pos={-2, 8},
				size={32, 32},
				tilemap=14,
				tilemapOfsX=224,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=14,
				tilemapOfsX=0,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		scroll=2,
		size={32, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={150, 150, 150, 150},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={151, 152, 153, 154},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={155, 156, 157, 158},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 179
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=192,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=0,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 180
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=192,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=0,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 181
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=64,
				tilemapOfsY=32
			},
			{
				pos={10, 7},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=96,
				tilemapOfsY=32
			}
		},
		origSize={21, 21},
		scroll=2,
		size={32, 32},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={150, 150, 150, 150},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={180, 180, 180, 180},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={181, 181, 181, 181},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 182
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={63, 48},
		size={64, 64},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={260, 261, 262, 263},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={25, 25, 25, 25},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={26, 26, 26, 26},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={27, 27, 27, 27},
				z=1
			}
		}
	},
	-- 183
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=20,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={187, 188, 189, 190},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={187, 188, 189, 190},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={191, 191, 191, 191},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={191, 191, 191, 191},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 184
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=32,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=64,
				tilemapOfsY=64,
				wavy=true
			}
		},
		origSize={31, 31},
		size={32, 32},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={24, 24, 24, 24},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={28},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={25, 25, 25, 25},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={26, 26, 26, 26},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={27, 27, 27, 27},
				z=1
			}
		}
	},
	-- 185
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=192,
				tilemapOfsY=16
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=208,
				tilemapOfsY=16
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=224,
				tilemapOfsY=16,
				wavy=true
			}
		},
		origSize={14, 15},
		size={16, 16},
		tilePropsDataRelIndex=18,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={176, 176, 176, 176},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={28},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={177, 177, 177, 177},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={178, 178, 178, 178},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={179, 179, 179, 179},
				z=1
			}
		}
	},
	-- 186
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={159, 160, 161, 162},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={163, 164, 165, 166},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={167, 168, 169, 170},
				z=1
			}
		}
	},
	-- 187
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=0,
				tilemapOfsY=96
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=32,
				tilemapOfsY=96
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=64,
				tilemapOfsY=96,
				wavy=true
			}
		},
		origSize={31, 31},
		size={32, 32},
		tilePropsDataRelIndex=17,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={171, 172, 171, 172},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={105},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={173, 173, 173, 173},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={174, 174, 174, 174},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={175, 175, 175, 175},
				z=1
			}
		}
	},
	-- 188
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=96,
				tilemapOfsY=96
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=128,
				tilemapOfsY=96
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=160,
				tilemapOfsY=96,
				wavy=true
			}
		},
		origSize={31, 31},
		size={32, 32},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={24, 24, 24, 24},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={28},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={25, 25, 25, 25},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={26, 26, 26, 26},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={27, 27, 27, 27},
				z=1
			}
		}
	},
	-- 189
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=96,
				tilemapOfsY=96
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=128,
				tilemapOfsY=96
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=160,
				tilemapOfsY=96,
				wavy=true
			}
		},
		origSize={31, 31},
		size={32, 32},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={24, 24, 24, 24},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={28},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={25, 25, 25, 25},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={26, 26, 26, 26},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={27, 27, 27, 27},
				z=1
			}
		}
	},
	-- 190
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=10,
				tilemapOfsX=128,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=10,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=10,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		palAnim=1,
		size={128, 64},
		tilePropsDataRelIndex=21,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={197, 198, 199, 200},
				z=0
			},
			{
				animSpeed=256,
				layer=3,
				sheetBlobIndexOffsets={202, 203, 204, 205, 202, 203, 204, 205},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={197, 198, 199, 200},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={201, 201, 201, 201},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={201, 201, 201, 201},
				z=1
			}
		}
	},
	-- 191
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=64,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 192
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=64,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 193
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=64,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 194
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=64,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 195
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=64,
				tilemapOfsY=0
			},
			{
				pos={0, -48},
				size={16, 32},
				tilemap=16,
				tilemapOfsX=192,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 196
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=64,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 197
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=64,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 198
	{
		layers={
			{
				pos={0, 0},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=32,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=64,
				tilemapOfsY=64
			}
		},
		origSize={31, 63},
		size={32, 64},
		tilePropsDataRelIndex=12,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={264, 264, 264, 264},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={96, 96, 96, 96},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={265, 266, 267, 268},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={269, 270, 271, 272},
				z=1
			}
		}
	},
	-- 199
	{
		layers={},
		origSize={0, 0},
		size={16, 16},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={87, 88, 89, 90},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={87, 88, 89, 90},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={91, 92, 93, 94},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={91, 92, 93, 94},
				z=1
			}
		}
	},
	-- 200
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 201
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 202
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 203
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 204
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 205
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 206
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 207
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 208
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 209
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 210
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=64,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={63, 63},
		palAnim=6,
		size={64, 64},
		tilePropsDataRelIndex=23,
		zAndLayers={
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={224, 225, 224, 225},
				z=0
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={226, 227, 228, 229},
				z=0
			},
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={230, 231, 232, 233},
				z=1
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={234, 235, 236, 237},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 211
	{
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={7, 7},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=96,
				tilemapOfsY=0
			}
		},
		origSize={31, 32},
		scroll=4,
		size={32, 32},
		tilePropsDataRelIndex=7,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={74},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={36, 37, 38, 39},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={40, 41, 42, 43},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={44, 45, 46, 47},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={48, 48, 48, 48},
				z=1
			}
		}
	},
	-- 212
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=64,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 213
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=96,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={32, 32},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 214
	{
		layers={
			{
				pos={0, 0},
				size={64, 32},
				tilemap=7,
				tilemapOfsX=64,
				tilemapOfsY=32
			},
			{
				pos={9, 6},
				size={32, 32},
				tilemap=7,
				tilemapOfsX=128,
				tilemapOfsY=32
			}
		},
		origSize={0, 0},
		scroll=2,
		size={64, 32},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={150, 150, 150, 150},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={180, 180, 180, 180},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={181, 181, 181, 181},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 215
	{
		layers={
			[2]={
				pos={0, 0},
				size={16, 16},
				tilemap=4,
				tilemapOfsX=32,
				tilemapOfsY=0
			}
		},
		origSize={31, 15},
		scroll=8,
		size={32, 32},
		tilePropsDataRelIndex=3,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={11, 11, 11, 11},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={12, 12, 12, 12},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={14, 15, 16, 17},
				z=1
			}
		}
	},
	-- 216
	{
		layers={
			{
				pos={0, 0},
				size={32, 16},
				tilemap=12,
				tilemapOfsX=64,
				tilemapOfsY=32
			},
			{
				pos={4, 7},
				size={64, 16},
				tilemap=12,
				tilemapOfsX=32,
				tilemapOfsY=0
			},
			{
				pos={14, 0},
				size={32, 16},
				tilemap=12,
				tilemapOfsX=96,
				tilemapOfsY=32
			}
		},
		origSize={15, 14},
		size={32, 16},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={238, 238, 238, 238},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={239, 239, 239, 239},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={240, 240, 240, 240},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={241},
				z=0
			}
		}
	},
	-- 217
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=192,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=0,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=64,
				tilemapOfsY=192,
				wavy=true
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=18,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={176, 176, 176, 176},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={28},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={177, 177, 177, 177},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={178, 178, 178, 178},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={179, 179, 179, 179},
				z=1
			}
		}
	},
	-- 218
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=128,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=5,
				tilemapOfsX=192,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 219
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=128,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=192,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=0,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=20,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={187, 188, 189, 190},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={187, 188, 189, 190},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={191, 191, 191, 191},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={191, 191, 191, 191},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 220
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=48,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=64,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=80,
				tilemapOfsY=0
			}
		},
		origSize={15, 15},
		size={16, 16},
		tilePropsDataRelIndex=17,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={105},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={171, 172, 171, 172},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={173, 173, 173, 173},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={174, 174, 174, 174},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={175, 175, 175, 175},
				z=1
			}
		}
	},
	-- 221
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=64,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=17,
				tilemapOfsX=192,
				tilemapOfsY=0
			}
		},
		origSize={62, 64},
		size={64, 64},
		tilePropsDataRelIndex=26,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={273, 273, 273, 273},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={274, 274, 274, 274},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={275, 275, 275, 275},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={276, 276, 276, 276},
				z=1
			},
			{
				animSpeed=256,
				layer=3,
				sheetBlobIndexOffsets={277, 278, 279, 280, 281, 282, 283, 284},
				z=0
			}
		}
	},
	-- 222
	{
		layers={},
		origSize={0, 0},
		size={16, 16},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={87, 88, 89, 90},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={87, 88, 89, 90},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={91, 92, 93, 94},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={91, 92, 93, 94},
				z=1
			}
		}
	},
	-- 223
	{
		layers={},
		origSize={0, 0},
		size={16, 16},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={87, 88, 89, 90},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={87, 88, 89, 90},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={91, 92, 93, 94},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={91, 92, 93, 94},
				z=1
			}
		}
	},
	-- 224
	{
		layers={},
		origSize={0, 0},
		size={16, 16},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={87, 88, 89, 90},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={87, 88, 89, 90},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={91, 92, 93, 94},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={91, 92, 93, 94},
				z=1
			}
		}
	},
	-- 225
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 226
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 227
	{
		layers={},
		origSize={0, 0},
		size={16, 16},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={87, 88, 89, 90},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={87, 88, 89, 90},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={91, 92, 93, 94},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={91, 92, 93, 94},
				z=1
			}
		}
	},
	-- 228
	{
		layers={},
		origSize={0, 0},
		size={16, 16},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={87, 88, 89, 90},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={87, 88, 89, 90},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={91, 92, 93, 94},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={91, 92, 93, 94},
				z=1
			}
		}
	},
	-- 229
	{
		layers={},
		origSize={0, 0},
		size={16, 16},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={87, 88, 89, 90},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={87, 88, 89, 90},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={91, 92, 93, 94},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={91, 92, 93, 94},
				z=1
			}
		}
	},
	-- 230
	{
		layers={},
		origSize={0, 0},
		size={16, 16},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={87, 88, 89, 90},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={87, 88, 89, 90},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={91, 92, 93, 94},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={91, 92, 93, 94},
				z=1
			}
		}
	},
	-- 231
	{
		layers={
			{
				pos={0, 0},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=96,
				tilemapOfsY=64
			},
			{
				pos={0, 3},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={32, 64},
		scroll=5,
		size={32, 64},
		tilePropsDataRelIndex=27,
		zAndLayers={
			{
				animSpeed=1792,
				layer=2,
				sheetBlobIndexOffsets={285, 286, 285, 286},
				z=0
			},
			{
				animSpeed=1792,
				layer=1,
				sheetBlobIndexOffsets={287, 287, 287, 287},
				z=0
			},
			{
				animSpeed=1792,
				layer=2,
				sheetBlobIndexOffsets={288, 288, 288, 288},
				z=1
			},
			{
				animSpeed=1792,
				layer=1,
				sheetBlobIndexOffsets={289, 289, 289, 289},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 232
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=14,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={126, 126, 126, 126},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={290, 291, 292, 293},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={131, 131, 131, 131},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={132, 132, 132, 132},
				z=1
			}
		}
	},
	-- 233
	{
		layers={
			{
				pos={0, 0},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=96,
				tilemapOfsY=64
			},
			{
				pos={0, 3},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={32, 64},
		scroll=5,
		size={32, 64},
		tilePropsDataRelIndex=27,
		zAndLayers={
			{
				animSpeed=1792,
				layer=2,
				sheetBlobIndexOffsets={285, 286, 285, 286},
				z=0
			},
			{
				animSpeed=1792,
				layer=1,
				sheetBlobIndexOffsets={287, 287, 287, 287},
				z=0
			},
			{
				animSpeed=1792,
				layer=2,
				sheetBlobIndexOffsets={288, 288, 288, 288},
				z=1
			},
			{
				animSpeed=1792,
				layer=1,
				sheetBlobIndexOffsets={289, 289, 289, 289},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 234
	{
		layers={
			{
				pos={0, 0},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=96,
				tilemapOfsY=64
			},
			{
				pos={0, 3},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={32, 64},
		scroll=5,
		size={32, 64},
		tilePropsDataRelIndex=27,
		zAndLayers={
			{
				animSpeed=1792,
				layer=2,
				sheetBlobIndexOffsets={294, 295, 294, 295},
				z=0
			},
			{
				animSpeed=1792,
				layer=1,
				sheetBlobIndexOffsets={287, 287, 287, 287},
				z=0
			},
			{
				animSpeed=1792,
				layer=2,
				sheetBlobIndexOffsets={296, 296, 296, 296},
				z=1
			},
			{
				animSpeed=1792,
				layer=1,
				sheetBlobIndexOffsets={289, 289, 289, 289},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 235
	{
		layers={
			{
				pos={0, 0},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=96,
				tilemapOfsY=64
			},
			{
				pos={0, 3},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={32, 64},
		scroll=5,
		size={32, 64},
		tilePropsDataRelIndex=27,
		zAndLayers={
			{
				animSpeed=1792,
				layer=2,
				sheetBlobIndexOffsets={285, 286, 285, 286},
				z=0
			},
			{
				animSpeed=1792,
				layer=1,
				sheetBlobIndexOffsets={287, 287, 287, 287},
				z=0
			},
			{
				animSpeed=1792,
				layer=2,
				sheetBlobIndexOffsets={288, 288, 288, 288},
				z=1
			},
			{
				animSpeed=1792,
				layer=1,
				sheetBlobIndexOffsets={289, 289, 289, 289},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 236
	{
		layers={
			{
				pos={0, 0},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={7, 6},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=16,
				tilemapOfsY=0
			}
		},
		origSize={15, 31},
		scroll=2,
		size={16, 32},
		tilePropsDataRelIndex=28,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={137, 137, 137, 137},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={297, 298, 299, 300},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={122, 123, 124, 125},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 237
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=14,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={126, 126, 126, 126},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={290, 291, 292, 293},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={131, 131, 131, 131},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={132, 132, 132, 132},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 238
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=14,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={126, 126, 126, 126},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={290, 291, 292, 293},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={131, 131, 131, 131},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={132, 132, 132, 132},
				z=1
			}
		}
	},
	-- 239
	{
		layers={
			{
				pos={0, 0},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=96,
				tilemapOfsY=64
			},
			{
				pos={0, 3},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={32, 64},
		scroll=5,
		size={32, 64},
		tilePropsDataRelIndex=27,
		zAndLayers={
			{
				animSpeed=1792,
				layer=2,
				sheetBlobIndexOffsets={285, 286, 285, 286},
				z=0
			},
			{
				animSpeed=1792,
				layer=1,
				sheetBlobIndexOffsets={287, 287, 287, 287},
				z=0
			},
			{
				animSpeed=1792,
				layer=2,
				sheetBlobIndexOffsets={288, 288, 288, 288},
				z=1
			},
			{
				animSpeed=1792,
				layer=1,
				sheetBlobIndexOffsets={289, 289, 289, 289},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 240
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=64,
				tilemapOfsY=64
			}
		},
		origSize={63, 63},
		size={64, 64},
		tilePropsDataRelIndex=29,
		zAndLayers={
			{
				animSpeed=2304,
				layer=2,
				sheetBlobIndexOffsets={301, 301, 301, 301},
				z=0
			},
			{
				animSpeed=2304,
				layer=1,
				sheetBlobIndexOffsets={302, 302, 302, 302},
				z=0
			},
			{
				animSpeed=2304,
				layer=2,
				sheetBlobIndexOffsets={303, 303, 303, 303},
				z=1
			},
			{
				animSpeed=2304,
				layer=1,
				sheetBlobIndexOffsets={304, 304, 304, 304},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 241
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=128,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=192,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=30,
		zAndLayers={
			{
				animSpeed=2304,
				layer=2,
				sheetBlobIndexOffsets={305, 305, 305, 305},
				z=0
			},
			{
				animSpeed=2304,
				layer=1,
				sheetBlobIndexOffsets={306, 306, 306, 306},
				z=0
			},
			{
				animSpeed=2304,
				layer=2,
				sheetBlobIndexOffsets={307, 307, 307, 307},
				z=1
			},
			{
				animSpeed=2304,
				layer=1,
				sheetBlobIndexOffsets={308, 308, 308, 308},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 242
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=64,
				tilemapOfsY=64
			}
		},
		origSize={63, 63},
		size={64, 64},
		tilePropsDataRelIndex=29,
		zAndLayers={
			{
				animSpeed=2304,
				layer=2,
				sheetBlobIndexOffsets={301, 301, 301, 301},
				z=0
			},
			{
				animSpeed=2304,
				layer=1,
				sheetBlobIndexOffsets={302, 302, 302, 302},
				z=0
			},
			{
				animSpeed=2304,
				layer=2,
				sheetBlobIndexOffsets={303, 303, 303, 303},
				z=1
			},
			{
				animSpeed=2304,
				layer=1,
				sheetBlobIndexOffsets={304, 304, 304, 304},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 243
	{
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=192,
				tilemapOfsY=96
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=224,
				tilemapOfsY=96
			}
		},
		origSize={31, 31},
		size={32, 32},
		tilePropsDataRelIndex=30,
		zAndLayers={
			{
				animSpeed=2304,
				layer=2,
				sheetBlobIndexOffsets={309, 309, 309, 309},
				z=0
			},
			{
				animSpeed=2304,
				layer=1,
				sheetBlobIndexOffsets={310, 310, 310, 310},
				z=0
			},
			{
				animSpeed=2304,
				layer=2,
				sheetBlobIndexOffsets={311, 311, 311, 311},
				z=1
			},
			{
				animSpeed=2304,
				layer=1,
				sheetBlobIndexOffsets={308, 308, 308, 308},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 244
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=128,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=192,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=30,
		zAndLayers={
			{
				animSpeed=2304,
				layer=2,
				sheetBlobIndexOffsets={305, 305, 305, 305},
				z=0
			},
			{
				animSpeed=2304,
				layer=1,
				sheetBlobIndexOffsets={306, 306, 306, 306},
				z=0
			},
			{
				animSpeed=2304,
				layer=2,
				sheetBlobIndexOffsets={307, 307, 307, 307},
				z=1
			},
			{
				animSpeed=2304,
				layer=1,
				sheetBlobIndexOffsets={308, 308, 308, 308},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 245
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=64,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 246
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=64,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 247
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=64,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 248
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=64,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 249
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=64,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 250
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=31,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={312, 312, 312, 312},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={313, 313, 313, 313},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={314, 314, 314, 314},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={315, 315, 315, 315},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 251
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=31,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={312, 312, 312, 312},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={313, 313, 313, 313},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={314, 314, 314, 314},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={315, 315, 315, 315},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 252
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=31,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={312, 312, 312, 312},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={313, 313, 313, 313},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={314, 314, 314, 314},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={315, 315, 315, 315},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 253
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=128,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=192,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=0,
				tilemapOfsY=192
			}
		},
		origSize={63, 63},
		size={64, 64},
		tilePropsDataRelIndex=29,
		zAndLayers={
			{
				animSpeed=2304,
				layer=2,
				sheetBlobIndexOffsets={301, 301, 301, 301},
				z=0
			},
			{
				animSpeed=2304,
				layer=1,
				sheetBlobIndexOffsets={302, 302, 302, 302},
				z=0
			},
			{
				animSpeed=2304,
				layer=2,
				sheetBlobIndexOffsets={303, 303, 303, 303},
				z=1
			},
			{
				animSpeed=2304,
				layer=1,
				sheetBlobIndexOffsets={304, 304, 304, 304},
				z=1
			},
			{
				animSpeed=256,
				layer=3,
				sheetBlobIndexOffsets={114, 115, 116, 117, 114, 115, 116, 117},
				z=0
			}
		}
	},
	-- 254
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=32,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={316, 317, 318, 319},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={320, 321, 322, 323},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={324, 325, 326, 327},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={328, 328, 328, 328},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={329},
				z=0
			}
		}
	},
	-- 255
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=31,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={312, 312, 312, 312},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={313, 313, 313, 313},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={314, 314, 314, 314},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={315, 315, 315, 315},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 256
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=64,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=33,
		zAndLayers={
			{
				animSpeed=6180,
				layer=2,
				sheetBlobIndexOffsets={330, 330, 330, 330},
				z=0
			},
			{
				animSpeed=6180,
				layer=1,
				sheetBlobIndexOffsets={331, 332, 333, 334},
				z=0
			},
			{
				animSpeed=6180,
				layer=2,
				sheetBlobIndexOffsets={335, 336, 337, 338},
				z=1
			},
			{
				animSpeed=6180,
				layer=1,
				sheetBlobIndexOffsets={339, 339, 339, 339},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 257
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=30,
		zAndLayers={
			{
				animSpeed=2304,
				layer=2,
				sheetBlobIndexOffsets={309, 309, 309, 309},
				z=0
			},
			{
				animSpeed=2304,
				layer=1,
				sheetBlobIndexOffsets={310, 310, 310, 310},
				z=0
			},
			{
				animSpeed=2304,
				layer=2,
				sheetBlobIndexOffsets={311, 311, 311, 311},
				z=1
			},
			{
				animSpeed=2304,
				layer=1,
				sheetBlobIndexOffsets={308, 308, 308, 308},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 258
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=240,
				tilemapOfsY=16
			},
			{
				pos={0, 5},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=0,
				tilemapOfsY=32
			}
		},
		origSize={0, 0},
		size={16, 16},
		tilePropsDataRelIndex=30,
		zAndLayers={
			{
				animSpeed=2304,
				layer=2,
				sheetBlobIndexOffsets={309, 309, 309, 309},
				z=0
			},
			{
				animSpeed=2304,
				layer=1,
				sheetBlobIndexOffsets={310, 310, 310, 310},
				z=0
			},
			{
				animSpeed=2304,
				layer=2,
				sheetBlobIndexOffsets={311, 311, 311, 311},
				z=1
			},
			{
				animSpeed=2304,
				layer=1,
				sheetBlobIndexOffsets={308, 308, 308, 308},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 259
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=16,
				tilemapOfsY=32
			},
			{
				pos={0, 0},
				size={32, 16},
				tilemap=3,
				tilemapOfsX=32,
				tilemapOfsY=32
			},
			{
				pos={0, 8},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=48,
				tilemapOfsY=32
			}
		},
		origSize={0, 0},
		size={16, 16},
		tilePropsDataRelIndex=34,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={340, 341, 342, 343},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={329},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={344, 344, 344, 344},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={339, 339, 339, 339},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={338, 338, 338, 338},
				z=1
			}
		}
	},
	-- 260
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=64,
				tilemapOfsY=32
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=80,
				tilemapOfsY=32
			}
		},
		origSize={0, 0},
		size={16, 16},
		tilePropsDataRelIndex=30,
		zAndLayers={
			{
				animSpeed=2304,
				layer=2,
				sheetBlobIndexOffsets={309, 309, 309, 309},
				z=0
			},
			{
				animSpeed=2304,
				layer=1,
				sheetBlobIndexOffsets={310, 310, 310, 310},
				z=0
			},
			{
				animSpeed=2304,
				layer=2,
				sheetBlobIndexOffsets={311, 311, 311, 311},
				z=1
			},
			{
				animSpeed=2304,
				layer=1,
				sheetBlobIndexOffsets={308, 308, 308, 308},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={329},
				z=0
			}
		}
	},
	-- 261
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=192,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=5,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		scroll=18,
		size={64, 64},
		tilePropsDataRelIndex=33,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=6180,
				layer=2,
				sheetBlobIndexOffsets={345, 345, 345, 345},
				z=0
			},
			{
				animSpeed=6180,
				layer=1,
				sheetBlobIndexOffsets={331, 332, 333, 334},
				z=0
			},
			{
				animSpeed=6180,
				layer=2,
				sheetBlobIndexOffsets={335, 336, 337, 338},
				z=1
			},
			{
				animSpeed=6180,
				layer=1,
				sheetBlobIndexOffsets={339, 339, 339, 339},
				z=1
			}
		}
	},
	-- 262
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=160,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=192,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=224,
				tilemapOfsY=64
			}
		},
		origSize={32, 64},
		size={32, 64},
		tilePropsDataRelIndex=35,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={346, 347, 348, 349},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={350, 351, 352, 353},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={354, 355, 356, 357},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={358, 358, 358, 358},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={329},
				z=0
			}
		}
	},
	-- 263
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=64,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=192,
				tilemapOfsY=0
			}
		},
		origSize={64, 64},
		size={64, 64},
		tilePropsDataRelIndex=35,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={346, 347, 348, 349},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={350, 351, 352, 353},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={354, 355, 356, 357},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={358, 358, 358, 358},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={329},
				z=0
			}
		}
	},
	-- 264
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=64,
				tilemapOfsY=64
			}
		},
		origSize={15, 14},
		size={64, 64},
		tilePropsDataRelIndex=36,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={359, 360, 361, 362},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={363, 364, 365, 366},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={367, 368, 369, 370},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={371, 371, 371, 371},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 265
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=64,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=35,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={372, 373, 374, 375},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={376, 377, 378, 379},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={380, 381, 382, 383},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={384, 384, 384, 384},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 266
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=96,
				tilemapOfsY=32
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=112,
				tilemapOfsY=32
			}
		},
		origSize={0, 0},
		size={16, 16},
		tilePropsDataRelIndex=35,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={346, 347, 348, 349},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={350, 351, 352, 353},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={354, 355, 356, 357},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={358, 358, 358, 358},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 267
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=32,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={316, 317, 318, 319},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={320, 321, 322, 323},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={324, 325, 326, 327},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={328, 328, 328, 328},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={385},
				z=0
			}
		}
	},
	-- 268
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={-8, -23},
				size={32, 32},
				tilemap=20,
				tilemapOfsX=192,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=32,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={316, 317, 318, 319},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={320, 321, 322, 323},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={324, 325, 326, 327},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={328, 328, 328, 328},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={385},
				z=0
			}
		}
	},
	-- 269
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=32,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={316, 317, 318, 319},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={320, 321, 322, 323},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={324, 325, 326, 327},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={328, 328, 328, 328},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={385},
				z=0
			}
		}
	},
	-- 270
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=64,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=32,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={316, 317, 318, 319},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={320, 321, 322, 323},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={324, 325, 326, 327},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={328, 328, 328, 328},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 271
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=32,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={316, 317, 318, 319},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={320, 321, 322, 323},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={324, 325, 326, 327},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={328, 328, 328, 328},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={385},
				z=0
			}
		}
	},
	-- 272
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=64,
				tilemapOfsY=64
			}
		},
		origSize={15, 0},
		size={64, 64},
		tilePropsDataRelIndex=32,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={316, 317, 318, 319},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={320, 321, 322, 323},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={324, 325, 326, 327},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={328, 328, 328, 328},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 273
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=64,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=32,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={316, 317, 318, 319},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={320, 321, 322, 323},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={324, 325, 326, 327},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={328, 328, 328, 328},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 274
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=32,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=64,
				tilemapOfsY=128
			}
		},
		origSize={24, 28},
		size={32, 32},
		tilePropsDataRelIndex=32,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={316, 317, 318, 319},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={320, 321, 322, 323},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={324, 325, 326, 327},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={328, 328, 328, 328},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={385},
				z=0
			}
		}
	},
	-- 275
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=128,
				tilemapOfsY=32
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=144,
				tilemapOfsY=32
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=160,
				tilemapOfsY=32
			}
		},
		origSize={0, 0},
		size={16, 16},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={386, 386, 386, 386},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={387, 387, 387, 387},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 276
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=64,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 277
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=64,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 278
	{
		colorMath=3,
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=176,
				tilemapOfsY=32
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=192,
				tilemapOfsY=32
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=208,
				tilemapOfsY=32
			}
		},
		origSize={15, 14},
		size={16, 16},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			}
		}
	},
	-- 279
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=64,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 280
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=64,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 281
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=64,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={75, 75, 75, 75},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={80, 81, 82, 83},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 282
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=64,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={75, 75, 75, 75},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={80, 81, 82, 83},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 283
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=64,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={75, 75, 75, 75},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={80, 81, 82, 83},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 284
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=96,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=128,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=160,
				tilemapOfsY=128,
				wavy=true
			}
		},
		origSize={31, 31},
		size={32, 32},
		tilePropsDataRelIndex=37,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={388, 388, 388, 388},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={105},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={389, 389, 389, 389},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={390, 390, 390, 390},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={391, 391, 391, 391},
				z=1
			}
		}
	},
	-- 285
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=64,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=11,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={63, 63},
		palAnim=6,
		size={64, 64},
		tilePropsDataRelIndex=23,
		zAndLayers={
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={224, 225, 224, 225},
				z=0
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={226, 227, 228, 229},
				z=0
			},
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={230, 231, 232, 233},
				z=1
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={234, 235, 236, 237},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 286
	{
		layers={},
		origSize={0, 0},
		size={16, 16},
		tilePropsDataRelIndex=11,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={87, 88, 89, 90},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={87, 88, 89, 90},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={91, 92, 93, 94},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={91, 92, 93, 94},
				z=1
			}
		}
	},
	-- 287
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=64,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		palAnim=9,
		size={64, 64},
		tilePropsDataRelIndex=33,
		zAndLayers={
			{
				animSpeed=6180,
				layer=2,
				sheetBlobIndexOffsets={330, 330, 330, 330},
				z=0
			},
			{
				animSpeed=6180,
				layer=1,
				sheetBlobIndexOffsets={331, 332, 333, 334},
				z=0
			},
			{
				animSpeed=6180,
				layer=2,
				sheetBlobIndexOffsets={335, 336, 337, 338},
				z=1
			},
			{
				animSpeed=6180,
				layer=1,
				sheetBlobIndexOffsets={339, 339, 339, 339},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 288
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=192,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=0,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 289
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 290
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 291
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=31,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={312, 312, 312, 312},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={313, 313, 313, 313},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={314, 314, 314, 314},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={315, 315, 315, 315},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 292
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=32,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={316, 317, 318, 319},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={320, 321, 322, 323},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={324, 325, 326, 327},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={328, 328, 328, 328},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={329},
				z=0
			}
		}
	},
	-- 293
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=64,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		palAnim=9,
		size={64, 64},
		tilePropsDataRelIndex=33,
		zAndLayers={
			{
				animSpeed=6180,
				layer=2,
				sheetBlobIndexOffsets={330, 330, 330, 330},
				z=0
			},
			{
				animSpeed=6180,
				layer=1,
				sheetBlobIndexOffsets={331, 332, 333, 334},
				z=0
			},
			{
				animSpeed=6180,
				layer=2,
				sheetBlobIndexOffsets={335, 336, 337, 338},
				z=1
			},
			{
				animSpeed=6180,
				layer=1,
				sheetBlobIndexOffsets={339, 339, 339, 339},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 294
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=64,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		palAnim=9,
		size={64, 64},
		tilePropsDataRelIndex=33,
		zAndLayers={
			{
				animSpeed=6180,
				layer=2,
				sheetBlobIndexOffsets={330, 330, 330, 330},
				z=0
			},
			{
				animSpeed=6180,
				layer=1,
				sheetBlobIndexOffsets={331, 332, 333, 334},
				z=0
			},
			{
				animSpeed=6180,
				layer=2,
				sheetBlobIndexOffsets={335, 336, 337, 338},
				z=1
			},
			{
				animSpeed=6180,
				layer=1,
				sheetBlobIndexOffsets={339, 339, 339, 339},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 295
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=64,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		palAnim=9,
		size={64, 64},
		tilePropsDataRelIndex=33,
		zAndLayers={
			{
				animSpeed=6180,
				layer=2,
				sheetBlobIndexOffsets={330, 330, 330, 330},
				z=0
			},
			{
				animSpeed=6180,
				layer=1,
				sheetBlobIndexOffsets={331, 332, 333, 334},
				z=0
			},
			{
				animSpeed=6180,
				layer=2,
				sheetBlobIndexOffsets={335, 336, 337, 338},
				z=1
			},
			{
				animSpeed=6180,
				layer=1,
				sheetBlobIndexOffsets={339, 339, 339, 339},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 296
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=192,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=0,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=64,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=35,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={346, 347, 348, 349},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={350, 351, 352, 353},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={354, 355, 356, 357},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={358, 358, 358, 358},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={329},
				z=0
			}
		}
	},
	-- 297
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=160,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=176,
				tilemapOfsY=0
			}
		},
		origSize={15, 14},
		size={16, 16},
		tilePropsDataRelIndex=18,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={176, 176, 176, 176},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={28},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={177, 177, 177, 177},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={178, 178, 178, 178},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={179, 179, 179, 179},
				z=1
			}
		}
	},
	-- 298
	{
		colorMath=15,
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=10,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=10,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=10,
				tilemapOfsX=0,
				tilemapOfsY=64,
				wavy=true
			}
		},
		origSize={0, 0},
		palAnim=10,
		size={128, 64},
		tilePropsDataRelIndex=38,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={392, 392, 392, 392},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={400},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={393, 394, 393, 394},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={395, 396, 397, 398},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={399, 399, 399, 399},
				z=1
			}
		}
	},
	-- 299
	{
		colorMath=8,
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=10,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=10,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=10,
				tilemapOfsX=0,
				tilemapOfsY=64,
				wavy=true
			}
		},
		origSize={0, 0},
		palAnim=10,
		size={128, 64},
		tilePropsDataRelIndex=38,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={392, 392, 392, 392},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={400},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={393, 394, 393, 394},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={395, 396, 397, 398},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={399, 399, 399, 399},
				z=1
			}
		}
	},
	-- 300
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=10,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=10,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=10,
				tilemapOfsX=0,
				tilemapOfsY=64,
				wavy=true
			}
		},
		origSize={0, 0},
		palAnim=10,
		size={128, 64},
		tilePropsDataRelIndex=38,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={392, 392, 392, 392},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={400},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={393, 394, 393, 394},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={395, 396, 397, 398},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={399, 399, 399, 399},
				z=1
			}
		}
	},
	-- 301
	{
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=192,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=224,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={32, 32},
		tilePropsDataRelIndex=38,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={392, 392, 392, 392},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={393, 394, 393, 394},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={395, 396, 397, 398},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={399, 399, 399, 399},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={400},
				z=0
			}
		}
	},
	-- 302
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={63, 48},
		size={64, 64},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={260, 261, 262, 263},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={25, 25, 25, 25},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={26, 26, 26, 26},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={27, 27, 27, 27},
				z=1
			}
		}
	},
	-- 303
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=64,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		palAnim=9,
		size={64, 64},
		tilePropsDataRelIndex=33,
		zAndLayers={
			{
				animSpeed=6180,
				layer=2,
				sheetBlobIndexOffsets={330, 330, 330, 330},
				z=0
			},
			{
				animSpeed=6180,
				layer=1,
				sheetBlobIndexOffsets={331, 332, 333, 334},
				z=0
			},
			{
				animSpeed=6180,
				layer=2,
				sheetBlobIndexOffsets={335, 336, 337, 338},
				z=1
			},
			{
				animSpeed=6180,
				layer=1,
				sheetBlobIndexOffsets={339, 339, 339, 339},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 304
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=31,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={312, 312, 312, 312},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={313, 313, 313, 313},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={314, 314, 314, 314},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={315, 315, 315, 315},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 305
	{
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=0,
				tilemapOfsY=160
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=32,
				tilemapOfsY=160
			}
		},
		origSize={31, 32},
		size={32, 32},
		tilePropsDataRelIndex=37,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={388, 388, 388, 388},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={389, 389, 389, 389},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={390, 390, 390, 390},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={391, 391, 391, 391},
				z=1
			}
		}
	},
	-- 306
	{
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=0,
				tilemapOfsY=160
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=32,
				tilemapOfsY=160
			}
		},
		origSize={31, 32},
		size={32, 32},
		tilePropsDataRelIndex=37,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={388, 388, 388, 388},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={389, 389, 389, 389},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={390, 390, 390, 390},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={391, 391, 391, 391},
				z=1
			}
		}
	},
	-- 307
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={159, 160, 161, 162},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={163, 164, 165, 166},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={167, 168, 169, 170},
				z=1
			}
		}
	},
	-- 308
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={159, 160, 161, 162},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={163, 164, 165, 166},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={167, 168, 169, 170},
				z=1
			}
		}
	},
	-- 309
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={159, 160, 161, 162},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={163, 164, 165, 166},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={167, 168, 169, 170},
				z=1
			}
		}
	},
	-- 310
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={159, 160, 161, 162},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={163, 164, 165, 166},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={167, 168, 169, 170},
				z=1
			}
		}
	},
	-- 311
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 312
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={159, 160, 161, 162},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={163, 164, 165, 166},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={167, 168, 169, 170},
				z=1
			}
		}
	},
	-- 313
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=128,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=192,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=21,
				tilemapOfsX=0,
				tilemapOfsY=0,
				wavy=true
			}
		},
		origSize={0, 0},
		palAnim=2,
		scroll=13,
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={386, 386, 386, 386},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={387, 387, 387, 387},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 314
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=128,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=192,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=21,
				tilemapOfsX=0,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		palAnim=2,
		scroll=13,
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={386, 386, 386, 386},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={387, 387, 387, 387},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 315
	{
		colorMath=3,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=21,
				tilemapOfsX=64,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=21,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=21,
				tilemapOfsX=192,
				tilemapOfsY=0,
				wavy=true
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={75, 75, 75, 75},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={74},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={80, 81, 82, 83},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			}
		}
	},
	-- 316
	{
		colorMath=3,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=21,
				tilemapOfsX=64,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=21,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=21,
				tilemapOfsX=192,
				tilemapOfsY=0,
				wavy=true
			}
		},
		origSize={0, 0},
		palAnim=2,
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={75, 75, 75, 75},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={74},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={80, 81, 82, 83},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			}
		}
	},
	-- 317
	{
		colorMath=6,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=21,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=21,
				tilemapOfsX=64,
				tilemapOfsY=64,
				wavy=true
			}
		},
		origSize={0, 0},
		palAnim=2,
		size={64, 64},
		tilePropsDataRelIndex=39,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={401, 401, 401, 401},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={401, 401, 401, 401},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={402, 402, 402, 402},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={402, 402, 402, 402},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 318
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=144,
				tilemapOfsY=16
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=160,
				tilemapOfsY=16
			}
		},
		origSize={15, 14},
		size={16, 16},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={182, 182, 182, 182},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={151, 152, 153, 154},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={183, 183, 183, 183},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={256, 257, 258, 259},
				z=1
			}
		}
	},
	-- 319
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=64,
				tilemapOfsY=160
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=96,
				tilemapOfsY=160
			}
		},
		origSize={0, 0},
		size={32, 32},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={75, 75, 75, 75},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={80, 81, 82, 83},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 320
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=128,
				tilemapOfsY=160
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=160,
				tilemapOfsY=160
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=192,
				tilemapOfsY=160
			}
		},
		origSize={0, 0},
		size={32, 32},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={75, 75, 75, 75},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={80, 81, 82, 83},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 321
	{
		layers={
			{
				pos={0, 0},
				size={32, 16},
				tilemap=12,
				tilemapOfsX=128,
				tilemapOfsY=32
			},
			{
				pos={0, 0},
				size={32, 16},
				tilemap=12,
				tilemapOfsX=160,
				tilemapOfsY=32
			}
		},
		origSize={31, 14},
		size={32, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={4, 5, 6, 7},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={8, 8, 8, 8},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={9, 9, 9, 9},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={10, 10, 10, 10},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 322
	{
		layers={
			{
				pos={0, 0},
				size={32, 16},
				tilemap=12,
				tilemapOfsX=0,
				tilemapOfsY=16
			},
			{
				pos={0, 0},
				size={32, 16},
				tilemap=12,
				tilemapOfsX=32,
				tilemapOfsY=16
			}
		},
		origSize={31, 14},
		size={32, 16},
		tilePropsDataRelIndex=2,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={4, 5, 6, 7},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={8, 8, 8, 8},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={9, 9, 9, 9},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={10, 10, 10, 10},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 323
	{
		colorMath=8,
		layers={
			{
				pos={0, 0},
				size={64, 32},
				tilemap=7,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 32},
				tilemap=7,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 32},
				tilemap=7,
				tilemapOfsX=128,
				tilemapOfsY=64,
				wavy=true
			}
		},
		origSize={60, 29},
		size={64, 32},
		tilePropsDataRelIndex=37,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={388, 388, 388, 388},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={105},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={389, 389, 389, 389},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={390, 390, 390, 390},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={391, 391, 391, 391},
				z=1
			}
		}
	},
	-- 324
	{
		colorMath=8,
		layers={
			{
				pos={0, 0},
				size={64, 32},
				tilemap=7,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 32},
				tilemap=7,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 32},
				tilemap=7,
				tilemapOfsX=128,
				tilemapOfsY=64,
				wavy=true
			}
		},
		origSize={60, 29},
		size={64, 32},
		tilePropsDataRelIndex=37,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={388, 388, 388, 388},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={105},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={389, 389, 389, 389},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={390, 390, 390, 390},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={391, 391, 391, 391},
				z=1
			}
		}
	},
	-- 325
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 326
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 327
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 328
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 329
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=30,
		zAndLayers={
			{
				animSpeed=2304,
				layer=2,
				sheetBlobIndexOffsets={309, 309, 309, 309},
				z=0
			},
			{
				animSpeed=2304,
				layer=1,
				sheetBlobIndexOffsets={310, 310, 310, 310},
				z=0
			},
			{
				animSpeed=2304,
				layer=2,
				sheetBlobIndexOffsets={311, 311, 311, 311},
				z=1
			},
			{
				animSpeed=2304,
				layer=1,
				sheetBlobIndexOffsets={308, 308, 308, 308},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 330
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 331
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=31,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={312, 312, 312, 312},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={313, 313, 313, 313},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={314, 314, 314, 314},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={315, 315, 315, 315},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 332
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=224,
				tilemapOfsY=160
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=0,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=32,
				tilemapOfsY=192,
				wavy=true
			}
		},
		origSize={32, 32},
		size={32, 32},
		tilePropsDataRelIndex=17,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={171, 172, 171, 172},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={105},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={173, 173, 173, 173},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={174, 174, 174, 174},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={175, 175, 175, 175},
				z=1
			}
		}
	},
	-- 333
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=64,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=96,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={32, 32},
		tilePropsDataRelIndex=35,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={346, 347, 348, 349},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={350, 351, 352, 353},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={354, 355, 356, 357},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={358, 358, 358, 358},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={329},
				z=0
			}
		}
	},
	-- 334
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=192,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=5,
				tilemapOfsX=128,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		palAnim=9,
		scroll=18,
		size={64, 64},
		tilePropsDataRelIndex=33,
		zAndLayers={
			{
				animSpeed=6180,
				layer=2,
				sheetBlobIndexOffsets={345, 345, 345, 345},
				z=0
			},
			{
				animSpeed=6180,
				layer=1,
				sheetBlobIndexOffsets={331, 332, 333, 334},
				z=0
			},
			{
				animSpeed=6180,
				layer=2,
				sheetBlobIndexOffsets={335, 336, 337, 338},
				z=1
			},
			{
				animSpeed=6180,
				layer=1,
				sheetBlobIndexOffsets={339, 339, 339, 339},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 335
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=31,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={312, 312, 312, 312},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={313, 313, 313, 313},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={314, 314, 314, 314},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={315, 315, 315, 315},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 336
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=160,
				tilemapOfsY=192
			},
			{
				pos={7, 3},
				size={16, 32},
				tilemap=4,
				tilemapOfsX=192,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=4,
				tilemapOfsX=224,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		scroll=15,
		size={32, 32},
		tilePropsDataRelIndex=33,
		zAndLayers={
			{
				animSpeed=6180,
				layer=2,
				sheetBlobIndexOffsets={403, 403, 403, 403},
				z=0
			},
			{
				animSpeed=6180,
				layer=1,
				sheetBlobIndexOffsets={404, 404, 404, 404},
				z=0
			},
			{
				animSpeed=6180,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=6180,
				layer=1,
				sheetBlobIndexOffsets={335, 336, 337, 338},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 337
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=32,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=48,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=64,
				tilemapOfsY=0
			}
		},
		origSize={15, 31},
		size={16, 32},
		tilePropsDataRelIndex=30,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={309, 309, 309, 309},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={310, 310, 310, 310},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={405, 406, 407, 408},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={308, 308, 308, 308},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={329},
				z=0
			}
		}
	},
	-- 338
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=64,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		palAnim=9,
		size={64, 64},
		tilePropsDataRelIndex=33,
		zAndLayers={
			{
				animSpeed=6180,
				layer=2,
				sheetBlobIndexOffsets={330, 330, 330, 330},
				z=0
			},
			{
				animSpeed=6180,
				layer=1,
				sheetBlobIndexOffsets={331, 332, 333, 334},
				z=0
			},
			{
				animSpeed=6180,
				layer=2,
				sheetBlobIndexOffsets={335, 336, 337, 338},
				z=1
			},
			{
				animSpeed=6180,
				layer=1,
				sheetBlobIndexOffsets={339, 339, 339, 339},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 339
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=64,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		palAnim=9,
		size={64, 64},
		tilePropsDataRelIndex=33,
		zAndLayers={
			{
				animSpeed=6180,
				layer=2,
				sheetBlobIndexOffsets={330, 330, 330, 330},
				z=0
			},
			{
				animSpeed=6180,
				layer=1,
				sheetBlobIndexOffsets={331, 332, 333, 334},
				z=0
			},
			{
				animSpeed=6180,
				layer=2,
				sheetBlobIndexOffsets={335, 336, 337, 338},
				z=1
			},
			{
				animSpeed=6180,
				layer=1,
				sheetBlobIndexOffsets={339, 339, 339, 339},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 340
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={63, 48},
		size={64, 64},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={260, 261, 262, 263},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={25, 25, 25, 25},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={26, 26, 26, 26},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={27, 27, 27, 27},
				z=1
			}
		}
	},
	-- 341
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={51, 48},
		size={64, 64},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={260, 261, 262, 263},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={25, 25, 25, 25},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={26, 26, 26, 26},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={27, 27, 27, 27},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 342
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={51, 48},
		size={64, 64},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={260, 261, 262, 263},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={25, 25, 25, 25},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={26, 26, 26, 26},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={27, 27, 27, 27},
				z=1
			}
		}
	},
	-- 343
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=128,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=21,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={51, 48},
		size={64, 64},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={24, 24, 24, 24},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={25, 25, 25, 25},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={26, 26, 26, 26},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={27, 27, 27, 27},
				z=1
			},
			{
				animSpeed=256,
				layer=3,
				sheetBlobIndexOffsets={114, 115, 116, 117, 114, 115, 116, 117},
				z=0
			}
		}
	},
	-- 344
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=16,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={63, 48},
		size={64, 64},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={260, 261, 262, 263},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={25, 25, 25, 25},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={26, 26, 26, 26},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={27, 27, 27, 27},
				z=1
			}
		}
	},
	-- 345
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={159, 160, 161, 162},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={163, 164, 165, 166},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={167, 168, 169, 170},
				z=1
			}
		}
	},
	-- 346
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={159, 160, 161, 162},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={163, 164, 165, 166},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={167, 168, 169, 170},
				z=1
			}
		}
	},
	-- 347
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={159, 160, 161, 162},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={163, 164, 165, 166},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={167, 168, 169, 170},
				z=1
			}
		}
	},
	-- 348
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 349
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={159, 160, 161, 162},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={163, 164, 165, 166},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={167, 168, 169, 170},
				z=1
			}
		}
	},
	-- 350
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=6,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			}
		}
	},
	-- 351
	{
		colorMath=17,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=21,
				tilemapOfsX=192,
				tilemapOfsY=64,
				wavy=true
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=21,
				tilemapOfsX=0,
				tilemapOfsY=128,
				wavy=true
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=21,
				tilemapOfsX=64,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=40,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={409},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={410, 410, 410, 410},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={410, 410, 410, 410},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			}
		}
	},
	-- 352
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=0,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={-8, -23},
				size={32, 32},
				tilemap=20,
				tilemapOfsX=192,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=32,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={316, 317, 318, 319},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={320, 321, 322, 323},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={324, 325, 326, 327},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={328, 328, 328, 328},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={385},
				z=0
			}
		}
	},
	-- 353
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=21,
				tilemapOfsX=128,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=21,
				tilemapOfsX=192,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=21,
				tilemapOfsX=0,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={142, 143, 144, 145},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={146, 147, 148, 149},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 354
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=31,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={312, 312, 312, 312},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={313, 313, 313, 313},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={314, 314, 314, 314},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={315, 315, 315, 315},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 355
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=32,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={411, 412, 413, 414},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={415, 416, 417, 418},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={419, 420, 421, 422},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={328, 328, 328, 328},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={329},
				z=0
			}
		}
	},
	-- 356
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=160,
				tilemapOfsY=192
			},
			{
				pos={7, 4},
				size={16, 32},
				tilemap=4,
				tilemapOfsX=0,
				tilemapOfsY=224
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=4,
				tilemapOfsX=224,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		scroll=15,
		size={32, 32},
		tilePropsDataRelIndex=34,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={423, 423, 423, 423},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={424, 424, 424, 424},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={338, 338, 338, 338},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 357
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=160,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=32,
				tilemapOfsY=224
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=32,
				tilemapOfsY=224
			}
		},
		origSize={0, 0},
		size={32, 32},
		tilePropsDataRelIndex=34,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={340, 341, 342, 343},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={344, 344, 344, 344},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={339, 339, 339, 339},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={338, 338, 338, 338},
				z=1
			},
			{
				animSpeed=256,
				layer=3,
				sheetBlobIndexOffsets={114, 115, 116, 117, 114, 115, 116, 117},
				z=0
			}
		}
	},
	-- 358
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=224,
				tilemapOfsY=32
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=240,
				tilemapOfsY=32
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=0,
				tilemapOfsY=48
			}
		},
		origSize={15, 14},
		size={16, 16},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={142, 143, 144, 145},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={146, 147, 148, 149},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 359
	{
		colorMath=12,
		layers={
			{
				pos={0, 0},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=80,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=96,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=18,
				tilemapOfsX=112,
				tilemapOfsY=0
			}
		},
		origSize={15, 29},
		scroll=14,
		size={16, 32},
		tilePropsDataRelIndex=26,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={273, 273, 273, 273},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={274, 274, 274, 274},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={275, 275, 275, 275},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={276, 276, 276, 276},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 360
	{
		colorMath=12,
		layers={
			{
				pos={0, 0},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=80,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=96,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=18,
				tilemapOfsX=112,
				tilemapOfsY=0
			}
		},
		origSize={15, 29},
		scroll=14,
		size={16, 32},
		tilePropsDataRelIndex=26,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={273, 273, 273, 273},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={274, 274, 274, 274},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={275, 275, 275, 275},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={276, 276, 276, 276},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 361
	{
		colorMath=12,
		layers={
			{
				pos={0, 0},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=80,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=96,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=18,
				tilemapOfsX=112,
				tilemapOfsY=0
			}
		},
		origSize={15, 29},
		scroll=14,
		size={16, 32},
		tilePropsDataRelIndex=26,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={273, 273, 273, 273},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={274, 274, 274, 274},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={275, 275, 275, 275},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={276, 276, 276, 276},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 362
	{
		colorMath=12,
		layers={
			{
				pos={0, 0},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=144,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=18,
				tilemapOfsX=112,
				tilemapOfsY=0
			}
		},
		origSize={15, 15},
		scroll=14,
		size={16, 32},
		tilePropsDataRelIndex=26,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={273, 273, 273, 273},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={274, 274, 274, 274},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={275, 275, 275, 275},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={276, 276, 276, 276},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 363
	{
		colorMath=12,
		layers={
			{
				pos={0, 0},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=80,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=96,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=18,
				tilemapOfsX=112,
				tilemapOfsY=0
			}
		},
		origSize={15, 29},
		scroll=14,
		size={16, 32},
		tilePropsDataRelIndex=26,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={273, 273, 273, 273},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={274, 274, 274, 274},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={275, 275, 275, 275},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={276, 276, 276, 276},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 364
	{
		colorMath=12,
		layers={
			{
				pos={0, 0},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=160,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=176,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=18,
				tilemapOfsX=112,
				tilemapOfsY=0
			}
		},
		origSize={15, 14},
		scroll=14,
		size={16, 32},
		tilePropsDataRelIndex=26,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={273, 273, 273, 273},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={274, 274, 274, 274},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={275, 275, 275, 275},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={276, 276, 276, 276},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 365
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=16,
				tilemapOfsY=48
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=32,
				tilemapOfsY=48
			}
		},
		origSize={15, 14},
		size={16, 16},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 366
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=48,
				tilemapOfsY=48
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=64,
				tilemapOfsY=48
			}
		},
		origSize={15, 14},
		size={16, 16},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 367
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=16,
				tilemapOfsY=48
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=32,
				tilemapOfsY=48
			}
		},
		origSize={15, 14},
		size={16, 16},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 368
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=16,
				tilemapOfsY=48
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=32,
				tilemapOfsY=48
			}
		},
		origSize={15, 14},
		size={16, 16},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 369
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=16,
				tilemapOfsY=48
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=32,
				tilemapOfsY=48
			}
		},
		origSize={15, 14},
		size={16, 16},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 370
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=16,
				tilemapOfsY=48
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=32,
				tilemapOfsY=48
			}
		},
		origSize={15, 14},
		size={16, 16},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 371
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=21,
				tilemapOfsX=64,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=21,
				tilemapOfsX=128,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=21,
				tilemapOfsX=192,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 372
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=21,
				tilemapOfsX=64,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=21,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		scroll=20,
		size={64, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={182, 182, 182, 182},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={180, 180, 180, 180},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={183, 183, 183, 183},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={184, 184, 184, 184},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 373
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=64,
				tilemapOfsY=224
			},
			{
				pos={8, 3},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=192,
				tilemapOfsY=32
			},
			{
				pos={8, 3},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=224,
				tilemapOfsY=32
			}
		},
		origSize={31, 64},
		palAnim=7,
		scroll=17,
		size={32, 32},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={242, 242, 242, 242},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={243},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={151, 152, 153, 154},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={256, 257, 258, 259},
				z=1
			}
		}
	},
	-- 374
	{
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=96,
				tilemapOfsY=224
			},
			{
				pos={10, 7},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=96,
				tilemapOfsY=32
			}
		},
		origSize={0, 0},
		scroll=2,
		size={32, 32},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={150, 150, 150, 150},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={151, 152, 153, 154},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={155, 156, 157, 158},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 375
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=22,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=22,
				tilemapOfsX=64,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=22,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=19,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={185, 185, 185, 185},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={186, 186, 186, 186},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 376
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=128,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		scroll=2,
		size={128, 64},
		tilePropsDataRelIndex=41,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={425, 426, 427, 428},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={429, 429, 429, 429},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={430, 430, 430, 430},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 377
	{
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=128,
				tilemapOfsY=224
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=160,
				tilemapOfsY=224
			}
		},
		origSize={30, 32},
		size={32, 32},
		tilePropsDataRelIndex=29,
		zAndLayers={
			{
				animSpeed=2304,
				layer=2,
				sheetBlobIndexOffsets={301, 301, 301, 301},
				z=0
			},
			{
				animSpeed=2304,
				layer=1,
				sheetBlobIndexOffsets={302, 302, 302, 302},
				z=0
			},
			{
				animSpeed=2304,
				layer=2,
				sheetBlobIndexOffsets={303, 303, 303, 303},
				z=1
			},
			{
				animSpeed=2304,
				layer=1,
				sheetBlobIndexOffsets={304, 304, 304, 304},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 378
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=64,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 379
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=17,
				tilemapOfsX=64,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={30, 31, 32, 33},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={34, 34, 34, 34},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={35, 35, 35, 35},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 380
	{
		layers={
			[2]={
				pos={0, 0},
				size={32, 32},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=128
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=41,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={425, 426, 427, 428},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={429, 429, 429, 429},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={430, 430, 430, 430},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 381
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=9,
				tilemapOfsX=64,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={180, 180, 180, 180},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={180, 180, 180, 180},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={181, 181, 181, 181},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={181, 181, 181, 181},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 382
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=128,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		palAnim=2,
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={386, 386, 386, 386},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={387, 387, 387, 387},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 383
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=128,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		palAnim=2,
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={386, 386, 386, 386},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={387, 387, 387, 387},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 384
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=128,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		palAnim=2,
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={386, 386, 386, 386},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={387, 387, 387, 387},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 385
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=128,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=192
			}
		},
		origSize={15, 14},
		palAnim=2,
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={386, 386, 386, 386},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={387, 387, 387, 387},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={85, 86, 85, 86, 85, 86, 85, 86},
				z=0
			}
		}
	},
	-- 386
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=128,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={386, 386, 386, 386},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={387, 387, 387, 387},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 387
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=128,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		palAnim=2,
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={386, 386, 386, 386},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={387, 387, 387, 387},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 388
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=128,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		palAnim=2,
		size={128, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={386, 386, 386, 386},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={387, 387, 387, 387},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 389
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=192,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=208,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=18,
				tilemapOfsX=112,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		scroll=11,
		size={16, 32},
		tilePropsDataRelIndex=20,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={431, 432, 433, 434},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={253, 253, 253, 253},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={254, 254, 254, 254},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={255, 255, 255, 255},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 390
	{
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=192,
				tilemapOfsY=224
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=4,
				tilemapOfsX=224,
				tilemapOfsY=224
			}
		},
		origSize={0, 0},
		size={32, 32},
		tilePropsDataRelIndex=21,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={197, 198, 199, 200},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={197, 198, 199, 200},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={201, 201, 201, 201},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={201, 201, 201, 201},
				z=1
			}
		}
	},
	-- 391
	{
		layers={
			{
				pos={0, 0},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=224,
				tilemapOfsY=0
			},
			{
				pos={0, 4},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=240,
				tilemapOfsY=0
			}
		},
		origSize={15, 22},
		scroll=9,
		size={16, 32},
		tilePropsDataRelIndex=42,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={435, 435, 435, 435},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={436, 436, 436, 436},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={437, 437, 437, 437},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={438, 438, 438, 438},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 392
	{
		colorMath=13,
		layers={
			{
				pos={0, 0},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=32,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={10, 14},
				size={16, 32},
				tilemap=14,
				tilemapOfsX=0,
				tilemapOfsY=128
			}
		},
		origSize={55, 55},
		size={32, 64},
		tilePropsDataRelIndex=12,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={95, 95, 95, 95},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={96, 96, 96, 96},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={97, 98, 99, 100},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={101, 102, 103, 104},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			}
		}
	},
	-- 393
	{
		colorMath=12,
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=128,
				tilemapOfsY=64
			},
			nil,
			{
				pos={0, 0},
				size={32, 32},
				tilemap=19,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		scroll=10,
		size={128, 64},
		tilePropsDataRelIndex=41,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={429, 429, 429, 429},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={429, 429, 429, 429},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={430, 430, 430, 430},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={430, 430, 430, 430},
				z=1
			}
		}
	},
	-- 394
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=128,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=19,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		scroll=6,
		size={128, 64},
		tilePropsDataRelIndex=41,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={425, 426, 427, 428},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={23},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={429, 429, 429, 429},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={13, 13, 13, 13},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={430, 430, 430, 430},
				z=1
			}
		}
	},
	-- 395
	{
		layers={
			{
				pos={0, 0},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=192,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=208,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={16, 32},
		tilePropsDataRelIndex=20,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={28},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={439, 440, 441, 442},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={177, 177, 177, 177},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={178, 178, 178, 178},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={179, 179, 179, 179},
				z=1
			}
		}
	},
	-- 396
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=80,
				tilemapOfsY=48
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=96,
				tilemapOfsY=48
			}
		},
		origSize={15, 14},
		size={16, 16},
		tilePropsDataRelIndex=5,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={260, 261, 262, 263},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={25, 25, 25, 25},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={26, 26, 26, 26},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={27, 27, 27, 27},
				z=1
			}
		}
	},
	-- 397
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=0,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=8,
				tilemapOfsX=128,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=6,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={29, 29, 29, 29},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={159, 160, 161, 162},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={163, 164, 165, 166},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={167, 168, 169, 170},
				z=1
			}
		}
	},
	-- 398
	{
		colorMath=14,
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=112,
				tilemapOfsY=48
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=128,
				tilemapOfsY=48
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=144,
				tilemapOfsY=48
			}
		},
		origSize={15, 14},
		palAnim=4,
		size={16, 16},
		tilePropsDataRelIndex=43,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={443, 443, 443, 443},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={443, 443, 443, 443},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={444, 444, 444, 444},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={444, 444, 444, 444},
				z=1
			},
			{
				animSpeed=64,
				layer=3,
				sheetBlobIndexOffsets={445, 446, 447, 448, 449, 450, 451, 452},
				z=0
			}
		}
	},
	-- 399
	{
		layers={
			{
				pos={0, 0},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=0,
				tilemapOfsY=32
			},
			{
				pos={0, 15},
				size={16, 64},
				tilemap=18,
				tilemapOfsX=16,
				tilemapOfsY=32
			}
		},
		origSize={14, 31},
		scroll=2,
		size={16, 32},
		tilePropsDataRelIndex=16,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={453, 453, 453, 453},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={453, 453, 453, 453},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={183, 183, 183, 183},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={183, 183, 183, 183},
				z=1
			}
		}
	},
	-- 400
	{
		colorMath=7,
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=112,
				tilemapOfsY=48
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=128,
				tilemapOfsY=48
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=144,
				tilemapOfsY=48
			}
		},
		origSize={15, 14},
		palAnim=4,
		size={16, 16},
		tilePropsDataRelIndex=43,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={443, 443, 443, 443},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={443, 443, 443, 443},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={444, 444, 444, 444},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={444, 444, 444, 444},
				z=1
			},
			{
				animSpeed=64,
				layer=3,
				sheetBlobIndexOffsets={445, 446, 447, 448, 449, 450, 451, 452},
				z=0
			}
		}
	},
	-- 401
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=22,
				tilemapOfsX=192,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=22,
				tilemapOfsX=0,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={386, 386, 386, 386},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={387, 387, 387, 387},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 402
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=22,
				tilemapOfsX=192,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=22,
				tilemapOfsX=0,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={386, 386, 386, 386},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={387, 387, 387, 387},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			}
		}
	},
	-- 403
	{
		colorMath=8,
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=112,
				tilemapOfsY=48
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=128,
				tilemapOfsY=48
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=144,
				tilemapOfsY=48
			}
		},
		origSize={15, 14},
		size={16, 16},
		tilePropsDataRelIndex=43,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={443, 443, 443, 443},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={445},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={443, 443, 443, 443},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={444, 444, 444, 444},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={444, 444, 444, 444},
				z=1
			}
		}
	},
	-- 404
	{
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=23,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=23,
				tilemapOfsX=32,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={32, 32},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={75, 75, 75, 75},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={80, 81, 82, 83},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				animSpeed=512,
				layer=3,
				sheetBlobIndexOffsets={454, 455, 454, 455, 454, 455, 454, 455},
				z=0
			}
		}
	},
	-- 405
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={32, 32},
				tilemap=23,
				tilemapOfsX=64,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={32, 32},
				tilemap=23,
				tilemapOfsX=96,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={32, 32},
		tilePropsDataRelIndex=10,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={75, 75, 75, 75},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={76, 77, 78, 79},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={80, 81, 82, 83},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={84, 84, 84, 84},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={196},
				z=0
			}
		}
	},
	-- 406
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=22,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=22,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=15,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={133, 133, 133, 133},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={134, 134, 134, 134},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={135, 135, 135, 135},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={136, 136, 136, 136},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 407
	{
		layers={
			{
				pos={0, 0},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=32,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={32, 64},
				tilemap=14,
				tilemapOfsX=64,
				tilemapOfsY=128
			}
		},
		origSize={31, 47},
		size={32, 64},
		tilePropsDataRelIndex=23,
		zAndLayers={
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={224, 225, 224, 225},
				z=0
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={226, 227, 228, 229},
				z=0
			},
			{
				animSpeed=512,
				layer=2,
				sheetBlobIndexOffsets={230, 231, 232, 233},
				z=1
			},
			{
				animSpeed=512,
				layer=1,
				sheetBlobIndexOffsets={234, 235, 236, 237},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 408
	{
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=22,
				tilemapOfsX=64,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=22,
				tilemapOfsX=128,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=15,
		zAndLayers={
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={133, 133, 133, 133},
				z=0
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={134, 134, 134, 134},
				z=0
			},
			{
				animSpeed=256,
				layer=2,
				sheetBlobIndexOffsets={135, 135, 135, 135},
				z=1
			},
			{
				animSpeed=256,
				layer=1,
				sheetBlobIndexOffsets={136, 136, 136, 136},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 409
	{
		layers={
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=160,
				tilemapOfsY=48
			},
			{
				pos={0, 0},
				size={16, 16},
				tilemap=3,
				tilemapOfsX=176,
				tilemapOfsY=48
			}
		},
		origSize={15, 16},
		size={16, 16},
		tilePropsDataRelIndex=35,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={346, 347, 348, 349},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={350, 351, 352, 353},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={354, 355, 356, 357},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={358, 358, 358, 358},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={329},
				z=0
			}
		}
	},
	-- 410
	{
		colorMath=1,
		layers={
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=192,
				tilemapOfsY=128
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=0,
				tilemapOfsY=192
			},
			{
				pos={0, 0},
				size={64, 64},
				tilemap=20,
				tilemapOfsX=64,
				tilemapOfsY=192
			}
		},
		origSize={0, 0},
		size={64, 64},
		tilePropsDataRelIndex=35,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={346, 347, 348, 349},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={350, 351, 352, 353},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={354, 355, 356, 357},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={358, 358, 358, 358},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={329},
				z=0
			}
		}
	},
	-- 411
	{
		colorMath=5,
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=128,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=19,
				tilemapOfsX=0,
				tilemapOfsY=64
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=33,
		zAndLayers={
			{
				animSpeed=6180,
				layer=2,
				sheetBlobIndexOffsets={330, 330, 330, 330},
				z=0
			},
			{
				animSpeed=6180,
				layer=1,
				sheetBlobIndexOffsets={331, 332, 333, 334},
				z=0
			},
			{
				animSpeed=6180,
				layer=2,
				sheetBlobIndexOffsets={335, 336, 337, 338},
				z=1
			},
			{
				animSpeed=6180,
				layer=1,
				sheetBlobIndexOffsets={339, 339, 339, 339},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 412
	{
		layers={
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=0,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={128, 64},
				tilemap=15,
				tilemapOfsX=128,
				tilemapOfsY=0
			}
		},
		origSize={0, 0},
		size={128, 64},
		tilePropsDataRelIndex=31,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={312, 312, 312, 312},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={313, 313, 313, 313},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={314, 314, 314, 314},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={315, 315, 315, 315},
				z=1
			},
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			}
		}
	},
	-- 413
	{
		layers={
			{
				pos={0, 0},
				size={64, 32},
				tilemap=7,
				tilemapOfsX=192,
				tilemapOfsY=64
			},
			{
				pos={0, 0},
				size={64, 32},
				tilemap=7,
				tilemapOfsX=0,
				tilemapOfsY=96
			}
		},
		origSize={0, 0},
		size={64, 32},
		tilePropsDataRelIndex=14,
		zAndLayers={
			{
				layer=3,
				sheetBlobIndexOffsets={3},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={126, 126, 126, 126},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={127, 128, 129, 130},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={131, 131, 131, 131},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={132, 132, 132, 132},
				z=1
			}
		}
	},
	-- 414
	{
		colorMath=4,
		layers={
			{
				pos={0, 0},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=176,
				tilemapOfsY=0
			},
			{
				pos={0, 0},
				size={16, 32},
				tilemap=18,
				tilemapOfsX=32,
				tilemapOfsY=32
			}
		},
		origSize={15, 31},
		size={16, 32},
		tilePropsDataRelIndex=18,
		zAndLayers={
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={176, 176, 176, 176},
				z=0
			},
			{
				layer=3,
				sheetBlobIndexOffsets={28},
				z=0
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={177, 177, 177, 177},
				z=0
			},
			{
				animSpeed=1024,
				layer=2,
				sheetBlobIndexOffsets={178, 178, 178, 178},
				z=1
			},
			{
				animSpeed=1024,
				layer=1,
				sheetBlobIndexOffsets={179, 179, 179, 179},
				z=1
			}
		}
	},
}

for _,aux in ipairs(auxs) do
	aux.colorMath = aux.colorMath and colorMaths[1+aux.colorMath]
	aux.scroll = aux.scroll and scrolls[1+aux.scroll]
	aux.palAnim = aux.palAnim and palAnims[aux.palAnim]
end
return auxs
