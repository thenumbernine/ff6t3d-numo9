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
		{layer=1, sheetOffset=0, tilemap=0, tilemapOfsX=0, tilemapOfsY=0, z=0}
	},
	{
		{layer=1, sheetOffset=1, tilemap=1, tilemapOfsX=0, tilemapOfsY=0, z=0}
	},
	{
		{layer=1, sheetOffset=2, tilemap=2, tilemapOfsX=0, tilemapOfsY=0, z=0}
	},
	{
		{layer=1, sheetOffset=3, tilemap=3, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=4, tilemap=3, tilemapOfsX=16, tilemapOfsY=0, z=1}
	},
	{
		{layer=1, sheetOffset=3, tilemap=3, tilemapOfsX=32, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=4, tilemap=3, tilemapOfsX=48, tilemapOfsY=0, z=1}
	},
	{
		{layer=1, sheetOffset=3, tilemap=3, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=4, tilemap=3, tilemapOfsX=80, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=9, tilemap=4, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=7, tilemap=4, tilemapOfsX=32, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=10, tilemap=4, tilemapOfsX=64, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=8, tilemap=4, tilemapOfsX=96, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=11, tilemap=5, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=11, tilemap=5, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=12, tilemap=5, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=12, tilemap=5, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=11, tilemap=6, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=11, tilemap=6, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=12, tilemap=6, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=12, tilemap=6, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=1, sheetOffset=3, tilemap=3, tilemapOfsX=96, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=4, tilemap=3, tilemapOfsX=112, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=9, tilemap=4, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=7, tilemap=4, tilemapOfsX=160, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=10, tilemap=4, tilemapOfsX=192, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=8, tilemap=4, tilemapOfsX=224, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=9, tilemap=7, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=7, tilemap=7, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=10, tilemap=7, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=8, tilemap=7, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=13, tilemap=5, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=13, tilemap=5, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=14, tilemap=5, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=14, tilemap=5, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=1, sheetOffset=15, tilemap=4, tilemapOfsX=0, tilemapOfsY=32, z=0},
		{layer=1, sheetOffset=16, tilemap=4, tilemapOfsX=32, tilemapOfsY=32, z=1}
	},
	{
		{layer=2, sheetOffset=19, tilemap=3, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=17, tilemap=3, tilemapOfsX=144, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=20, tilemap=3, tilemapOfsX=160, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=18, tilemap=3, tilemapOfsX=176, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=6, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=6, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=6, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=6, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=19, tilemap=3, tilemapOfsX=192, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=17, tilemap=3, tilemapOfsX=208, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=20, tilemap=3, tilemapOfsX=224, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=18, tilemap=3, tilemapOfsX=240, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=9, tilemap=7, tilemapOfsX=0, tilemapOfsY=32, z=0},
		{layer=1, sheetOffset=7, tilemap=7, tilemapOfsX=64, tilemapOfsY=32, z=0},
		{layer=2, sheetOffset=10, tilemap=7, tilemapOfsX=128, tilemapOfsY=32, z=1},
		{layer=1, sheetOffset=8, tilemap=7, tilemapOfsX=192, tilemapOfsY=32, z=1}
	},
	{
		{layer=2, sheetOffset=27, tilemap=4, tilemapOfsX=64, tilemapOfsY=32, z=0},
		{layer=1, sheetOffset=25, tilemap=4, tilemapOfsX=96, tilemapOfsY=32, z=0},
		{layer=2, sheetOffset=28, tilemap=4, tilemapOfsX=128, tilemapOfsY=32, z=1},
		{layer=1, sheetOffset=26, tilemap=4, tilemapOfsX=160, tilemapOfsY=32, z=1}
	},
	{
		{layer=2, sheetOffset=31, tilemap=5, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=29, tilemap=5, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=32, tilemap=5, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=30, tilemap=5, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=31, tilemap=5, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=33, tilemap=5, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=32, tilemap=5, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=34, tilemap=5, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=31, tilemap=8, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=33, tilemap=8, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=32, tilemap=8, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=34, tilemap=8, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=25, tilemap=8, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=25, tilemap=8, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=26, tilemap=8, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=26, tilemap=8, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=37, tilemap=4, tilemapOfsX=192, tilemapOfsY=32, z=0},
		{layer=1, sheetOffset=35, tilemap=4, tilemapOfsX=224, tilemapOfsY=32, z=0},
		{layer=2, sheetOffset=38, tilemap=4, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=36, tilemap=4, tilemapOfsX=32, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=9, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=9, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=9, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=9, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=9, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=9, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=9, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=9, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=10, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=10, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=10, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=10, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=10, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=10, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=10, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=10, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=11, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=11, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=11, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=11, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=11, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=11, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=11, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=11, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=12, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=12, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=12, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=12, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=12, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=12, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=12, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=12, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=41, tilemap=8, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=39, tilemap=8, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=42, tilemap=8, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=40, tilemap=8, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=41, tilemap=8, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=39, tilemap=8, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=42, tilemap=8, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=40, tilemap=8, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=25, tilemap=13, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=25, tilemap=13, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=26, tilemap=13, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=26, tilemap=13, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=37, tilemap=4, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=35, tilemap=4, tilemapOfsX=96, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=38, tilemap=4, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=36, tilemap=4, tilemapOfsX=160, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=14, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=43, tilemap=14, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=46, tilemap=14, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=44, tilemap=14, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=49, tilemap=14, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=47, tilemap=14, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=50, tilemap=14, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=48, tilemap=14, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=15, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=43, tilemap=15, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=46, tilemap=15, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=44, tilemap=15, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=31, tilemap=13, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=29, tilemap=13, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=32, tilemap=13, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=30, tilemap=13, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=15, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=43, tilemap=15, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=46, tilemap=15, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=44, tilemap=15, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=16, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=43, tilemap=16, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=46, tilemap=16, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=44, tilemap=16, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=53, tilemap=16, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=51, tilemap=16, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=54, tilemap=16, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=52, tilemap=16, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=17, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=43, tilemap=17, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=46, tilemap=17, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=44, tilemap=17, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=49, tilemap=17, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=47, tilemap=17, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=50, tilemap=17, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=48, tilemap=17, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{},
	{},
	{
		{layer=2, sheetOffset=59, tilemap=13, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=57, tilemap=13, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=60, tilemap=13, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=58, tilemap=13, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=18, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=43, tilemap=18, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=46, tilemap=18, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=44, tilemap=18, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=49, tilemap=18, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=47, tilemap=18, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=50, tilemap=18, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=48, tilemap=18, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=19, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=43, tilemap=19, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=46, tilemap=19, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=44, tilemap=19, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=49, tilemap=19, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=47, tilemap=19, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=50, tilemap=19, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=48, tilemap=19, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=49, tilemap=20, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=47, tilemap=20, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=50, tilemap=20, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=48, tilemap=20, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=13, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=43, tilemap=13, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=46, tilemap=13, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=44, tilemap=13, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=61, tilemap=7, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=61, tilemap=7, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=62, tilemap=7, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=62, tilemap=7, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=61, tilemap=21, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=61, tilemap=21, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=62, tilemap=21, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=62, tilemap=21, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=1, sheetOffset=63, tilemap=4, tilemapOfsX=192, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=64, tilemap=4, tilemapOfsX=224, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=67, tilemap=20, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=65, tilemap=20, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=68, tilemap=20, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=66, tilemap=20, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=67, tilemap=22, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=65, tilemap=22, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=68, tilemap=22, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=66, tilemap=22, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=67, tilemap=22, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=65, tilemap=22, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=68, tilemap=22, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=66, tilemap=22, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=67, tilemap=23, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=65, tilemap=23, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=68, tilemap=23, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=66, tilemap=23, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=71, tilemap=23, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=69, tilemap=23, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=72, tilemap=23, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=70, tilemap=23, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=75, tilemap=24, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=73, tilemap=24, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=76, tilemap=24, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=74, tilemap=24, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=75, tilemap=24, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=73, tilemap=24, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=76, tilemap=24, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=74, tilemap=24, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=75, tilemap=25, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=73, tilemap=25, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=76, tilemap=25, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=74, tilemap=25, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=75, tilemap=25, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=73, tilemap=25, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=76, tilemap=25, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=74, tilemap=25, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=75, tilemap=26, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=73, tilemap=26, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=76, tilemap=26, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=74, tilemap=26, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=79, tilemap=7, tilemapOfsX=0, tilemapOfsY=96, z=0},
		{layer=1, sheetOffset=77, tilemap=7, tilemapOfsX=64, tilemapOfsY=96, z=0},
		{layer=2, sheetOffset=80, tilemap=7, tilemapOfsX=128, tilemapOfsY=96, z=1},
		{layer=1, sheetOffset=78, tilemap=7, tilemapOfsX=192, tilemapOfsY=96, z=1}
	},
	{
		{layer=2, sheetOffset=81, tilemap=21, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=43, tilemap=21, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=82, tilemap=21, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=44, tilemap=21, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=81, tilemap=21, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=43, tilemap=21, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=82, tilemap=21, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=44, tilemap=21, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=83, tilemap=21, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=51, tilemap=21, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=84, tilemap=21, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=52, tilemap=21, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=87, tilemap=27, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=85, tilemap=27, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=88, tilemap=27, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=86, tilemap=27, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=81, tilemap=27, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=43, tilemap=27, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=82, tilemap=27, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=44, tilemap=27, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=83, tilemap=27, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=51, tilemap=27, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=84, tilemap=27, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=52, tilemap=27, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=59, tilemap=27, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=57, tilemap=27, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=60, tilemap=27, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=58, tilemap=27, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=59, tilemap=28, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=57, tilemap=28, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=60, tilemap=28, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=58, tilemap=28, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=26, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=26, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=26, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=26, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=29, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=29, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=29, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=29, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=29, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=29, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=29, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=29, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=30, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=30, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=30, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=30, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=30, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=30, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=30, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=30, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=28, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=21, tilemap=28, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=24, tilemap=28, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=28, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=28, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=28, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=28, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=22, tilemap=28, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=28, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=21, tilemap=28, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=24, tilemap=28, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=28, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=31, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=31, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=31, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=22, tilemap=31, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=32, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=32, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=32, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=32, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=32, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=32, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=32, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=32, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=31, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=21, tilemap=31, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=24, tilemap=31, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=31, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=91, tilemap=31, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=89, tilemap=31, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=92, tilemap=31, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=90, tilemap=31, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=75, tilemap=33, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=73, tilemap=33, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=76, tilemap=33, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=74, tilemap=33, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=83, tilemap=31, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=51, tilemap=31, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=84, tilemap=31, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=52, tilemap=31, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=95, tilemap=3, tilemapOfsX=0, tilemapOfsY=16, z=0},
		{layer=1, sheetOffset=93, tilemap=3, tilemapOfsX=16, tilemapOfsY=16, z=0},
		{layer=2, sheetOffset=96, tilemap=3, tilemapOfsX=32, tilemapOfsY=16, z=1},
		{layer=1, sheetOffset=94, tilemap=3, tilemapOfsX=48, tilemapOfsY=16, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=33, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=43, tilemap=33, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=46, tilemap=33, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=44, tilemap=33, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=99, tilemap=3, tilemapOfsX=64, tilemapOfsY=16, z=0},
		{layer=1, sheetOffset=97, tilemap=3, tilemapOfsX=80, tilemapOfsY=16, z=0},
		{layer=2, sheetOffset=100, tilemap=3, tilemapOfsX=96, tilemapOfsY=16, z=1},
		{layer=1, sheetOffset=98, tilemap=3, tilemapOfsX=112, tilemapOfsY=16, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=34, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=34, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=34, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=34, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=103, tilemap=35, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=101, tilemap=35, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=104, tilemap=35, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=102, tilemap=35, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=107, tilemap=35, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=105, tilemap=35, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=108, tilemap=35, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=106, tilemap=35, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=107, tilemap=35, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=105, tilemap=35, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=108, tilemap=35, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=106, tilemap=35, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=111, tilemap=35, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=109, tilemap=35, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=112, tilemap=35, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=110, tilemap=35, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=107, tilemap=36, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=105, tilemap=36, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=108, tilemap=36, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=106, tilemap=36, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=36, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=113, tilemap=36, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=114, tilemap=36, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=114, tilemap=36, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=107, tilemap=36, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=105, tilemap=36, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=108, tilemap=36, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=106, tilemap=36, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=107, tilemap=36, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=105, tilemap=36, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=108, tilemap=36, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=106, tilemap=36, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=37, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=113, tilemap=37, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=114, tilemap=37, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=114, tilemap=37, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=34, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=34, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=34, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=34, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=37, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=21, tilemap=37, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=24, tilemap=37, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=37, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=37, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=37, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=37, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=22, tilemap=37, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=37, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=21, tilemap=37, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=24, tilemap=37, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=37, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=87, tilemap=38, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=85, tilemap=38, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=88, tilemap=38, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=86, tilemap=38, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=115, tilemap=38, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=115, tilemap=38, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=116, tilemap=38, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=116, tilemap=38, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=115, tilemap=38, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=115, tilemap=38, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=116, tilemap=38, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=116, tilemap=38, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=115, tilemap=39, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=115, tilemap=39, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=116, tilemap=39, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=116, tilemap=39, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=117, tilemap=38, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=117, tilemap=38, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=118, tilemap=38, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=118, tilemap=38, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=119, tilemap=39, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=119, tilemap=39, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=120, tilemap=39, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=120, tilemap=39, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=123, tilemap=4, tilemapOfsX=0, tilemapOfsY=96, z=0},
		{layer=1, sheetOffset=121, tilemap=4, tilemapOfsX=32, tilemapOfsY=96, z=0},
		{layer=2, sheetOffset=124, tilemap=4, tilemapOfsX=64, tilemapOfsY=96, z=1},
		{layer=1, sheetOffset=122, tilemap=4, tilemapOfsX=96, tilemapOfsY=96, z=1}
	},
	{
		{layer=2, sheetOffset=99, tilemap=3, tilemapOfsX=128, tilemapOfsY=16, z=0},
		{layer=1, sheetOffset=97, tilemap=3, tilemapOfsX=144, tilemapOfsY=16, z=0},
		{layer=2, sheetOffset=100, tilemap=3, tilemapOfsX=160, tilemapOfsY=16, z=1},
		{layer=1, sheetOffset=98, tilemap=3, tilemapOfsX=176, tilemapOfsY=16, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=40, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=40, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=40, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=40, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=127, tilemap=41, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=125, tilemap=41, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=128, tilemap=41, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=126, tilemap=41, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=131, tilemap=40, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=129, tilemap=40, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=132, tilemap=40, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=130, tilemap=40, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=131, tilemap=41, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=129, tilemap=41, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=132, tilemap=41, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=130, tilemap=41, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=135, tilemap=41, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=133, tilemap=41, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=136, tilemap=41, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=134, tilemap=41, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=135, tilemap=41, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=133, tilemap=41, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=136, tilemap=41, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=134, tilemap=41, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=95, tilemap=3, tilemapOfsX=192, tilemapOfsY=16, z=0},
		{layer=1, sheetOffset=93, tilemap=3, tilemapOfsX=208, tilemapOfsY=16, z=0},
		{layer=2, sheetOffset=96, tilemap=3, tilemapOfsX=224, tilemapOfsY=16, z=1},
		{layer=1, sheetOffset=94, tilemap=3, tilemapOfsX=240, tilemapOfsY=16, z=1}
	},
	{
		{layer=2, sheetOffset=67, tilemap=42, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=65, tilemap=42, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=68, tilemap=42, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=66, tilemap=42, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=67, tilemap=42, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=65, tilemap=42, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=68, tilemap=42, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=66, tilemap=42, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=135, tilemap=42, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=133, tilemap=42, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=136, tilemap=42, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=134, tilemap=42, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=67, tilemap=42, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=65, tilemap=42, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=68, tilemap=42, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=66, tilemap=42, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=99, tilemap=3, tilemapOfsX=0, tilemapOfsY=32, z=0},
		{layer=1, sheetOffset=97, tilemap=3, tilemapOfsX=16, tilemapOfsY=32, z=0},
		{layer=2, sheetOffset=100, tilemap=3, tilemapOfsX=32, tilemapOfsY=32, z=1},
		{layer=1, sheetOffset=98, tilemap=3, tilemapOfsX=48, tilemapOfsY=32, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=43, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=43, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=43, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=43, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=107, tilemap=4, tilemapOfsX=128, tilemapOfsY=96, z=0},
		{layer=1, sheetOffset=105, tilemap=4, tilemapOfsX=160, tilemapOfsY=96, z=0},
		{layer=2, sheetOffset=108, tilemap=4, tilemapOfsX=192, tilemapOfsY=96, z=1},
		{layer=1, sheetOffset=106, tilemap=4, tilemapOfsX=224, tilemapOfsY=96, z=1}
	},
	{
		{layer=2, sheetOffset=139, tilemap=44, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=137, tilemap=44, tilemapOfsX=32, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=140, tilemap=44, tilemapOfsX=64, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=138, tilemap=44, tilemapOfsX=96, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=99, tilemap=3, tilemapOfsX=64, tilemapOfsY=32, z=0},
		{layer=1, sheetOffset=97, tilemap=3, tilemapOfsX=80, tilemapOfsY=32, z=0},
		{layer=2, sheetOffset=100, tilemap=3, tilemapOfsX=96, tilemapOfsY=32, z=1},
		{layer=1, sheetOffset=98, tilemap=3, tilemapOfsX=112, tilemapOfsY=32, z=1}
	},
	{
		{layer=2, sheetOffset=139, tilemap=44, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=137, tilemap=44, tilemapOfsX=160, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=140, tilemap=44, tilemapOfsX=192, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=138, tilemap=44, tilemapOfsX=224, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=139, tilemap=44, tilemapOfsX=0, tilemapOfsY=16, z=0},
		{layer=1, sheetOffset=137, tilemap=44, tilemapOfsX=32, tilemapOfsY=16, z=0},
		{layer=2, sheetOffset=140, tilemap=44, tilemapOfsX=64, tilemapOfsY=16, z=1},
		{layer=1, sheetOffset=138, tilemap=44, tilemapOfsX=96, tilemapOfsY=16, z=1}
	},
	{
		{layer=2, sheetOffset=139, tilemap=3, tilemapOfsX=128, tilemapOfsY=32, z=0},
		{layer=1, sheetOffset=137, tilemap=3, tilemapOfsX=144, tilemapOfsY=32, z=0},
		{layer=2, sheetOffset=140, tilemap=3, tilemapOfsX=160, tilemapOfsY=32, z=1},
		{layer=1, sheetOffset=138, tilemap=3, tilemapOfsX=176, tilemapOfsY=32, z=1}
	},
	{
		{layer=2, sheetOffset=139, tilemap=44, tilemapOfsX=128, tilemapOfsY=16, z=0},
		{layer=1, sheetOffset=137, tilemap=44, tilemapOfsX=160, tilemapOfsY=16, z=0},
		{layer=2, sheetOffset=140, tilemap=44, tilemapOfsX=192, tilemapOfsY=16, z=1},
		{layer=1, sheetOffset=138, tilemap=44, tilemapOfsX=224, tilemapOfsY=16, z=1}
	},
	{
		{layer=2, sheetOffset=143, tilemap=45, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=141, tilemap=45, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=144, tilemap=45, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=142, tilemap=45, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=147, tilemap=44, tilemapOfsX=0, tilemapOfsY=32, z=0},
		{layer=2, sheetOffset=148, tilemap=44, tilemapOfsX=32, tilemapOfsY=32, z=1}
	},
	{
		{layer=2, sheetOffset=147, tilemap=46, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=145, tilemap=46, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=148, tilemap=46, tilemapOfsX=0, tilemapOfsY=16, z=1},
		{layer=1, sheetOffset=146, tilemap=46, tilemapOfsX=128, tilemapOfsY=16, z=1}
	},
	{
		{layer=2, sheetOffset=147, tilemap=46, tilemapOfsX=0, tilemapOfsY=32, z=0},
		{layer=1, sheetOffset=145, tilemap=46, tilemapOfsX=128, tilemapOfsY=32, z=0},
		{layer=2, sheetOffset=148, tilemap=46, tilemapOfsX=0, tilemapOfsY=48, z=1},
		{layer=1, sheetOffset=146, tilemap=46, tilemapOfsX=128, tilemapOfsY=48, z=1}
	},
	{
		{layer=2, sheetOffset=147, tilemap=46, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=145, tilemap=46, tilemapOfsX=128, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=148, tilemap=46, tilemapOfsX=0, tilemapOfsY=80, z=1},
		{layer=1, sheetOffset=146, tilemap=46, tilemapOfsX=128, tilemapOfsY=80, z=1}
	},
	{
		{layer=2, sheetOffset=147, tilemap=46, tilemapOfsX=0, tilemapOfsY=96, z=0},
		{layer=1, sheetOffset=145, tilemap=46, tilemapOfsX=128, tilemapOfsY=96, z=0},
		{layer=2, sheetOffset=148, tilemap=46, tilemapOfsX=0, tilemapOfsY=112, z=1},
		{layer=1, sheetOffset=146, tilemap=46, tilemapOfsX=128, tilemapOfsY=112, z=1}
	},
	{
		{layer=2, sheetOffset=147, tilemap=46, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=145, tilemap=46, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=148, tilemap=46, tilemapOfsX=0, tilemapOfsY=144, z=1},
		{layer=1, sheetOffset=146, tilemap=46, tilemapOfsX=128, tilemapOfsY=144, z=1}
	},
	{
		{layer=2, sheetOffset=147, tilemap=46, tilemapOfsX=0, tilemapOfsY=160, z=0},
		{layer=1, sheetOffset=145, tilemap=46, tilemapOfsX=128, tilemapOfsY=160, z=0},
		{layer=2, sheetOffset=148, tilemap=46, tilemapOfsX=0, tilemapOfsY=176, z=1},
		{layer=1, sheetOffset=146, tilemap=46, tilemapOfsX=128, tilemapOfsY=176, z=1}
	},
	{
		{layer=2, sheetOffset=5, tilemap=44, tilemapOfsX=64, tilemapOfsY=32, z=0},
		{layer=1, sheetOffset=3, tilemap=44, tilemapOfsX=96, tilemapOfsY=32, z=0},
		{layer=2, sheetOffset=6, tilemap=44, tilemapOfsX=128, tilemapOfsY=32, z=1},
		{layer=1, sheetOffset=4, tilemap=44, tilemapOfsX=160, tilemapOfsY=32, z=1}
	},
	{
		{layer=2, sheetOffset=5, tilemap=44, tilemapOfsX=192, tilemapOfsY=32, z=0},
		{layer=1, sheetOffset=3, tilemap=44, tilemapOfsX=224, tilemapOfsY=32, z=0},
		{layer=2, sheetOffset=6, tilemap=44, tilemapOfsX=0, tilemapOfsY=48, z=1},
		{layer=1, sheetOffset=4, tilemap=44, tilemapOfsX=32, tilemapOfsY=48, z=1}
	},
	{
		{layer=2, sheetOffset=5, tilemap=44, tilemapOfsX=64, tilemapOfsY=48, z=0},
		{layer=1, sheetOffset=3, tilemap=44, tilemapOfsX=96, tilemapOfsY=48, z=0},
		{layer=2, sheetOffset=6, tilemap=44, tilemapOfsX=128, tilemapOfsY=48, z=1},
		{layer=1, sheetOffset=4, tilemap=44, tilemapOfsX=160, tilemapOfsY=48, z=1}
	},
	{
		{layer=2, sheetOffset=5, tilemap=44, tilemapOfsX=192, tilemapOfsY=48, z=0},
		{layer=1, sheetOffset=3, tilemap=44, tilemapOfsX=224, tilemapOfsY=48, z=0},
		{layer=2, sheetOffset=6, tilemap=44, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=4, tilemap=44, tilemapOfsX=32, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=99, tilemap=47, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=97, tilemap=47, tilemapOfsX=32, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=100, tilemap=47, tilemapOfsX=64, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=98, tilemap=47, tilemapOfsX=96, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=5, tilemap=44, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=3, tilemap=44, tilemapOfsX=96, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=6, tilemap=44, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=4, tilemap=44, tilemapOfsX=160, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=149, tilemap=45, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=149, tilemap=45, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=150, tilemap=45, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=150, tilemap=45, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=5, tilemap=44, tilemapOfsX=192, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=3, tilemap=44, tilemapOfsX=224, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=6, tilemap=44, tilemapOfsX=0, tilemapOfsY=80, z=1},
		{layer=1, sheetOffset=4, tilemap=44, tilemapOfsX=32, tilemapOfsY=80, z=1}
	},
	{
		{layer=2, sheetOffset=5, tilemap=3, tilemapOfsX=192, tilemapOfsY=32, z=0},
		{layer=1, sheetOffset=3, tilemap=3, tilemapOfsX=208, tilemapOfsY=32, z=0},
		{layer=2, sheetOffset=6, tilemap=3, tilemapOfsX=224, tilemapOfsY=32, z=1},
		{layer=1, sheetOffset=4, tilemap=3, tilemapOfsX=240, tilemapOfsY=32, z=1}
	},
	{
		{layer=2, sheetOffset=5, tilemap=4, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=3, tilemap=4, tilemapOfsX=32, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=6, tilemap=4, tilemapOfsX=64, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=4, tilemap=4, tilemapOfsX=96, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=149, tilemap=43, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=149, tilemap=43, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=150, tilemap=43, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=150, tilemap=43, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=151, tilemap=3, tilemapOfsX=0, tilemapOfsY=48, z=0},
		{layer=1, sheetOffset=151, tilemap=3, tilemapOfsX=16, tilemapOfsY=48, z=0},
		{layer=2, sheetOffset=152, tilemap=3, tilemapOfsX=32, tilemapOfsY=48, z=1},
		{layer=1, sheetOffset=152, tilemap=3, tilemapOfsX=48, tilemapOfsY=48, z=1}
	},
	{
		{layer=2, sheetOffset=143, tilemap=4, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=141, tilemap=4, tilemapOfsX=160, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=144, tilemap=4, tilemapOfsX=192, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=142, tilemap=4, tilemapOfsX=224, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=19, tilemap=47, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=17, tilemap=47, tilemapOfsX=160, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=20, tilemap=47, tilemapOfsX=192, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=18, tilemap=47, tilemapOfsX=224, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=19, tilemap=4, tilemapOfsX=0, tilemapOfsY=160, z=0},
		{layer=1, sheetOffset=17, tilemap=4, tilemapOfsX=32, tilemapOfsY=160, z=0},
		{layer=2, sheetOffset=20, tilemap=4, tilemapOfsX=64, tilemapOfsY=160, z=1},
		{layer=1, sheetOffset=18, tilemap=4, tilemapOfsX=96, tilemapOfsY=160, z=1}
	},
	{
		{layer=2, sheetOffset=155, tilemap=3, tilemapOfsX=64, tilemapOfsY=48, z=0},
		{layer=1, sheetOffset=153, tilemap=3, tilemapOfsX=80, tilemapOfsY=48, z=0},
		{layer=2, sheetOffset=156, tilemap=3, tilemapOfsX=96, tilemapOfsY=48, z=1},
		{layer=1, sheetOffset=154, tilemap=3, tilemapOfsX=112, tilemapOfsY=48, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=48, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=48, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=48, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=48, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=48, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=48, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=48, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=48, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=45, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=45, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=45, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=22, tilemap=45, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=45, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=21, tilemap=45, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=24, tilemap=45, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=45, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=49, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=49, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=49, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=22, tilemap=49, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=49, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=21, tilemap=49, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=24, tilemap=49, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=49, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=159, tilemap=3, tilemapOfsX=128, tilemapOfsY=48, z=0},
		{layer=1, sheetOffset=157, tilemap=3, tilemapOfsX=144, tilemapOfsY=48, z=0},
		{layer=2, sheetOffset=160, tilemap=3, tilemapOfsX=160, tilemapOfsY=48, z=1},
		{layer=1, sheetOffset=158, tilemap=3, tilemapOfsX=176, tilemapOfsY=48, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=4, tilemapOfsX=128, tilemapOfsY=160, z=0},
		{layer=1, sheetOffset=113, tilemap=4, tilemapOfsX=160, tilemapOfsY=160, z=0},
		{layer=2, sheetOffset=114, tilemap=4, tilemapOfsX=192, tilemapOfsY=160, z=1},
		{layer=1, sheetOffset=114, tilemap=4, tilemapOfsX=224, tilemapOfsY=160, z=1}
	},
	{
		{layer=2, sheetOffset=119, tilemap=4, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=119, tilemap=4, tilemapOfsX=32, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=120, tilemap=4, tilemapOfsX=64, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=120, tilemap=4, tilemapOfsX=96, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=59, tilemap=47, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=57, tilemap=47, tilemapOfsX=32, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=60, tilemap=47, tilemapOfsX=64, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=58, tilemap=47, tilemapOfsX=96, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=163, tilemap=3, tilemapOfsX=192, tilemapOfsY=48, z=0},
		{layer=1, sheetOffset=161, tilemap=3, tilemapOfsX=208, tilemapOfsY=48, z=0},
		{layer=2, sheetOffset=164, tilemap=3, tilemapOfsX=224, tilemapOfsY=48, z=1},
		{layer=1, sheetOffset=162, tilemap=3, tilemapOfsX=240, tilemapOfsY=48, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=49, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=49, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=49, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=22, tilemap=49, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=49, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=21, tilemap=49, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=24, tilemap=49, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=49, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=50, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=50, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=50, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=50, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=139, tilemap=44, tilemapOfsX=64, tilemapOfsY=80, z=0},
		{layer=1, sheetOffset=137, tilemap=44, tilemapOfsX=96, tilemapOfsY=80, z=0},
		{layer=2, sheetOffset=140, tilemap=44, tilemapOfsX=128, tilemapOfsY=80, z=1},
		{layer=1, sheetOffset=138, tilemap=44, tilemapOfsX=160, tilemapOfsY=80, z=1}
	},
	{
		{layer=2, sheetOffset=83, tilemap=51, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=51, tilemap=51, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=84, tilemap=51, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=52, tilemap=51, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=107, tilemap=7, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=105, tilemap=7, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=108, tilemap=7, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=106, tilemap=7, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=167, tilemap=3, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=165, tilemap=3, tilemapOfsX=16, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=168, tilemap=3, tilemapOfsX=32, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=166, tilemap=3, tilemapOfsX=48, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=171, tilemap=47, tilemapOfsX=128, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=169, tilemap=47, tilemapOfsX=160, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=172, tilemap=47, tilemapOfsX=192, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=170, tilemap=47, tilemapOfsX=224, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=51, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=113, tilemap=51, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=114, tilemap=51, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=114, tilemap=51, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=51, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=113, tilemap=51, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=114, tilemap=51, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=114, tilemap=51, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=107, tilemap=4, tilemapOfsX=128, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=105, tilemap=4, tilemapOfsX=160, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=108, tilemap=4, tilemapOfsX=192, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=106, tilemap=4, tilemapOfsX=224, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=175, tilemap=51, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=173, tilemap=51, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=176, tilemap=51, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=174, tilemap=51, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=149, tilemap=50, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=149, tilemap=50, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=150, tilemap=50, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=150, tilemap=50, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=19, tilemap=4, tilemapOfsX=0, tilemapOfsY=224, z=0},
		{layer=1, sheetOffset=17, tilemap=4, tilemapOfsX=32, tilemapOfsY=224, z=0},
		{layer=2, sheetOffset=20, tilemap=4, tilemapOfsX=64, tilemapOfsY=224, z=1},
		{layer=1, sheetOffset=18, tilemap=4, tilemapOfsX=96, tilemapOfsY=224, z=1}
	},
	{
		{layer=2, sheetOffset=99, tilemap=3, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=97, tilemap=3, tilemapOfsX=80, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=100, tilemap=3, tilemapOfsX=96, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=98, tilemap=3, tilemapOfsX=112, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=91, tilemap=52, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=89, tilemap=52, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=92, tilemap=52, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=90, tilemap=52, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=95, tilemap=4, tilemapOfsX=128, tilemapOfsY=224, z=0},
		{layer=1, sheetOffset=93, tilemap=4, tilemapOfsX=160, tilemapOfsY=224, z=0},
		{layer=2, sheetOffset=96, tilemap=4, tilemapOfsX=192, tilemapOfsY=224, z=1},
		{layer=1, sheetOffset=94, tilemap=4, tilemapOfsX=224, tilemapOfsY=224, z=1}
	},
	{
		{layer=2, sheetOffset=19, tilemap=53, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=17, tilemap=53, tilemapOfsX=32, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=20, tilemap=53, tilemapOfsX=64, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=18, tilemap=53, tilemapOfsX=96, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=19, tilemap=53, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=17, tilemap=53, tilemapOfsX=160, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=20, tilemap=53, tilemapOfsX=192, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=18, tilemap=53, tilemapOfsX=224, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=119, tilemap=52, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=119, tilemap=52, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=120, tilemap=52, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=120, tilemap=52, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=54, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=54, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=54, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=22, tilemap=54, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=54, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=21, tilemap=54, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=24, tilemap=54, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=54, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=54, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=54, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=54, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=22, tilemap=54, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=54, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=21, tilemap=54, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=24, tilemap=54, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=54, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=179, tilemap=55, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=177, tilemap=55, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=180, tilemap=55, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=178, tilemap=55, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=55, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=21, tilemap=55, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=24, tilemap=55, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=55, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=55, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=55, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=55, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=22, tilemap=55, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=183, tilemap=47, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=181, tilemap=47, tilemapOfsX=32, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=184, tilemap=47, tilemapOfsX=64, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=182, tilemap=47, tilemapOfsX=96, tilemapOfsY=128, z=1}
	},
	{},
	{
		{layer=2, sheetOffset=23, tilemap=56, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=56, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=56, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=56, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=56, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=56, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=56, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=56, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=57, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=57, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=57, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=57, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=57, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=57, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=57, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=57, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=58, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=58, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=58, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=58, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=58, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=58, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=58, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=58, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=59, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=59, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=59, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=59, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=59, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=59, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=59, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=59, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=60, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=60, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=60, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=60, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=60, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=60, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=60, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=60, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=135, tilemap=55, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=133, tilemap=55, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=136, tilemap=55, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=134, tilemap=55, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=37, tilemap=53, tilemapOfsX=0, tilemapOfsY=32, z=0},
		{layer=1, sheetOffset=35, tilemap=53, tilemapOfsX=32, tilemapOfsY=32, z=0},
		{layer=2, sheetOffset=38, tilemap=53, tilemapOfsX=64, tilemapOfsY=32, z=1},
		{layer=1, sheetOffset=36, tilemap=53, tilemapOfsX=96, tilemapOfsY=32, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=61, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=113, tilemap=61, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=114, tilemap=61, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=114, tilemap=61, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=53, tilemapOfsX=128, tilemapOfsY=32, z=0},
		{layer=1, sheetOffset=113, tilemap=53, tilemapOfsX=160, tilemapOfsY=32, z=0},
		{layer=2, sheetOffset=114, tilemap=53, tilemapOfsX=192, tilemapOfsY=32, z=1},
		{layer=1, sheetOffset=114, tilemap=53, tilemapOfsX=224, tilemapOfsY=32, z=1}
	},
	{
		{layer=2, sheetOffset=107, tilemap=7, tilemapOfsX=0, tilemapOfsY=160, z=0},
		{layer=1, sheetOffset=105, tilemap=7, tilemapOfsX=64, tilemapOfsY=160, z=0},
		{layer=2, sheetOffset=108, tilemap=7, tilemapOfsX=128, tilemapOfsY=160, z=1},
		{layer=1, sheetOffset=106, tilemap=7, tilemapOfsX=192, tilemapOfsY=160, z=1}
	},
	{
		{layer=2, sheetOffset=9, tilemap=53, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=10, tilemap=53, tilemapOfsX=32, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=139, tilemap=44, tilemapOfsX=192, tilemapOfsY=80, z=0},
		{layer=1, sheetOffset=137, tilemap=44, tilemapOfsX=224, tilemapOfsY=80, z=0},
		{layer=2, sheetOffset=140, tilemap=44, tilemapOfsX=0, tilemapOfsY=96, z=1},
		{layer=1, sheetOffset=138, tilemap=44, tilemapOfsX=32, tilemapOfsY=96, z=1}
	},
	{
		{layer=2, sheetOffset=99, tilemap=61, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=97, tilemap=61, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=100, tilemap=61, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=98, tilemap=61, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=61, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=113, tilemap=61, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=114, tilemap=61, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=114, tilemap=61, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=185, tilemap=61, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=185, tilemap=61, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=186, tilemap=61, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=186, tilemap=61, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=95, tilemap=3, tilemapOfsX=128, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=93, tilemap=3, tilemapOfsX=144, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=96, tilemap=3, tilemapOfsX=160, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=94, tilemap=3, tilemapOfsX=176, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=189, tilemap=62, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=187, tilemap=62, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=190, tilemap=62, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=188, tilemap=62, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{},
	{},
	{},
	{
		{layer=2, sheetOffset=23, tilemap=63, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=63, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=63, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=63, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=63, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=63, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=63, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=63, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{},
	{},
	{},
	{},
	{
		{layer=2, sheetOffset=193, tilemap=47, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=191, tilemap=47, tilemapOfsX=160, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=194, tilemap=47, tilemapOfsX=192, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=192, tilemap=47, tilemapOfsX=224, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=197, tilemap=64, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=195, tilemap=64, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=198, tilemap=64, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=196, tilemap=64, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=193, tilemap=47, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=191, tilemap=47, tilemapOfsX=32, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=194, tilemap=47, tilemapOfsX=64, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=192, tilemap=47, tilemapOfsX=96, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=201, tilemap=47, tilemapOfsX=128, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=199, tilemap=47, tilemapOfsX=160, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=202, tilemap=47, tilemapOfsX=192, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=200, tilemap=47, tilemapOfsX=224, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=193, tilemap=65, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=191, tilemap=65, tilemapOfsX=32, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=194, tilemap=65, tilemapOfsX=64, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=192, tilemap=65, tilemapOfsX=96, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=205, tilemap=66, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=203, tilemap=66, tilemapOfsX=16, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=206, tilemap=66, tilemapOfsX=32, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=204, tilemap=66, tilemapOfsX=48, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=197, tilemap=64, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=195, tilemap=64, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=198, tilemap=64, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=196, tilemap=64, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=197, tilemap=67, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=195, tilemap=67, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=198, tilemap=67, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=196, tilemap=67, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=193, tilemap=65, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=191, tilemap=65, tilemapOfsX=160, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=194, tilemap=65, tilemapOfsX=192, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=192, tilemap=65, tilemapOfsX=224, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=209, tilemap=62, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=207, tilemap=62, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=210, tilemap=62, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=208, tilemap=62, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=213, tilemap=62, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=211, tilemap=62, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=214, tilemap=62, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=212, tilemap=62, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=209, tilemap=62, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=207, tilemap=62, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=210, tilemap=62, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=208, tilemap=62, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=217, tilemap=53, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=215, tilemap=53, tilemapOfsX=96, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=218, tilemap=53, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=216, tilemap=53, tilemapOfsX=160, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=213, tilemap=68, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=211, tilemap=68, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=214, tilemap=68, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=212, tilemap=68, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=68, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=21, tilemap=68, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=24, tilemap=68, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=68, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=68, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=68, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=68, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=22, tilemap=68, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=68, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=21, tilemap=68, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=24, tilemap=68, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=68, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=69, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=69, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=69, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=22, tilemap=69, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=69, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=21, tilemap=69, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=24, tilemap=69, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=69, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=221, tilemap=67, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=219, tilemap=67, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=222, tilemap=67, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=220, tilemap=67, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=221, tilemap=70, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=219, tilemap=70, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=222, tilemap=70, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=220, tilemap=70, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=221, tilemap=70, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=219, tilemap=70, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=222, tilemap=70, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=220, tilemap=70, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=225, tilemap=69, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=223, tilemap=69, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=226, tilemap=69, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=224, tilemap=69, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=229, tilemap=71, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=227, tilemap=71, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=230, tilemap=71, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=228, tilemap=71, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=233, tilemap=71, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=231, tilemap=71, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=234, tilemap=71, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=232, tilemap=71, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=237, tilemap=69, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=235, tilemap=69, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=238, tilemap=69, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=236, tilemap=69, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=217, tilemap=72, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=215, tilemap=72, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=218, tilemap=72, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=216, tilemap=72, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=217, tilemap=3, tilemapOfsX=192, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=215, tilemap=3, tilemapOfsX=208, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=218, tilemap=3, tilemapOfsX=224, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=216, tilemap=3, tilemapOfsX=240, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=241, tilemap=3, tilemapOfsX=0, tilemapOfsY=80, z=0},
		{layer=1, sheetOffset=239, tilemap=3, tilemapOfsX=16, tilemapOfsY=80, z=0},
		{layer=2, sheetOffset=242, tilemap=3, tilemapOfsX=32, tilemapOfsY=80, z=1},
		{layer=1, sheetOffset=240, tilemap=3, tilemapOfsX=48, tilemapOfsY=80, z=1}
	},
	{
		{layer=2, sheetOffset=245, tilemap=3, tilemapOfsX=64, tilemapOfsY=80, z=0},
		{layer=1, sheetOffset=243, tilemap=3, tilemapOfsX=80, tilemapOfsY=80, z=0},
		{layer=2, sheetOffset=246, tilemap=3, tilemapOfsX=96, tilemapOfsY=80, z=1},
		{layer=1, sheetOffset=244, tilemap=3, tilemapOfsX=112, tilemapOfsY=80, z=1}
	},
	{
		{layer=2, sheetOffset=249, tilemap=73, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=247, tilemap=73, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=250, tilemap=73, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=248, tilemap=73, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=253, tilemap=65, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=251, tilemap=65, tilemapOfsX=32, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=254, tilemap=65, tilemapOfsX=64, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=252, tilemap=65, tilemapOfsX=96, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=253, tilemap=73, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=251, tilemap=73, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=254, tilemap=73, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=252, tilemap=73, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=257, tilemap=73, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=255, tilemap=73, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=258, tilemap=73, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=256, tilemap=73, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=261, tilemap=73, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=259, tilemap=73, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=262, tilemap=73, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=260, tilemap=73, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=265, tilemap=3, tilemapOfsX=128, tilemapOfsY=80, z=0},
		{layer=1, sheetOffset=263, tilemap=3, tilemapOfsX=144, tilemapOfsY=80, z=0},
		{layer=2, sheetOffset=266, tilemap=3, tilemapOfsX=160, tilemapOfsY=80, z=1},
		{layer=1, sheetOffset=264, tilemap=3, tilemapOfsX=176, tilemapOfsY=80, z=1}
	},
	{
		{layer=2, sheetOffset=269, tilemap=74, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=267, tilemap=74, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=270, tilemap=74, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=268, tilemap=74, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=269, tilemap=74, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=267, tilemap=74, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=270, tilemap=74, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=268, tilemap=74, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=269, tilemap=74, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=267, tilemap=74, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=270, tilemap=74, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=268, tilemap=74, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=273, tilemap=74, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=271, tilemap=74, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=274, tilemap=74, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=272, tilemap=74, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=269, tilemap=75, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=267, tilemap=75, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=270, tilemap=75, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=268, tilemap=75, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=273, tilemap=75, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=271, tilemap=75, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=274, tilemap=75, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=272, tilemap=75, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=273, tilemap=75, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=271, tilemap=75, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=274, tilemap=75, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=272, tilemap=75, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=269, tilemap=53, tilemapOfsX=192, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=267, tilemap=53, tilemapOfsX=224, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=270, tilemap=53, tilemapOfsX=0, tilemapOfsY=96, z=1},
		{layer=1, sheetOffset=268, tilemap=53, tilemapOfsX=32, tilemapOfsY=96, z=1}
	},
	{
		{layer=2, sheetOffset=277, tilemap=3, tilemapOfsX=192, tilemapOfsY=80, z=0},
		{layer=1, sheetOffset=275, tilemap=3, tilemapOfsX=208, tilemapOfsY=80, z=0},
		{layer=2, sheetOffset=278, tilemap=3, tilemapOfsX=224, tilemapOfsY=80, z=1},
		{layer=1, sheetOffset=276, tilemap=3, tilemapOfsX=240, tilemapOfsY=80, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=75, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=113, tilemap=75, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=114, tilemap=75, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=114, tilemap=75, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=76, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=113, tilemap=76, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=114, tilemap=76, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=114, tilemap=76, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=3, tilemapOfsX=0, tilemapOfsY=96, z=0},
		{layer=1, sheetOffset=113, tilemap=3, tilemapOfsX=16, tilemapOfsY=96, z=0},
		{layer=2, sheetOffset=114, tilemap=3, tilemapOfsX=32, tilemapOfsY=96, z=1},
		{layer=1, sheetOffset=114, tilemap=3, tilemapOfsX=48, tilemapOfsY=96, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=76, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=113, tilemap=76, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=114, tilemap=76, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=114, tilemap=76, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=76, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=113, tilemap=76, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=114, tilemap=76, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=114, tilemap=76, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=76, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=43, tilemap=76, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=46, tilemap=76, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=44, tilemap=76, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=77, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=43, tilemap=77, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=46, tilemap=77, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=44, tilemap=77, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=77, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=43, tilemap=77, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=46, tilemap=77, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=44, tilemap=77, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=281, tilemap=53, tilemapOfsX=64, tilemapOfsY=96, z=0},
		{layer=1, sheetOffset=279, tilemap=53, tilemapOfsX=96, tilemapOfsY=96, z=0},
		{layer=2, sheetOffset=282, tilemap=53, tilemapOfsX=128, tilemapOfsY=96, z=1},
		{layer=1, sheetOffset=280, tilemap=53, tilemapOfsX=160, tilemapOfsY=96, z=1}
	},
	{
		{layer=2, sheetOffset=135, tilemap=77, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=133, tilemap=77, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=136, tilemap=77, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=134, tilemap=77, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{},
	{
		{layer=2, sheetOffset=237, tilemap=77, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=235, tilemap=77, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=238, tilemap=77, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=236, tilemap=77, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=78, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=78, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=78, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=22, tilemap=78, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=72, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=72, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=72, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=72, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=79, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=79, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=79, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=79, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=233, tilemap=79, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=231, tilemap=79, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=234, tilemap=79, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=232, tilemap=79, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=229, tilemap=80, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=227, tilemap=80, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=230, tilemap=80, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=228, tilemap=80, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=237, tilemap=78, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=235, tilemap=78, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=238, tilemap=78, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=236, tilemap=78, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=237, tilemap=78, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=235, tilemap=78, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=238, tilemap=78, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=236, tilemap=78, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=237, tilemap=78, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=235, tilemap=78, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=238, tilemap=78, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=236, tilemap=78, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=253, tilemap=81, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=251, tilemap=81, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=254, tilemap=81, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=252, tilemap=81, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=99, tilemap=3, tilemapOfsX=64, tilemapOfsY=96, z=0},
		{layer=1, sheetOffset=97, tilemap=3, tilemapOfsX=80, tilemapOfsY=96, z=0},
		{layer=2, sheetOffset=100, tilemap=3, tilemapOfsX=96, tilemapOfsY=96, z=1},
		{layer=1, sheetOffset=98, tilemap=3, tilemapOfsX=112, tilemapOfsY=96, z=1}
	},
	{
		{layer=2, sheetOffset=285, tilemap=80, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=283, tilemap=80, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=286, tilemap=80, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=284, tilemap=80, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=285, tilemap=82, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=283, tilemap=82, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=286, tilemap=82, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=284, tilemap=82, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=285, tilemap=82, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=283, tilemap=82, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=286, tilemap=82, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=284, tilemap=82, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=285, tilemap=53, tilemapOfsX=192, tilemapOfsY=96, z=0},
		{layer=1, sheetOffset=283, tilemap=53, tilemapOfsX=224, tilemapOfsY=96, z=0},
		{layer=2, sheetOffset=286, tilemap=53, tilemapOfsX=0, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=284, tilemap=53, tilemapOfsX=32, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=175, tilemap=81, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=173, tilemap=81, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=176, tilemap=81, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=174, tilemap=81, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=237, tilemap=81, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=235, tilemap=81, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=238, tilemap=81, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=236, tilemap=81, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=233, tilemap=83, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=231, tilemap=83, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=234, tilemap=83, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=232, tilemap=83, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=281, tilemap=53, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=279, tilemap=53, tilemapOfsX=96, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=282, tilemap=53, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=280, tilemap=53, tilemapOfsX=160, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=281, tilemap=53, tilemapOfsX=192, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=279, tilemap=53, tilemapOfsX=224, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=282, tilemap=53, tilemapOfsX=0, tilemapOfsY=160, z=1},
		{layer=1, sheetOffset=280, tilemap=53, tilemapOfsX=32, tilemapOfsY=160, z=1}
	},
	{
		{layer=2, sheetOffset=91, tilemap=83, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=89, tilemap=83, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=92, tilemap=83, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=90, tilemap=83, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=91, tilemap=84, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=89, tilemap=84, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=92, tilemap=84, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=90, tilemap=84, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=91, tilemap=84, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=89, tilemap=84, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=92, tilemap=84, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=90, tilemap=84, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=91, tilemap=85, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=89, tilemap=85, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=92, tilemap=85, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=90, tilemap=85, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=85, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=85, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=85, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=85, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=91, tilemap=86, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=89, tilemap=86, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=92, tilemap=86, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=90, tilemap=86, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=277, tilemap=81, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=275, tilemap=81, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=278, tilemap=81, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=276, tilemap=81, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=277, tilemap=87, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=275, tilemap=87, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=278, tilemap=87, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=276, tilemap=87, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=53, tilemap=87, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=51, tilemap=87, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=54, tilemap=87, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=52, tilemap=87, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=53, tilemap=87, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=51, tilemap=87, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=54, tilemap=87, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=52, tilemap=87, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=287, tilemap=87, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=287, tilemap=87, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=288, tilemap=87, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=288, tilemap=87, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=159, tilemap=3, tilemapOfsX=128, tilemapOfsY=96, z=0},
		{layer=1, sheetOffset=157, tilemap=3, tilemapOfsX=144, tilemapOfsY=96, z=0},
		{layer=2, sheetOffset=160, tilemap=3, tilemapOfsX=160, tilemapOfsY=96, z=1},
		{layer=1, sheetOffset=158, tilemap=3, tilemapOfsX=176, tilemapOfsY=96, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=53, tilemapOfsX=64, tilemapOfsY=160, z=0},
		{layer=1, sheetOffset=43, tilemap=53, tilemapOfsX=96, tilemapOfsY=160, z=0},
		{layer=2, sheetOffset=46, tilemap=53, tilemapOfsX=128, tilemapOfsY=160, z=1},
		{layer=1, sheetOffset=44, tilemap=53, tilemapOfsX=160, tilemapOfsY=160, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=53, tilemapOfsX=192, tilemapOfsY=160, z=0},
		{layer=1, sheetOffset=43, tilemap=53, tilemapOfsX=224, tilemapOfsY=160, z=0},
		{layer=2, sheetOffset=46, tilemap=53, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=44, tilemap=53, tilemapOfsX=32, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=5, tilemap=44, tilemapOfsX=64, tilemapOfsY=96, z=0},
		{layer=1, sheetOffset=3, tilemap=44, tilemapOfsX=96, tilemapOfsY=96, z=0},
		{layer=2, sheetOffset=6, tilemap=44, tilemapOfsX=128, tilemapOfsY=96, z=1},
		{layer=1, sheetOffset=4, tilemap=44, tilemapOfsX=160, tilemapOfsY=96, z=1}
	},
	{
		{layer=2, sheetOffset=5, tilemap=44, tilemapOfsX=192, tilemapOfsY=96, z=0},
		{layer=1, sheetOffset=3, tilemap=44, tilemapOfsX=224, tilemapOfsY=96, z=0},
		{layer=2, sheetOffset=6, tilemap=44, tilemapOfsX=0, tilemapOfsY=112, z=1},
		{layer=1, sheetOffset=4, tilemap=44, tilemapOfsX=32, tilemapOfsY=112, z=1}
	},
	{
		{layer=2, sheetOffset=281, tilemap=7, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=279, tilemap=7, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=282, tilemap=7, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=280, tilemap=7, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=281, tilemap=7, tilemapOfsX=0, tilemapOfsY=224, z=0},
		{layer=1, sheetOffset=279, tilemap=7, tilemapOfsX=64, tilemapOfsY=224, z=0},
		{layer=2, sheetOffset=282, tilemap=7, tilemapOfsX=128, tilemapOfsY=224, z=1},
		{layer=1, sheetOffset=280, tilemap=7, tilemapOfsX=192, tilemapOfsY=224, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=86, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=86, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=86, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=86, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=88, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=88, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=88, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=88, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=88, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=88, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=88, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=88, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=89, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=89, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=89, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=89, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=217, tilemap=89, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=215, tilemap=89, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=218, tilemap=89, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=216, tilemap=89, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=90, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=90, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=90, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=90, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=221, tilemap=90, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=219, tilemap=90, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=222, tilemap=90, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=220, tilemap=90, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=95, tilemap=53, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=93, tilemap=53, tilemapOfsX=96, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=96, tilemap=53, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=94, tilemap=53, tilemapOfsX=160, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=253, tilemap=53, tilemapOfsX=192, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=251, tilemap=53, tilemapOfsX=224, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=254, tilemap=53, tilemapOfsX=0, tilemapOfsY=224, z=1},
		{layer=1, sheetOffset=252, tilemap=53, tilemapOfsX=32, tilemapOfsY=224, z=1}
	},
	{
		{layer=2, sheetOffset=291, tilemap=91, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=289, tilemap=91, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=292, tilemap=91, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=290, tilemap=91, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=233, tilemap=92, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=231, tilemap=92, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=234, tilemap=92, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=232, tilemap=92, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=295, tilemap=53, tilemapOfsX=64, tilemapOfsY=224, z=0},
		{layer=1, sheetOffset=293, tilemap=53, tilemapOfsX=96, tilemapOfsY=224, z=0},
		{layer=2, sheetOffset=296, tilemap=53, tilemapOfsX=128, tilemapOfsY=224, z=1},
		{layer=1, sheetOffset=294, tilemap=53, tilemapOfsX=160, tilemapOfsY=224, z=1}
	},
	{
		{layer=2, sheetOffset=299, tilemap=66, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=297, tilemap=66, tilemapOfsX=80, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=300, tilemap=66, tilemapOfsX=96, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=298, tilemap=66, tilemapOfsX=112, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=237, tilemap=91, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=235, tilemap=91, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=238, tilemap=91, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=236, tilemap=91, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=237, tilemap=91, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=235, tilemap=91, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=238, tilemap=91, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=236, tilemap=91, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=175, tilemap=91, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=173, tilemap=91, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=176, tilemap=91, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=174, tilemap=91, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=175, tilemap=93, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=173, tilemap=93, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=176, tilemap=93, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=174, tilemap=93, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=175, tilemap=93, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=173, tilemap=93, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=176, tilemap=93, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=174, tilemap=93, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=19, tilemap=93, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=17, tilemap=93, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=20, tilemap=93, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=18, tilemap=93, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=175, tilemap=93, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=173, tilemap=93, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=176, tilemap=93, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=174, tilemap=93, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=91, tilemap=92, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=89, tilemap=92, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=92, tilemap=92, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=90, tilemap=92, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=91, tilemap=94, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=89, tilemap=94, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=92, tilemap=94, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=90, tilemap=94, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=91, tilemap=94, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=89, tilemap=94, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=92, tilemap=94, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=90, tilemap=94, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=95, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=95, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=95, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=95, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=91, tilemap=95, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=89, tilemap=95, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=92, tilemap=95, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=90, tilemap=95, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=96, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=21, tilemap=96, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=24, tilemap=96, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=22, tilemap=96, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=301, tilemap=97, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=301, tilemap=97, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=302, tilemap=97, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=302, tilemap=97, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=269, tilemap=97, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=267, tilemap=97, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=270, tilemap=97, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=268, tilemap=97, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=81, tilemap=97, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=43, tilemap=97, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=82, tilemap=97, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=44, tilemap=97, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=233, tilemap=96, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=231, tilemap=96, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=234, tilemap=96, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=232, tilemap=96, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=305, tilemap=98, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=303, tilemap=98, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=306, tilemap=98, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=304, tilemap=98, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=309, tilemap=53, tilemapOfsX=192, tilemapOfsY=224, z=0},
		{layer=1, sheetOffset=307, tilemap=53, tilemapOfsX=224, tilemapOfsY=224, z=0},
		{layer=2, sheetOffset=310, tilemap=99, tilemapOfsX=0, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=308, tilemap=99, tilemapOfsX=32, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=313, tilemap=99, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=311, tilemap=99, tilemapOfsX=96, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=314, tilemap=99, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=312, tilemap=99, tilemapOfsX=160, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=315, tilemap=3, tilemapOfsX=192, tilemapOfsY=96, z=0},
		{layer=1, sheetOffset=47, tilemap=3, tilemapOfsX=208, tilemapOfsY=96, z=0},
		{layer=2, sheetOffset=316, tilemap=3, tilemapOfsX=224, tilemapOfsY=96, z=1},
		{layer=1, sheetOffset=48, tilemap=3, tilemapOfsX=240, tilemapOfsY=96, z=1}
	},
	{
		{layer=2, sheetOffset=319, tilemap=66, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=317, tilemap=66, tilemapOfsX=144, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=320, tilemap=66, tilemapOfsX=160, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=318, tilemap=66, tilemapOfsX=176, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=319, tilemap=66, tilemapOfsX=192, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=317, tilemap=66, tilemapOfsX=208, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=320, tilemap=66, tilemapOfsX=224, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=318, tilemap=66, tilemapOfsX=240, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=319, tilemap=66, tilemapOfsX=0, tilemapOfsY=32, z=0},
		{layer=1, sheetOffset=317, tilemap=66, tilemapOfsX=16, tilemapOfsY=32, z=0},
		{layer=2, sheetOffset=320, tilemap=66, tilemapOfsX=32, tilemapOfsY=32, z=1},
		{layer=1, sheetOffset=318, tilemap=66, tilemapOfsX=48, tilemapOfsY=32, z=1}
	},
	{
		{layer=2, sheetOffset=319, tilemap=66, tilemapOfsX=64, tilemapOfsY=32, z=0},
		{layer=1, sheetOffset=317, tilemap=66, tilemapOfsX=80, tilemapOfsY=32, z=0},
		{layer=2, sheetOffset=320, tilemap=66, tilemapOfsX=96, tilemapOfsY=32, z=1},
		{layer=1, sheetOffset=318, tilemap=66, tilemapOfsX=112, tilemapOfsY=32, z=1}
	},
	{
		{layer=2, sheetOffset=319, tilemap=66, tilemapOfsX=128, tilemapOfsY=32, z=0},
		{layer=1, sheetOffset=317, tilemap=66, tilemapOfsX=144, tilemapOfsY=32, z=0},
		{layer=2, sheetOffset=320, tilemap=66, tilemapOfsX=160, tilemapOfsY=32, z=1},
		{layer=1, sheetOffset=318, tilemap=66, tilemapOfsX=176, tilemapOfsY=32, z=1}
	},
	{
		{layer=2, sheetOffset=319, tilemap=66, tilemapOfsX=192, tilemapOfsY=32, z=0},
		{layer=1, sheetOffset=317, tilemap=66, tilemapOfsX=208, tilemapOfsY=32, z=0},
		{layer=2, sheetOffset=320, tilemap=66, tilemapOfsX=224, tilemapOfsY=32, z=1},
		{layer=1, sheetOffset=318, tilemap=66, tilemapOfsX=240, tilemapOfsY=32, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=3, tilemapOfsX=0, tilemapOfsY=112, z=0},
		{layer=1, sheetOffset=21, tilemap=3, tilemapOfsX=16, tilemapOfsY=112, z=0},
		{layer=2, sheetOffset=24, tilemap=3, tilemapOfsX=32, tilemapOfsY=112, z=1},
		{layer=1, sheetOffset=22, tilemap=3, tilemapOfsX=48, tilemapOfsY=112, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=3, tilemapOfsX=64, tilemapOfsY=112, z=0},
		{layer=1, sheetOffset=21, tilemap=3, tilemapOfsX=80, tilemapOfsY=112, z=0},
		{layer=2, sheetOffset=24, tilemap=3, tilemapOfsX=96, tilemapOfsY=112, z=1},
		{layer=1, sheetOffset=22, tilemap=3, tilemapOfsX=112, tilemapOfsY=112, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=3, tilemapOfsX=128, tilemapOfsY=112, z=0},
		{layer=1, sheetOffset=21, tilemap=3, tilemapOfsX=144, tilemapOfsY=112, z=0},
		{layer=2, sheetOffset=24, tilemap=3, tilemapOfsX=160, tilemapOfsY=112, z=1},
		{layer=1, sheetOffset=22, tilemap=3, tilemapOfsX=176, tilemapOfsY=112, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=3, tilemapOfsX=192, tilemapOfsY=112, z=0},
		{layer=1, sheetOffset=21, tilemap=3, tilemapOfsX=208, tilemapOfsY=112, z=0},
		{layer=2, sheetOffset=24, tilemap=3, tilemapOfsX=224, tilemapOfsY=112, z=1},
		{layer=1, sheetOffset=22, tilemap=3, tilemapOfsX=240, tilemapOfsY=112, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=3, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=3, tilemapOfsX=16, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=3, tilemapOfsX=32, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=22, tilemap=3, tilemapOfsX=48, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=3, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=3, tilemapOfsX=80, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=3, tilemapOfsX=96, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=22, tilemap=3, tilemapOfsX=112, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=97, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=113, tilemap=97, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=114, tilemap=97, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=114, tilemap=97, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=323, tilemap=100, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=321, tilemap=100, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=324, tilemap=100, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=322, tilemap=100, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=327, tilemap=99, tilemapOfsX=192, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=325, tilemap=99, tilemapOfsX=224, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=328, tilemap=99, tilemapOfsX=0, tilemapOfsY=32, z=1},
		{layer=1, sheetOffset=326, tilemap=99, tilemapOfsX=32, tilemapOfsY=32, z=1}
	},
	{
		{layer=2, sheetOffset=87, tilemap=99, tilemapOfsX=64, tilemapOfsY=32, z=0},
		{layer=1, sheetOffset=85, tilemap=99, tilemapOfsX=96, tilemapOfsY=32, z=0},
		{layer=2, sheetOffset=88, tilemap=99, tilemapOfsX=128, tilemapOfsY=32, z=1},
		{layer=1, sheetOffset=86, tilemap=99, tilemapOfsX=160, tilemapOfsY=32, z=1}
	},
	{
		{layer=2, sheetOffset=113, tilemap=100, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=113, tilemap=100, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=114, tilemap=100, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=114, tilemap=100, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=331, tilemap=98, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=329, tilemap=98, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=332, tilemap=98, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=330, tilemap=98, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=209, tilemap=99, tilemapOfsX=192, tilemapOfsY=32, z=0},
		{layer=1, sheetOffset=207, tilemap=99, tilemapOfsX=224, tilemapOfsY=32, z=0},
		{layer=2, sheetOffset=210, tilemap=99, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=208, tilemap=99, tilemapOfsX=32, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=100, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=21, tilemap=100, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=24, tilemap=100, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=22, tilemap=100, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=23, tilemap=100, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=21, tilemap=100, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=24, tilemap=100, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=22, tilemap=100, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=331, tilemap=101, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=332, tilemap=101, tilemapOfsX=128, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=105, tilemap=102, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=105, tilemap=102, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=106, tilemap=102, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=106, tilemap=102, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=333, tilemap=101, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=47, tilemap=101, tilemapOfsX=128, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=334, tilemap=101, tilemapOfsX=0, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=48, tilemap=101, tilemapOfsX=128, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=333, tilemap=101, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=47, tilemap=101, tilemapOfsX=128, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=334, tilemap=103, tilemapOfsX=0, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=48, tilemap=103, tilemapOfsX=128, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=335, tilemap=103, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=43, tilemap=103, tilemapOfsX=128, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=336, tilemap=103, tilemapOfsX=0, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=44, tilemap=103, tilemapOfsX=128, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=335, tilemap=103, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=43, tilemap=103, tilemapOfsX=128, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=336, tilemap=104, tilemapOfsX=0, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=44, tilemap=104, tilemapOfsX=128, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=333, tilemap=104, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=47, tilemap=104, tilemapOfsX=128, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=334, tilemap=104, tilemapOfsX=0, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=48, tilemap=104, tilemapOfsX=128, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=333, tilemap=104, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=47, tilemap=104, tilemapOfsX=128, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=334, tilemap=105, tilemapOfsX=0, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=48, tilemap=105, tilemapOfsX=128, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=333, tilemap=105, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=47, tilemap=105, tilemapOfsX=128, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=334, tilemap=105, tilemapOfsX=0, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=48, tilemap=105, tilemapOfsX=128, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=339, tilemap=66, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=337, tilemap=66, tilemapOfsX=16, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=340, tilemap=66, tilemapOfsX=32, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=338, tilemap=66, tilemapOfsX=48, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=341, tilemap=99, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=341, tilemap=99, tilemapOfsX=96, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=342, tilemap=99, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=342, tilemap=99, tilemapOfsX=160, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=345, tilemap=66, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=343, tilemap=66, tilemapOfsX=80, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=346, tilemap=66, tilemapOfsX=96, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=344, tilemap=66, tilemapOfsX=112, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=349, tilemap=65, tilemapOfsX=128, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=347, tilemap=65, tilemapOfsX=160, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=350, tilemap=65, tilemapOfsX=192, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=348, tilemap=65, tilemapOfsX=224, tilemapOfsY=64, z=1}
	},
	{
		{layer=1, sheetOffset=329, tilemap=105, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=330, tilemap=105, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=331, tilemap=106, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=329, tilemap=106, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=332, tilemap=106, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=330, tilemap=106, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=353, tilemap=66, tilemapOfsX=128, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=351, tilemap=66, tilemapOfsX=144, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=354, tilemap=66, tilemapOfsX=160, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=352, tilemap=66, tilemapOfsX=176, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=175, tilemap=3, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=173, tilemap=3, tilemapOfsX=144, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=176, tilemap=3, tilemapOfsX=160, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=174, tilemap=3, tilemapOfsX=176, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=91, tilemap=106, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=89, tilemap=106, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=92, tilemap=106, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=90, tilemap=106, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=355, tilemap=3, tilemapOfsX=192, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=355, tilemap=3, tilemapOfsX=208, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=356, tilemap=3, tilemapOfsX=224, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=356, tilemap=3, tilemapOfsX=240, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=357, tilemap=66, tilemapOfsX=192, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=357, tilemap=66, tilemapOfsX=208, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=358, tilemap=66, tilemapOfsX=224, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=358, tilemap=66, tilemapOfsX=240, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=355, tilemap=3, tilemapOfsX=0, tilemapOfsY=144, z=0},
		{layer=1, sheetOffset=355, tilemap=3, tilemapOfsX=16, tilemapOfsY=144, z=0},
		{layer=2, sheetOffset=356, tilemap=3, tilemapOfsX=32, tilemapOfsY=144, z=1},
		{layer=1, sheetOffset=356, tilemap=3, tilemapOfsX=48, tilemapOfsY=144, z=1}
	},
	{
		{layer=2, sheetOffset=333, tilemap=102, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=47, tilemap=102, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=334, tilemap=102, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=48, tilemap=102, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=333, tilemap=102, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=47, tilemap=102, tilemapOfsX=64, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=334, tilemap=102, tilemapOfsX=128, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=48, tilemap=102, tilemapOfsX=192, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=355, tilemap=3, tilemapOfsX=64, tilemapOfsY=144, z=0},
		{layer=1, sheetOffset=355, tilemap=3, tilemapOfsX=80, tilemapOfsY=144, z=0},
		{layer=2, sheetOffset=356, tilemap=3, tilemapOfsX=96, tilemapOfsY=144, z=1},
		{layer=1, sheetOffset=356, tilemap=3, tilemapOfsX=112, tilemapOfsY=144, z=1}
	},
	{
		{layer=2, sheetOffset=359, tilemap=99, tilemapOfsX=192, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=275, tilemap=99, tilemapOfsX=224, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=360, tilemap=99, tilemapOfsX=0, tilemapOfsY=96, z=1},
		{layer=1, sheetOffset=276, tilemap=99, tilemapOfsX=32, tilemapOfsY=96, z=1}
	},
	{
		{layer=2, sheetOffset=45, tilemap=99, tilemapOfsX=64, tilemapOfsY=96, z=0},
		{layer=1, sheetOffset=43, tilemap=99, tilemapOfsX=96, tilemapOfsY=96, z=0},
		{layer=2, sheetOffset=46, tilemap=99, tilemapOfsX=128, tilemapOfsY=96, z=1},
		{layer=1, sheetOffset=44, tilemap=99, tilemapOfsX=160, tilemapOfsY=96, z=1}
	},
	{
		{layer=2, sheetOffset=75, tilemap=102, tilemapOfsX=0, tilemapOfsY=192, z=0},
		{layer=1, sheetOffset=73, tilemap=102, tilemapOfsX=64, tilemapOfsY=192, z=0},
		{layer=2, sheetOffset=76, tilemap=102, tilemapOfsX=128, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=74, tilemap=102, tilemapOfsX=192, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=135, tilemap=65, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=133, tilemap=65, tilemapOfsX=32, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=136, tilemap=65, tilemapOfsX=64, tilemapOfsY=128, z=1},
		{layer=1, sheetOffset=134, tilemap=65, tilemapOfsX=96, tilemapOfsY=128, z=1}
	},
	{
		{layer=2, sheetOffset=75, tilemap=107, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=73, tilemap=107, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=76, tilemap=107, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=74, tilemap=107, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=253, tilemap=3, tilemapOfsX=128, tilemapOfsY=144, z=0},
		{layer=1, sheetOffset=251, tilemap=3, tilemapOfsX=144, tilemapOfsY=144, z=0},
		{layer=2, sheetOffset=254, tilemap=3, tilemapOfsX=160, tilemapOfsY=144, z=1},
		{layer=1, sheetOffset=252, tilemap=3, tilemapOfsX=176, tilemapOfsY=144, z=1}
	},
	{
		{layer=2, sheetOffset=253, tilemap=107, tilemapOfsX=0, tilemapOfsY=64, z=0},
		{layer=1, sheetOffset=251, tilemap=107, tilemapOfsX=64, tilemapOfsY=64, z=0},
		{layer=2, sheetOffset=254, tilemap=107, tilemapOfsX=128, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=252, tilemap=107, tilemapOfsX=192, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=363, tilemap=108, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=361, tilemap=108, tilemapOfsX=128, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=364, tilemap=108, tilemapOfsX=0, tilemapOfsY=64, z=1},
		{layer=1, sheetOffset=362, tilemap=108, tilemapOfsX=128, tilemapOfsY=64, z=1}
	},
	{
		{layer=2, sheetOffset=233, tilemap=108, tilemapOfsX=0, tilemapOfsY=128, z=0},
		{layer=1, sheetOffset=231, tilemap=108, tilemapOfsX=128, tilemapOfsY=128, z=0},
		{layer=2, sheetOffset=234, tilemap=108, tilemapOfsX=0, tilemapOfsY=192, z=1},
		{layer=1, sheetOffset=232, tilemap=108, tilemapOfsX=128, tilemapOfsY=192, z=1}
	},
	{
		{layer=2, sheetOffset=67, tilemap=109, tilemapOfsX=0, tilemapOfsY=0, z=0},
		{layer=1, sheetOffset=65, tilemap=109, tilemapOfsX=64, tilemapOfsY=0, z=0},
		{layer=2, sheetOffset=68, tilemap=109, tilemapOfsX=128, tilemapOfsY=0, z=1},
		{layer=1, sheetOffset=66, tilemap=109, tilemapOfsX=192, tilemapOfsY=0, z=1}
	},
	{
		{layer=2, sheetOffset=99, tilemap=66, tilemapOfsX=0, tilemapOfsY=96, z=0},
		{layer=1, sheetOffset=97, tilemap=66, tilemapOfsX=16, tilemapOfsY=96, z=0},
		{layer=2, sheetOffset=100, tilemap=66, tilemapOfsX=32, tilemapOfsY=96, z=1},
		{layer=1, sheetOffset=98, tilemap=66, tilemapOfsX=48, tilemapOfsY=96, z=1}
	}
}