-- idk how i'm naming these
-- technically BattleAnimEffect is an animation
-- and BattleAnim is a collection of 3 animations + their palettes

local class = require 'ext.class'
local range = require 'ext.range'
local sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName
local paletteBlobIndexForName = require 'blobs'.paletteBlobIndexForName
local dataBlobIndexForName = require 'blobs'.dataBlobIndexForName
local battleAnimEnv = require 'ff6.battleanim-env'
local battleAnim = require 'ff6.battleanim'

local battleAnimPalBaseIndex = paletteBlobIndexForName!['Battle Animations #1']

local battleAnimEffectSheetBaseIndex = sheetBlobIndexForName!.BattleAnimEffect0

-- still used just for extracting width, height, #frames (could be saved in battleAnimEffectFrameInfo...)
local battleAnimEffectSize = 6
local numBattleAnimEffects = 0x28a
local battleAnimEffectBlobAddr = blobaddr('data', dataBlobIndexForName.battleAnimEffects)	-- 6[0x28a]
assert.eq(battleAnimEffectSize * numBattleAnimEffects, blobsize('data', dataBlobIndexForName.battleAnimEffects), 'battleAnimEffectBlobSize')


--[[
sheetOfs = offset from BattleAnimEffect0 sheet (#494 last i checked)
shx, shy = location in the sheet, in 8x8 tiles
shw, shh = size in the sheet, in 8x8 tiles
scx, scy = offset to draw on-screen, in 8x8 tiles

cols:
effect# frame# sheetOfs shx shy shw shh flip
 ... then again effect# frame# xmin ymin xmax ymax (min/max in pixels ... need to round min to 8x8 tile-aligned)
--]]
--242	0	0	0	0	0	0	0	-- empty frame
--475	0	102	16	28	8	4	0
-- i bet parsing this will go so slow i'll turn it into a binary blob...
local battleAnimEffectFrameInfo = {
	{
		{atlasOfs=149, flip=0, scx=32, scy=8, shx=23, shy=29, sx=3, sy=3},
		{atlasOfs=156, flip=0, scx=24, scy=8, shx=18, shy=22, sx=4, sy=4},
		{atlasOfs=155, flip=0, scx=16, scy=8, shx=0, shy=24, sx=5, sy=5},
		{atlasOfs=155, flip=0, scx=8, scy=16, shx=0, shy=24, sx=5, sy=5},
		{atlasOfs=156, flip=0, scx=8, scy=24, shx=18, shy=22, sx=4, sy=4},
		{atlasOfs=149, flip=0, scx=8, scy=32, shx=23, shy=29, sx=3, sy=3},
		{atlasOfs=148, flip=0, scx=8, scy=40, shx=30, shy=10, sx=2, sy=2},
		[0]={atlasOfs=148, flip=0, scx=40, scy=8, shx=30, shy=10, sx=2, sy=2}
	},
	{
		{atlasOfs=135, flip=2, scx=16, scy=0, shx=28, shy=22, sx=4, sy=6},
		{atlasOfs=136, flip=0, scx=16, scy=0, shx=28, shy=6, sx=4, sy=6},
		{atlasOfs=148, flip=0, scx=32, scy=32, shx=30, shy=14, sx=2, sy=2},
		{atlasOfs=104, flip=0, scx=40, scy=32, shx=31, shy=8, sx=1, sy=1},
		[0]={atlasOfs=148, flip=0, scx=32, scy=0, shx=30, shy=16, sx=2, sy=2}
	},
	{
		{atlasOfs=148, flip=2, scx=32, scy=0, shx=30, shy=14, sx=2, sy=2},
		{atlasOfs=138, flip=0, scx=16, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=135, flip=0, scx=16, scy=0, shx=28, shy=22, sx=4, sy=6},
		{atlasOfs=156, flip=0, scx=24, scy=0, shx=12, shy=18, sx=3, sy=6},
		{atlasOfs=146, flip=0, scx=24, scy=0, shx=29, shy=24, sx=3, sy=6},
		[0]={atlasOfs=104, flip=2, scx=40, scy=8, shx=31, shy=8, sx=1, sy=1}
	},
	{
		{atlasOfs=134, flip=0, scx=16, scy=0, shx=28, shy=23, sx=4, sy=6},
		{atlasOfs=143, flip=0, scx=16, scy=0, shx=14, shy=26, sx=4, sy=6},
		{atlasOfs=144, flip=0, scx=16, scy=0, shx=28, shy=24, sx=4, sy=6},
		[0]={atlasOfs=155, flip=0, scx=24, scy=0, shx=0, shy=29, sx=3, sy=3}
	},
	{
		{atlasOfs=100, flip=0, scx=32, scy=24, shx=16, shy=31, sx=4, sy=1},
		{atlasOfs=64, flip=0, scx=24, scy=24, shx=16, shy=31, sx=5, sy=1},
		{atlasOfs=32, flip=0, scx=16, scy=24, shx=12, shy=31, sx=6, sy=1},
		{atlasOfs=57, flip=1, scx=8, scy=24, shx=0, shy=31, sx=7, sy=1},
		{atlasOfs=51, flip=0, scx=0, scy=24, shx=24, shy=31, sx=8, sy=1},
		{atlasOfs=57, flip=0, scx=0, scy=24, shx=0, shy=31, sx=7, sy=1},
		{atlasOfs=32, flip=0, scx=0, scy=24, shx=12, shy=31, sx=6, sy=1},
		{atlasOfs=64, flip=1, scx=0, scy=24, shx=16, shy=31, sx=5, sy=1},
		{atlasOfs=100, flip=0, scx=0, scy=24, shx=16, shy=31, sx=4, sy=1},
		{atlasOfs=104, flip=0, scx=0, scy=24, shx=0, shy=31, sx=3, sy=1},
		[0]={atlasOfs=104, flip=0, scx=40, scy=24, shx=0, shy=31, sx=3, sy=1}
	},
	{
		{atlasOfs=148, flip=0, scx=32, scy=0, shx=30, shy=8, sx=2, sy=2},
		{atlasOfs=69, flip=0, scx=32, scy=0, shx=30, shy=29, sx=2, sy=3},
		{atlasOfs=91, flip=0, scx=32, scy=0, shx=30, shy=20, sx=2, sy=7},
		{atlasOfs=74, flip=0, scx=32, scy=0, shx=30, shy=18, sx=2, sy=8},
		{atlasOfs=83, flip=0, scx=32, scy=0, shx=30, shy=20, sx=2, sy=8},
		{atlasOfs=84, flip=0, scx=32, scy=0, shx=30, shy=20, sx=2, sy=8},
		{atlasOfs=110, flip=0, scx=32, scy=40, shx=18, shy=28, sx=2, sy=3},
		{atlasOfs=93, flip=0, scx=40, scy=56, shx=8, shy=31, sx=1, sy=1},
		[0]={atlasOfs=64, flip=0, scx=40, scy=0, shx=25, shy=31, sx=1, sy=1}
	},
	{
		{atlasOfs=92, flip=0, scx=48, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=155, flip=0, scx=40, scy=0, shx=6, shy=29, sx=3, sy=3},
		{atlasOfs=127, flip=0, scx=32, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=155, flip=0, scx=24, scy=0, shx=25, shy=23, sx=5, sy=5},
		{atlasOfs=154, flip=0, scx=16, scy=0, shx=18, shy=12, sx=6, sy=6},
		{atlasOfs=154, flip=0, scx=8, scy=8, shx=18, shy=6, sx=6, sy=6},
		{atlasOfs=154, flip=0, scx=0, scy=16, shx=18, shy=12, sx=6, sy=6},
		{atlasOfs=155, flip=0, scx=0, scy=24, shx=25, shy=23, sx=5, sy=5},
		{atlasOfs=127, flip=0, scx=0, scy=32, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=155, flip=0, scx=0, scy=40, shx=6, shy=29, sx=3, sy=3},
		{atlasOfs=92, flip=0, scx=0, scy=48, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=92, flip=0, scx=0, scy=48, shx=14, shy=30, sx=2, sy=2},
		[0]={atlasOfs=92, flip=3, scx=48, scy=0, shx=14, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=97, flip=0, scx=8, scy=40, shx=14, shy=30, sx=2, sy=2},
		{atlasOfs=124, flip=0, scx=0, scy=32, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=123, flip=0, scx=0, scy=32, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=98, flip=0, scx=40, scy=8, shx=28, shy=30, sx=2, sy=2},
		{atlasOfs=97, flip=0, scx=40, scy=8, shx=14, shy=30, sx=2, sy=2},
		{atlasOfs=124, flip=0, scx=32, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=123, flip=0, scx=32, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=98, flip=0, scx=24, scy=24, shx=28, shy=30, sx=2, sy=2},
		{atlasOfs=97, flip=0, scx=24, scy=24, shx=14, shy=30, sx=2, sy=2},
		{atlasOfs=124, flip=0, scx=16, scy=16, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=123, flip=0, scx=16, scy=16, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=98, flip=0, scx=8, scy=8, shx=28, shy=30, sx=2, sy=2},
		{atlasOfs=97, flip=0, scx=8, scy=8, shx=14, shy=30, sx=2, sy=2},
		{atlasOfs=148, flip=0, scx=0, scy=0, shx=23, shy=7, sx=7, sy=7},
		[0]={atlasOfs=98, flip=0, scx=8, scy=40, shx=28, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=130, flip=0, scx=0, scy=32, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=130, flip=0, scx=0, scy=32, shx=20, shy=28, sx=4, sy=4},
		{atlasOfs=111, flip=0, scx=0, scy=32, shx=0, shy=28, sx=6, sy=4},
		{atlasOfs=156, flip=0, scx=16, scy=16, shx=8, shy=18, sx=4, sy=6},
		{atlasOfs=105, flip=0, scx=32, scy=16, shx=30, shy=12, sx=2, sy=4},
		{atlasOfs=156, flip=0, scx=16, scy=0, shx=4, shy=18, sx=4, sy=6},
		{atlasOfs=128, flip=0, scx=16, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=97, flip=0, scx=16, scy=0, shx=30, shy=20, sx=2, sy=6},
		{atlasOfs=98, flip=0, scx=16, scy=0, shx=24, shy=26, sx=2, sy=6},
		{atlasOfs=92, flip=0, scx=16, scy=32, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=92, flip=0, scx=16, scy=32, shx=12, shy=30, sx=2, sy=2},
		[0]={atlasOfs=98, flip=2, scx=0, scy=32, shx=26, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=28, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=28, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=28, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=28, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=28, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=105, flip=0, scx=0, scy=0, shx=26, shy=16, sx=2, sy=2},
		{atlasOfs=64, flip=0, scx=0, scy=0, shx=6, shy=31, sx=4, sy=1},
		{atlasOfs=105, flip=1, scx=16, scy=0, shx=26, shy=16, sx=2, sy=2},
		{atlasOfs=103, flip=1, scx=16, scy=0, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=64, flip=2, scx=0, scy=8, shx=6, shy=31, sx=4, sy=1},
		[0]={atlasOfs=103, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=105, flip=0, scx=32, scy=16, shx=0, shy=31, sx=2, sy=1},
		{atlasOfs=149, flip=0, scx=16, scy=16, shx=20, shy=29, sx=3, sy=3},
		{atlasOfs=57, flip=0, scx=24, scy=32, shx=13, shy=31, sx=1, sy=1},
		{atlasOfs=104, flip=0, scx=0, scy=40, shx=16, shy=31, sx=2, sy=1},
		{atlasOfs=85, flip=0, scx=0, scy=32, shx=29, shy=30, sx=1, sy=2},
		[0]={atlasOfs=148, flip=0, scx=0, scy=32, shx=30, shy=6, sx=2, sy=2}
	},
	{
		{atlasOfs=105, flip=0, scx=32, scy=16, shx=0, shy=31, sx=2, sy=1},
		{atlasOfs=149, flip=0, scx=16, scy=16, shx=20, shy=29, sx=3, sy=3},
		{atlasOfs=57, flip=0, scx=24, scy=32, shx=13, shy=31, sx=1, sy=1},
		{atlasOfs=104, flip=0, scx=0, scy=40, shx=16, shy=31, sx=2, sy=1},
		{atlasOfs=85, flip=0, scx=0, scy=32, shx=29, shy=30, sx=1, sy=2},
		[0]={atlasOfs=148, flip=0, scx=0, scy=32, shx=30, shy=18, sx=2, sy=2}
	},
	{
		{atlasOfs=143, flip=0, scx=0, scy=0, shx=12, shy=30, sx=2, sy=2},
		{atlasOfs=141, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2},
		{atlasOfs=140, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=142, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2},
		{atlasOfs=143, flip=0, scx=0, scy=0, shx=12, shy=28, sx=2, sy=2},
		{atlasOfs=142, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=143, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2},
		[0]={atlasOfs=148, flip=0, scx=0, scy=0, shx=30, shy=4, sx=2, sy=2}
	},
	{
		{atlasOfs=105, flip=0, scx=32, scy=16, shx=0, shy=31, sx=2, sy=1},
		{atlasOfs=113, flip=0, scx=16, scy=16, shx=19, shy=29, sx=3, sy=3},
		{atlasOfs=104, flip=0, scx=24, scy=32, shx=31, shy=11, sx=1, sy=1},
		{atlasOfs=105, flip=0, scx=0, scy=40, shx=10, shy=31, sx=2, sy=1},
		{atlasOfs=104, flip=0, scx=0, scy=40, shx=31, shy=9, sx=1, sy=1},
		[0]={atlasOfs=140, flip=0, scx=0, scy=32, shx=28, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=105, flip=0, scx=32, scy=16, shx=0, shy=31, sx=2, sy=1},
		{atlasOfs=113, flip=0, scx=16, scy=16, shx=19, shy=29, sx=3, sy=3},
		{atlasOfs=104, flip=0, scx=24, scy=32, shx=31, shy=11, sx=1, sy=1},
		{atlasOfs=105, flip=0, scx=0, scy=40, shx=6, shy=31, sx=2, sy=1},
		{atlasOfs=105, flip=0, scx=0, scy=40, shx=8, shy=31, sx=2, sy=1},
		[0]={atlasOfs=141, flip=0, scx=0, scy=32, shx=30, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=105, flip=0, scx=32, scy=16, shx=0, shy=31, sx=2, sy=1},
		{atlasOfs=113, flip=0, scx=16, scy=16, shx=19, shy=29, sx=3, sy=3},
		{atlasOfs=104, flip=0, scx=24, scy=32, shx=31, shy=11, sx=1, sy=1},
		[0]={atlasOfs=103, flip=0, scx=0, scy=32, shx=24, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=124, flip=0, scx=16, scy=16, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=91, flip=2, scx=16, scy=32, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=140, flip=0, scx=16, scy=32, shx=24, shy=30, sx=2, sy=2},
		[0]={atlasOfs=92, flip=0, scx=0, scy=32, shx=24, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=124, flip=0, scx=16, scy=16, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=91, flip=2, scx=16, scy=32, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=140, flip=0, scx=16, scy=32, shx=24, shy=30, sx=2, sy=2},
		[0]={atlasOfs=140, flip=0, scx=0, scy=32, shx=26, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=35, flip=0, scx=0, scy=32, shx=24, shy=30, sx=6, sy=2},
		{atlasOfs=46, flip=0, scx=0, scy=32, shx=26, shy=30, sx=4, sy=2},
		{atlasOfs=60, flip=1, scx=16, scy=32, shx=8, shy=30, sx=4, sy=2},
		[0]={atlasOfs=60, flip=0, scx=0, scy=32, shx=8, shy=30, sx=4, sy=2}
	},
	{
		{atlasOfs=35, flip=0, scx=0, scy=32, shx=24, shy=30, sx=6, sy=2},
		{atlasOfs=46, flip=0, scx=0, scy=32, shx=26, shy=30, sx=4, sy=2},
		{atlasOfs=62, flip=0, scx=16, scy=32, shx=8, shy=30, sx=4, sy=2},
		[0]={atlasOfs=62, flip=0, scx=0, scy=32, shx=4, shy=30, sx=4, sy=2}
	},
	{
		{atlasOfs=124, flip=0, scx=16, scy=16, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=91, flip=2, scx=16, scy=32, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=140, flip=0, scx=16, scy=32, shx=24, shy=30, sx=2, sy=2},
		[0]={atlasOfs=56, flip=0, scx=0, scy=32, shx=8, shy=28, sx=4, sy=2}
	},
	{
		{atlasOfs=124, flip=0, scx=16, scy=16, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=91, flip=2, scx=16, scy=32, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=140, flip=0, scx=16, scy=32, shx=24, shy=30, sx=2, sy=2},
		[0]={atlasOfs=143, flip=0, scx=0, scy=32, shx=30, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=124, flip=0, scx=16, scy=16, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=91, flip=2, scx=16, scy=32, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=140, flip=0, scx=16, scy=32, shx=24, shy=30, sx=2, sy=2},
		[0]={atlasOfs=146, flip=0, scx=0, scy=32, shx=30, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=35, flip=0, scx=0, scy=32, shx=24, shy=30, sx=6, sy=2},
		{atlasOfs=46, flip=0, scx=0, scy=32, shx=26, shy=30, sx=4, sy=2},
		{atlasOfs=89, flip=0, scx=24, scy=16, shx=29, shy=14, sx=3, sy=4},
		[0]={atlasOfs=57, flip=0, scx=0, scy=24, shx=28, shy=29, sx=4, sy=3}
	},
	{
		{atlasOfs=35, flip=0, scx=0, scy=32, shx=24, shy=30, sx=6, sy=2},
		{atlasOfs=46, flip=0, scx=0, scy=32, shx=26, shy=30, sx=4, sy=2},
		{atlasOfs=111, flip=1, scx=24, scy=16, shx=6, shy=28, sx=3, sy=4},
		[0]={atlasOfs=111, flip=0, scx=0, scy=16, shx=6, shy=28, sx=3, sy=4}
	},
	{
		{atlasOfs=35, flip=0, scx=0, scy=32, shx=24, shy=30, sx=6, sy=2},
		{atlasOfs=46, flip=0, scx=0, scy=32, shx=26, shy=30, sx=4, sy=2},
		{atlasOfs=113, flip=0, scx=24, scy=16, shx=12, shy=28, sx=3, sy=4},
		[0]={atlasOfs=113, flip=1, scx=0, scy=16, shx=12, shy=28, sx=3, sy=4}
	},
	{
		{atlasOfs=124, flip=0, scx=16, scy=16, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=91, flip=2, scx=16, scy=32, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=53, flip=0, scx=16, scy=32, shx=25, shy=30, sx=4, sy=2},
		[0]={atlasOfs=53, flip=0, scx=0, scy=32, shx=8, shy=30, sx=4, sy=2}
	},
	{
		{atlasOfs=65, flip=2, scx=32, scy=40, shx=24, shy=30, sx=2, sy=1},
		{atlasOfs=47, flip=0, scx=16, scy=32, shx=28, shy=30, sx=4, sy=2},
		{atlasOfs=140, flip=2, scx=16, scy=16, shx=24, shy=30, sx=2, sy=2},
		[0]={atlasOfs=148, flip=0, scx=32, scy=32, shx=30, shy=0, sx=2, sy=2}
	},
	{
		{atlasOfs=65, flip=0, scx=32, scy=16, shx=24, shy=30, sx=2, sy=1},
		{atlasOfs=139, flip=0, scx=16, scy=16, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=140, flip=0, scx=16, scy=32, shx=24, shy=30, sx=2, sy=2},
		[0]={atlasOfs=128, flip=0, scx=32, scy=0, shx=30, shy=12, sx=2, sy=3}
	},
	{
		{atlasOfs=124, flip=0, scx=16, scy=16, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=91, flip=2, scx=16, scy=32, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=140, flip=0, scx=16, scy=32, shx=24, shy=30, sx=2, sy=2},
		[0]={atlasOfs=146, flip=0, scx=0, scy=32, shx=28, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=69, flip=0, scx=8, scy=0, shx=31, shy=18, sx=1, sy=1}
	},
	{
		{atlasOfs=144, flip=0, scx=0, scy=0, shx=28, shy=30, sx=2, sy=2},
		{atlasOfs=144, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2},
		[0]={atlasOfs=69, flip=0, scx=8, scy=0, shx=31, shy=18, sx=1, sy=1}
	},
	{
		{atlasOfs=124, flip=0, scx=16, scy=16, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=91, flip=2, scx=16, scy=32, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=140, flip=0, scx=16, scy=32, shx=24, shy=30, sx=2, sy=2},
		[0]={atlasOfs=145, flip=0, scx=0, scy=32, shx=23, shy=29, sx=2, sy=2}
	},
	{
		{atlasOfs=124, flip=0, scx=16, scy=16, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=91, flip=2, scx=16, scy=32, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=140, flip=0, scx=16, scy=32, shx=24, shy=30, sx=2, sy=2},
		[0]={atlasOfs=148, flip=0, scx=0, scy=32, shx=30, shy=2, sx=2, sy=2}
	},
	{
		{atlasOfs=52, flip=0, scx=16, scy=32, shx=24, shy=30, sx=4, sy=2},
		{atlasOfs=56, flip=0, scx=16, scy=32, shx=4, shy=28, sx=4, sy=2},
		{atlasOfs=68, flip=0, scx=24, scy=32, shx=24, shy=30, sx=3, sy=2},
		[0]={atlasOfs=50, flip=0, scx=16, scy=32, shx=28, shy=30, sx=4, sy=2}
	},
	{
		{atlasOfs=124, flip=0, scx=16, scy=16, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=91, flip=2, scx=16, scy=32, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=140, flip=0, scx=16, scy=32, shx=24, shy=30, sx=2, sy=2},
		[0]={atlasOfs=149, flip=0, scx=0, scy=32, shx=30, shy=15, sx=2, sy=2}
	},
	{
		{atlasOfs=124, flip=0, scx=16, scy=16, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=91, flip=2, scx=16, scy=32, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=140, flip=0, scx=16, scy=32, shx=24, shy=30, sx=2, sy=2},
		[0]={atlasOfs=150, flip=0, scx=0, scy=32, shx=4, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=124, flip=0, scx=16, scy=16, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=91, flip=2, scx=16, scy=32, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=140, flip=0, scx=16, scy=32, shx=24, shy=30, sx=2, sy=2},
		[0]={atlasOfs=150, flip=0, scx=0, scy=32, shx=2, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=124, flip=0, scx=16, scy=16, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=91, flip=2, scx=16, scy=32, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=140, flip=0, scx=16, scy=32, shx=24, shy=30, sx=2, sy=2},
		[0]={atlasOfs=150, flip=0, scx=0, scy=32, shx=30, shy=20, sx=2, sy=2}
	},
	{
		{atlasOfs=41, flip=0, scx=0, scy=32, shx=0, shy=30, sx=6, sy=2},
		[0]={atlasOfs=60, flip=0, scx=16, scy=32, shx=4, shy=30, sx=4, sy=2}
	},
	{
		{atlasOfs=40, flip=0, scx=0, scy=32, shx=12, shy=30, sx=6, sy=2},
		[0]={atlasOfs=62, flip=0, scx=16, scy=32, shx=0, shy=30, sx=4, sy=2}
	},
	{
		{atlasOfs=105, flip=0, scx=32, scy=16, shx=0, shy=31, sx=2, sy=1},
		{atlasOfs=149, flip=0, scx=16, scy=16, shx=20, shy=29, sx=3, sy=3},
		{atlasOfs=57, flip=0, scx=24, scy=32, shx=13, shy=31, sx=1, sy=1},
		{atlasOfs=102, flip=0, scx=0, scy=32, shx=31, shy=5, sx=1, sy=2},
		[0]={atlasOfs=150, flip=0, scx=0, scy=32, shx=16, shy=22, sx=2, sy=2}
	},
	{
		{atlasOfs=105, flip=0, scx=32, scy=16, shx=0, shy=31, sx=2, sy=1},
		{atlasOfs=113, flip=0, scx=16, scy=16, shx=19, shy=29, sx=3, sy=3},
		{atlasOfs=104, flip=0, scx=24, scy=32, shx=31, shy=11, sx=1, sy=1},
		{atlasOfs=150, flip=0, scx=0, scy=32, shx=30, shy=22, sx=2, sy=2},
		[0]={atlasOfs=150, flip=0, scx=0, scy=32, shx=30, shy=24, sx=2, sy=2}
	},
	{
		{atlasOfs=105, flip=0, scx=32, scy=16, shx=0, shy=31, sx=2, sy=1},
		{atlasOfs=149, flip=0, scx=16, scy=16, shx=20, shy=29, sx=3, sy=3},
		{atlasOfs=57, flip=0, scx=24, scy=32, shx=13, shy=31, sx=1, sy=1},
		[0]={atlasOfs=150, flip=0, scx=0, scy=32, shx=30, shy=26, sx=2, sy=2}
	},
	{
		{atlasOfs=105, flip=0, scx=32, scy=16, shx=0, shy=31, sx=2, sy=1},
		{atlasOfs=123, flip=0, scx=16, scy=16, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=150, flip=0, scx=32, scy=32, shx=6, shy=30, sx=2, sy=2},
		[0]={atlasOfs=150, flip=0, scx=0, scy=32, shx=0, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=105, flip=0, scx=32, scy=16, shx=0, shy=31, sx=2, sy=1},
		{atlasOfs=125, flip=0, scx=16, scy=16, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=150, flip=0, scx=32, scy=32, shx=20, shy=30, sx=2, sy=2},
		[0]={atlasOfs=152, flip=0, scx=0, scy=32, shx=30, shy=6, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=28, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=28, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=124, flip=0, scx=16, scy=16, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=91, flip=2, scx=16, scy=32, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=2, scx=16, scy=32, shx=8, shy=30, sx=2, sy=2},
		[0]={atlasOfs=152, flip=0, scx=0, scy=32, shx=30, shy=10, sx=2, sy=2}
	},
	{
		{atlasOfs=35, flip=0, scx=0, scy=32, shx=24, shy=30, sx=6, sy=2},
		{atlasOfs=46, flip=0, scx=0, scy=32, shx=26, shy=30, sx=4, sy=2},
		{atlasOfs=149, flip=0, scx=24, scy=24, shx=26, shy=29, sx=3, sy=3},
		[0]={atlasOfs=149, flip=1, scx=0, scy=24, shx=26, shy=29, sx=3, sy=3}
	},
	{
		{atlasOfs=157, flip=0, scx=0, scy=8, shx=0, shy=26, sx=3, sy=5},
		{atlasOfs=91, flip=0, scx=0, scy=8, shx=30, shy=27, sx=2, sy=5},
		{atlasOfs=100, flip=0, scx=0, scy=8, shx=30, shy=11, sx=2, sy=5},
		{atlasOfs=91, flip=1, scx=32, scy=8, shx=30, shy=27, sx=2, sy=5},
		{atlasOfs=157, flip=1, scx=24, scy=8, shx=0, shy=26, sx=3, sy=5},
		{atlasOfs=123, flip=1, scx=16, scy=16, shx=16, shy=28, sx=4, sy=4},
		[0]={atlasOfs=123, flip=0, scx=0, scy=16, shx=16, shy=28, sx=4, sy=4}
	},
	{
		[0]={atlasOfs=152, flip=0, scx=0, scy=0, shx=30, shy=8, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=128, flip=0, scx=0, scy=0, shx=30, shy=3, sx=2, sy=3},
		{atlasOfs=128, flip=0, scx=0, scy=8, shx=30, shy=6, sx=2, sy=3},
		{atlasOfs=100, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=4},
		[0]={atlasOfs=100, flip=1, scx=0, scy=0, shx=30, shy=20, sx=2, sy=4}
	},
	{
		{atlasOfs=128, flip=0, scx=0, scy=0, shx=30, shy=3, sx=2, sy=3},
		{atlasOfs=128, flip=0, scx=0, scy=8, shx=30, shy=6, sx=2, sy=3},
		{atlasOfs=100, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=4},
		[0]={atlasOfs=100, flip=1, scx=0, scy=0, shx=30, shy=20, sx=2, sy=4}
	},
	{
		{atlasOfs=57, flip=2, scx=32, scy=8, shx=14, shy=27, sx=4, sy=5},
		{atlasOfs=142, flip=2, scx=16, scy=8, shx=8, shy=27, sx=6, sy=5},
		{atlasOfs=98, flip=0, scx=0, scy=8, shx=0, shy=27, sx=8, sy=5},
		{atlasOfs=142, flip=2, scx=0, scy=8, shx=8, shy=27, sx=6, sy=5},
		{atlasOfs=57, flip=2, scx=0, scy=8, shx=14, shy=27, sx=4, sy=5},
		{atlasOfs=100, flip=2, scx=0, scy=8, shx=30, shy=6, sx=2, sy=5},
		[0]={atlasOfs=100, flip=2, scx=48, scy=8, shx=30, shy=6, sx=2, sy=5}
	},
	{
		{atlasOfs=100, flip=0, scx=32, scy=24, shx=20, shy=31, sx=4, sy=1},
		{atlasOfs=62, flip=0, scx=16, scy=24, shx=22, shy=31, sx=6, sy=1},
		{atlasOfs=51, flip=0, scx=0, scy=24, shx=24, shy=30, sx=8, sy=1},
		{atlasOfs=62, flip=0, scx=0, scy=24, shx=22, shy=31, sx=6, sy=1},
		{atlasOfs=100, flip=0, scx=0, scy=24, shx=20, shy=31, sx=4, sy=1},
		{atlasOfs=110, flip=0, scx=0, scy=24, shx=18, shy=31, sx=2, sy=1},
		[0]={atlasOfs=110, flip=0, scx=48, scy=24, shx=18, shy=31, sx=2, sy=1}
	},
	{
		[0]={atlasOfs=105, flip=0, scx=0, scy=0, shx=30, shy=4, sx=2, sy=4}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=150, flip=0, scx=0, scy=0, shx=24, shy=28, sx=4, sy=4}
	},
	{
		[0]={atlasOfs=25, flip=0, scx=8, scy=16, shx=20, shy=31, sx=1, sy=1}
	},
	{
		[0]={atlasOfs=103, flip=0, scx=0, scy=0, shx=30, shy=16, sx=2, sy=4}
	},
	{
		[0]={atlasOfs=150, flip=0, scx=0, scy=0, shx=22, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=151, flip=0, scx=0, scy=0, shx=30, shy=10, sx=2, sy=2}
	},
	{
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=28, shy=6, sx=2, sy=2},
		[0]={atlasOfs=151, flip=0, scx=0, scy=0, shx=30, shy=8, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=107, flip=0, scx=0, scy=8, shx=24, shy=18, sx=2, sy=1}
	},
	{
		[0]={atlasOfs=131, flip=0, scx=16, scy=24, shx=20, shy=29, sx=4, sy=3}
	},
	{
		[0]={atlasOfs=44, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=41, flip=0, scx=0, scy=0, shx=12, shy=30, sx=4, sy=2},
		[0]={atlasOfs=31, flip=0, scx=0, scy=0, shx=16, shy=30, sx=4, sy=2}
	},
	{
		{atlasOfs=41, flip=0, scx=0, scy=0, shx=12, shy=30, sx=4, sy=2},
		{atlasOfs=127, flip=0, scx=0, scy=8, shx=20, shy=31, sx=2, sy=1},
		{atlasOfs=127, flip=0, scx=0, scy=8, shx=22, shy=31, sx=2, sy=1},
		[0]={atlasOfs=31, flip=0, scx=0, scy=0, shx=16, shy=30, sx=4, sy=2}
	},
	{
		[0]={atlasOfs=141, flip=0, scx=16, scy=16, shx=22, shy=28, sx=4, sy=4}
	},
	{
		[0]={atlasOfs=150, flip=0, scx=0, scy=0, shx=16, shy=20, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=101, flip=0, scx=0, scy=16, shx=23, shy=28, sx=7, sy=4}
	},
	{
		{atlasOfs=105, flip=0, scx=0, scy=0, shx=30, shy=8, sx=2, sy=4},
		{atlasOfs=59, flip=0, scx=0, scy=0, shx=24, shy=30, sx=4, sy=2},
		{atlasOfs=105, flip=3, scx=0, scy=0, shx=30, shy=8, sx=2, sy=4},
		[0]={atlasOfs=59, flip=1, scx=0, scy=0, shx=24, shy=30, sx=4, sy=2}
	},
	{
		[0]={atlasOfs=148, flip=0, scx=0, scy=8, shx=20, shy=29, sx=4, sy=3}
	},
	{
		[0]={atlasOfs=156, flip=0, scx=16, scy=16, shx=4, shy=28, sx=4, sy=4}
	},
	{
		{atlasOfs=154, flip=0, scx=8, scy=8, shx=6, shy=18, sx=6, sy=6},
		{atlasOfs=150, flip=0, scx=24, scy=24, shx=16, shy=18, sx=2, sy=2},
		{atlasOfs=150, flip=0, scx=24, scy=24, shx=30, shy=4, sx=2, sy=2},
		{atlasOfs=149, flip=0, scx=24, scy=24, shx=6, shy=24, sx=2, sy=2},
		{atlasOfs=149, flip=0, scx=24, scy=24, shx=30, shy=23, sx=2, sy=2},
		[0]={atlasOfs=149, flip=0, scx=0, scy=0, shx=30, shy=25, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=123, flip=0, scx=0, scy=0, shx=16, shy=20, sx=8, sy=8}
	},
	{
		[0]={atlasOfs=86, flip=0, scx=0, scy=16, shx=24, shy=28, sx=8, sy=4}
	},
	{
		[0]={atlasOfs=149, flip=0, scx=0, scy=0, shx=30, shy=25, sx=2, sy=2}
	},
	{
		{atlasOfs=81, flip=0, scx=0, scy=0, shx=24, shy=30, sx=3, sy=2},
		[0]={atlasOfs=150, flip=0, scx=16, scy=0, shx=30, shy=0, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=149, flip=0, scx=0, scy=0, shx=30, shy=27, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=69, flip=0, scx=0, scy=8, shx=0, shy=0, sx=31, sy=19}
	},
	{
		{atlasOfs=124, flip=0, scx=16, scy=16, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=91, flip=2, scx=16, scy=32, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=140, flip=0, scx=16, scy=32, shx=24, shy=30, sx=2, sy=2},
		[0]={atlasOfs=150, flip=0, scx=0, scy=32, shx=30, shy=2, sx=2, sy=2}
	},
	{
		{atlasOfs=124, flip=0, scx=16, scy=16, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=91, flip=2, scx=16, scy=32, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=140, flip=0, scx=16, scy=32, shx=24, shy=30, sx=2, sy=2},
		[0]={atlasOfs=149, flip=0, scx=0, scy=32, shx=30, shy=21, sx=2, sy=2}
	},
	{
		{atlasOfs=35, flip=0, scx=0, scy=32, shx=24, shy=30, sx=6, sy=2},
		{atlasOfs=46, flip=0, scx=0, scy=32, shx=26, shy=30, sx=4, sy=2},
		{atlasOfs=140, flip=0, scx=24, scy=16, shx=6, shy=27, sx=3, sy=5},
		[0]={atlasOfs=140, flip=1, scx=0, scy=16, shx=6, shy=27, sx=3, sy=5}
	},
	{
		{atlasOfs=40, flip=0, scx=0, scy=32, shx=6, shy=30, sx=6, sy=2},
		[0]={atlasOfs=66, flip=0, scx=16, scy=32, shx=18, shy=30, sx=4, sy=2}
	},
	{
		[0]={atlasOfs=105, flip=0, scx=0, scy=0, shx=18, shy=31, sx=2, sy=1}
	},
	{
		{atlasOfs=60, flip=0, scx=16, scy=32, shx=0, shy=30, sx=4, sy=2},
		{atlasOfs=60, flip=0, scx=16, scy=32, shx=0, shy=30, sx=4, sy=2},
		{atlasOfs=60, flip=0, scx=16, scy=32, shx=0, shy=30, sx=4, sy=2},
		[0]={atlasOfs=60, flip=0, scx=16, scy=32, shx=0, shy=30, sx=4, sy=2}
	},
	{
		{atlasOfs=41, flip=0, scx=0, scy=32, shx=6, shy=30, sx=6, sy=2},
		[0]={atlasOfs=56, flip=0, scx=16, scy=32, shx=12, shy=28, sx=4, sy=2}
	},
	{
		{atlasOfs=35, flip=0, scx=0, scy=32, shx=24, shy=30, sx=6, sy=2},
		{atlasOfs=46, flip=0, scx=0, scy=32, shx=26, shy=30, sx=4, sy=2},
		{atlasOfs=114, flip=0, scx=24, scy=16, shx=13, shy=28, sx=3, sy=4},
		[0]={atlasOfs=134, flip=0, scx=0, scy=24, shx=28, shy=29, sx=4, sy=3}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=107, flip=0, scx=0, scy=8, shx=24, shy=18, sx=2, sy=1}
	},
	{
		{atlasOfs=105, flip=0, scx=0, scy=0, shx=30, shy=4, sx=2, sy=4},
		{atlasOfs=56, flip=3, scx=0, scy=16, shx=8, shy=28, sx=4, sy=2},
		{atlasOfs=105, flip=3, scx=16, scy=0, shx=30, shy=4, sx=2, sy=4},
		{atlasOfs=56, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=2},
		[0]={atlasOfs=56, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=2}
	},
	{
		{atlasOfs=144, flip=0, scx=0, scy=0, shx=28, shy=30, sx=2, sy=2},
		{atlasOfs=144, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2},
		[0]={atlasOfs=69, flip=0, scx=8, scy=0, shx=31, shy=18, sx=1, sy=1}
	},
	{
		{atlasOfs=149, flip=0, scx=240, scy=8, shx=30, shy=17, sx=2, sy=2},
		{atlasOfs=149, flip=0, scx=240, scy=8, shx=30, shy=19, sx=2, sy=2},
		{atlasOfs=156, flip=0, scx=224, scy=0, shx=12, shy=24, sx=4, sy=4},
		{atlasOfs=109, flip=0, scx=208, scy=0, shx=18, shy=28, sx=6, sy=4},
		{atlasOfs=64, flip=0, scx=176, scy=0, shx=0, shy=27, sx=10, sy=4},
		{atlasOfs=44, flip=0, scx=128, scy=0, shx=0, shy=28, sx=16, sy=4},
		{atlasOfs=54, flip=0, scx=64, scy=0, shx=0, shy=28, sx=24, sy=4},
		{atlasOfs=38, flip=0, scx=0, scy=0, shx=0, shy=28, sx=32, sy=4},
		{atlasOfs=4, flip=0, scx=0, scy=0, shx=0, shy=28, sx=32, sy=4},
		{atlasOfs=63, flip=0, scx=0, scy=8, shx=0, shy=28, sx=32, sy=2},
		{atlasOfs=83, flip=0, scx=0, scy=8, shx=0, shy=30, sx=32, sy=2},
		{atlasOfs=84, flip=0, scx=0, scy=8, shx=0, shy=30, sx=32, sy=2},
		{atlasOfs=74, flip=0, scx=0, scy=8, shx=0, shy=30, sx=32, sy=2},
		[0]={atlasOfs=102, flip=0, scx=248, scy=8, shx=31, shy=9, sx=1, sy=2}
	},
	{
		[0]={atlasOfs=27, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=104, flip=0, scx=8, scy=8, shx=31, shy=16, sx=1, sy=1}
	},
	{
		{atlasOfs=86, flip=1, scx=8, scy=8, shx=29, shy=16, sx=3, sy=3},
		[0]={atlasOfs=86, flip=0, scx=0, scy=8, shx=29, shy=16, sx=3, sy=3}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=42, flip=0, scx=32, scy=0, shx=10, shy=30, sx=4, sy=2},
		{atlasOfs=93, flip=0, scx=32, scy=0, shx=19, shy=29, sx=4, sy=3},
		{atlasOfs=26, flip=0, scx=8, scy=16, shx=16, shy=31, sx=6, sy=1},
		{atlasOfs=93, flip=1, scx=0, scy=0, shx=19, shy=29, sx=4, sy=3},
		{atlasOfs=42, flip=1, scx=0, scy=0, shx=10, shy=30, sx=4, sy=2},
		{atlasOfs=105, flip=0, scx=16, scy=0, shx=4, shy=31, sx=2, sy=1},
		{atlasOfs=108, flip=0, scx=0, scy=0, shx=24, shy=28, sx=6, sy=4},
		{atlasOfs=105, flip=0, scx=32, scy=24, shx=14, shy=31, sx=2, sy=1},
		{atlasOfs=116, flip=0, scx=16, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=93, flip=3, scx=16, scy=0, shx=23, shy=29, sx=4, sy=3},
		{atlasOfs=45, flip=0, scx=16, scy=0, shx=8, shy=30, sx=4, sy=2},
		{atlasOfs=48, flip=3, scx=16, scy=0, shx=24, shy=30, sx=4, sy=2},
		{atlasOfs=68, flip=0, scx=24, scy=0, shx=18, shy=30, sx=3, sy=2},
		{atlasOfs=150, flip=3, scx=32, scy=0, shx=30, shy=6, sx=2, sy=2},
		{atlasOfs=104, flip=0, scx=40, scy=8, shx=31, shy=14, sx=1, sy=1},
		{atlasOfs=105, flip=3, scx=16, scy=0, shx=14, shy=31, sx=2, sy=1},
		{atlasOfs=116, flip=3, scx=16, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=93, flip=0, scx=16, scy=8, shx=23, shy=29, sx=4, sy=3},
		{atlasOfs=45, flip=3, scx=16, scy=16, shx=8, shy=30, sx=4, sy=2},
		{atlasOfs=48, flip=0, scx=16, scy=16, shx=24, shy=30, sx=4, sy=2},
		{atlasOfs=68, flip=3, scx=16, scy=16, shx=18, shy=30, sx=3, sy=2},
		{atlasOfs=150, flip=0, scx=16, scy=16, shx=30, shy=6, sx=2, sy=2},
		{atlasOfs=104, flip=3, scx=16, scy=16, shx=31, shy=14, sx=1, sy=1},
		[0]={atlasOfs=105, flip=1, scx=32, scy=0, shx=4, shy=31, sx=2, sy=1}
	},
	{
		[0]={atlasOfs=15, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		[0]={atlasOfs=54, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		[0]={atlasOfs=104, flip=0, scx=8, scy=8, shx=31, shy=16, sx=1, sy=1}
	},
	{
		[0]={atlasOfs=132, flip=0, scx=0, scy=0, shx=0, shy=0, sx=20, sy=20}
	},
	{
		{atlasOfs=129, flip=0, scx=0, scy=0, shx=22, shy=30, sx=2, sy=2},
		{atlasOfs=129, flip=0, scx=0, scy=0, shx=20, shy=30, sx=2, sy=2},
		{atlasOfs=129, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2},
		{atlasOfs=119, flip=0, scx=0, scy=0, shx=26, shy=16, sx=2, sy=2},
		{atlasOfs=121, flip=0, scx=0, scy=0, shx=25, shy=16, sx=2, sy=2},
		{atlasOfs=119, flip=0, scx=0, scy=0, shx=24, shy=16, sx=2, sy=2},
		{atlasOfs=115, flip=0, scx=0, scy=0, shx=20, shy=30, sx=2, sy=2},
		{atlasOfs=115, flip=0, scx=0, scy=0, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=115, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=116, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=116, flip=0, scx=0, scy=0, shx=20, shy=30, sx=2, sy=2},
		{atlasOfs=116, flip=0, scx=0, scy=0, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=118, flip=0, scx=0, scy=0, shx=24, shy=16, sx=2, sy=2},
		{atlasOfs=118, flip=0, scx=0, scy=0, shx=26, shy=16, sx=2, sy=2},
		{atlasOfs=129, flip=0, scx=0, scy=0, shx=26, shy=30, sx=2, sy=2},
		[0]={atlasOfs=115, flip=1, scx=0, scy=0, shx=18, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=92, flip=1, scx=16, scy=0, shx=24, shy=30, sx=2, sy=2},
		{atlasOfs=85, flip=0, scx=8, scy=0, shx=3, shy=30, sx=3, sy=2},
		{atlasOfs=104, flip=0, scx=8, scy=8, shx=3, shy=31, sx=3, sy=1},
		{atlasOfs=85, flip=2, scx=8, scy=0, shx=3, shy=30, sx=3, sy=2},
		{atlasOfs=92, flip=3, scx=16, scy=0, shx=24, shy=30, sx=2, sy=2},
		{atlasOfs=134, flip=0, scx=16, scy=0, shx=26, shy=14, sx=2, sy=2},
		{atlasOfs=102, flip=0, scx=24, scy=8, shx=31, shy=0, sx=1, sy=3},
		[0]={atlasOfs=134, flip=2, scx=16, scy=0, shx=26, shy=14, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=152, flip=0, scx=0, scy=0, shx=18, shy=14, sx=6, sy=6}
	},
	{
		[0]={atlasOfs=152, flip=0, scx=0, scy=0, shx=6, shy=18, sx=6, sy=6}
	},
	{
		{atlasOfs=106, flip=0, scx=0, scy=0, shx=31, shy=18, sx=1, sy=1},
		{atlasOfs=104, flip=0, scx=0, scy=0, shx=31, shy=13, sx=1, sy=1},
		[0]={atlasOfs=104, flip=0, scx=0, scy=0, shx=31, shy=17, sx=1, sy=1}
	},
	{
		[0]={atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=152, flip=0, scx=0, scy=0, shx=18, shy=14, sx=6, sy=6}
	},
	{
		[0]={atlasOfs=117, flip=0, scx=0, scy=0, shx=28, shy=26, sx=4, sy=6}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=114, flip=0, scx=0, scy=0, shx=0, shy=28, sx=5, sy=4}
	},
	{
		{atlasOfs=111, flip=0, scx=0, scy=8, shx=21, shy=28, sx=6, sy=4},
		{atlasOfs=151, flip=0, scx=0, scy=0, shx=20, shy=26, sx=6, sy=6},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=12, shy=18, sx=6, sy=6},
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=18, shy=0, sx=6, sy=6},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=0, shy=18, sx=6, sy=6},
		{atlasOfs=156, flip=0, scx=16, scy=8, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=134, flip=0, scx=16, scy=16, shx=26, shy=16, sx=2, sy=2},
		[0]={atlasOfs=59, flip=0, scx=8, scy=16, shx=20, shy=30, sx=4, sy=2}
	},
	{
		{atlasOfs=154, flip=0, scx=16, scy=0, shx=28, shy=24, sx=4, sy=6},
		{atlasOfs=155, flip=0, scx=8, scy=0, shx=5, shy=18, sx=5, sy=6},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=12, shy=24, sx=6, sy=6},
		{atlasOfs=156, flip=0, scx=0, scy=0, shx=26, shy=6, sx=4, sy=6},
		{atlasOfs=155, flip=0, scx=0, scy=0, shx=0, shy=18, sx=5, sy=6},
		[0]={atlasOfs=152, flip=0, scx=0, scy=0, shx=24, shy=20, sx=6, sy=6}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=141, flip=0, scx=0, scy=16, shx=18, shy=28, sx=4, sy=4},
		{atlasOfs=155, flip=0, scx=8, scy=8, shx=5, shy=24, sx=5, sy=5},
		{atlasOfs=141, flip=0, scx=0, scy=16, shx=14, shy=28, sx=4, sy=4},
		{atlasOfs=132, flip=3, scx=0, scy=0, shx=30, shy=26, sx=2, sy=2},
		{atlasOfs=121, flip=2, scx=0, scy=8, shx=30, shy=9, sx=2, sy=3},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2},
		{atlasOfs=85, flip=0, scx=0, scy=0, shx=0, shy=30, sx=3, sy=2},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=26, sx=2, sy=2},
		{atlasOfs=121, flip=0, scx=0, scy=0, shx=30, shy=9, sx=2, sy=3},
		{atlasOfs=40, flip=0, scx=0, scy=0, shx=0, shy=30, sx=6, sy=2},
		[0]={atlasOfs=155, flip=0, scx=0, scy=8, shx=15, shy=24, sx=5, sy=5}
	},
	{
		[0]={atlasOfs=120, flip=0, scx=32, scy=0, shx=0, shy=0, sx=24, sy=18}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=48, flip=0, scx=0, scy=8, shx=28, shy=30, sx=4, sy=2},
		{atlasOfs=155, flip=0, scx=0, scy=0, shx=24, shy=28, sx=4, sy=4},
		{atlasOfs=101, flip=0, scx=8, scy=0, shx=30, shy=28, sx=2, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=18, shy=16, sx=4, sy=4},
		[0]={atlasOfs=102, flip=2, scx=0, scy=0, shx=31, shy=7, sx=1, sy=2}
	},
	{
		{atlasOfs=47, flip=0, scx=0, scy=8, shx=24, shy=30, sx=4, sy=2},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=0, shy=18, sx=4, sy=4},
		{atlasOfs=101, flip=0, scx=8, scy=0, shx=30, shy=24, sx=2, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=18, shy=4, sx=4, sy=4},
		[0]={atlasOfs=102, flip=0, scx=0, scy=0, shx=31, shy=13, sx=1, sy=2}
	},
	{
		{atlasOfs=45, flip=0, scx=0, scy=0, shx=0, shy=30, sx=4, sy=2},
		[0]={atlasOfs=101, flip=0, scx=0, scy=0, shx=30, shy=20, sx=2, sy=4}
	},
	{
		{atlasOfs=100, flip=0, scx=0, scy=0, shx=8, shy=31, sx=4, sy=1},
		[0]={atlasOfs=89, flip=0, scx=0, scy=0, shx=31, shy=18, sx=1, sy=4}
	},
	{
		{atlasOfs=100, flip=0, scx=0, scy=0, shx=12, shy=31, sx=4, sy=1},
		[0]={atlasOfs=89, flip=0, scx=0, scy=0, shx=31, shy=22, sx=1, sy=4}
	},
	{
		{atlasOfs=57, flip=0, scx=0, scy=0, shx=7, shy=31, sx=6, sy=1},
		[0]={atlasOfs=79, flip=0, scx=0, scy=0, shx=31, shy=18, sx=1, sy=6}
	},
	{
		{atlasOfs=48, flip=0, scx=0, scy=8, shx=28, shy=30, sx=4, sy=2},
		{atlasOfs=155, flip=0, scx=0, scy=0, shx=24, shy=28, sx=4, sy=4},
		{atlasOfs=101, flip=0, scx=8, scy=0, shx=30, shy=28, sx=2, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=18, shy=16, sx=4, sy=4},
		[0]={atlasOfs=102, flip=2, scx=0, scy=0, shx=31, shy=7, sx=1, sy=2}
	},
	{
		{atlasOfs=47, flip=0, scx=0, scy=8, shx=24, shy=30, sx=4, sy=2},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=0, shy=18, sx=4, sy=4},
		{atlasOfs=101, flip=0, scx=8, scy=0, shx=30, shy=24, sx=2, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=18, shy=4, sx=4, sy=4},
		[0]={atlasOfs=102, flip=0, scx=0, scy=0, shx=31, shy=13, sx=1, sy=2}
	},
	{
		{atlasOfs=45, flip=0, scx=0, scy=0, shx=0, shy=30, sx=4, sy=2},
		[0]={atlasOfs=101, flip=0, scx=0, scy=0, shx=30, shy=20, sx=2, sy=4}
	},
	{
		{atlasOfs=100, flip=0, scx=0, scy=0, shx=8, shy=31, sx=4, sy=1},
		[0]={atlasOfs=89, flip=0, scx=0, scy=0, shx=31, shy=18, sx=1, sy=4}
	},
	{
		{atlasOfs=100, flip=0, scx=0, scy=0, shx=12, shy=31, sx=4, sy=1},
		[0]={atlasOfs=89, flip=0, scx=0, scy=0, shx=31, shy=22, sx=1, sy=4}
	},
	{
		{atlasOfs=57, flip=0, scx=0, scy=0, shx=7, shy=31, sx=6, sy=1},
		[0]={atlasOfs=79, flip=0, scx=0, scy=0, shx=31, shy=18, sx=1, sy=6}
	},
	{
		{atlasOfs=154, flip=0, scx=0, scy=0, shx=0, shy=18, sx=6, sy=6},
		[0]={atlasOfs=152, flip=0, scx=0, scy=0, shx=6, shy=18, sx=6, sy=6}
	},
	{
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=10, shy=30, sx=2, sy=2},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=24, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=4, shy=30, sx=2, sy=2},
		[0]={atlasOfs=135, flip=0, scx=0, scy=0, shx=30, shy=0, sx=2, sy=2}
	},
	{
		{atlasOfs=129, flip=0, scx=0, scy=0, shx=28, shy=30, sx=2, sy=2},
		{atlasOfs=129, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=12, sx=2, sy=2},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=22, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=4, shy=30, sx=2, sy=2},
		[0]={atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=14, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=12, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=10, shy=30, sx=2, sy=2},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=24, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=4, shy=30, sx=2, sy=2},
		[0]={atlasOfs=135, flip=0, scx=0, scy=0, shx=30, shy=0, sx=2, sy=2}
	},
	{
		{atlasOfs=129, flip=0, scx=0, scy=0, shx=16, shy=20, sx=4, sy=8},
		{atlasOfs=130, flip=0, scx=0, scy=0, shx=16, shy=20, sx=4, sy=8},
		{atlasOfs=142, flip=0, scx=0, scy=32, shx=14, shy=27, sx=4, sy=4},
		{atlasOfs=35, flip=0, scx=0, scy=48, shx=16, shy=30, sx=8, sy=2},
		{atlasOfs=85, flip=0, scx=48, scy=48, shx=25, shy=30, sx=2, sy=2},
		{atlasOfs=85, flip=0, scx=48, scy=24, shx=30, shy=28, sx=2, sy=4},
		{atlasOfs=127, flip=0, scx=32, scy=0, shx=16, shy=20, sx=4, sy=8},
		{atlasOfs=133, flip=0, scx=32, scy=8, shx=28, shy=0, sx=4, sy=7},
		{atlasOfs=133, flip=0, scx=16, scy=0, shx=28, shy=7, sx=4, sy=7},
		{atlasOfs=126, flip=0, scx=16, scy=0, shx=16, shy=20, sx=4, sy=8},
		{atlasOfs=131, flip=0, scx=16, scy=8, shx=16, shy=20, sx=4, sy=7},
		{atlasOfs=142, flip=0, scx=16, scy=32, shx=14, shy=27, sx=4, sy=4},
		{atlasOfs=121, flip=0, scx=16, scy=48, shx=23, shy=16, sx=2, sy=2},
		{atlasOfs=104, flip=0, scx=32, scy=0, shx=31, shy=2, sx=1, sy=2},
		[0]={atlasOfs=132, flip=0, scx=0, scy=0, shx=16, shy=20, sx=4, sy=7}
	},
	{
		{atlasOfs=63, flip=0, scx=16, scy=80, shx=0, shy=20, sx=14, sy=8},
		{atlasOfs=173, flip=0, scx=32, scy=16, shx=16, shy=16, sx=16, sy=16},
		{atlasOfs=136, flip=0, scx=32, scy=32, shx=0, shy=19, sx=14, sy=13},
		{atlasOfs=169, flip=0, scx=0, scy=0, shx=0, shy=0, sx=16, sy=20},
		{atlasOfs=139, flip=0, scx=16, scy=16, shx=18, shy=0, sx=14, sy=16},
		{atlasOfs=139, flip=0, scx=16, scy=32, shx=18, shy=16, sx=13, sy=16},
		{atlasOfs=140, flip=0, scx=16, scy=32, shx=18, shy=0, sx=13, sy=16},
		{atlasOfs=173, flip=0, scx=0, scy=32, shx=17, shy=0, sx=15, sy=15},
		{atlasOfs=106, flip=0, scx=0, scy=40, shx=16, shy=18, sx=15, sy=14},
		{atlasOfs=115, flip=0, scx=8, scy=40, shx=22, shy=18, sx=10, sy=14},
		{atlasOfs=114, flip=0, scx=8, scy=40, shx=22, shy=18, sx=10, sy=14},
		{atlasOfs=101, flip=0, scx=8, scy=56, shx=10, shy=20, sx=10, sy=8},
		{atlasOfs=101, flip=0, scx=8, scy=56, shx=0, shy=20, sx=10, sy=8},
		[0]={atlasOfs=23, flip=0, scx=0, scy=64, shx=20, shy=20, sx=12, sy=12}
	},
	{
		{atlasOfs=129, flip=0, scx=0, scy=0, shx=22, shy=30, sx=2, sy=2},
		{atlasOfs=129, flip=0, scx=0, scy=0, shx=20, shy=30, sx=2, sy=2},
		{atlasOfs=129, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2},
		{atlasOfs=119, flip=0, scx=0, scy=0, shx=26, shy=16, sx=2, sy=2},
		{atlasOfs=121, flip=0, scx=0, scy=0, shx=25, shy=16, sx=2, sy=2},
		{atlasOfs=119, flip=0, scx=0, scy=0, shx=24, shy=16, sx=2, sy=2},
		{atlasOfs=115, flip=0, scx=0, scy=0, shx=20, shy=30, sx=2, sy=2},
		{atlasOfs=115, flip=0, scx=0, scy=0, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=115, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=116, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=116, flip=0, scx=0, scy=0, shx=20, shy=30, sx=2, sy=2},
		{atlasOfs=116, flip=0, scx=0, scy=0, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=118, flip=0, scx=0, scy=0, shx=24, shy=16, sx=2, sy=2},
		{atlasOfs=118, flip=0, scx=0, scy=0, shx=26, shy=16, sx=2, sy=2},
		{atlasOfs=129, flip=0, scx=0, scy=0, shx=26, shy=30, sx=2, sy=2},
		[0]={atlasOfs=115, flip=1, scx=0, scy=0, shx=18, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=143, flip=0, scx=0, scy=0, shx=18, shy=28, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=26, shy=16, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=22, shy=16, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=22, shy=4, sx=4, sy=4},
		{atlasOfs=157, flip=1, scx=0, scy=0, shx=26, shy=8, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=26, shy=0, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=26, shy=8, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=22, shy=12, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=18, shy=8, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=22, shy=8, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=22, shy=4, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=26, shy=4, sx=4, sy=4},
		[0]={atlasOfs=149, flip=0, scx=0, scy=0, shx=14, shy=18, sx=4, sy=4}
	},
	{
		{atlasOfs=46, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=97, flip=0, scx=0, scy=0, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=97, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=22, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=28, shy=30, sx=2, sy=2},
		{atlasOfs=105, flip=0, scx=0, scy=0, shx=12, shy=31, sx=2, sy=1},
		[0]={atlasOfs=42, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=102, flip=0, scx=16, scy=144, shx=31, shy=11, sx=1, sy=2},
		{atlasOfs=155, flip=0, scx=16, scy=128, shx=20, shy=19, sx=3, sy=4},
		{atlasOfs=90, flip=0, scx=16, scy=96, shx=29, shy=10, sx=3, sy=8},
		{atlasOfs=3, flip=0, scx=16, scy=64, shx=29, shy=20, sx=3, sy=12},
		{atlasOfs=73, flip=0, scx=16, scy=16, shx=29, shy=0, sx=3, sy=18},
		{atlasOfs=71, flip=0, scx=16, scy=0, shx=29, shy=0, sx=3, sy=20},
		{atlasOfs=74, flip=0, scx=16, scy=0, shx=29, shy=0, sx=3, sy=18},
		{atlasOfs=45, flip=0, scx=0, scy=48, shx=27, shy=20, sx=5, sy=12},
		{atlasOfs=79, flip=0, scx=0, scy=32, shx=26, shy=18, sx=5, sy=14},
		{atlasOfs=102, flip=0, scx=0, scy=0, shx=26, shy=0, sx=5, sy=18},
		{atlasOfs=120, flip=0, scx=0, scy=0, shx=24, shy=0, sx=7, sy=18},
		{atlasOfs=113, flip=0, scx=0, scy=64, shx=0, shy=20, sx=7, sy=10},
		{atlasOfs=121, flip=0, scx=0, scy=16, shx=23, shy=0, sx=7, sy=16},
		{atlasOfs=98, flip=0, scx=0, scy=0, shx=25, shy=0, sx=7, sy=20},
		{atlasOfs=97, flip=0, scx=0, scy=0, shx=25, shy=0, sx=7, sy=20},
		{atlasOfs=104, flip=0, scx=16, scy=16, shx=26, shy=0, sx=5, sy=18},
		{atlasOfs=145, flip=0, scx=16, scy=0, shx=27, shy=0, sx=5, sy=20},
		{atlasOfs=89, flip=0, scx=16, scy=48, shx=29, shy=0, sx=3, sy=14},
		{atlasOfs=70, flip=0, scx=16, scy=0, shx=29, shy=0, sx=3, sy=20},
		{atlasOfs=72, flip=0, scx=16, scy=0, shx=29, shy=0, sx=3, sy=20},
		{atlasOfs=22, flip=0, scx=32, scy=0, shx=31, shy=20, sx=1, sy=12},
		{atlasOfs=69, flip=0, scx=32, scy=0, shx=31, shy=14, sx=1, sy=4},
		[0]={atlasOfs=102, flip=0, scx=16, scy=152, shx=31, shy=17, sx=1, sy=1}
	},
	{
		[0]={atlasOfs=2, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=32}
	},
	{
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=22, sx=2, sy=2},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=12, sx=2, sy=2},
		{atlasOfs=129, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=129, flip=0, scx=0, scy=0, shx=28, shy=30, sx=2, sy=2},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=14, sx=2, sy=2},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=18, sx=2, sy=2},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=16, sx=2, sy=2},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=20, sx=2, sy=2},
		[0]={atlasOfs=91, flip=0, scx=0, scy=0, shx=4, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=24, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=10, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=135, flip=0, scx=0, scy=0, shx=30, shy=0, sx=2, sy=2},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=18, sx=2, sy=2},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=16, sx=2, sy=2},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=20, sx=2, sy=2},
		[0]={atlasOfs=91, flip=0, scx=0, scy=0, shx=4, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=65, flip=0, scx=0, scy=0, shx=20, shy=20, sx=10, sy=10}
	},
	{
		{atlasOfs=140, flip=0, scx=0, scy=0, shx=9, shy=30, sx=2, sy=2},
		{atlasOfs=139, flip=0, scx=0, scy=0, shx=16, shy=26, sx=2, sy=2},
		{atlasOfs=139, flip=0, scx=0, scy=0, shx=16, shy=28, sx=2, sy=2},
		{atlasOfs=139, flip=0, scx=0, scy=0, shx=16, shy=24, sx=2, sy=2},
		{atlasOfs=139, flip=0, scx=0, scy=0, shx=16, shy=22, sx=2, sy=2},
		{atlasOfs=139, flip=0, scx=0, scy=0, shx=16, shy=20, sx=2, sy=2},
		{atlasOfs=138, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		[0]={atlasOfs=139, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=65, flip=0, scx=0, scy=0, shx=20, shy=20, sx=10, sy=10}
	},
	{
		{atlasOfs=85, flip=0, scx=0, scy=0, shx=27, shy=30, sx=2, sy=2},
		{atlasOfs=92, flip=0, scx=0, scy=0, shx=0, shy=30, sx=2, sy=2},
		{atlasOfs=110, flip=0, scx=0, scy=0, shx=20, shy=20, sx=2, sy=2},
		{atlasOfs=110, flip=0, scx=0, scy=0, shx=22, shy=30, sx=2, sy=2},
		[0]={atlasOfs=91, flip=0, scx=0, scy=0, shx=12, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=51, flip=0, scx=0, scy=0, shx=12, shy=20, sx=12, sy=12}
	},
	{
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=24, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=10, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=135, flip=0, scx=0, scy=0, shx=30, shy=0, sx=2, sy=2},
		[0]={atlasOfs=91, flip=0, scx=0, scy=0, shx=4, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=128, flip=0, scx=0, scy=0, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=156, flip=0, scx=0, scy=0, shx=26, shy=0, sx=4, sy=6},
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=18, shy=24, sx=6, sy=6},
		[0]={atlasOfs=140, flip=0, scx=16, scy=0, shx=20, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=4, shy=30, sx=2, sy=2},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=12, sx=2, sy=2},
		{atlasOfs=129, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=84, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2},
		{atlasOfs=85, flip=0, scx=0, scy=0, shx=21, shy=30, sx=2, sy=2},
		{atlasOfs=41, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=35, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2},
		[0]={atlasOfs=128, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4}
	},
	{
		{atlasOfs=133, flip=0, scx=0, scy=0, shx=16, shy=20, sx=8, sy=8},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=0, shy=20, sx=8, sy=8},
		{atlasOfs=138, flip=0, scx=0, scy=0, shx=0, shy=20, sx=8, sy=8},
		{atlasOfs=137, flip=0, scx=0, scy=0, shx=24, shy=20, sx=8, sy=8},
		{atlasOfs=127, flip=0, scx=16, scy=16, shx=8, shy=28, sx=4, sy=4},
		[0]={atlasOfs=131, flip=0, scx=0, scy=0, shx=8, shy=20, sx=8, sy=8}
	},
	{
		{atlasOfs=140, flip=0, scx=0, scy=0, shx=13, shy=30, sx=2, sy=2},
		{atlasOfs=140, flip=1, scx=0, scy=0, shx=11, shy=30, sx=2, sy=2},
		{atlasOfs=140, flip=1, scx=0, scy=0, shx=13, shy=30, sx=2, sy=2},
		[0]={atlasOfs=140, flip=0, scx=0, scy=0, shx=11, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=77, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=18},
		{atlasOfs=76, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=18},
		{atlasOfs=75, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=18},
		[0]={atlasOfs=79, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=18}
	},
	{
		{atlasOfs=67, flip=0, scx=0, scy=16, shx=0, shy=20, sx=18, sy=6},
		{atlasOfs=66, flip=0, scx=0, scy=16, shx=0, shy=26, sx=18, sy=6},
		{atlasOfs=66, flip=0, scx=0, scy=16, shx=0, shy=20, sx=18, sy=6},
		{atlasOfs=39, flip=0, scx=0, scy=16, shx=0, shy=26, sx=18, sy=6},
		{atlasOfs=68, flip=0, scx=0, scy=16, shx=0, shy=20, sx=18, sy=6},
		{atlasOfs=57, flip=0, scx=16, scy=24, shx=0, shy=27, sx=14, sy=4},
		{atlasOfs=29, flip=0, scx=32, scy=32, shx=0, shy=30, sx=10, sy=2},
		{atlasOfs=58, flip=0, scx=56, scy=32, shx=8, shy=30, sx=4, sy=2},
		{atlasOfs=58, flip=0, scx=56, scy=32, shx=0, shy=30, sx=4, sy=2},
		{atlasOfs=58, flip=0, scx=56, scy=32, shx=4, shy=30, sx=4, sy=2},
		{atlasOfs=133, flip=0, scx=56, scy=24, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=133, flip=0, scx=56, scy=24, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=153, flip=0, scx=48, scy=16, shx=12, shy=24, sx=6, sy=6},
		{atlasOfs=70, flip=0, scx=32, scy=0, shx=10, shy=20, sx=10, sy=10},
		{atlasOfs=133, flip=0, scx=56, scy=24, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=133, flip=0, scx=56, scy=24, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=150, flip=0, scx=40, scy=16, shx=0, shy=24, sx=8, sy=6},
		{atlasOfs=72, flip=0, scx=32, scy=0, shx=10, shy=20, sx=10, sy=10},
		[0]={atlasOfs=67, flip=0, scx=0, scy=16, shx=0, shy=26, sx=18, sy=6}
	},
	{
		[0]={atlasOfs=23, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=67, flip=0, scx=16, scy=32, shx=27, shy=30, sx=1, sy=2},
		{atlasOfs=147, flip=0, scx=16, scy=16, shx=29, shy=20, sx=3, sy=6},
		{atlasOfs=148, flip=0, scx=16, scy=16, shx=20, shy=15, sx=3, sy=6},
		{atlasOfs=146, flip=1, scx=16, scy=16, shx=29, shy=18, sx=3, sy=6},
		{atlasOfs=155, flip=0, scx=16, scy=16, shx=18, shy=7, sx=5, sy=6},
		{atlasOfs=155, flip=0, scx=16, scy=16, shx=23, shy=0, sx=5, sy=6},
		{atlasOfs=144, flip=1, scx=24, scy=16, shx=28, shy=0, sx=4, sy=6},
		{atlasOfs=144, flip=0, scx=24, scy=16, shx=28, shy=0, sx=4, sy=6},
		{atlasOfs=155, flip=1, scx=24, scy=16, shx=23, shy=0, sx=5, sy=6},
		{atlasOfs=155, flip=1, scx=24, scy=16, shx=18, shy=7, sx=5, sy=6},
		{atlasOfs=146, flip=0, scx=40, scy=16, shx=29, shy=18, sx=3, sy=6},
		{atlasOfs=148, flip=1, scx=40, scy=16, shx=20, shy=15, sx=3, sy=6},
		{atlasOfs=147, flip=1, scx=40, scy=16, shx=29, shy=20, sx=3, sy=6},
		{atlasOfs=67, flip=1, scx=56, scy=32, shx=27, shy=30, sx=1, sy=2},
		{atlasOfs=30, flip=1, scx=56, scy=32, shx=31, shy=30, sx=1, sy=2},
		{atlasOfs=89, flip=0, scx=56, scy=32, shx=31, shy=30, sx=1, sy=2},
		{atlasOfs=140, flip=0, scx=32, scy=32, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=153, flip=0, scx=16, scy=16, shx=18, shy=12, sx=6, sy=6},
		{atlasOfs=73, flip=0, scx=0, scy=0, shx=0, shy=20, sx=10, sy=10},
		[0]={atlasOfs=30, flip=0, scx=16, scy=32, shx=31, shy=30, sx=1, sy=2}
	},
	{
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=0, shy=0, sx=26, sy=20},
		{atlasOfs=65, flip=0, scx=0, scy=0, shx=0, shy=0, sx=30, sy=20},
		{atlasOfs=77, flip=0, scx=16, scy=16, shx=0, shy=18, sx=28, sy=14},
		{atlasOfs=80, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=18},
		{atlasOfs=119, flip=0, scx=16, scy=16, shx=0, shy=0, sx=24, sy=18},
		{atlasOfs=94, flip=0, scx=0, scy=0, shx=0, shy=0, sx=26, sy=20},
		{atlasOfs=93, flip=0, scx=32, scy=0, shx=0, shy=0, sx=26, sy=20},
		{atlasOfs=27, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		[0]={atlasOfs=100, flip=0, scx=16, scy=16, shx=0, shy=16, sx=30, sy=15}
	},
	{
		{atlasOfs=124, flip=0, scx=0, scy=0, shx=0, shy=0, sx=20, sy=20},
		{atlasOfs=123, flip=0, scx=0, scy=0, shx=0, shy=0, sx=20, sy=20},
		{atlasOfs=173, flip=0, scx=16, scy=16, shx=0, shy=16, sx=16, sy=16},
		{atlasOfs=43, flip=0, scx=32, scy=32, shx=20, shy=20, sx=12, sy=12},
		{atlasOfs=124, flip=0, scx=48, scy=48, shx=8, shy=20, sx=8, sy=8},
		{atlasOfs=123, flip=0, scx=64, scy=64, shx=20, shy=28, sx=4, sy=4},
		{atlasOfs=126, flip=0, scx=64, scy=64, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=153, flip=0, scx=56, scy=56, shx=12, shy=18, sx=6, sy=6},
		{atlasOfs=122, flip=0, scx=48, scy=48, shx=8, shy=20, sx=8, sy=8},
		{atlasOfs=31, flip=0, scx=32, scy=32, shx=20, shy=20, sx=12, sy=12},
		{atlasOfs=118, flip=0, scx=24, scy=24, shx=14, shy=18, sx=14, sy=14},
		[0]={atlasOfs=122, flip=0, scx=0, scy=0, shx=0, shy=0, sx=20, sy=20}
	},
	{
		{atlasOfs=87, flip=0, scx=16, scy=16, shx=26, shy=28, sx=6, sy=4},
		{atlasOfs=82, flip=0, scx=16, scy=16, shx=26, shy=28, sx=6, sy=4},
		{atlasOfs=153, flip=0, scx=16, scy=0, shx=0, shy=24, sx=6, sy=6},
		{atlasOfs=153, flip=0, scx=16, scy=0, shx=6, shy=24, sx=6, sy=6},
		{atlasOfs=149, flip=0, scx=0, scy=0, shx=6, shy=26, sx=8, sy=6},
		{atlasOfs=150, flip=0, scx=0, scy=0, shx=24, shy=14, sx=8, sy=6},
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=24, shy=18, sx=6, sy=6},
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=18, shy=18, sx=6, sy=6},
		[0]={atlasOfs=108, flip=0, scx=16, scy=16, shx=6, shy=28, sx=6, sy=4}
	},
	{
		{atlasOfs=152, flip=0, scx=24, scy=48, shx=30, shy=14, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=24, scy=40, shx=20, shy=30, sx=2, sy=2},
		{atlasOfs=138, flip=0, scx=0, scy=0, shx=8, shy=20, sx=8, sy=8},
		{atlasOfs=135, flip=0, scx=0, scy=0, shx=22, shy=0, sx=8, sy=8},
		{atlasOfs=123, flip=0, scx=0, scy=0, shx=0, shy=20, sx=8, sy=8},
		[0]={atlasOfs=104, flip=0, scx=24, scy=56, shx=12, shy=31, sx=2, sy=1}
	},
	{
		[0]={atlasOfs=143, flip=0, scx=0, scy=0, shx=18, shy=0, sx=14, sy=14}
	},
	{
		{atlasOfs=122, flip=0, scx=32, scy=8, shx=24, shy=28, sx=4, sy=4},
		{atlasOfs=123, flip=0, scx=16, scy=8, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=154, flip=0, scx=0, scy=0, shx=24, shy=12, sx=6, sy=6},
		[0]={atlasOfs=50, flip=0, scx=48, scy=16, shx=24, shy=30, sx=4, sy=2}
	},
	{
		[0]={atlasOfs=46, flip=0, scx=0, scy=0, shx=0, shy=20, sx=12, sy=12}
	},
	{
		{atlasOfs=135, flip=0, scx=0, scy=0, shx=24, shy=16, sx=2, sy=2},
		{atlasOfs=135, flip=0, scx=0, scy=0, shx=30, shy=8, sx=2, sy=2},
		{atlasOfs=135, flip=0, scx=0, scy=0, shx=30, shy=12, sx=2, sy=2},
		{atlasOfs=135, flip=3, scx=0, scy=0, shx=30, shy=10, sx=2, sy=2},
		{atlasOfs=135, flip=0, scx=0, scy=0, shx=22, shy=16, sx=2, sy=2},
		{atlasOfs=135, flip=0, scx=0, scy=0, shx=30, shy=14, sx=2, sy=2},
		{atlasOfs=135, flip=3, scx=0, scy=0, shx=22, shy=16, sx=2, sy=2},
		{atlasOfs=135, flip=0, scx=0, scy=0, shx=30, shy=10, sx=2, sy=2},
		{atlasOfs=135, flip=3, scx=0, scy=0, shx=30, shy=12, sx=2, sy=2},
		{atlasOfs=135, flip=0, scx=0, scy=0, shx=30, shy=8, sx=2, sy=2},
		[0]={atlasOfs=138, flip=0, scx=0, scy=0, shx=16, shy=26, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=46, flip=0, scx=0, scy=0, shx=0, shy=20, sx=12, sy=12}
	},
	{
		[0]={atlasOfs=143, flip=0, scx=0, scy=0, shx=18, shy=0, sx=14, sy=14}
	},
	{
		{atlasOfs=111, flip=0, scx=32, scy=0, shx=27, shy=28, sx=5, sy=4},
		{atlasOfs=154, flip=0, scx=32, scy=0, shx=24, shy=18, sx=6, sy=6},
		{atlasOfs=145, flip=0, scx=32, scy=0, shx=13, shy=18, sx=6, sy=9},
		{atlasOfs=80, flip=0, scx=32, scy=0, shx=26, shy=18, sx=6, sy=10},
		{atlasOfs=97, flip=0, scx=8, scy=0, shx=12, shy=20, sx=9, sy=10},
		{atlasOfs=67, flip=0, scx=0, scy=0, shx=18, shy=20, sx=10, sy=10},
		{atlasOfs=72, flip=0, scx=0, scy=0, shx=20, shy=20, sx=10, sy=10},
		{atlasOfs=135, flip=0, scx=32, scy=32, shx=30, shy=6, sx=2, sy=2},
		{atlasOfs=135, flip=0, scx=32, scy=32, shx=30, shy=4, sx=2, sy=2},
		{atlasOfs=135, flip=0, scx=32, scy=32, shx=30, shy=2, sx=2, sy=2},
		{atlasOfs=157, flip=0, scx=24, scy=24, shx=4, shy=18, sx=4, sy=4},
		{atlasOfs=153, flip=0, scx=16, scy=16, shx=18, shy=12, sx=6, sy=6},
		{atlasOfs=139, flip=0, scx=8, scy=8, shx=0, shy=20, sx=8, sy=8},
		{atlasOfs=73, flip=0, scx=0, scy=0, shx=0, shy=20, sx=10, sy=10},
		[0]={atlasOfs=105, flip=0, scx=32, scy=0, shx=30, shy=0, sx=2, sy=4}
	},
	{
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=24, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=10, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=135, flip=0, scx=0, scy=0, shx=30, shy=0, sx=2, sy=2},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=18, sx=2, sy=2},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=16, sx=2, sy=2},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=20, sx=2, sy=2},
		[0]={atlasOfs=91, flip=0, scx=0, scy=0, shx=4, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=65, flip=0, scx=0, scy=0, shx=20, shy=20, sx=10, sy=10}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=138, flip=0, scx=32, scy=32, shx=16, shy=22, sx=2, sy=2},
		{atlasOfs=138, flip=0, scx=32, scy=32, shx=16, shy=24, sx=2, sy=2},
		{atlasOfs=70, flip=0, scx=0, scy=0, shx=20, shy=20, sx=10, sy=10},
		{atlasOfs=66, flip=0, scx=0, scy=0, shx=18, shy=20, sx=10, sy=10},
		{atlasOfs=68, flip=0, scx=0, scy=0, shx=18, shy=20, sx=10, sy=10},
		{atlasOfs=71, flip=0, scx=0, scy=0, shx=0, shy=20, sx=10, sy=10},
		{atlasOfs=71, flip=0, scx=0, scy=0, shx=10, shy=20, sx=10, sy=10},
		{atlasOfs=156, flip=0, scx=24, scy=24, shx=22, shy=18, sx=4, sy=4},
		{atlasOfs=154, flip=0, scx=16, scy=16, shx=18, shy=18, sx=6, sy=6},
		{atlasOfs=115, flip=0, scx=8, scy=8, shx=0, shy=20, sx=8, sy=8},
		{atlasOfs=70, flip=0, scx=0, scy=0, shx=0, shy=20, sx=10, sy=10},
		{atlasOfs=72, flip=0, scx=0, scy=0, shx=0, shy=20, sx=10, sy=10},
		[0]={atlasOfs=136, flip=0, scx=32, scy=32, shx=30, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=136, flip=1, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2},
		{atlasOfs=138, flip=0, scx=0, scy=0, shx=16, shy=20, sx=2, sy=2},
		{atlasOfs=136, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2},
		[0]={atlasOfs=136, flip=0, scx=0, scy=0, shx=30, shy=18, sx=2, sy=2}
	},
	{
		{atlasOfs=128, flip=0, scx=16, scy=8, shx=30, shy=15, sx=2, sy=3},
		{atlasOfs=149, flip=0, scx=16, scy=8, shx=29, shy=29, sx=3, sy=3},
		{atlasOfs=140, flip=0, scx=16, scy=8, shx=15, shy=28, sx=3, sy=4},
		{atlasOfs=155, flip=0, scx=8, scy=8, shx=28, shy=28, sx=4, sy=4},
		[0]={atlasOfs=136, flip=0, scx=16, scy=16, shx=30, shy=18, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=12, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=133, flip=0, scx=0, scy=0, shx=28, shy=14, sx=4, sy=6},
		{atlasOfs=144, flip=0, scx=0, scy=0, shx=28, shy=18, sx=4, sy=6},
		{atlasOfs=144, flip=0, scx=0, scy=0, shx=28, shy=12, sx=4, sy=6},
		{atlasOfs=156, flip=0, scx=0, scy=16, shx=8, shy=28, sx=4, sy=4},
		[0]={atlasOfs=136, flip=0, scx=16, scy=32, shx=28, shy=18, sx=2, sy=2}
	},
	{
		{atlasOfs=19, flip=0, scx=64, scy=0, shx=28, shy=20, sx=4, sy=12},
		{atlasOfs=6, flip=0, scx=64, scy=16, shx=28, shy=20, sx=4, sy=10},
		{atlasOfs=143, flip=0, scx=32, scy=32, shx=7, shy=20, sx=7, sy=8},
		{atlasOfs=112, flip=0, scx=0, scy=48, shx=0, shy=26, sx=10, sy=6},
		[0]={atlasOfs=6, flip=1, scx=64, scy=16, shx=28, shy=20, sx=4, sy=10}
	},
	{
		{atlasOfs=115, flip=0, scx=0, scy=32, shx=8, shy=20, sx=8, sy=8},
		{atlasOfs=38, flip=0, scx=0, scy=32, shx=24, shy=20, sx=8, sy=8},
		{atlasOfs=116, flip=0, scx=0, scy=32, shx=0, shy=20, sx=8, sy=8},
		{atlasOfs=124, flip=0, scx=0, scy=32, shx=0, shy=20, sx=8, sy=8},
		[0]={atlasOfs=111, flip=0, scx=0, scy=32, shx=21, shy=20, sx=9, sy=8}
	},
	{
		{atlasOfs=136, flip=0, scx=0, scy=0, shx=30, shy=20, sx=2, sy=2},
		{atlasOfs=136, flip=0, scx=0, scy=0, shx=30, shy=24, sx=2, sy=2},
		{atlasOfs=136, flip=0, scx=0, scy=0, shx=30, shy=22, sx=2, sy=2},
		[0]={atlasOfs=135, flip=0, scx=0, scy=0, shx=26, shy=16, sx=2, sy=2}
	},
	{
		{atlasOfs=104, flip=0, scx=40, scy=32, shx=8, shy=31, sx=2, sy=1},
		{atlasOfs=136, flip=0, scx=40, scy=24, shx=30, shy=26, sx=2, sy=2},
		{atlasOfs=156, flip=0, scx=32, scy=16, shx=28, shy=26, sx=4, sy=4},
		{atlasOfs=146, flip=0, scx=24, scy=8, shx=22, shy=27, sx=6, sy=5},
		{atlasOfs=144, flip=0, scx=16, scy=0, shx=20, shy=0, sx=8, sy=7},
		{atlasOfs=60, flip=0, scx=0, scy=0, shx=0, shy=20, sx=12, sy=10},
		[0]={atlasOfs=93, flip=0, scx=40, scy=32, shx=19, shy=28, sx=2, sy=1}
	},
	{
		{atlasOfs=161, flip=0, scx=16, scy=0, shx=0, shy=0, sx=18, sy=18},
		{atlasOfs=156, flip=0, scx=16, scy=0, shx=0, shy=0, sx=18, sy=18},
		{atlasOfs=112, flip=0, scx=16, scy=0, shx=22, shy=0, sx=10, sy=18},
		{atlasOfs=113, flip=0, scx=16, scy=0, shx=22, shy=0, sx=10, sy=18},
		{atlasOfs=114, flip=0, scx=16, scy=0, shx=22, shy=0, sx=10, sy=18},
		{atlasOfs=140, flip=0, scx=16, scy=128, shx=22, shy=30, sx=2, sy=2},
		{atlasOfs=106, flip=3, scx=16, scy=112, shx=30, shy=0, sx=2, sy=4},
		{atlasOfs=156, flip=0, scx=0, scy=112, shx=4, shy=24, sx=4, sy=4},
		{atlasOfs=155, flip=0, scx=0, scy=112, shx=20, shy=28, sx=4, sy=4},
		{atlasOfs=53, flip=0, scx=0, scy=128, shx=0, shy=30, sx=4, sy=2},
		{atlasOfs=52, flip=0, scx=0, scy=128, shx=28, shy=30, sx=4, sy=2},
		{atlasOfs=156, flip=0, scx=0, scy=112, shx=22, shy=22, sx=4, sy=4},
		{atlasOfs=106, flip=0, scx=0, scy=112, shx=30, shy=0, sx=2, sy=4},
		{atlasOfs=152, flip=0, scx=0, scy=128, shx=30, shy=12, sx=2, sy=2},
		{atlasOfs=104, flip=0, scx=0, scy=128, shx=31, shy=6, sx=1, sy=2},
		[0]={atlasOfs=166, flip=0, scx=16, scy=0, shx=0, shy=0, sx=18, sy=18}
	},
	{
		{atlasOfs=154, flip=0, scx=80, scy=144, shx=30, shy=20, sx=2, sy=2},
		{atlasOfs=149, flip=0, scx=72, scy=136, shx=14, shy=29, sx=3, sy=3},
		{atlasOfs=143, flip=0, scx=64, scy=128, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=155, flip=0, scx=56, scy=120, shx=10, shy=24, sx=5, sy=5},
		{atlasOfs=103, flip=0, scx=0, scy=112, shx=0, shy=26, sx=12, sy=6},
		{atlasOfs=98, flip=0, scx=0, scy=104, shx=0, shy=20, sx=12, sy=7},
		{atlasOfs=101, flip=0, scx=0, scy=96, shx=20, shy=20, sx=10, sy=8},
		{atlasOfs=99, flip=0, scx=0, scy=96, shx=22, shy=20, sx=10, sy=8},
		{atlasOfs=136, flip=0, scx=0, scy=96, shx=14, shy=20, sx=8, sy=8},
		{atlasOfs=149, flip=0, scx=0, scy=96, shx=0, shy=24, sx=6, sy=8},
		{atlasOfs=148, flip=0, scx=0, scy=96, shx=23, shy=0, sx=7, sy=7},
		{atlasOfs=149, flip=0, scx=0, scy=96, shx=22, shy=23, sx=8, sy=6},
		{atlasOfs=140, flip=0, scx=0, scy=88, shx=0, shy=20, sx=9, sy=7},
		{atlasOfs=93, flip=0, scx=0, scy=80, shx=21, shy=20, sx=10, sy=9},
		{atlasOfs=65, flip=0, scx=0, scy=72, shx=10, shy=20, sx=10, sy=11},
		{atlasOfs=26, flip=0, scx=0, scy=64, shx=22, shy=20, sx=10, sy=12},
		{atlasOfs=25, flip=0, scx=0, scy=64, shx=21, shy=20, sx=11, sy=12},
		{atlasOfs=24, flip=0, scx=0, scy=64, shx=20, shy=20, sx=12, sy=12},
		{atlasOfs=57, flip=0, scx=16, scy=64, shx=18, shy=20, sx=10, sy=12},
		{atlasOfs=59, flip=0, scx=16, scy=64, shx=0, shy=20, sx=10, sy=12},
		{atlasOfs=93, flip=0, scx=24, scy=64, shx=0, shy=20, sx=9, sy=11},
		{atlasOfs=58, flip=0, scx=16, scy=64, shx=12, shy=20, sx=10, sy=12},
		{atlasOfs=62, flip=0, scx=16, scy=72, shx=22, shy=20, sx=10, sy=11},
		{atlasOfs=85, flip=0, scx=16, scy=80, shx=20, shy=20, sx=10, sy=10},
		{atlasOfs=84, flip=0, scx=16, scy=80, shx=20, shy=20, sx=10, sy=10},
		{atlasOfs=119, flip=0, scx=16, scy=32, shx=24, shy=0, sx=8, sy=16},
		[0]={atlasOfs=106, flip=0, scx=88, scy=152, shx=31, shy=19, sx=1, sy=1}
	},
	{
		{atlasOfs=93, flip=0, scx=16, scy=0, shx=26, shy=0, sx=6, sy=20},
		{atlasOfs=145, flip=0, scx=16, scy=0, shx=20, shy=0, sx=7, sy=20},
		{atlasOfs=63, flip=0, scx=48, scy=0, shx=30, shy=0, sx=2, sy=20},
		{atlasOfs=64, flip=0, scx=48, scy=0, shx=30, shy=0, sx=2, sy=20},
		[0]={atlasOfs=137, flip=0, scx=16, scy=0, shx=24, shy=0, sx=8, sy=20}
	},
	{
		{atlasOfs=114, flip=0, scx=0, scy=0, shx=16, shy=20, sx=6, sy=10},
		{atlasOfs=98, flip=0, scx=0, scy=0, shx=26, shy=20, sx=6, sy=10},
		{atlasOfs=109, flip=0, scx=0, scy=0, shx=26, shy=20, sx=6, sy=10},
		{atlasOfs=140, flip=0, scx=0, scy=0, shx=9, shy=20, sx=6, sy=10},
		{atlasOfs=116, flip=0, scx=0, scy=0, shx=16, shy=20, sx=6, sy=10},
		{atlasOfs=64, flip=0, scx=0, scy=0, shx=26, shy=20, sx=6, sy=10},
		[0]={atlasOfs=87, flip=0, scx=0, scy=0, shx=26, shy=18, sx=6, sy=10}
	},
	{
		[0]={atlasOfs=45, flip=0, scx=0, scy=0, shx=15, shy=20, sx=12, sy=12}
	},
	{
		[0]={atlasOfs=31, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=154, flip=0, scx=24, scy=64, shx=30, shy=0, sx=2, sy=2},
		{atlasOfs=154, flip=0, scx=24, scy=64, shx=30, shy=6, sx=2, sy=2},
		{atlasOfs=154, flip=0, scx=24, scy=64, shx=30, shy=16, sx=2, sy=2},
		{atlasOfs=154, flip=0, scx=24, scy=56, shx=30, shy=14, sx=2, sy=2},
		{atlasOfs=124, flip=0, scx=16, scy=32, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=122, flip=0, scx=16, scy=32, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=98, flip=0, scx=24, scy=24, shx=8, shy=27, sx=4, sy=5},
		{atlasOfs=120, flip=0, scx=24, scy=16, shx=28, shy=26, sx=4, sy=6},
		{atlasOfs=80, flip=0, scx=8, scy=48, shx=26, shy=28, sx=6, sy=4},
		{atlasOfs=108, flip=0, scx=8, scy=48, shx=12, shy=28, sx=6, sy=4},
		{atlasOfs=147, flip=0, scx=8, scy=40, shx=22, shy=27, sx=6, sy=5},
		{atlasOfs=143, flip=0, scx=8, scy=16, shx=0, shy=20, sx=7, sy=8},
		{atlasOfs=145, flip=0, scx=8, scy=16, shx=25, shy=20, sx=7, sy=7},
		{atlasOfs=148, flip=0, scx=0, scy=8, shx=23, shy=14, sx=7, sy=7},
		{atlasOfs=141, flip=0, scx=0, scy=0, shx=10, shy=20, sx=7, sy=8},
		{atlasOfs=98, flip=0, scx=8, scy=24, shx=8, shy=27, sx=4, sy=5},
		{atlasOfs=120, flip=0, scx=8, scy=16, shx=28, shy=26, sx=4, sy=6},
		{atlasOfs=115, flip=0, scx=24, scy=48, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=116, flip=0, scx=24, scy=48, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=131, flip=0, scx=24, scy=40, shx=16, shy=27, sx=4, sy=5},
		{atlasOfs=151, flip=0, scx=16, scy=16, shx=10, shy=24, sx=5, sy=8},
		{atlasOfs=154, flip=0, scx=16, scy=16, shx=23, shy=24, sx=5, sy=7},
		{atlasOfs=155, flip=0, scx=24, scy=8, shx=18, shy=0, sx=5, sy=7},
		{atlasOfs=152, flip=0, scx=24, scy=0, shx=18, shy=0, sx=5, sy=8},
		{atlasOfs=154, flip=0, scx=40, scy=24, shx=30, shy=14, sx=2, sy=2},
		{atlasOfs=70, flip=2, scx=40, scy=16, shx=30, shy=29, sx=2, sy=1},
		[0]={atlasOfs=70, flip=0, scx=24, scy=72, shx=30, shy=29, sx=2, sy=1}
	},
	{
		[0]={atlasOfs=128, flip=0, scx=0, scy=0, shx=16, shy=20, sx=4, sy=8}
	},
	{
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=30, shy=26, sx=2, sy=2},
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=8, shy=30, sx=2, sy=2},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2},
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=20, shy=30, sx=2, sy=2},
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=22, shy=30, sx=2, sy=2},
		{atlasOfs=155, flip=0, scx=0, scy=0, shx=9, shy=29, sx=3, sy=3},
		{atlasOfs=156, flip=0, scx=0, scy=0, shx=0, shy=24, sx=4, sy=4},
		{atlasOfs=156, flip=0, scx=0, scy=0, shx=26, shy=22, sx=4, sy=4},
		[0]={atlasOfs=154, flip=0, scx=0, scy=0, shx=30, shy=10, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=31, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		[0]={atlasOfs=17, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		[0]={atlasOfs=9, flip=0, scx=0, scy=64, shx=0, shy=20, sx=32, sy=12}
	},
	{
		[0]={atlasOfs=17, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=136, flip=0, scx=0, scy=0, shx=30, shy=24, sx=2, sy=2},
		{atlasOfs=136, flip=0, scx=0, scy=0, shx=30, shy=20, sx=2, sy=2},
		{atlasOfs=135, flip=0, scx=0, scy=0, shx=26, shy=16, sx=2, sy=2},
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=4, shy=30, sx=2, sy=2},
		{atlasOfs=156, flip=0, scx=0, scy=0, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=18, shy=0, sx=4, sy=4},
		{atlasOfs=129, flip=0, scx=0, scy=0, shx=16, shy=28, sx=4, sy=4},
		[0]={atlasOfs=136, flip=0, scx=0, scy=0, shx=30, shy=22, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=17, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		[0]={atlasOfs=128, flip=0, scx=0, scy=0, shx=8, shy=20, sx=8, sy=8}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=109, flip=0, scx=8, scy=8, shx=28, shy=30, sx=2, sy=2},
		{atlasOfs=81, flip=0, scx=8, scy=8, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=109, flip=0, scx=8, scy=8, shx=26, shy=30, sx=2, sy=2},
		{atlasOfs=115, flip=0, scx=0, scy=0, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=135, flip=0, scx=0, scy=0, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=142, flip=0, scx=0, scy=0, shx=18, shy=28, sx=4, sy=4},
		{atlasOfs=142, flip=0, scx=0, scy=0, shx=26, shy=28, sx=4, sy=4},
		{atlasOfs=143, flip=0, scx=0, scy=0, shx=26, shy=28, sx=4, sy=4},
		{atlasOfs=156, flip=0, scx=0, scy=0, shx=18, shy=18, sx=4, sy=4},
		{atlasOfs=91, flip=0, scx=8, scy=0, shx=20, shy=30, sx=2, sy=2},
		{atlasOfs=153, flip=0, scx=8, scy=0, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=153, flip=0, scx=8, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=105, flip=0, scx=8, scy=0, shx=2, shy=31, sx=2, sy=1},
		{atlasOfs=104, flip=0, scx=8, scy=0, shx=14, shy=31, sx=2, sy=1},
		[0]={atlasOfs=113, flip=0, scx=8, scy=8, shx=4, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=25, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=175, flip=0, scx=0, scy=0, shx=0, shy=0, sx=16, sy=16},
		[0]={atlasOfs=175, flip=1, scx=0, scy=0, shx=0, shy=0, sx=16, sy=16}
	},
	{
		{atlasOfs=153, flip=2, scx=80, scy=144, shx=10, shy=30, sx=2, sy=2},
		{atlasOfs=126, flip=2, scx=64, scy=128, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=152, flip=0, scx=48, scy=112, shx=18, shy=8, sx=6, sy=6},
		{atlasOfs=127, flip=0, scx=32, scy=96, shx=0, shy=20, sx=8, sy=8},
		{atlasOfs=84, flip=2, scx=16, scy=80, shx=0, shy=20, sx=10, sy=10},
		{atlasOfs=97, flip=0, scx=8, scy=72, shx=21, shy=20, sx=9, sy=9},
		{atlasOfs=147, flip=0, scx=8, scy=72, shx=22, shy=20, sx=7, sy=7},
		{atlasOfs=154, flip=0, scx=8, scy=72, shx=18, shy=24, sx=5, sy=7},
		{atlasOfs=134, flip=0, scx=8, scy=72, shx=28, shy=14, sx=3, sy=9},
		{atlasOfs=30, flip=0, scx=8, scy=80, shx=31, shy=20, sx=1, sy=10},
		{atlasOfs=140, flip=0, scx=8, scy=96, shx=15, shy=20, sx=3, sy=8},
		{atlasOfs=155, flip=0, scx=8, scy=112, shx=18, shy=13, sx=5, sy=6},
		{atlasOfs=151, flip=0, scx=8, scy=112, shx=14, shy=18, sx=7, sy=6},
		{atlasOfs=111, flip=0, scx=8, scy=96, shx=0, shy=20, sx=9, sy=8},
		{atlasOfs=84, flip=0, scx=16, scy=80, shx=0, shy=20, sx=10, sy=10},
		{atlasOfs=127, flip=2, scx=32, scy=80, shx=0, shy=20, sx=8, sy=8},
		{atlasOfs=152, flip=2, scx=48, scy=80, shx=18, shy=8, sx=6, sy=6},
		{atlasOfs=126, flip=0, scx=64, scy=80, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=153, flip=0, scx=80, scy=80, shx=10, shy=30, sx=2, sy=2},
		[0]={atlasOfs=104, flip=0, scx=88, scy=152, shx=31, shy=12, sx=1, sy=1}
	},
	{
		{atlasOfs=136, flip=0, scx=16, scy=0, shx=20, shy=0, sx=8, sy=20},
		{atlasOfs=91, flip=0, scx=24, scy=0, shx=26, shy=0, sx=6, sy=20},
		{atlasOfs=94, flip=0, scx=24, scy=0, shx=26, shy=0, sx=6, sy=20},
		{atlasOfs=149, flip=0, scx=24, scy=0, shx=24, shy=15, sx=6, sy=8},
		{atlasOfs=109, flip=0, scx=24, scy=0, shx=0, shy=28, sx=6, sy=4},
		[0]={atlasOfs=133, flip=0, scx=16, scy=0, shx=20, shy=0, sx=8, sy=20}
	},
	{
		{atlasOfs=81, flip=0, scx=0, scy=0, shx=12, shy=24, sx=12, sy=8},
		{atlasOfs=44, flip=0, scx=16, scy=16, shx=20, shy=20, sx=12, sy=12},
		{atlasOfs=40, flip=0, scx=0, scy=0, shx=18, shy=20, sx=12, sy=12},
		{atlasOfs=134, flip=0, scx=0, scy=0, shx=22, shy=0, sx=10, sy=14},
		{atlasOfs=138, flip=0, scx=0, scy=0, shx=18, shy=18, sx=14, sy=14},
		{atlasOfs=131, flip=0, scx=0, scy=0, shx=20, shy=0, sx=12, sy=14},
		{atlasOfs=144, flip=0, scx=0, scy=0, shx=0, shy=18, sx=14, sy=14},
		{atlasOfs=143, flip=0, scx=0, scy=0, shx=18, shy=14, sx=14, sy=14},
		{atlasOfs=27, flip=0, scx=0, scy=0, shx=18, shy=20, sx=14, sy=12},
		{atlasOfs=135, flip=0, scx=0, scy=0, shx=0, shy=18, sx=14, sy=14},
		{atlasOfs=30, flip=0, scx=0, scy=16, shx=17, shy=20, sx=14, sy=12},
		{atlasOfs=130, flip=0, scx=0, scy=0, shx=20, shy=14, sx=12, sy=14},
		{atlasOfs=28, flip=0, scx=0, scy=16, shx=18, shy=20, sx=14, sy=12},
		{atlasOfs=102, flip=0, scx=16, scy=0, shx=20, shy=18, sx=12, sy=14},
		{atlasOfs=113, flip=0, scx=32, scy=0, shx=22, shy=18, sx=10, sy=14},
		{atlasOfs=121, flip=0, scx=0, scy=0, shx=0, shy=18, sx=14, sy=14},
		{atlasOfs=105, flip=0, scx=16, scy=0, shx=20, shy=18, sx=12, sy=14},
		{atlasOfs=121, flip=0, scx=0, scy=0, shx=14, shy=18, sx=14, sy=14},
		{atlasOfs=142, flip=0, scx=0, scy=0, shx=18, shy=0, sx=14, sy=14},
		{atlasOfs=128, flip=0, scx=0, scy=0, shx=20, shy=18, sx=12, sy=14},
		{atlasOfs=62, flip=0, scx=0, scy=0, shx=12, shy=20, sx=10, sy=12},
		{atlasOfs=150, flip=0, scx=16, scy=16, shx=24, shy=20, sx=6, sy=8},
		{atlasOfs=35, flip=0, scx=32, scy=32, shx=30, shy=30, sx=2, sy=2},
		[0]={atlasOfs=153, flip=0, scx=96, scy=48, shx=12, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=60, flip=0, scx=16, scy=16, shx=22, shy=20, sx=10, sy=12}
	},
	{
		{atlasOfs=41, flip=0, scx=32, scy=32, shx=18, shy=20, sx=12, sy=12},
		{atlasOfs=126, flip=0, scx=48, scy=48, shx=8, shy=20, sx=8, sy=8},
		{atlasOfs=157, flip=0, scx=64, scy=64, shx=22, shy=0, sx=4, sy=4},
		{atlasOfs=174, flip=0, scx=16, scy=16, shx=0, shy=0, sx=16, sy=16},
		{atlasOfs=42, flip=0, scx=32, scy=32, shx=18, shy=20, sx=12, sy=12},
		{atlasOfs=126, flip=0, scx=48, scy=48, shx=0, shy=20, sx=8, sy=8},
		{atlasOfs=157, flip=0, scx=64, scy=64, shx=26, shy=12, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=64, scy=64, shx=18, shy=12, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=64, scy=64, shx=20, shy=24, sx=4, sy=4},
		{atlasOfs=125, flip=0, scx=48, scy=48, shx=0, shy=20, sx=8, sy=8},
		{atlasOfs=122, flip=0, scx=64, scy=64, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=125, flip=0, scx=32, scy=64, shx=0, shy=20, sx=8, sy=8},
		{atlasOfs=122, flip=0, scx=48, scy=80, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=125, flip=0, scx=48, scy=48, shx=0, shy=20, sx=8, sy=8},
		{atlasOfs=122, flip=0, scx=64, scy=64, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=125, flip=0, scx=64, scy=64, shx=0, shy=20, sx=8, sy=8},
		{atlasOfs=60, flip=0, scx=32, scy=16, shx=12, shy=20, sx=10, sy=12},
		{atlasOfs=81, flip=0, scx=48, scy=32, shx=24, shy=20, sx=8, sy=10},
		{atlasOfs=113, flip=0, scx=48, scy=32, shx=15, shy=20, sx=7, sy=9},
		{atlasOfs=150, flip=0, scx=56, scy=40, shx=8, shy=24, sx=6, sy=8},
		{atlasOfs=150, flip=0, scx=56, scy=40, shx=14, shy=24, sx=6, sy=8},
		{atlasOfs=113, flip=0, scx=56, scy=40, shx=4, shy=30, sx=2, sy=2},
		[0]={atlasOfs=174, flip=0, scx=16, scy=16, shx=16, shy=16, sx=16, sy=16}
	},
	{
		[0]={atlasOfs=103, flip=0, scx=32, scy=0, shx=18, shy=0, sx=12, sy=22}
	},
	{
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=0, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=10, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		[0]={atlasOfs=91, flip=0, scx=0, scy=0, shx=4, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=117, flip=0, scx=0, scy=0, shx=14, shy=18, sx=14, sy=14}
	},
	{
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=24, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=10, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=135, flip=0, scx=0, scy=0, shx=30, shy=0, sx=2, sy=2},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=4, shy=30, sx=2, sy=2},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=10, shy=30, sx=2, sy=2},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=104, flip=0, scx=0, scy=0, shx=31, shy=0, sx=1, sy=2},
		[0]={atlasOfs=135, flip=0, scx=0, scy=0, shx=26, shy=16, sx=2, sy=2}
	},
	{
		{atlasOfs=63, flip=0, scx=16, scy=80, shx=0, shy=20, sx=14, sy=8},
		{atlasOfs=173, flip=0, scx=32, scy=16, shx=16, shy=16, sx=16, sy=16},
		{atlasOfs=136, flip=0, scx=32, scy=32, shx=0, shy=19, sx=14, sy=13},
		{atlasOfs=169, flip=0, scx=0, scy=0, shx=0, shy=0, sx=16, sy=20},
		{atlasOfs=139, flip=0, scx=16, scy=16, shx=18, shy=0, sx=14, sy=16},
		{atlasOfs=139, flip=0, scx=16, scy=32, shx=18, shy=16, sx=13, sy=16},
		{atlasOfs=140, flip=0, scx=16, scy=32, shx=18, shy=0, sx=13, sy=16},
		{atlasOfs=173, flip=0, scx=0, scy=32, shx=17, shy=0, sx=15, sy=15},
		{atlasOfs=106, flip=0, scx=0, scy=40, shx=16, shy=18, sx=15, sy=14},
		{atlasOfs=115, flip=0, scx=8, scy=40, shx=22, shy=18, sx=10, sy=14},
		{atlasOfs=114, flip=0, scx=8, scy=40, shx=22, shy=18, sx=10, sy=14},
		{atlasOfs=101, flip=0, scx=8, scy=56, shx=10, shy=20, sx=10, sy=8},
		{atlasOfs=101, flip=0, scx=8, scy=56, shx=0, shy=20, sx=10, sy=8},
		[0]={atlasOfs=23, flip=0, scx=0, scy=64, shx=20, shy=20, sx=12, sy=12}
	},
	{
		[0]={atlasOfs=0, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=32}
	},
	{
		[0]={atlasOfs=14, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		[0]={atlasOfs=3, flip=0, scx=24, scy=0, shx=0, shy=0, sx=29, sy=32}
	},
	{
		[0]={atlasOfs=81, flip=0, scx=0, scy=0, shx=0, shy=0, sx=24, sy=24}
	},
	{
		{atlasOfs=42, flip=0, scx=48, scy=0, shx=30, shy=20, sx=2, sy=10},
		{atlasOfs=86, flip=0, scx=48, scy=0, shx=29, shy=0, sx=3, sy=16},
		{atlasOfs=5, flip=0, scx=40, scy=0, shx=28, shy=0, sx=4, sy=20},
		{atlasOfs=3, flip=0, scx=48, scy=0, shx=29, shy=0, sx=3, sy=20},
		{atlasOfs=5, flip=0, scx=40, scy=0, shx=28, shy=0, sx=4, sy=20},
		{atlasOfs=147, flip=0, scx=40, scy=0, shx=22, shy=0, sx=5, sy=20},
		{atlasOfs=84, flip=0, scx=32, scy=0, shx=28, shy=0, sx=4, sy=20},
		{atlasOfs=83, flip=0, scx=48, scy=0, shx=28, shy=0, sx=4, sy=20},
		{atlasOfs=92, flip=0, scx=48, scy=0, shx=26, shy=0, sx=6, sy=20},
		{atlasOfs=81, flip=0, scx=16, scy=0, shx=24, shy=0, sx=8, sy=20},
		[0]={atlasOfs=100, flip=0, scx=48, scy=0, shx=30, shy=24, sx=2, sy=4}
	},
	{
		{atlasOfs=63, flip=0, scx=16, scy=80, shx=0, shy=20, sx=14, sy=8},
		{atlasOfs=125, flip=0, scx=32, scy=0, shx=20, shy=0, sx=12, sy=18},
		{atlasOfs=131, flip=0, scx=32, scy=16, shx=20, shy=14, sx=11, sy=15},
		{atlasOfs=127, flip=0, scx=32, scy=32, shx=20, shy=15, sx=11, sy=16},
		{atlasOfs=116, flip=0, scx=40, scy=32, shx=22, shy=18, sx=10, sy=14},
		{atlasOfs=149, flip=0, scx=16, scy=40, shx=18, shy=0, sx=13, sy=15},
		{atlasOfs=127, flip=0, scx=16, scy=40, shx=20, shy=0, sx=12, sy=15},
		{atlasOfs=125, flip=0, scx=0, scy=40, shx=20, shy=18, sx=12, sy=14},
		{atlasOfs=130, flip=0, scx=0, scy=40, shx=20, shy=0, sx=12, sy=14},
		{atlasOfs=73, flip=0, scx=8, scy=72, shx=10, shy=20, sx=10, sy=10},
		{atlasOfs=91, flip=0, scx=8, scy=72, shx=10, shy=20, sx=10, sy=10},
		{atlasOfs=141, flip=0, scx=8, scy=72, shx=0, shy=26, sx=10, sy=6},
		{atlasOfs=142, flip=0, scx=8, scy=72, shx=0, shy=20, sx=10, sy=6},
		[0]={atlasOfs=23, flip=0, scx=0, scy=64, shx=20, shy=20, sx=12, sy=12}
	},
	{
		{atlasOfs=148, flip=0, scx=8, scy=0, shx=20, shy=21, sx=6, sy=8},
		{atlasOfs=122, flip=0, scx=0, scy=0, shx=16, shy=20, sx=8, sy=8},
		{atlasOfs=122, flip=0, scx=0, scy=0, shx=24, shy=20, sx=8, sy=8},
		{atlasOfs=142, flip=0, scx=0, scy=8, shx=0, shy=26, sx=8, sy=6},
		{atlasOfs=101, flip=0, scx=0, scy=16, shx=0, shy=28, sx=8, sy=4},
		{atlasOfs=101, flip=0, scx=0, scy=16, shx=8, shy=28, sx=8, sy=4},
		{atlasOfs=108, flip=0, scx=8, scy=16, shx=0, shy=28, sx=6, sy=4},
		{atlasOfs=152, flip=0, scx=8, scy=8, shx=24, shy=14, sx=6, sy=6},
		{atlasOfs=61, flip=0, scx=16, scy=0, shx=28, shy=19, sx=4, sy=8},
		{atlasOfs=121, flip=0, scx=16, scy=0, shx=28, shy=24, sx=4, sy=8},
		{atlasOfs=118, flip=0, scx=16, scy=0, shx=28, shy=16, sx=4, sy=8},
		{atlasOfs=149, flip=0, scx=8, scy=0, shx=18, shy=15, sx=6, sy=8},
		{atlasOfs=124, flip=0, scx=0, scy=0, shx=24, shy=20, sx=8, sy=8},
		{atlasOfs=150, flip=0, scx=0, scy=8, shx=0, shy=18, sx=8, sy=6},
		{atlasOfs=149, flip=0, scx=0, scy=8, shx=14, shy=23, sx=8, sy=6},
		{atlasOfs=99, flip=0, scx=0, scy=16, shx=22, shy=28, sx=8, sy=4},
		{atlasOfs=141, flip=0, scx=16, scy=16, shx=26, shy=28, sx=4, sy=4},
		{atlasOfs=143, flip=0, scx=16, scy=16, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=97, flip=0, scx=16, scy=16, shx=21, shy=29, sx=4, sy=3},
		{atlasOfs=156, flip=0, scx=16, scy=16, shx=24, shy=26, sx=4, sy=4},
		{atlasOfs=156, flip=0, scx=16, scy=16, shx=16, shy=26, sx=4, sy=4},
		{atlasOfs=156, flip=0, scx=16, scy=16, shx=20, shy=26, sx=4, sy=4},
		{atlasOfs=156, flip=0, scx=16, scy=16, shx=8, shy=24, sx=4, sy=4},
		{atlasOfs=131, flip=0, scx=16, scy=16, shx=24, shy=29, sx=4, sy=3},
		{atlasOfs=81, flip=0, scx=24, scy=16, shx=27, shy=30, sx=3, sy=2},
		[0]={atlasOfs=125, flip=0, scx=16, scy=0, shx=16, shy=20, sx=4, sy=8}
	},
	{
		[0]={atlasOfs=84, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2}
	},
	{
		{atlasOfs=149, flip=1, scx=0, scy=0, shx=8, shy=18, sx=6, sy=8},
		{atlasOfs=148, flip=1, scx=0, scy=0, shx=26, shy=21, sx=6, sy=8},
		{atlasOfs=136, flip=0, scx=0, scy=0, shx=28, shy=12, sx=4, sy=6},
		{atlasOfs=148, flip=0, scx=0, scy=0, shx=26, shy=21, sx=6, sy=8},
		{atlasOfs=149, flip=0, scx=0, scy=0, shx=8, shy=18, sx=6, sy=8},
		[0]={atlasOfs=121, flip=0, scx=0, scy=0, shx=28, shy=16, sx=4, sy=8}
	},
	{
		{atlasOfs=156, flip=0, scx=160, scy=0, shx=26, shy=18, sx=4, sy=4},
		{atlasOfs=138, flip=0, scx=64, scy=0, shx=0, shy=0, sx=18, sy=20},
		{atlasOfs=168, flip=0, scx=64, scy=0, shx=16, shy=0, sx=16, sy=20},
		{atlasOfs=143, flip=0, scx=48, scy=0, shx=0, shy=0, sx=18, sy=20},
		{atlasOfs=101, flip=0, scx=64, scy=0, shx=24, shy=0, sx=8, sy=20},
		{atlasOfs=142, flip=0, scx=48, scy=0, shx=0, shy=0, sx=18, sy=20},
		{atlasOfs=168, flip=1, scx=64, scy=0, shx=16, shy=0, sx=16, sy=20},
		{atlasOfs=140, flip=0, scx=64, scy=0, shx=0, shy=0, sx=18, sy=20},
		{atlasOfs=47, flip=0, scx=128, scy=80, shx=24, shy=20, sx=8, sy=10},
		{atlasOfs=48, flip=0, scx=128, scy=80, shx=24, shy=20, sx=8, sy=10},
		{atlasOfs=92, flip=0, scx=80, scy=32, shx=0, shy=20, sx=10, sy=10},
		[0]={atlasOfs=153, flip=0, scx=176, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=46, flip=0, scx=144, scy=32, shx=28, shy=20, sx=4, sy=10},
		{atlasOfs=145, flip=0, scx=128, scy=32, shx=19, shy=20, sx=6, sy=9},
		{atlasOfs=29, flip=0, scx=88, scy=16, shx=21, shy=20, sx=11, sy=12},
		{atlasOfs=53, flip=0, scx=80, scy=16, shx=14, shy=20, sx=11, sy=12},
		{atlasOfs=111, flip=0, scx=80, scy=64, shx=9, shy=26, sx=12, sy=6},
		{atlasOfs=112, flip=0, scx=80, scy=64, shx=0, shy=20, sx=12, sy=6},
		{atlasOfs=141, flip=0, scx=96, scy=64, shx=0, shy=20, sx=10, sy=6},
		{atlasOfs=157, flip=0, scx=112, scy=48, shx=24, shy=20, sx=4, sy=4},
		[0]={atlasOfs=90, flip=0, scx=144, scy=32, shx=29, shy=0, sx=3, sy=10}
	},
	{
		{atlasOfs=100, flip=0, scx=16, scy=0, shx=24, shy=31, sx=4, sy=1},
		{atlasOfs=64, flip=0, scx=0, scy=0, shx=0, shy=31, sx=6, sy=1},
		{atlasOfs=100, flip=0, scx=0, scy=0, shx=24, shy=31, sx=4, sy=1},
		{atlasOfs=112, flip=0, scx=0, scy=0, shx=10, shy=26, sx=2, sy=1},
		[0]={atlasOfs=112, flip=0, scx=32, scy=0, shx=10, shy=26, sx=2, sy=1}
	},
	nil,
	{
		[0]={atlasOfs=9, flip=0, scx=0, scy=64, shx=0, shy=20, sx=32, sy=12}
	},
	{
		{atlasOfs=17, flip=0, scx=0, scy=64, shx=0, shy=20, sx=32, sy=12},
		{atlasOfs=13, flip=0, scx=0, scy=64, shx=0, shy=20, sx=32, sy=12},
		{atlasOfs=10, flip=0, scx=0, scy=64, shx=0, shy=20, sx=32, sy=12},
		{atlasOfs=16, flip=0, scx=0, scy=64, shx=0, shy=20, sx=32, sy=12},
		{atlasOfs=6, flip=0, scx=16, scy=0, shx=0, shy=0, sx=28, sy=30},
		{atlasOfs=5, flip=0, scx=16, scy=0, shx=0, shy=0, sx=28, sy=30},
		[0]={atlasOfs=12, flip=0, scx=0, scy=64, shx=0, shy=20, sx=32, sy=12}
	},
	{
		[0]={atlasOfs=97, flip=0, scx=0, scy=0, shx=0, shy=20, sx=12, sy=8}
	},
	{
		{atlasOfs=70, flip=0, scx=24, scy=0, shx=0, shy=0, sx=29, sy=20},
		{atlasOfs=34, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=22, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=9, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=18, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=19, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=30, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=29, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=71, flip=0, scx=0, scy=0, shx=0, shy=0, sx=29, sy=20},
		{atlasOfs=82, flip=0, scx=0, scy=16, shx=0, shy=0, sx=32, sy=18},
		{atlasOfs=89, flip=0, scx=24, scy=16, shx=0, shy=0, sx=29, sy=18},
		{atlasOfs=90, flip=0, scx=24, scy=16, shx=0, shy=0, sx=29, sy=18},
		{atlasOfs=121, flip=0, scx=72, scy=16, shx=0, shy=0, sx=23, sy=18},
		{atlasOfs=148, flip=0, scx=72, scy=16, shx=0, shy=0, sx=23, sy=15},
		[0]={atlasOfs=72, flip=0, scx=24, scy=0, shx=0, shy=0, sx=29, sy=20}
	},
	{
		[0]={atlasOfs=98, flip=0, scx=0, scy=0, shx=12, shy=26, sx=12, sy=6}
	},
	{
		[0]={atlasOfs=98, flip=0, scx=0, scy=0, shx=12, shy=26, sx=12, sy=6}
	},
	{
		{atlasOfs=129, flip=0, scx=32, scy=32, shx=28, shy=30, sx=2, sy=2},
		{atlasOfs=154, flip=0, scx=16, scy=16, shx=0, shy=24, sx=6, sy=6},
		{atlasOfs=85, flip=0, scx=0, scy=0, shx=10, shy=20, sx=10, sy=10},
		{atlasOfs=85, flip=0, scx=0, scy=0, shx=0, shy=20, sx=10, sy=10},
		{atlasOfs=83, flip=0, scx=0, scy=0, shx=20, shy=20, sx=10, sy=10},
		{atlasOfs=84, flip=0, scx=0, scy=0, shx=10, shy=20, sx=10, sy=10},
		{atlasOfs=83, flip=0, scx=0, scy=0, shx=10, shy=20, sx=10, sy=10},
		[0]={atlasOfs=154, flip=0, scx=16, scy=16, shx=12, shy=24, sx=6, sy=6}
	},
	{
		[0]={atlasOfs=149, flip=0, scx=0, scy=0, shx=0, shy=18, sx=8, sy=6}
	},
	{
		{atlasOfs=95, flip=0, scx=0, scy=0, shx=0, shy=16, sx=32, sy=16},
		{atlasOfs=169, flip=0, scx=128, scy=0, shx=16, shy=0, sx=16, sy=20},
		{atlasOfs=131, flip=0, scx=96, scy=0, shx=0, shy=0, sx=20, sy=20},
		{atlasOfs=55, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=18, flip=0, scx=0, scy=40, shx=0, shy=20, sx=32, sy=11},
		[0]={atlasOfs=18, flip=2, scx=0, scy=0, shx=0, shy=20, sx=32, sy=11}
	},
	{
		{atlasOfs=67, flip=0, scx=112, scy=48, shx=28, shy=20, sx=4, sy=8},
		{atlasOfs=132, flip=0, scx=96, scy=48, shx=8, shy=20, sx=8, sy=8},
		{atlasOfs=133, flip=0, scx=96, scy=48, shx=24, shy=20, sx=8, sy=8},
		{atlasOfs=135, flip=0, scx=96, scy=48, shx=22, shy=8, sx=8, sy=8},
		{atlasOfs=126, flip=0, scx=96, scy=0, shx=0, shy=0, sx=20, sy=20},
		{atlasOfs=33, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=35, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=37, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		[0]={atlasOfs=118, flip=0, scx=96, scy=0, shx=24, shy=0, sx=8, sy=16}
	},
	{
		[0]={atlasOfs=150, flip=0, scx=0, scy=0, shx=24, shy=0, sx=6, sy=8}
	},
	{
		{atlasOfs=129, flip=0, scx=128, scy=80, shx=28, shy=30, sx=2, sy=2},
		{atlasOfs=129, flip=0, scx=128, scy=80, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=132, flip=0, scx=128, scy=80, shx=30, shy=12, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=128, scy=80, shx=4, shy=30, sx=2, sy=2},
		[0]={atlasOfs=24, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=59, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=63, flip=0, scx=16, scy=0, shx=0, shy=0, sx=30, sy=20},
		{atlasOfs=127, flip=0, scx=96, scy=0, shx=0, shy=0, sx=20, sy=20},
		{atlasOfs=111, flip=0, scx=176, scy=0, shx=22, shy=0, sx=10, sy=20},
		{atlasOfs=147, flip=0, scx=216, scy=0, shx=27, shy=0, sx=5, sy=20},
		{atlasOfs=27, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		[0]={atlasOfs=57, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		[0]={atlasOfs=152, flip=0, scx=0, scy=0, shx=0, shy=24, sx=6, sy=6}
	},
	{
		{atlasOfs=132, flip=0, scx=16, scy=0, shx=20, shy=0, sx=10, sy=16},
		{atlasOfs=129, flip=0, scx=0, scy=16, shx=20, shy=16, sx=12, sy=14},
		{atlasOfs=59, flip=0, scx=0, scy=32, shx=20, shy=20, sx=12, sy=10},
		[0]={atlasOfs=90, flip=0, scx=16, scy=16, shx=22, shy=18, sx=10, sy=14}
	},
	{
		[0]={atlasOfs=36, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		[0]={atlasOfs=63, flip=0, scx=0, scy=0, shx=28, shy=20, sx=4, sy=8}
	},
	{
		{atlasOfs=81, flip=0, scx=80, scy=32, shx=0, shy=24, sx=12, sy=8},
		{atlasOfs=31, flip=0, scx=16, scy=32, shx=0, shy=20, sx=20, sy=10},
		{atlasOfs=28, flip=0, scx=32, scy=32, shx=0, shy=20, sx=18, sy=12},
		{atlasOfs=134, flip=0, scx=64, scy=32, shx=0, shy=18, sx=14, sy=14},
		{atlasOfs=129, flip=0, scx=88, scy=32, shx=20, shy=0, sx=11, sy=16},
		{atlasOfs=105, flip=0, scx=144, scy=32, shx=26, shy=0, sx=4, sy=16},
		{atlasOfs=60, flip=0, scx=176, scy=32, shx=31, shy=0, sx=1, sy=16},
		{atlasOfs=105, flip=1, scx=176, scy=32, shx=26, shy=0, sx=4, sy=16},
		{atlasOfs=132, flip=0, scx=176, scy=32, shx=20, shy=16, sx=10, sy=15},
		{atlasOfs=92, flip=0, scx=176, scy=32, shx=20, shy=20, sx=10, sy=10},
		{atlasOfs=110, flip=0, scx=176, scy=16, shx=30, shy=26, sx=2, sy=4},
		[0]={atlasOfs=149, flip=0, scx=160, scy=24, shx=17, shy=29, sx=3, sy=3}
	},
	{
		{atlasOfs=122, flip=0, scx=160, scy=0, shx=20, shy=0, sx=12, sy=20},
		{atlasOfs=124, flip=0, scx=160, scy=0, shx=20, shy=0, sx=12, sy=20},
		{atlasOfs=71, flip=0, scx=0, scy=144, shx=0, shy=30, sx=32, sy=2},
		{atlasOfs=8, flip=0, scx=0, scy=64, shx=0, shy=20, sx=32, sy=12},
		{atlasOfs=16, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=64, flip=0, scx=0, scy=0, shx=0, shy=0, sx=30, sy=20},
		{atlasOfs=67, flip=0, scx=0, scy=0, shx=0, shy=0, sx=30, sy=20},
		{atlasOfs=68, flip=0, scx=0, scy=0, shx=0, shy=0, sx=30, sy=20},
		[0]={atlasOfs=123, flip=0, scx=160, scy=0, shx=20, shy=0, sx=12, sy=20}
	},
	{
		[0]={atlasOfs=126, flip=0, scx=0, scy=0, shx=20, shy=0, sx=12, sy=16}
	},
	{
		[0]={atlasOfs=149, flip=0, scx=160, scy=24, shx=17, shy=29, sx=3, sy=3}
	},
	{
		{atlasOfs=8, flip=1, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=7, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=8, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=72, flip=0, scx=0, scy=72, shx=0, shy=30, sx=32, sy=2},
		{atlasOfs=18, flip=0, scx=0, scy=72, shx=0, shy=31, sx=32, sy=1},
		[0]={atlasOfs=125, flip=0, scx=48, scy=0, shx=0, shy=0, sx=20, sy=20}
	},
	{
		[0]={atlasOfs=135, flip=0, scx=0, scy=0, shx=28, shy=16, sx=4, sy=6}
	},
	{
		[0]={atlasOfs=12, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		[0]={atlasOfs=122, flip=0, scx=0, scy=0, shx=0, shy=20, sx=8, sy=8}
	},
	{
		[0]={atlasOfs=133, flip=0, scx=0, scy=0, shx=0, shy=0, sx=20, sy=20}
	},
	{
		{atlasOfs=140, flip=0, scx=0, scy=48, shx=18, shy=16, sx=14, sy=14},
		{atlasOfs=35, flip=0, scx=16, scy=16, shx=0, shy=20, sx=16, sy=12},
		{atlasOfs=170, flip=0, scx=0, scy=0, shx=0, shy=0, sx=20, sy=15},
		{atlasOfs=145, flip=0, scx=16, scy=0, shx=0, shy=18, sx=13, sy=14},
		{atlasOfs=172, flip=0, scx=0, scy=16, shx=0, shy=0, sx=18, sy=16},
		{atlasOfs=141, flip=0, scx=16, scy=0, shx=0, shy=0, sx=18, sy=20},
		{atlasOfs=139, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=20},
		{atlasOfs=32, flip=0, scx=48, scy=16, shx=18, shy=20, sx=14, sy=12},
		[0]={atlasOfs=116, flip=0, scx=16, scy=0, shx=22, shy=0, sx=10, sy=18}
	},
	{
		[0]={atlasOfs=124, flip=0, scx=0, scy=0, shx=16, shy=20, sx=8, sy=8}
	},
	{
		{atlasOfs=54, flip=0, scx=0, scy=16, shx=24, shy=28, sx=8, sy=4},
		{atlasOfs=136, flip=0, scx=0, scy=0, shx=22, shy=20, sx=8, sy=8},
		{atlasOfs=86, flip=0, scx=0, scy=0, shx=24, shy=19, sx=8, sy=9},
		[0]={atlasOfs=109, flip=0, scx=8, scy=16, shx=12, shy=28, sx=6, sy=4}
	},
	{
		[0]={atlasOfs=39, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		[0]={atlasOfs=69, flip=0, scx=0, scy=0, shx=24, shy=19, sx=8, sy=10}
	},
	{
		{atlasOfs=94, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=67, flip=3, scx=0, scy=0, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=122, flip=3, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=68, flip=0, scx=0, scy=0, shx=30, shy=16, sx=2, sy=4},
		{atlasOfs=88, flip=3, scx=0, scy=0, shx=30, shy=14, sx=2, sy=4},
		{atlasOfs=99, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=4},
		{atlasOfs=115, flip=3, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=94, flip=3, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=67, flip=0, scx=0, scy=0, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=122, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=68, flip=3, scx=16, scy=0, shx=30, shy=16, sx=2, sy=4},
		{atlasOfs=88, flip=0, scx=16, scy=0, shx=30, shy=14, sx=2, sy=4},
		{atlasOfs=99, flip=3, scx=16, scy=0, shx=30, shy=28, sx=2, sy=4},
		[0]={atlasOfs=115, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4}
	},
	{
		[0]={atlasOfs=38, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		[0]={atlasOfs=150, flip=0, scx=0, scy=0, shx=18, shy=0, sx=6, sy=8}
	},
	{
		[0]={atlasOfs=31, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		[0]={atlasOfs=48, flip=0, scx=0, scy=0, shx=12, shy=20, sx=12, sy=12}
	},
	{
		{atlasOfs=109, flip=0, scx=16, scy=16, shx=28, shy=30, sx=2, sy=2},
		{atlasOfs=81, flip=0, scx=16, scy=16, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=123, flip=0, scx=8, scy=8, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=6, shy=24, sx=6, sy=6},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=18, shy=20, sx=6, sy=6},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=24, shy=26, sx=6, sy=6},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=18, shy=26, sx=6, sy=6},
		[0]={atlasOfs=113, flip=0, scx=16, scy=16, shx=4, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=1, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=32}
	},
	{
		[0]={atlasOfs=126, flip=0, scx=0, scy=0, shx=20, shy=16, sx=12, sy=16}
	},
	{
		[0]={atlasOfs=42, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=53, flip=0, scx=72, scy=0, shx=25, shy=20, sx=7, sy=10},
		{atlasOfs=171, flip=0, scx=48, scy=0, shx=0, shy=0, sx=15, sy=20},
		{atlasOfs=114, flip=0, scx=8, scy=0, shx=0, shy=0, sx=22, sy=20},
		{atlasOfs=105, flip=0, scx=0, scy=16, shx=0, shy=0, sx=26, sy=18},
		{atlasOfs=97, flip=0, scx=48, scy=0, shx=0, shy=0, sx=25, sy=20},
		{atlasOfs=116, flip=0, scx=8, scy=0, shx=0, shy=0, sx=22, sy=20},
		{atlasOfs=102, flip=0, scx=0, scy=0, shx=0, shy=0, sx=26, sy=18},
		{atlasOfs=45, flip=0, scx=128, scy=0, shx=0, shy=20, sx=15, sy=10},
		[0]={atlasOfs=29, flip=0, scx=88, scy=0, shx=0, shy=20, sx=21, sy=10}
	},
	{
		[0]={atlasOfs=129, flip=0, scx=0, scy=0, shx=0, shy=20, sx=8, sy=8}
	},
	{
		[0]={atlasOfs=153, flip=0, scx=0, scy=0, shx=28, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=93, flip=0, scx=0, scy=0, shx=9, shy=20, sx=12, sy=8}
	},
	{
		[0]={atlasOfs=52, flip=0, scx=0, scy=0, shx=24, shy=20, sx=8, sy=10}
	},
	{
		[0]={atlasOfs=52, flip=0, scx=0, scy=0, shx=24, shy=20, sx=8, sy=10}
	},
	{
		[0]={atlasOfs=82, flip=0, scx=0, scy=0, shx=26, shy=18, sx=6, sy=10}
	},
	{
		[0]={atlasOfs=129, flip=0, scx=0, scy=0, shx=8, shy=20, sx=8, sy=8}
	},
	{
		[0]={atlasOfs=129, flip=0, scx=0, scy=0, shx=8, shy=20, sx=8, sy=8}
	},
	{
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=28, shy=20, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=16, shy=20, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=20, shy=20, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=12, shy=18, sx=4, sy=4},
		[0]={atlasOfs=157, flip=0, scx=0, scy=0, shx=0, shy=22, sx=4, sy=4}
	},
	{
		[0]={atlasOfs=84, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2}
	},
	{
		{atlasOfs=111, flip=0, scx=0, scy=0, shx=0, shy=0, sx=22, sy=20},
		{atlasOfs=129, flip=0, scx=8, scy=0, shx=0, shy=0, sx=20, sy=20},
		[0]={atlasOfs=110, flip=0, scx=0, scy=0, shx=0, shy=0, sx=22, sy=20}
	},
	{
		{atlasOfs=113, flip=0, scx=0, scy=0, shx=0, shy=0, sx=22, sy=20},
		{atlasOfs=112, flip=0, scx=0, scy=0, shx=0, shy=0, sx=22, sy=20},
		[0]={atlasOfs=128, flip=0, scx=8, scy=0, shx=0, shy=0, sx=20, sy=20}
	},
	{
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=4, shy=22, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=24, shy=24, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=16, shy=24, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=12, shy=22, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=8, shy=22, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=28, shy=24, sx=4, sy=4},
		{atlasOfs=121, flip=0, scx=8, scy=8, shx=30, shy=12, sx=2, sy=3},
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=26, shy=30, sx=2, sy=2},
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=14, shy=30, sx=2, sy=2},
		[0]={atlasOfs=113, flip=0, scx=0, scy=0, shx=15, shy=29, sx=4, sy=3}
	},
	{
		[0]={atlasOfs=50, flip=0, scx=96, scy=0, shx=12, shy=20, sx=12, sy=12}
	},
	{
		[0]={atlasOfs=15, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		[0]={atlasOfs=168, flip=0, scx=0, scy=0, shx=0, shy=0, sx=16, sy=20}
	},
	{
		{atlasOfs=79, flip=0, scx=0, scy=0, shx=31, shy=30, sx=1, sy=2},
		{atlasOfs=74, flip=0, scx=0, scy=0, shx=29, shy=18, sx=1, sy=2},
		{atlasOfs=102, flip=0, scx=0, scy=0, shx=31, shy=3, sx=1, sy=2},
		[0]={atlasOfs=73, flip=0, scx=0, scy=0, shx=29, shy=18, sx=1, sy=2}
	},
	{
		[0]={atlasOfs=13, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=151, flip=0, scx=0, scy=0, shx=18, shy=6, sx=8, sy=6},
		{atlasOfs=142, flip=1, scx=0, scy=0, shx=10, shy=20, sx=8, sy=7},
		{atlasOfs=145, flip=0, scx=8, scy=16, shx=25, shy=27, sx=6, sy=5},
		{atlasOfs=142, flip=0, scx=0, scy=0, shx=10, shy=20, sx=8, sy=7},
		{atlasOfs=151, flip=1, scx=0, scy=0, shx=18, shy=6, sx=8, sy=6},
		{atlasOfs=61, flip=0, scx=16, scy=0, shx=28, shy=27, sx=4, sy=5},
		{atlasOfs=97, flip=0, scx=24, scy=0, shx=29, shy=29, sx=1, sy=3},
		{atlasOfs=93, flip=1, scx=24, scy=0, shx=31, shy=28, sx=1, sy=4},
		{atlasOfs=79, flip=0, scx=24, scy=0, shx=31, shy=24, sx=1, sy=6},
		{atlasOfs=69, flip=1, scx=24, scy=0, shx=31, shy=0, sx=1, sy=8},
		{atlasOfs=79, flip=0, scx=24, scy=16, shx=31, shy=24, sx=1, sy=6},
		{atlasOfs=151, flip=0, scx=8, scy=0, shx=0, shy=24, sx=5, sy=8},
		{atlasOfs=151, flip=0, scx=8, scy=0, shx=5, shy=24, sx=5, sy=8},
		{atlasOfs=155, flip=0, scx=8, scy=0, shx=10, shy=18, sx=5, sy=6},
		{atlasOfs=151, flip=0, scx=8, scy=0, shx=26, shy=18, sx=5, sy=8},
		{atlasOfs=151, flip=0, scx=8, scy=0, shx=26, shy=0, sx=5, sy=8},
		{atlasOfs=152, flip=0, scx=8, scy=0, shx=23, shy=0, sx=5, sy=8},
		{atlasOfs=151, flip=0, scx=8, scy=0, shx=15, shy=24, sx=5, sy=8},
		{atlasOfs=69, flip=0, scx=16, scy=0, shx=31, shy=0, sx=1, sy=8},
		{atlasOfs=79, flip=1, scx=16, scy=16, shx=31, shy=24, sx=1, sy=6},
		{atlasOfs=93, flip=0, scx=16, scy=32, shx=31, shy=28, sx=1, sy=4},
		{atlasOfs=97, flip=1, scx=16, scy=40, shx=29, shy=29, sx=1, sy=3},
		[0]={atlasOfs=61, flip=1, scx=16, scy=0, shx=28, shy=27, sx=4, sy=5}
	},
	{
		[0]={atlasOfs=15, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=93, flip=1, scx=8, scy=0, shx=31, shy=24, sx=1, sy=4},
		[0]={atlasOfs=93, flip=0, scx=0, scy=0, shx=31, shy=24, sx=1, sy=4}
	},
	{
		{atlasOfs=79, flip=0, scx=0, scy=0, shx=31, shy=30, sx=1, sy=2},
		{atlasOfs=74, flip=0, scx=0, scy=0, shx=29, shy=18, sx=1, sy=2},
		{atlasOfs=102, flip=0, scx=0, scy=0, shx=31, shy=3, sx=1, sy=2},
		{atlasOfs=106, flip=0, scx=0, scy=0, shx=30, shy=8, sx=2, sy=4},
		{atlasOfs=106, flip=0, scx=0, scy=0, shx=30, shy=4, sx=2, sy=4},
		{atlasOfs=108, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=4},
		{atlasOfs=109, flip=0, scx=0, scy=0, shx=24, shy=28, sx=2, sy=4},
		[0]={atlasOfs=73, flip=0, scx=0, scy=0, shx=29, shy=18, sx=1, sy=2}
	},
	{
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2},
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=20, shy=30, sx=2, sy=2},
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=22, shy=30, sx=2, sy=2},
		[0]={atlasOfs=153, flip=0, scx=0, scy=0, shx=8, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=10, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=42, flip=0, scx=32, scy=0, shx=10, shy=30, sx=4, sy=2},
		{atlasOfs=93, flip=0, scx=32, scy=0, shx=19, shy=29, sx=4, sy=3},
		{atlasOfs=26, flip=0, scx=8, scy=16, shx=16, shy=31, sx=6, sy=1},
		{atlasOfs=93, flip=1, scx=0, scy=0, shx=19, shy=29, sx=4, sy=3},
		{atlasOfs=42, flip=1, scx=0, scy=0, shx=10, shy=30, sx=4, sy=2},
		{atlasOfs=105, flip=0, scx=16, scy=0, shx=4, shy=31, sx=2, sy=1},
		{atlasOfs=108, flip=0, scx=0, scy=0, shx=24, shy=28, sx=6, sy=4},
		{atlasOfs=105, flip=0, scx=32, scy=24, shx=14, shy=31, sx=2, sy=1},
		{atlasOfs=116, flip=0, scx=16, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=93, flip=3, scx=16, scy=0, shx=23, shy=29, sx=4, sy=3},
		{atlasOfs=45, flip=0, scx=16, scy=0, shx=8, shy=30, sx=4, sy=2},
		{atlasOfs=48, flip=3, scx=16, scy=0, shx=24, shy=30, sx=4, sy=2},
		{atlasOfs=68, flip=0, scx=24, scy=0, shx=18, shy=30, sx=3, sy=2},
		{atlasOfs=150, flip=3, scx=32, scy=0, shx=30, shy=6, sx=2, sy=2},
		{atlasOfs=104, flip=0, scx=40, scy=8, shx=31, shy=14, sx=1, sy=1},
		{atlasOfs=105, flip=3, scx=16, scy=0, shx=14, shy=31, sx=2, sy=1},
		{atlasOfs=116, flip=3, scx=16, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=93, flip=0, scx=16, scy=8, shx=23, shy=29, sx=4, sy=3},
		{atlasOfs=45, flip=3, scx=16, scy=16, shx=8, shy=30, sx=4, sy=2},
		{atlasOfs=48, flip=0, scx=16, scy=16, shx=24, shy=30, sx=4, sy=2},
		{atlasOfs=68, flip=3, scx=16, scy=16, shx=18, shy=30, sx=3, sy=2},
		{atlasOfs=150, flip=0, scx=16, scy=16, shx=30, shy=6, sx=2, sy=2},
		{atlasOfs=104, flip=3, scx=16, scy=16, shx=31, shy=14, sx=1, sy=1},
		[0]={atlasOfs=105, flip=1, scx=32, scy=0, shx=4, shy=31, sx=2, sy=1}
	},
	{
		{atlasOfs=66, flip=0, scx=0, scy=0, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=94, flip=0, scx=0, scy=0, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=122, flip=0, scx=0, scy=0, shx=20, shy=28, sx=4, sy=4},
		{atlasOfs=122, flip=0, scx=0, scy=0, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=92, flip=0, scx=16, scy=0, shx=22, shy=30, sx=2, sy=2},
		[0]={atlasOfs=68, flip=0, scx=0, scy=0, shx=28, shy=28, sx=4, sy=4}
	},
	{
		[0]={atlasOfs=11, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=156, flip=0, scx=0, scy=112, shx=22, shy=0, sx=4, sy=6},
		{atlasOfs=56, flip=0, scx=0, scy=80, shx=28, shy=20, sx=4, sy=10},
		{atlasOfs=106, flip=0, scx=0, scy=32, shx=26, shy=0, sx=4, sy=16},
		[0]={atlasOfs=124, flip=0, scx=0, scy=128, shx=20, shy=28, sx=4, sy=4}
	},
	{
		[0]={atlasOfs=154, flip=0, scx=0, scy=0, shx=6, shy=24, sx=6, sy=6}
	},
	{
		{atlasOfs=81, flip=0, scx=16, scy=16, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=123, flip=0, scx=8, scy=8, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=6, shy=24, sx=6, sy=6},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=18, shy=20, sx=6, sy=6},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=24, shy=26, sx=6, sy=6},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=18, shy=26, sx=6, sy=6},
		[0]={atlasOfs=109, flip=0, scx=16, scy=16, shx=28, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=19, flip=0, scx=16, scy=64, shx=0, shy=20, sx=28, sy=12}
	},
	{
		[0]={atlasOfs=15, flip=0, scx=0, scy=64, shx=0, shy=20, sx=32, sy=12}
	},
	{
		[0]={atlasOfs=154, flip=0, scx=0, scy=0, shx=30, shy=22, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=122, flip=0, scx=0, scy=0, shx=28, shy=28, sx=4, sy=4}
	},
	{
		{atlasOfs=97, flip=0, scx=8, scy=8, shx=14, shy=30, sx=2, sy=2},
		{atlasOfs=124, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=123, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		[0]={atlasOfs=98, flip=0, scx=8, scy=8, shx=28, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2},
		[0]={atlasOfs=154, flip=0, scx=0, scy=0, shx=30, shy=2, sx=2, sy=2}
	},
	{
		{atlasOfs=97, flip=0, scx=8, scy=8, shx=14, shy=30, sx=2, sy=2},
		{atlasOfs=124, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=123, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		[0]={atlasOfs=98, flip=0, scx=8, scy=8, shx=28, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=107, flip=0, scx=0, scy=8, shx=28, shy=18, sx=2, sy=1},
		[0]={atlasOfs=107, flip=0, scx=0, scy=8, shx=30, shy=18, sx=2, sy=1}
	},
	{
		{atlasOfs=97, flip=0, scx=8, scy=8, shx=14, shy=30, sx=2, sy=2},
		{atlasOfs=124, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=123, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		[0]={atlasOfs=98, flip=0, scx=8, scy=8, shx=28, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=154, flip=0, scx=0, scy=0, shx=30, shy=12, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=97, flip=0, scx=0, scy=0, shx=25, shy=29, sx=4, sy=3}
	},
	{
		{atlasOfs=124, flip=0, scx=0, scy=0, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=124, flip=0, scx=0, scy=0, shx=24, shy=28, sx=4, sy=4},
		{atlasOfs=125, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=125, flip=0, scx=0, scy=0, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=125, flip=0, scx=0, scy=0, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=124, flip=0, scx=0, scy=0, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=91, flip=0, scx=16, scy=0, shx=4, shy=30, sx=2, sy=2},
		[0]={atlasOfs=123, flip=0, scx=0, scy=0, shx=24, shy=28, sx=4, sy=4}
	},
	{
		{atlasOfs=154, flip=0, scx=0, scy=0, shx=30, shy=18, sx=2, sy=2},
		{atlasOfs=154, flip=0, scx=0, scy=0, shx=30, shy=8, sx=2, sy=2},
		[0]={atlasOfs=154, flip=0, scx=0, scy=0, shx=30, shy=4, sx=2, sy=2}
	},
	{
		{atlasOfs=154, flip=0, scx=24, scy=64, shx=30, shy=0, sx=2, sy=2},
		{atlasOfs=154, flip=0, scx=24, scy=64, shx=30, shy=6, sx=2, sy=2},
		{atlasOfs=154, flip=0, scx=24, scy=64, shx=30, shy=16, sx=2, sy=2},
		{atlasOfs=154, flip=0, scx=24, scy=56, shx=30, shy=14, sx=2, sy=2},
		{atlasOfs=124, flip=0, scx=16, scy=32, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=122, flip=0, scx=16, scy=32, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=98, flip=0, scx=24, scy=24, shx=8, shy=27, sx=4, sy=5},
		{atlasOfs=120, flip=0, scx=24, scy=16, shx=28, shy=26, sx=4, sy=6},
		{atlasOfs=80, flip=0, scx=8, scy=48, shx=26, shy=28, sx=6, sy=4},
		{atlasOfs=108, flip=0, scx=8, scy=48, shx=12, shy=28, sx=6, sy=4},
		{atlasOfs=147, flip=0, scx=8, scy=40, shx=22, shy=27, sx=6, sy=5},
		{atlasOfs=143, flip=0, scx=8, scy=16, shx=0, shy=20, sx=7, sy=8},
		{atlasOfs=145, flip=0, scx=8, scy=16, shx=25, shy=20, sx=7, sy=7},
		{atlasOfs=148, flip=0, scx=0, scy=8, shx=23, shy=14, sx=7, sy=7},
		{atlasOfs=141, flip=0, scx=0, scy=0, shx=10, shy=20, sx=7, sy=8},
		{atlasOfs=98, flip=0, scx=8, scy=24, shx=8, shy=27, sx=4, sy=5},
		{atlasOfs=120, flip=0, scx=8, scy=16, shx=28, shy=26, sx=4, sy=6},
		{atlasOfs=115, flip=0, scx=24, scy=48, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=116, flip=0, scx=24, scy=48, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=131, flip=0, scx=24, scy=40, shx=16, shy=27, sx=4, sy=5},
		{atlasOfs=151, flip=0, scx=16, scy=16, shx=10, shy=24, sx=5, sy=8},
		{atlasOfs=154, flip=0, scx=16, scy=16, shx=23, shy=24, sx=5, sy=7},
		{atlasOfs=155, flip=0, scx=24, scy=8, shx=18, shy=0, sx=5, sy=7},
		{atlasOfs=152, flip=0, scx=24, scy=0, shx=18, shy=0, sx=5, sy=8},
		{atlasOfs=154, flip=0, scx=40, scy=24, shx=30, shy=14, sx=2, sy=2},
		{atlasOfs=70, flip=2, scx=40, scy=16, shx=30, shy=29, sx=2, sy=1},
		[0]={atlasOfs=70, flip=0, scx=24, scy=72, shx=30, shy=29, sx=2, sy=1}
	},
	{
		{atlasOfs=43, flip=0, scx=0, scy=0, shx=18, shy=28, sx=2, sy=4},
		[0]={atlasOfs=73, flip=0, scx=0, scy=0, shx=30, shy=26, sx=2, sy=4}
	},
	{
		{atlasOfs=94, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=67, flip=3, scx=0, scy=0, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=122, flip=3, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=68, flip=0, scx=0, scy=0, shx=30, shy=16, sx=2, sy=4},
		{atlasOfs=88, flip=3, scx=0, scy=0, shx=30, shy=14, sx=2, sy=4},
		{atlasOfs=99, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=4},
		[0]={atlasOfs=115, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4}
	},
	{
		{atlasOfs=100, flip=0, scx=0, scy=0, shx=30, shy=16, sx=2, sy=4},
		[0]={atlasOfs=128, flip=0, scx=0, scy=8, shx=30, shy=9, sx=2, sy=3}
	},
	{
		[0]={atlasOfs=73, flip=0, scx=0, scy=16, shx=0, shy=30, sx=32, sy=2}
	},
	{
		{atlasOfs=39, flip=0, scx=0, scy=0, shx=0, shy=20, sx=32, sy=6},
		{atlasOfs=37, flip=0, scx=0, scy=0, shx=0, shy=20, sx=32, sy=6},
		{atlasOfs=36, flip=0, scx=0, scy=0, shx=0, shy=20, sx=32, sy=6},
		{atlasOfs=33, flip=0, scx=0, scy=0, shx=0, shy=20, sx=32, sy=6},
		{atlasOfs=33, flip=0, scx=0, scy=0, shx=0, shy=26, sx=32, sy=6},
		{atlasOfs=34, flip=0, scx=0, scy=0, shx=0, shy=20, sx=32, sy=6},
		{atlasOfs=34, flip=0, scx=0, scy=0, shx=0, shy=26, sx=32, sy=6},
		{atlasOfs=36, flip=0, scx=0, scy=0, shx=0, shy=26, sx=32, sy=6},
		[0]={atlasOfs=37, flip=0, scx=0, scy=0, shx=0, shy=26, sx=32, sy=6}
	},
	{
		{atlasOfs=115, flip=0, scx=0, scy=0, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=109, flip=0, scx=8, scy=8, shx=26, shy=30, sx=2, sy=2},
		{atlasOfs=81, flip=0, scx=8, scy=8, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=109, flip=0, scx=8, scy=8, shx=28, shy=30, sx=2, sy=2},
		{atlasOfs=113, flip=0, scx=8, scy=8, shx=4, shy=30, sx=2, sy=2},
		[0]={atlasOfs=122, flip=0, scx=0, scy=0, shx=12, shy=28, sx=4, sy=4}
	},
	{
		{atlasOfs=85, flip=0, scx=0, scy=0, shx=9, shy=30, sx=3, sy=2},
		{atlasOfs=85, flip=0, scx=8, scy=0, shx=12, shy=30, sx=3, sy=2},
		[0]={atlasOfs=85, flip=0, scx=0, scy=0, shx=6, shy=30, sx=3, sy=2}
	},
	{
		[0]={atlasOfs=41, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=110, flip=0, scx=0, scy=16, shx=6, shy=28, sx=6, sy=4},
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=24, shy=12, sx=6, sy=6},
		{atlasOfs=146, flip=0, scx=0, scy=0, shx=28, shy=0, sx=4, sy=6},
		{atlasOfs=144, flip=0, scx=0, scy=0, shx=28, shy=6, sx=4, sy=6},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=28, shy=0, sx=4, sy=6},
		{atlasOfs=124, flip=0, scx=16, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=126, flip=0, scx=16, scy=0, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=110, flip=0, scx=32, scy=16, shx=30, shy=22, sx=2, sy=4},
		[0]={atlasOfs=91, flip=0, scx=32, scy=32, shx=12, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=152, flip=0, scx=32, scy=32, shx=6, shy=30, sx=2, sy=2},
		{atlasOfs=147, flip=0, scx=24, scy=0, shx=29, shy=26, sx=3, sy=6},
		{atlasOfs=113, flip=0, scx=8, scy=16, shx=7, shy=28, sx=5, sy=4},
		{atlasOfs=69, flip=0, scx=0, scy=24, shx=24, shy=29, sx=6, sy=3},
		[0]={atlasOfs=107, flip=0, scx=32, scy=40, shx=26, shy=18, sx=2, sy=1}
	},
	{
		[0]={atlasOfs=109, flip=0, scx=0, scy=0, shx=16, shy=0, sx=16, sy=20}
	},
	{
		{atlasOfs=94, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=67, flip=3, scx=0, scy=0, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=122, flip=3, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=68, flip=0, scx=0, scy=0, shx=30, shy=16, sx=2, sy=4},
		{atlasOfs=88, flip=3, scx=0, scy=0, shx=30, shy=14, sx=2, sy=4},
		{atlasOfs=99, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=4},
		{atlasOfs=115, flip=3, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=94, flip=3, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=67, flip=0, scx=0, scy=0, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=122, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=68, flip=3, scx=16, scy=0, shx=30, shy=16, sx=2, sy=4},
		{atlasOfs=88, flip=0, scx=16, scy=0, shx=30, shy=14, sx=2, sy=4},
		{atlasOfs=99, flip=3, scx=16, scy=0, shx=30, shy=28, sx=2, sy=4},
		[0]={atlasOfs=115, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4}
	},
	{
		{atlasOfs=6, flip=0, scx=0, scy=16, shx=0, shy=30, sx=32, sy=2},
		{atlasOfs=55, flip=0, scx=0, scy=16, shx=0, shy=28, sx=32, sy=2},
		{atlasOfs=56, flip=0, scx=0, scy=16, shx=0, shy=30, sx=32, sy=2},
		{atlasOfs=55, flip=0, scx=0, scy=16, shx=0, shy=30, sx=32, sy=2},
		{atlasOfs=70, flip=0, scx=0, scy=16, shx=0, shy=30, sx=32, sy=2},
		[0]={atlasOfs=5, flip=0, scx=0, scy=16, shx=0, shy=30, sx=32, sy=2}
	},
	{
		[0]={atlasOfs=36, flip=0, scx=0, scy=0, shx=0, shy=26, sx=32, sy=6}
	},
	{
		{atlasOfs=115, flip=0, scx=0, scy=0, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=109, flip=0, scx=8, scy=8, shx=26, shy=30, sx=2, sy=2},
		{atlasOfs=81, flip=0, scx=8, scy=8, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=109, flip=0, scx=8, scy=8, shx=28, shy=30, sx=2, sy=2},
		{atlasOfs=113, flip=0, scx=8, scy=8, shx=4, shy=30, sx=2, sy=2},
		[0]={atlasOfs=122, flip=0, scx=0, scy=0, shx=12, shy=28, sx=4, sy=4}
	},
	{
		[0]={atlasOfs=63, flip=0, scx=0, scy=16, shx=0, shy=30, sx=32, sy=2}
	},
	{
		[0]={atlasOfs=52, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=126, flip=0, scx=0, scy=0, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=137, flip=0, scx=0, scy=0, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=138, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=137, flip=0, scx=0, scy=0, shx=24, shy=28, sx=4, sy=4},
		{atlasOfs=136, flip=0, scx=0, scy=0, shx=26, shy=28, sx=4, sy=4},
		{atlasOfs=91, flip=0, scx=16, scy=0, shx=14, shy=30, sx=2, sy=2},
		[0]={atlasOfs=132, flip=0, scx=0, scy=0, shx=12, shy=28, sx=4, sy=4}
	},
	{
		{atlasOfs=136, flip=0, scx=0, scy=0, shx=30, shy=22, sx=2, sy=2},
		{atlasOfs=136, flip=0, scx=0, scy=0, shx=30, shy=24, sx=2, sy=2},
		{atlasOfs=136, flip=0, scx=0, scy=0, shx=30, shy=20, sx=2, sy=2},
		{atlasOfs=135, flip=0, scx=0, scy=0, shx=26, shy=16, sx=2, sy=2},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=30, shy=24, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=10, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=135, flip=0, scx=0, scy=0, shx=30, shy=0, sx=2, sy=2},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=4, shy=30, sx=2, sy=2},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=10, shy=30, sx=2, sy=2},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=104, flip=0, scx=0, scy=0, shx=31, shy=0, sx=1, sy=2},
		[0]={atlasOfs=91, flip=0, scx=0, scy=0, shx=14, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=153, flip=0, scx=32, scy=32, shx=30, shy=2, sx=2, sy=2},
		{atlasOfs=53, flip=0, scx=32, scy=32, shx=12, shy=30, sx=2, sy=2},
		{atlasOfs=153, flip=0, scx=32, scy=32, shx=30, shy=6, sx=2, sy=2},
		{atlasOfs=153, flip=0, scx=32, scy=32, shx=30, shy=10, sx=2, sy=2},
		{atlasOfs=153, flip=0, scx=32, scy=32, shx=30, shy=8, sx=2, sy=2},
		{atlasOfs=153, flip=0, scx=32, scy=32, shx=30, shy=0, sx=2, sy=2},
		{atlasOfs=153, flip=0, scx=32, scy=32, shx=30, shy=4, sx=2, sy=2},
		{atlasOfs=136, flip=0, scx=24, scy=24, shx=22, shy=28, sx=4, sy=4},
		{atlasOfs=140, flip=0, scx=16, scy=16, shx=0, shy=27, sx=6, sy=5},
		{atlasOfs=144, flip=0, scx=8, scy=8, shx=20, shy=7, sx=8, sy=7},
		{atlasOfs=110, flip=0, scx=0, scy=0, shx=10, shy=20, sx=10, sy=8},
		[0]={atlasOfs=152, flip=0, scx=32, scy=32, shx=12, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=114, flip=0, scx=0, scy=0, shx=8, shy=20, sx=8, sy=8}
	},
	{
		[0]={atlasOfs=152, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=93, flip=0, scx=8, scy=0, shx=31, shy=20, sx=1, sy=4},
		{atlasOfs=89, flip=0, scx=8, scy=0, shx=31, shy=26, sx=1, sy=4},
		[0]={atlasOfs=102, flip=0, scx=8, scy=0, shx=31, shy=15, sx=1, sy=2}
	},
	{
		{atlasOfs=109, flip=0, scx=0, scy=0, shx=0, shy=0, sx=16, sy=28},
		{atlasOfs=108, flip=0, scx=0, scy=0, shx=0, shy=0, sx=16, sy=28},
		[0]={atlasOfs=108, flip=0, scx=0, scy=0, shx=16, shy=0, sx=16, sy=28}
	},
	{
		{atlasOfs=109, flip=0, scx=16, scy=16, shx=28, shy=30, sx=2, sy=2},
		{atlasOfs=81, flip=0, scx=16, scy=16, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=123, flip=0, scx=8, scy=8, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=6, shy=24, sx=6, sy=6},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=18, shy=20, sx=6, sy=6},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=24, shy=26, sx=6, sy=6},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=18, shy=26, sx=6, sy=6},
		[0]={atlasOfs=113, flip=0, scx=16, scy=16, shx=4, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=154, flip=0, scx=0, scy=0, shx=24, shy=0, sx=6, sy=6},
		{atlasOfs=145, flip=0, scx=0, scy=8, shx=13, shy=27, sx=6, sy=5},
		{atlasOfs=133, flip=0, scx=8, scy=8, shx=20, shy=28, sx=4, sy=4},
		{atlasOfs=152, flip=0, scx=8, scy=24, shx=14, shy=30, sx=2, sy=2},
		[0]={atlasOfs=153, flip=0, scx=0, scy=0, shx=0, shy=18, sx=6, sy=6}
	},
	{
		{atlasOfs=109, flip=0, scx=8, scy=8, shx=26, shy=30, sx=2, sy=2},
		{atlasOfs=115, flip=0, scx=0, scy=0, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=135, flip=0, scx=0, scy=0, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=136, flip=0, scx=0, scy=0, shx=14, shy=28, sx=4, sy=4},
		{atlasOfs=134, flip=0, scx=0, scy=0, shx=22, shy=14, sx=4, sy=4},
		{atlasOfs=133, flip=0, scx=0, scy=0, shx=24, shy=28, sx=4, sy=4},
		{atlasOfs=136, flip=0, scx=0, scy=0, shx=18, shy=28, sx=4, sy=4},
		[0]={atlasOfs=81, flip=0, scx=8, scy=8, shx=30, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=68, flip=0, scx=0, scy=0, shx=16, shy=26, sx=2, sy=6},
		{atlasOfs=40, flip=0, scx=0, scy=0, shx=30, shy=20, sx=2, sy=12},
		{atlasOfs=62, flip=0, scx=0, scy=0, shx=30, shy=0, sx=2, sy=20},
		{atlasOfs=66, flip=0, scx=0, scy=16, shx=30, shy=0, sx=2, sy=18},
		{atlasOfs=87, flip=0, scx=0, scy=48, shx=30, shy=0, sx=2, sy=14},
		{atlasOfs=73, flip=0, scx=0, scy=96, shx=30, shy=18, sx=2, sy=8},
		{atlasOfs=152, flip=0, scx=0, scy=144, shx=8, shy=30, sx=2, sy=2},
		{atlasOfs=105, flip=0, scx=0, scy=152, shx=16, shy=31, sx=2, sy=1},
		[0]={atlasOfs=152, flip=0, scx=0, scy=0, shx=2, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=65, flip=0, scx=40, scy=40, shx=30, shy=29, sx=2, sy=3},
		{atlasOfs=123, flip=0, scx=32, scy=32, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=46, flip=0, scx=8, scy=32, shx=19, shy=29, sx=7, sy=3},
		{atlasOfs=110, flip=0, scx=8, scy=24, shx=0, shy=28, sx=6, sy=4},
		{atlasOfs=101, flip=0, scx=0, scy=16, shx=16, shy=28, sx=7, sy=4},
		{atlasOfs=46, flip=0, scx=0, scy=16, shx=12, shy=29, sx=7, sy=3},
		{atlasOfs=65, flip=2, scx=8, scy=16, shx=30, shy=29, sx=2, sy=3},
		{atlasOfs=81, flip=0, scx=8, scy=16, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=104, flip=0, scx=8, scy=16, shx=18, shy=31, sx=2, sy=1},
		{atlasOfs=65, flip=0, scx=24, scy=8, shx=30, shy=29, sx=2, sy=3},
		{atlasOfs=123, flip=0, scx=16, scy=0, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=93, flip=0, scx=16, scy=0, shx=27, shy=29, sx=4, sy=3},
		{atlasOfs=65, flip=2, scx=24, scy=0, shx=30, shy=29, sx=2, sy=3},
		{atlasOfs=81, flip=0, scx=24, scy=0, shx=30, shy=30, sx=2, sy=2},
		[0]={atlasOfs=81, flip=0, scx=40, scy=48, shx=30, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=62, flip=0, scx=208, scy=8, shx=22, shy=31, sx=6, sy=1},
		{atlasOfs=42, flip=0, scx=176, scy=8, shx=0, shy=30, sx=10, sy=1},
		{atlasOfs=26, flip=0, scx=128, scy=8, shx=0, shy=31, sx=16, sy=1},
		{atlasOfs=26, flip=0, scx=64, scy=8, shx=0, shy=30, sx=22, sy=1},
		{atlasOfs=65, flip=0, scx=0, scy=8, shx=0, shy=31, sx=26, sy=1},
		{atlasOfs=25, flip=0, scx=0, scy=8, shx=0, shy=31, sx=20, sy=1},
		{atlasOfs=32, flip=0, scx=0, scy=8, shx=0, shy=31, sx=12, sy=1},
		{atlasOfs=100, flip=0, scx=0, scy=8, shx=20, shy=31, sx=4, sy=1},
		{atlasOfs=110, flip=0, scx=0, scy=8, shx=18, shy=31, sx=2, sy=1},
		[0]={atlasOfs=100, flip=0, scx=224, scy=8, shx=20, shy=31, sx=4, sy=1}
	},
	{
		{atlasOfs=65, flip=0, scx=40, scy=40, shx=30, shy=29, sx=2, sy=3},
		{atlasOfs=123, flip=0, scx=32, scy=32, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=46, flip=0, scx=8, scy=32, shx=19, shy=29, sx=7, sy=3},
		{atlasOfs=110, flip=0, scx=8, scy=24, shx=0, shy=28, sx=6, sy=4},
		{atlasOfs=101, flip=0, scx=0, scy=16, shx=16, shy=28, sx=7, sy=4},
		{atlasOfs=46, flip=0, scx=0, scy=16, shx=12, shy=29, sx=7, sy=3},
		{atlasOfs=65, flip=2, scx=8, scy=16, shx=30, shy=29, sx=2, sy=3},
		{atlasOfs=81, flip=0, scx=8, scy=16, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=104, flip=0, scx=8, scy=16, shx=18, shy=31, sx=2, sy=1},
		{atlasOfs=65, flip=0, scx=24, scy=8, shx=30, shy=29, sx=2, sy=3},
		{atlasOfs=123, flip=0, scx=16, scy=0, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=93, flip=0, scx=16, scy=0, shx=27, shy=29, sx=4, sy=3},
		{atlasOfs=65, flip=2, scx=24, scy=0, shx=30, shy=29, sx=2, sy=3},
		{atlasOfs=146, flip=0, scx=24, scy=0, shx=28, shy=6, sx=4, sy=6},
		{atlasOfs=155, flip=0, scx=24, scy=0, shx=23, shy=12, sx=5, sy=6},
		{atlasOfs=151, flip=0, scx=8, scy=16, shx=25, shy=12, sx=7, sy=6},
		{atlasOfs=151, flip=0, scx=0, scy=16, shx=18, shy=12, sx=7, sy=6},
		{atlasOfs=64, flip=0, scx=8, scy=16, shx=10, shy=27, sx=6, sy=5},
		{atlasOfs=108, flip=0, scx=8, scy=16, shx=18, shy=28, sx=6, sy=4},
		{atlasOfs=104, flip=0, scx=8, scy=32, shx=18, shy=31, sx=2, sy=1},
		[0]={atlasOfs=81, flip=0, scx=40, scy=48, shx=30, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=79, flip=0, scx=16, scy=32, shx=0, shy=18, sx=26, sy=14},
		{atlasOfs=82, flip=0, scx=16, scy=32, shx=0, shy=18, sx=26, sy=14},
		{atlasOfs=80, flip=0, scx=16, scy=32, shx=0, shy=18, sx=26, sy=14},
		[0]={atlasOfs=87, flip=0, scx=16, scy=32, shx=0, shy=18, sx=26, sy=14}
	},
	{
		{atlasOfs=38, flip=0, scx=32, scy=64, shx=0, shy=20, sx=24, sy=8},
		{atlasOfs=21, flip=0, scx=32, scy=48, shx=0, shy=20, sx=24, sy=12},
		{atlasOfs=86, flip=0, scx=32, scy=40, shx=0, shy=19, sx=24, sy=13},
		{atlasOfs=104, flip=0, scx=48, scy=40, shx=0, shy=18, sx=20, sy=13},
		{atlasOfs=107, flip=0, scx=64, scy=40, shx=0, shy=19, sx=16, sy=13},
		{atlasOfs=48, flip=0, scx=80, scy=48, shx=0, shy=20, sx=12, sy=12},
		{atlasOfs=20, flip=0, scx=96, scy=48, shx=24, shy=20, sx=8, sy=12},
		{atlasOfs=49, flip=0, scx=80, scy=48, shx=0, shy=20, sx=12, sy=12},
		{atlasOfs=107, flip=0, scx=64, scy=48, shx=16, shy=19, sx=16, sy=13},
		{atlasOfs=105, flip=0, scx=48, scy=48, shx=0, shy=18, sx=20, sy=13},
		{atlasOfs=69, flip=0, scx=32, scy=48, shx=0, shy=19, sx=24, sy=13},
		[0]={atlasOfs=22, flip=0, scx=32, scy=48, shx=0, shy=20, sx=24, sy=12}
	},
	{
		{atlasOfs=115, flip=0, scx=0, scy=0, shx=0, shy=0, sx=22, sy=20},
		{atlasOfs=98, flip=0, scx=32, scy=0, shx=0, shy=0, sx=25, sy=20},
		[0]={atlasOfs=73, flip=0, scx=0, scy=0, shx=0, shy=0, sx=29, sy=20}
	},
	{
		{atlasOfs=83, flip=0, scx=16, scy=16, shx=0, shy=20, sx=10, sy=10},
		{atlasOfs=74, flip=0, scx=16, scy=16, shx=0, shy=20, sx=10, sy=10},
		{atlasOfs=73, flip=0, scx=16, scy=16, shx=20, shy=20, sx=10, sy=10},
		{atlasOfs=74, flip=0, scx=16, scy=16, shx=10, shy=20, sx=10, sy=10},
		{atlasOfs=74, flip=0, scx=16, scy=16, shx=20, shy=20, sx=10, sy=10},
		{atlasOfs=110, flip=0, scx=16, scy=16, shx=20, shy=22, sx=10, sy=8},
		{atlasOfs=110, flip=0, scx=16, scy=16, shx=0, shy=20, sx=10, sy=8},
		{atlasOfs=84, flip=0, scx=32, scy=64, shx=30, shy=28, sx=2, sy=2},
		{atlasOfs=139, flip=0, scx=16, scy=32, shx=8, shy=20, sx=8, sy=8},
		{atlasOfs=51, flip=0, scx=0, scy=16, shx=0, shy=20, sx=12, sy=12},
		{atlasOfs=134, flip=0, scx=0, scy=0, shx=14, shy=18, sx=14, sy=14},
		{atlasOfs=135, flip=0, scx=0, scy=0, shx=14, shy=18, sx=14, sy=14},
		{atlasOfs=141, flip=0, scx=0, scy=0, shx=18, shy=14, sx=14, sy=14},
		{atlasOfs=104, flip=0, scx=16, scy=0, shx=20, shy=18, sx=12, sy=14},
		{atlasOfs=119, flip=0, scx=0, scy=0, shx=14, shy=18, sx=14, sy=14},
		{atlasOfs=119, flip=0, scx=0, scy=0, shx=0, shy=18, sx=14, sy=14},
		{atlasOfs=120, flip=0, scx=0, scy=0, shx=0, shy=18, sx=14, sy=14},
		{atlasOfs=120, flip=0, scx=0, scy=0, shx=14, shy=18, sx=14, sy=14},
		{atlasOfs=141, flip=0, scx=0, scy=0, shx=18, shy=0, sx=14, sy=14},
		{atlasOfs=88, flip=0, scx=48, scy=0, shx=24, shy=18, sx=8, sy=14},
		[0]={atlasOfs=109, flip=0, scx=16, scy=16, shx=16, shy=20, sx=10, sy=8}
	},
	{
		[0]={atlasOfs=24, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		[0]={atlasOfs=2, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=32}
	},
	{
		{atlasOfs=33, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=35, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=37, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		[0]={atlasOfs=126, flip=0, scx=96, scy=0, shx=0, shy=0, sx=20, sy=20}
	},
	{
		[0]={atlasOfs=91, flip=0, scx=0, scy=0, shx=14, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=91, flip=0, scx=0, scy=0, shx=14, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=71, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=30, shy=18, sx=2, sy=2},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=30, shy=16, sx=2, sy=2},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=30, shy=20, sx=2, sy=2},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=30, shy=22, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=12, shy=30, sx=2, sy=2},
		{atlasOfs=85, flip=0, scx=0, scy=0, shx=27, shy=30, sx=2, sy=2},
		{atlasOfs=92, flip=0, scx=0, scy=0, shx=0, shy=30, sx=2, sy=2},
		{atlasOfs=110, flip=0, scx=0, scy=0, shx=20, shy=20, sx=2, sy=2},
		{atlasOfs=110, flip=0, scx=0, scy=0, shx=22, shy=30, sx=2, sy=2},
		[0]={atlasOfs=152, flip=0, scx=0, scy=0, shx=30, shy=24, sx=2, sy=2}
	},
	{
		{atlasOfs=97, flip=0, scx=48, scy=32, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=56, scy=24, shx=20, shy=30, sx=2, sy=2},
		{atlasOfs=97, flip=1, scx=64, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=128, flip=0, scx=64, scy=0, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=151, flip=0, scx=40, scy=0, shx=7, shy=18, sx=7, sy=6},
		{atlasOfs=91, flip=0, scx=40, scy=24, shx=20, shy=30, sx=2, sy=2},
		{atlasOfs=97, flip=1, scx=32, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=156, flip=0, scx=32, scy=0, shx=26, shy=12, sx=4, sy=6},
		{atlasOfs=156, flip=0, scx=32, scy=0, shx=0, shy=18, sx=4, sy=6},
		{atlasOfs=91, flip=0, scx=24, scy=24, shx=20, shy=30, sx=2, sy=2},
		{atlasOfs=97, flip=1, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=128, flip=0, scx=0, scy=0, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=128, flip=0, scx=0, scy=0, shx=16, shy=28, sx=4, sy=4},
		[0]={atlasOfs=104, flip=0, scx=40, scy=40, shx=12, shy=31, sx=2, sy=1}
	},
	{
		[0]={atlasOfs=36, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		[0]={atlasOfs=32, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=91, flip=0, scx=24, scy=8, shx=20, shy=30, sx=2, sy=2},
		{atlasOfs=97, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=128, flip=1, scx=0, scy=0, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=128, flip=1, scx=0, scy=0, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=129, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		[0]={atlasOfs=104, flip=0, scx=40, scy=8, shx=12, shy=31, sx=2, sy=1}
	},
	{
		{atlasOfs=64, flip=1, scx=0, scy=24, shx=21, shy=31, sx=4, sy=1},
		{atlasOfs=99, flip=1, scx=0, scy=24, shx=22, shy=19, sx=4, sy=1},
		{atlasOfs=100, flip=1, scx=0, scy=24, shx=0, shy=31, sx=4, sy=1},
		{atlasOfs=93, flip=1, scx=0, scy=24, shx=4, shy=31, sx=4, sy=1},
		{atlasOfs=42, flip=1, scx=0, scy=16, shx=14, shy=30, sx=4, sy=2},
		{atlasOfs=67, flip=1, scx=0, scy=16, shx=21, shy=30, sx=3, sy=2},
		{atlasOfs=67, flip=1, scx=0, scy=16, shx=24, shy=30, sx=3, sy=2},
		{atlasOfs=121, flip=1, scx=0, scy=8, shx=30, shy=6, sx=2, sy=3},
		{atlasOfs=111, flip=1, scx=0, scy=8, shx=30, shy=20, sx=2, sy=3},
		{atlasOfs=132, flip=0, scx=0, scy=8, shx=30, shy=9, sx=2, sy=3},
		{atlasOfs=132, flip=0, scx=0, scy=8, shx=30, shy=6, sx=2, sy=3},
		[0]={atlasOfs=104, flip=1, scx=16, scy=24, shx=10, shy=31, sx=2, sy=1}
	},
	{
		[0]={atlasOfs=152, flip=0, scx=0, scy=0, shx=0, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=152, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=152, flip=0, scx=0, scy=0, shx=30, shy=26, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=10, shy=20, sx=10, sy=10}
	},
	{
		{atlasOfs=85, flip=0, scx=0, scy=0, shx=27, shy=30, sx=2, sy=2},
		{atlasOfs=92, flip=0, scx=0, scy=0, shx=0, shy=30, sx=2, sy=2},
		{atlasOfs=110, flip=0, scx=0, scy=0, shx=20, shy=20, sx=2, sy=2},
		{atlasOfs=110, flip=0, scx=0, scy=0, shx=22, shy=30, sx=2, sy=2},
		[0]={atlasOfs=91, flip=0, scx=0, scy=0, shx=12, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=175, flip=0, scx=0, scy=0, shx=16, shy=0, sx=16, sy=16}
	},
	{
		[0]={atlasOfs=152, flip=0, scx=0, scy=0, shx=30, shy=8, sx=2, sy=2}
	},
	{
		{atlasOfs=136, flip=0, scx=0, scy=0, shx=30, shy=24, sx=2, sy=2},
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=30, shy=12, sx=2, sy=2},
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=0, shy=30, sx=2, sy=2},
		[0]={atlasOfs=136, flip=0, scx=0, scy=0, shx=30, shy=22, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=155, flip=0, scx=16, scy=16, shx=28, shy=6, sx=4, sy=6}
	},
	{
		[0]={atlasOfs=51, flip=0, scx=0, scy=0, shx=24, shy=20, sx=8, sy=10}
	},
	{
		{atlasOfs=70, flip=0, scx=24, scy=0, shx=0, shy=0, sx=29, sy=20},
		{atlasOfs=34, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=22, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=9, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=18, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=19, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=30, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=29, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=71, flip=0, scx=0, scy=0, shx=0, shy=0, sx=29, sy=20},
		{atlasOfs=82, flip=0, scx=0, scy=16, shx=0, shy=0, sx=32, sy=18},
		{atlasOfs=14, flip=1, scx=0, scy=0, shx=0, shy=20, sx=32, sy=12},
		{atlasOfs=14, flip=0, scx=0, scy=0, shx=0, shy=20, sx=32, sy=12},
		{atlasOfs=11, flip=1, scx=0, scy=0, shx=0, shy=20, sx=32, sy=12},
		{atlasOfs=11, flip=0, scx=0, scy=0, shx=0, shy=20, sx=32, sy=12},
		[0]={atlasOfs=72, flip=0, scx=24, scy=0, shx=0, shy=0, sx=29, sy=20}
	},
	{
		{atlasOfs=113, flip=0, scx=16, scy=16, shx=4, shy=30, sx=2, sy=2},
		{atlasOfs=109, flip=0, scx=16, scy=16, shx=28, shy=30, sx=2, sy=2},
		{atlasOfs=81, flip=0, scx=16, scy=16, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=123, flip=0, scx=8, scy=8, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=6, shy=24, sx=6, sy=6},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=18, shy=20, sx=6, sy=6},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=24, shy=26, sx=6, sy=6},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=18, shy=26, sx=6, sy=6},
		[0]={atlasOfs=153, flip=0, scx=16, scy=16, shx=30, shy=24, sx=2, sy=2}
	},
	{
		{atlasOfs=31, flip=0, scx=16, scy=40, shx=0, shy=30, sx=8, sy=2},
		{atlasOfs=97, flip=0, scx=16, scy=32, shx=0, shy=28, sx=8, sy=4},
		{atlasOfs=94, flip=0, scx=16, scy=32, shx=0, shy=28, sx=8, sy=4},
		{atlasOfs=47, flip=0, scx=0, scy=0, shx=12, shy=20, sx=12, sy=12},
		{atlasOfs=52, flip=0, scx=0, scy=0, shx=0, shy=20, sx=12, sy=12},
		{atlasOfs=52, flip=0, scx=0, scy=0, shx=12, shy=20, sx=12, sy=12},
		{atlasOfs=47, flip=0, scx=0, scy=0, shx=0, shy=20, sx=12, sy=12},
		{atlasOfs=49, flip=0, scx=0, scy=0, shx=12, shy=20, sx=12, sy=12},
		{atlasOfs=131, flip=0, scx=16, scy=16, shx=0, shy=20, sx=8, sy=8},
		{atlasOfs=131, flip=0, scx=32, scy=32, shx=12, shy=28, sx=4, sy=4},
		[0]={atlasOfs=29, flip=0, scx=16, scy=40, shx=10, shy=30, sx=8, sy=2}
	},
	{
		[0]={atlasOfs=42, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		[0]={atlasOfs=40, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=155, flip=1, scx=0, scy=0, shx=28, shy=0, sx=4, sy=6},
		{atlasOfs=155, flip=1, scx=0, scy=0, shx=28, shy=12, sx=4, sy=6},
		{atlasOfs=150, flip=1, scx=0, scy=0, shx=20, shy=24, sx=4, sy=6},
		{atlasOfs=146, flip=0, scx=0, scy=0, shx=28, shy=12, sx=4, sy=6},
		{atlasOfs=150, flip=0, scx=0, scy=0, shx=20, shy=24, sx=4, sy=6},
		{atlasOfs=155, flip=0, scx=0, scy=0, shx=28, shy=12, sx=4, sy=6},
		{atlasOfs=155, flip=0, scx=0, scy=0, shx=28, shy=0, sx=4, sy=6},
		[0]={atlasOfs=156, flip=0, scx=0, scy=0, shx=18, shy=6, sx=4, sy=6}
	},
	{
		{atlasOfs=109, flip=0, scx=16, scy=144, shx=26, shy=30, sx=2, sy=2},
		{atlasOfs=117, flip=0, scx=32, scy=0, shx=24, shy=0, sx=8, sy=18},
		{atlasOfs=78, flip=1, scx=48, scy=16, shx=26, shy=18, sx=6, sy=14},
		{atlasOfs=138, flip=2, scx=64, scy=32, shx=18, shy=0, sx=14, sy=18},
		{atlasOfs=112, flip=0, scx=80, scy=48, shx=22, shy=18, sx=10, sy=14},
		{atlasOfs=158, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=18},
		{atlasOfs=118, flip=0, scx=16, scy=16, shx=0, shy=18, sx=14, sy=14},
		{atlasOfs=115, flip=0, scx=32, scy=32, shx=22, shy=0, sx=10, sy=18},
		{atlasOfs=78, flip=3, scx=48, scy=48, shx=26, shy=18, sx=6, sy=14},
		{atlasOfs=138, flip=0, scx=64, scy=0, shx=18, shy=0, sx=14, sy=18},
		{atlasOfs=112, flip=2, scx=80, scy=16, shx=22, shy=18, sx=10, sy=14},
		{atlasOfs=41, flip=0, scx=0, scy=32, shx=0, shy=20, sx=18, sy=10},
		{atlasOfs=98, flip=1, scx=16, scy=48, shx=12, shy=20, sx=14, sy=6},
		{atlasOfs=142, flip=1, scx=0, scy=64, shx=18, shy=14, sx=14, sy=14},
		{atlasOfs=115, flip=0, scx=16, scy=80, shx=16, shy=20, sx=6, sy=10},
		{atlasOfs=128, flip=0, scx=0, scy=0, shx=20, shy=0, sx=10, sy=18},
		{atlasOfs=78, flip=0, scx=16, scy=16, shx=26, shy=18, sx=6, sy=14},
		{atlasOfs=42, flip=0, scx=32, scy=32, shx=0, shy=20, sx=18, sy=10},
		{atlasOfs=98, flip=0, scx=48, scy=48, shx=12, shy=20, sx=14, sy=6},
		{atlasOfs=142, flip=0, scx=64, scy=64, shx=18, shy=14, sx=14, sy=14},
		{atlasOfs=115, flip=1, scx=112, scy=80, shx=16, shy=20, sx=6, sy=10},
		{atlasOfs=107, flip=0, scx=80, scy=0, shx=24, shy=0, sx=8, sy=18},
		{atlasOfs=78, flip=0, scx=80, scy=16, shx=26, shy=18, sx=6, sy=14},
		{atlasOfs=5, flip=0, scx=80, scy=32, shx=28, shy=20, sx=4, sy=10},
		{atlasOfs=103, flip=0, scx=80, scy=48, shx=30, shy=12, sx=2, sy=4},
		{atlasOfs=153, flip=0, scx=80, scy=64, shx=2, shy=30, sx=2, sy=2},
		[0]={atlasOfs=109, flip=0, scx=0, scy=160, shx=26, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=122, flip=0, scx=64, scy=80, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=115, flip=0, scx=64, scy=80, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=130, flip=1, scx=64, scy=48, shx=0, shy=20, sx=8, sy=8},
		{atlasOfs=112, flip=0, scx=72, scy=64, shx=17, shy=27, sx=5, sy=5},
		{atlasOfs=155, flip=0, scx=72, scy=64, shx=15, shy=19, sx=5, sy=5},
		{atlasOfs=130, flip=0, scx=48, scy=32, shx=0, shy=20, sx=8, sy=8},
		{atlasOfs=112, flip=1, scx=64, scy=48, shx=17, shy=27, sx=5, sy=5},
		{atlasOfs=155, flip=1, scx=64, scy=48, shx=15, shy=19, sx=5, sy=5},
		{atlasOfs=130, flip=3, scx=64, scy=48, shx=0, shy=20, sx=8, sy=8},
		{atlasOfs=112, flip=2, scx=72, scy=56, shx=17, shy=27, sx=5, sy=5},
		{atlasOfs=155, flip=2, scx=72, scy=56, shx=15, shy=19, sx=5, sy=5},
		{atlasOfs=129, flip=0, scx=72, scy=56, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=81, flip=0, scx=88, scy=72, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=109, flip=0, scx=88, scy=72, shx=28, shy=30, sx=2, sy=2},
		{atlasOfs=113, flip=0, scx=88, scy=72, shx=4, shy=30, sx=2, sy=2},
		[0]={atlasOfs=125, flip=0, scx=48, scy=64, shx=0, shy=20, sx=8, sy=8}
	},
	{
		{atlasOfs=129, flip=0, scx=0, scy=0, shx=12, shy=28, sx=4, sy=4},
		[0]={atlasOfs=156, flip=0, scx=0, scy=0, shx=18, shy=12, sx=4, sy=6}
	},
	{
		{atlasOfs=130, flip=0, scx=80, scy=128, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=154, flip=0, scx=80, scy=112, shx=18, shy=0, sx=6, sy=6},
		{atlasOfs=130, flip=0, scx=80, scy=96, shx=8, shy=20, sx=8, sy=8},
		{atlasOfs=71, flip=0, scx=80, scy=80, shx=20, shy=20, sx=10, sy=10},
		[0]={atlasOfs=91, flip=0, scx=80, scy=144, shx=14, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=63, flip=0, scx=16, scy=80, shx=0, shy=20, sx=14, sy=8},
		{atlasOfs=173, flip=0, scx=32, scy=16, shx=16, shy=16, sx=16, sy=16},
		{atlasOfs=136, flip=0, scx=32, scy=32, shx=0, shy=19, sx=14, sy=13},
		{atlasOfs=169, flip=0, scx=0, scy=0, shx=0, shy=0, sx=16, sy=20},
		{atlasOfs=139, flip=0, scx=16, scy=16, shx=18, shy=0, sx=14, sy=16},
		{atlasOfs=139, flip=0, scx=16, scy=32, shx=18, shy=16, sx=13, sy=16},
		{atlasOfs=140, flip=0, scx=16, scy=32, shx=18, shy=0, sx=13, sy=16},
		{atlasOfs=173, flip=0, scx=0, scy=32, shx=17, shy=0, sx=15, sy=15},
		{atlasOfs=106, flip=0, scx=0, scy=40, shx=16, shy=18, sx=15, sy=14},
		{atlasOfs=115, flip=0, scx=8, scy=40, shx=22, shy=18, sx=10, sy=14},
		{atlasOfs=114, flip=0, scx=8, scy=40, shx=22, shy=18, sx=10, sy=14},
		{atlasOfs=101, flip=0, scx=8, scy=56, shx=10, shy=20, sx=10, sy=8},
		{atlasOfs=101, flip=0, scx=8, scy=56, shx=0, shy=20, sx=10, sy=8},
		[0]={atlasOfs=23, flip=0, scx=0, scy=64, shx=20, shy=20, sx=12, sy=12}
	},
	{
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=0, shy=30, sx=2, sy=2},
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=30, shy=12, sx=2, sy=2},
		{atlasOfs=136, flip=0, scx=0, scy=0, shx=30, shy=24, sx=2, sy=2},
		{atlasOfs=136, flip=0, scx=0, scy=0, shx=30, shy=22, sx=2, sy=2},
		[0]={atlasOfs=153, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2}
	},
	{
		{atlasOfs=29, flip=0, scx=0, scy=0, shx=18, shy=30, sx=3, sy=2},
		{atlasOfs=66, flip=0, scx=0, scy=0, shx=25, shy=30, sx=3, sy=2},
		{atlasOfs=66, flip=0, scx=0, scy=0, shx=22, shy=30, sx=3, sy=2},
		{atlasOfs=67, flip=0, scx=0, scy=0, shx=18, shy=30, sx=3, sy=2},
		[0]={atlasOfs=105, flip=0, scx=0, scy=0, shx=30, shy=16, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=26, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		[0]={atlasOfs=23, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=70, flip=0, scx=24, scy=0, shx=0, shy=0, sx=29, sy=20},
		{atlasOfs=34, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=22, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=9, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=18, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=19, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=21, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=20, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=60, flip=0, scx=0, scy=0, shx=0, shy=0, sx=31, sy=20},
		{atlasOfs=61, flip=0, scx=0, scy=8, shx=0, shy=0, sx=32, sy=19},
		{atlasOfs=28, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=43, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=88, flip=0, scx=16, scy=16, shx=0, shy=0, sx=30, sy=18},
		{atlasOfs=96, flip=0, scx=0, scy=16, shx=0, shy=0, sx=32, sy=16},
		[0]={atlasOfs=72, flip=0, scx=24, scy=0, shx=0, shy=0, sx=29, sy=20}
	},
	{
		[0]={atlasOfs=153, flip=0, scx=0, scy=0, shx=6, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=174, flip=0, scx=0, scy=16, shx=16, shy=0, sx=16, sy=16}
	},
	{
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=0, shy=30, sx=2, sy=2},
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=30, shy=12, sx=2, sy=2},
		{atlasOfs=136, flip=0, scx=0, scy=0, shx=30, shy=24, sx=2, sy=2},
		{atlasOfs=136, flip=0, scx=0, scy=0, shx=30, shy=22, sx=2, sy=2},
		[0]={atlasOfs=153, flip=0, scx=0, scy=0, shx=4, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=58, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		[0]={atlasOfs=153, flip=0, scx=0, scy=0, shx=8, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=97, flip=0, scx=8, scy=8, shx=14, shy=30, sx=2, sy=2},
		{atlasOfs=124, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=123, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		[0]={atlasOfs=98, flip=0, scx=8, scy=8, shx=28, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=42, flip=0, scx=32, scy=32, shx=10, shy=30, sx=4, sy=2},
		{atlasOfs=93, flip=0, scx=32, scy=32, shx=19, shy=29, sx=4, sy=3},
		{atlasOfs=26, flip=0, scx=8, scy=48, shx=16, shy=31, sx=6, sy=1},
		{atlasOfs=93, flip=1, scx=0, scy=32, shx=19, shy=29, sx=4, sy=3},
		{atlasOfs=42, flip=1, scx=0, scy=32, shx=10, shy=30, sx=4, sy=2},
		{atlasOfs=148, flip=0, scx=16, scy=16, shx=24, shy=29, sx=4, sy=3},
		{atlasOfs=42, flip=0, scx=32, scy=16, shx=10, shy=30, sx=4, sy=2},
		{atlasOfs=93, flip=0, scx=32, scy=16, shx=19, shy=29, sx=4, sy=3},
		{atlasOfs=26, flip=0, scx=8, scy=32, shx=16, shy=31, sx=6, sy=1},
		{atlasOfs=93, flip=1, scx=0, scy=16, shx=19, shy=29, sx=4, sy=3},
		{atlasOfs=42, flip=1, scx=0, scy=16, shx=10, shy=30, sx=4, sy=2},
		{atlasOfs=148, flip=0, scx=16, scy=0, shx=24, shy=29, sx=4, sy=3},
		{atlasOfs=42, flip=0, scx=32, scy=0, shx=10, shy=30, sx=4, sy=2},
		{atlasOfs=93, flip=0, scx=32, scy=0, shx=19, shy=29, sx=4, sy=3},
		{atlasOfs=26, flip=0, scx=8, scy=16, shx=16, shy=31, sx=6, sy=1},
		{atlasOfs=93, flip=1, scx=0, scy=0, shx=19, shy=29, sx=4, sy=3},
		{atlasOfs=42, flip=1, scx=0, scy=0, shx=10, shy=30, sx=4, sy=2},
		{atlasOfs=105, flip=0, scx=16, scy=0, shx=4, shy=31, sx=2, sy=1},
		[0]={atlasOfs=105, flip=1, scx=32, scy=32, shx=4, shy=31, sx=2, sy=1}
	},
	{
		{atlasOfs=103, flip=0, scx=0, scy=0, shx=28, shy=22, sx=4, sy=8},
		{atlasOfs=66, flip=1, scx=0, scy=0, shx=28, shy=20, sx=4, sy=8},
		{atlasOfs=103, flip=1, scx=0, scy=0, shx=28, shy=22, sx=4, sy=8},
		[0]={atlasOfs=66, flip=0, scx=0, scy=0, shx=28, shy=20, sx=4, sy=8}
	},
	{
		[0]={atlasOfs=62, flip=0, scx=8, scy=0, shx=0, shy=0, sx=30, sy=20}
	},
	{
		[0]={atlasOfs=53, flip=0, scx=0, scy=0, shx=12, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=53, flip=0, scx=0, scy=0, shx=12, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=53, flip=0, scx=0, scy=0, shx=12, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=53, flip=0, scx=0, scy=0, shx=12, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=103, flip=0, scx=16, scy=16, shx=26, shy=30, sx=2, sy=2},
		{atlasOfs=130, flip=0, scx=8, scy=8, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=24, shy=24, sx=6, sy=6},
		[0]={atlasOfs=103, flip=0, scx=16, scy=16, shx=28, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=4, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=28}
	},
	{
		{atlasOfs=133, flip=0, scx=80, scy=96, shx=8, shy=20, sx=8, sy=8},
		{atlasOfs=141, flip=0, scx=128, scy=96, shx=10, shy=28, sx=4, sy=4},
		{atlasOfs=26, flip=0, scx=0, scy=80, shx=0, shy=20, sx=22, sy=10},
		{atlasOfs=30, flip=0, scx=48, scy=64, shx=0, shy=20, sx=17, sy=12},
		{atlasOfs=88, flip=0, scx=0, scy=48, shx=0, shy=18, sx=24, sy=14},
		{atlasOfs=170, flip=0, scx=32, scy=32, shx=0, shy=15, sx=20, sy=15},
		{atlasOfs=172, flip=0, scx=48, scy=16, shx=0, shy=16, sx=18, sy=16},
		{atlasOfs=148, flip=0, scx=16, scy=0, shx=0, shy=15, sx=20, sy=17},
		{atlasOfs=117, flip=0, scx=32, scy=16, shx=0, shy=18, sx=14, sy=14},
		{atlasOfs=53, flip=0, scx=48, scy=32, shx=0, shy=20, sx=14, sy=10},
		{atlasOfs=39, flip=0, scx=64, scy=48, shx=18, shy=26, sx=14, sy=6},
		{atlasOfs=31, flip=0, scx=80, scy=64, shx=8, shy=30, sx=8, sy=2},
		{atlasOfs=89, flip=0, scx=96, scy=48, shx=23, shy=18, sx=8, sy=14},
		{atlasOfs=50, flip=0, scx=112, scy=64, shx=0, shy=20, sx=12, sy=12},
		{atlasOfs=103, flip=0, scx=128, scy=48, shx=18, shy=22, sx=10, sy=8},
		{atlasOfs=137, flip=0, scx=32, scy=32, shx=0, shy=0, sx=23, sy=16},
		{atlasOfs=27, flip=0, scx=80, scy=48, shx=0, shy=20, sx=18, sy=12},
		{atlasOfs=61, flip=0, scx=0, scy=32, shx=0, shy=19, sx=28, sy=13},
		{atlasOfs=117, flip=0, scx=16, scy=16, shx=0, shy=0, sx=24, sy=18},
		{atlasOfs=35, flip=0, scx=32, scy=80, shx=16, shy=20, sx=16, sy=10},
		{atlasOfs=55, flip=0, scx=48, scy=64, shx=16, shy=20, sx=16, sy=8},
		{atlasOfs=89, flip=0, scx=0, scy=0, shx=0, shy=18, sx=23, sy=14},
		{atlasOfs=24, flip=0, scx=32, scy=16, shx=0, shy=20, sx=20, sy=12},
		{atlasOfs=43, flip=0, scx=48, scy=32, shx=0, shy=20, sx=20, sy=8},
		{atlasOfs=43, flip=0, scx=64, scy=32, shx=0, shy=28, sx=18, sy=4},
		{atlasOfs=63, flip=0, scx=80, scy=16, shx=14, shy=20, sx=14, sy=8},
		{atlasOfs=56, flip=0, scx=96, scy=64, shx=0, shy=28, sx=4, sy=2},
		{atlasOfs=153, flip=0, scx=112, scy=64, shx=30, shy=26, sx=2, sy=2},
		[0]={atlasOfs=151, flip=0, scx=32, scy=112, shx=18, shy=0, sx=8, sy=6}
	},
	{
		[0]={atlasOfs=7, flip=0, scx=0, scy=64, shx=0, shy=20, sx=32, sy=12}
	},
	{
		[0]={atlasOfs=51, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		[0]={atlasOfs=10, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=49, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=56, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=46, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=45, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=47, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=48, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20},
		{atlasOfs=117, flip=0, scx=32, scy=0, shx=28, shy=18, sx=4, sy=8},
		[0]={atlasOfs=50, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=65, flip=0, scx=40, scy=40, shx=30, shy=29, sx=2, sy=3},
		{atlasOfs=123, flip=0, scx=32, scy=32, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=46, flip=0, scx=8, scy=32, shx=19, shy=29, sx=7, sy=3},
		{atlasOfs=110, flip=0, scx=8, scy=24, shx=0, shy=28, sx=6, sy=4},
		{atlasOfs=101, flip=0, scx=0, scy=16, shx=16, shy=28, sx=7, sy=4},
		{atlasOfs=46, flip=0, scx=0, scy=16, shx=12, shy=29, sx=7, sy=3},
		{atlasOfs=65, flip=2, scx=8, scy=16, shx=30, shy=29, sx=2, sy=3},
		{atlasOfs=81, flip=0, scx=8, scy=16, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=104, flip=0, scx=8, scy=16, shx=18, shy=31, sx=2, sy=1},
		{atlasOfs=65, flip=0, scx=24, scy=8, shx=30, shy=29, sx=2, sy=3},
		{atlasOfs=123, flip=0, scx=16, scy=0, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=93, flip=0, scx=16, scy=0, shx=27, shy=29, sx=4, sy=3},
		{atlasOfs=65, flip=2, scx=24, scy=0, shx=30, shy=29, sx=2, sy=3},
		{atlasOfs=146, flip=0, scx=24, scy=0, shx=28, shy=6, sx=4, sy=6},
		{atlasOfs=155, flip=0, scx=24, scy=0, shx=23, shy=12, sx=5, sy=6},
		{atlasOfs=151, flip=0, scx=8, scy=16, shx=25, shy=12, sx=7, sy=6},
		{atlasOfs=151, flip=0, scx=0, scy=16, shx=18, shy=12, sx=7, sy=6},
		{atlasOfs=64, flip=0, scx=8, scy=16, shx=10, shy=27, sx=6, sy=5},
		{atlasOfs=108, flip=0, scx=8, scy=16, shx=18, shy=28, sx=6, sy=4},
		{atlasOfs=104, flip=0, scx=8, scy=32, shx=18, shy=31, sx=2, sy=1},
		[0]={atlasOfs=81, flip=0, scx=40, scy=48, shx=30, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=114, flip=0, scx=96, scy=48, shx=0, shy=20, sx=8, sy=8}
	},
	{
		[0]={atlasOfs=17, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=103, flip=0, scx=0, scy=0, shx=28, shy=22, sx=4, sy=8},
		{atlasOfs=66, flip=1, scx=0, scy=0, shx=28, shy=20, sx=4, sy=8},
		{atlasOfs=103, flip=1, scx=0, scy=0, shx=28, shy=22, sx=4, sy=8},
		[0]={atlasOfs=66, flip=0, scx=0, scy=0, shx=28, shy=20, sx=4, sy=8}
	},
	{
		[0]={atlasOfs=153, flip=0, scx=0, scy=0, shx=30, shy=26, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=153, flip=0, scx=0, scy=0, shx=30, shy=26, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=153, flip=0, scx=0, scy=0, shx=30, shy=18, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=153, flip=0, scx=0, scy=0, shx=30, shy=18, sx=2, sy=2}
	},
	{
		{atlasOfs=136, flip=0, scx=0, scy=0, shx=30, shy=22, sx=2, sy=2},
		{atlasOfs=136, flip=0, scx=0, scy=0, shx=30, shy=24, sx=2, sy=2},
		{atlasOfs=136, flip=0, scx=0, scy=0, shx=30, shy=20, sx=2, sy=2},
		{atlasOfs=135, flip=0, scx=0, scy=0, shx=26, shy=16, sx=2, sy=2},
		[0]={atlasOfs=91, flip=0, scx=0, scy=0, shx=14, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=91, flip=0, scx=0, scy=0, shx=14, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=109, flip=0, scx=16, scy=16, shx=28, shy=30, sx=2, sy=2},
		{atlasOfs=81, flip=0, scx=16, scy=16, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=123, flip=0, scx=8, scy=8, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=6, shy=24, sx=6, sy=6},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=18, shy=20, sx=6, sy=6},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=24, shy=26, sx=6, sy=6},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=18, shy=26, sx=6, sy=6},
		[0]={atlasOfs=113, flip=0, scx=16, scy=16, shx=4, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=25, flip=0, scx=24, scy=56, shx=0, shy=20, sx=21, sy=11}
	},
	{
		{atlasOfs=94, flip=0, scx=48, scy=96, shx=12, shy=26, sx=16, sy=6},
		{atlasOfs=57, flip=0, scx=32, scy=88, shx=0, shy=20, sx=18, sy=7},
		{atlasOfs=44, flip=0, scx=16, scy=64, shx=0, shy=20, sx=20, sy=8},
		{atlasOfs=56, flip=0, scx=80, scy=48, shx=16, shy=20, sx=12, sy=10},
		{atlasOfs=40, flip=0, scx=32, scy=48, shx=0, shy=20, sx=18, sy=10},
		{atlasOfs=68, flip=0, scx=48, scy=64, shx=0, shy=26, sx=16, sy=6},
		{atlasOfs=32, flip=0, scx=32, scy=64, shx=0, shy=20, sx=18, sy=11},
		{atlasOfs=94, flip=0, scx=48, scy=80, shx=12, shy=20, sx=16, sy=6},
		[0]={atlasOfs=54, flip=0, scx=48, scy=64, shx=0, shy=20, sx=16, sy=8}
	},
	{
		[0]={atlasOfs=27, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=31, flip=0, scx=16, scy=40, shx=0, shy=30, sx=8, sy=2},
		{atlasOfs=97, flip=0, scx=16, scy=32, shx=0, shy=28, sx=8, sy=4},
		{atlasOfs=94, flip=0, scx=16, scy=32, shx=0, shy=28, sx=8, sy=4},
		{atlasOfs=47, flip=0, scx=0, scy=0, shx=12, shy=20, sx=12, sy=12},
		{atlasOfs=52, flip=0, scx=0, scy=0, shx=0, shy=20, sx=12, sy=12},
		{atlasOfs=52, flip=0, scx=0, scy=0, shx=12, shy=20, sx=12, sy=12},
		{atlasOfs=47, flip=0, scx=0, scy=0, shx=0, shy=20, sx=12, sy=12},
		{atlasOfs=49, flip=0, scx=0, scy=0, shx=12, shy=20, sx=12, sy=12},
		{atlasOfs=131, flip=0, scx=16, scy=16, shx=0, shy=20, sx=8, sy=8},
		{atlasOfs=131, flip=0, scx=32, scy=32, shx=12, shy=28, sx=4, sy=4},
		[0]={atlasOfs=29, flip=0, scx=16, scy=40, shx=10, shy=30, sx=8, sy=2}
	},
	{
		[0]={atlasOfs=153, flip=0, scx=16, scy=16, shx=18, shy=6, sx=6, sy=6}
	},
	{
		[0]={atlasOfs=150, flip=0, scx=0, scy=0, shx=20, shy=24, sx=4, sy=6}
	},
	{
		[0]={atlasOfs=134, flip=0, scx=80, scy=16, shx=0, shy=0, sx=22, sy=18}
	},
	{
		{atlasOfs=143, flip=0, scx=0, scy=0, shx=18, shy=28, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=26, shy=16, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=22, shy=16, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=22, shy=4, sx=4, sy=4},
		{atlasOfs=157, flip=1, scx=0, scy=0, shx=26, shy=8, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=26, shy=0, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=26, shy=8, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=22, shy=12, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=18, shy=8, sx=4, sy=4},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=22, shy=8, sx=4, sy=4},
		[0]={atlasOfs=149, flip=0, scx=0, scy=0, shx=14, shy=18, sx=4, sy=4}
	},
	{
		[0]={atlasOfs=153, flip=0, scx=0, scy=0, shx=30, shy=16, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=53, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		[0]={atlasOfs=153, flip=0, scx=0, scy=0, shx=30, shy=14, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=153, flip=0, scx=0, scy=0, shx=30, shy=14, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=67, flip=0, scx=0, scy=0, shx=30, shy=18, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=24, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		[0]={atlasOfs=51, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=91, flip=0, scx=8, scy=24, shx=20, shy=30, sx=2, sy=2},
		{atlasOfs=97, flip=1, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=128, flip=0, scx=0, scy=0, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=128, flip=0, scx=0, scy=0, shx=16, shy=28, sx=4, sy=4},
		[0]={atlasOfs=104, flip=0, scx=8, scy=40, shx=12, shy=31, sx=2, sy=1}
	},
	{
		{atlasOfs=151, flip=0, scx=0, scy=0, shx=26, shy=26, sx=6, sy=6},
		[0]={atlasOfs=151, flip=1, scx=0, scy=0, shx=26, shy=26, sx=6, sy=6}
	},
	{
		{atlasOfs=111, flip=0, scx=16, scy=8, shx=30, shy=20, sx=2, sy=3},
		{atlasOfs=121, flip=0, scx=16, scy=8, shx=30, shy=6, sx=2, sy=3},
		{atlasOfs=67, flip=0, scx=8, scy=16, shx=24, shy=30, sx=3, sy=2},
		{atlasOfs=67, flip=0, scx=8, scy=16, shx=21, shy=30, sx=3, sy=2},
		{atlasOfs=42, flip=0, scx=0, scy=16, shx=14, shy=30, sx=4, sy=2},
		{atlasOfs=93, flip=0, scx=0, scy=24, shx=4, shy=31, sx=4, sy=1},
		{atlasOfs=100, flip=0, scx=0, scy=24, shx=0, shy=31, sx=4, sy=1},
		{atlasOfs=99, flip=0, scx=0, scy=24, shx=22, shy=19, sx=4, sy=1},
		{atlasOfs=64, flip=0, scx=0, scy=24, shx=21, shy=31, sx=4, sy=1},
		{atlasOfs=104, flip=0, scx=0, scy=24, shx=10, shy=31, sx=2, sy=1},
		[0]={atlasOfs=121, flip=0, scx=16, scy=8, shx=30, shy=3, sx=2, sy=3}
	},
	{
		[0]={atlasOfs=110, flip=0, scx=0, scy=0, shx=22, shy=0, sx=10, sy=22}
	},
	{
		[0]={atlasOfs=67, flip=0, scx=0, scy=0, shx=30, shy=18, sx=2, sy=2}
	},
	{
		{atlasOfs=109, flip=0, scx=8, scy=8, shx=28, shy=30, sx=2, sy=2},
		{atlasOfs=109, flip=0, scx=8, scy=8, shx=26, shy=30, sx=2, sy=2},
		{atlasOfs=131, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=131, flip=0, scx=0, scy=0, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=131, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=16, shy=27, sx=4, sy=4},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		[0]={atlasOfs=109, flip=0, scx=8, scy=8, shx=30, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=157, flip=0, scx=0, scy=0, shx=8, shy=18, sx=4, sy=4}
	},
	{
		{atlasOfs=123, flip=0, scx=8, scy=8, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=6, shy=24, sx=6, sy=6},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=18, shy=20, sx=6, sy=6},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=24, shy=26, sx=6, sy=6},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=18, shy=26, sx=6, sy=6},
		[0]={atlasOfs=153, flip=0, scx=16, scy=16, shx=30, shy=24, sx=2, sy=2}
	},
	{
		{atlasOfs=92, flip=0, scx=80, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=155, flip=0, scx=72, scy=0, shx=3, shy=29, sx=3, sy=3},
		{atlasOfs=103, flip=3, scx=48, scy=0, shx=12, shy=26, sx=6, sy=6},
		{atlasOfs=103, flip=0, scx=32, scy=16, shx=12, shy=26, sx=6, sy=6},
		{atlasOfs=155, flip=3, scx=32, scy=40, shx=3, shy=29, sx=3, sy=3},
		{atlasOfs=92, flip=0, scx=32, scy=48, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=53, flip=0, scx=32, scy=48, shx=4, shy=30, sx=4, sy=2},
		{atlasOfs=92, flip=1, scx=48, scy=48, shx=14, shy=30, sx=2, sy=2},
		{atlasOfs=92, flip=1, scx=48, scy=48, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=155, flip=2, scx=40, scy=40, shx=3, shy=29, sx=3, sy=3},
		{atlasOfs=103, flip=1, scx=16, scy=16, shx=12, shy=26, sx=6, sy=6},
		{atlasOfs=103, flip=2, scx=0, scy=0, shx=12, shy=26, sx=6, sy=6},
		{atlasOfs=155, flip=1, scx=0, scy=0, shx=3, shy=29, sx=3, sy=3},
		{atlasOfs=92, flip=1, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		[0]={atlasOfs=92, flip=3, scx=80, scy=0, shx=14, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=133, flip=0, scx=0, scy=0, shx=8, shy=20, sx=8, sy=8}
	},
	{
		{atlasOfs=144, flip=0, scx=0, scy=0, shx=28, shy=30, sx=2, sy=2},
		{atlasOfs=144, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2},
		[0]={atlasOfs=69, flip=0, scx=8, scy=0, shx=31, shy=18, sx=1, sy=1}
	},
	{
		{atlasOfs=106, flip=1, scx=0, scy=0, shx=30, shy=12, sx=2, sy=4},
		{atlasOfs=153, flip=2, scx=0, scy=16, shx=30, shy=20, sx=2, sy=2},
		{atlasOfs=153, flip=0, scx=0, scy=16, shx=30, shy=22, sx=2, sy=2},
		{atlasOfs=106, flip=0, scx=0, scy=0, shx=30, shy=12, sx=2, sy=4},
		{atlasOfs=153, flip=2, scx=0, scy=0, shx=30, shy=22, sx=2, sy=2},
		[0]={atlasOfs=153, flip=0, scx=0, scy=0, shx=30, shy=20, sx=2, sy=2}
	},
	{
		{atlasOfs=64, flip=0, scx=0, scy=144, shx=26, shy=30, sx=4, sy=2},
		{atlasOfs=65, flip=0, scx=0, scy=144, shx=26, shy=30, sx=4, sy=2},
		{atlasOfs=131, flip=0, scx=0, scy=136, shx=28, shy=29, sx=4, sy=3},
		{atlasOfs=145, flip=0, scx=0, scy=136, shx=19, shy=29, sx=4, sy=3},
		{atlasOfs=126, flip=0, scx=0, scy=128, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=156, flip=0, scx=0, scy=112, shx=22, shy=12, sx=4, sy=6},
		{atlasOfs=57, flip=0, scx=0, scy=88, shx=28, shy=20, sx=4, sy=9},
		{atlasOfs=77, flip=0, scx=0, scy=48, shx=28, shy=18, sx=4, sy=14},
		{atlasOfs=6, flip=0, scx=0, scy=0, shx=28, shy=0, sx=4, sy=20},
		[0]={atlasOfs=100, flip=0, scx=0, scy=152, shx=4, shy=31, sx=4, sy=1}
	},
	{
		{atlasOfs=103, flip=0, scx=0, scy=48, shx=30, shy=0, sx=2, sy=4},
		{atlasOfs=97, flip=0, scx=0, scy=32, shx=30, shy=26, sx=2, sy=6},
		{atlasOfs=72, flip=0, scx=0, scy=16, shx=30, shy=20, sx=2, sy=8},
		{atlasOfs=65, flip=0, scx=0, scy=0, shx=30, shy=20, sx=2, sy=9},
		[0]={atlasOfs=138, flip=0, scx=0, scy=64, shx=16, shy=28, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=112, flip=0, scx=0, scy=0, shx=10, shy=27, sx=7, sy=5}
	},
	{
		{atlasOfs=155, flip=0, scx=0, scy=0, shx=23, shy=6, sx=5, sy=6},
		{atlasOfs=151, flip=0, scx=0, scy=0, shx=21, shy=18, sx=5, sy=8},
		{atlasOfs=123, flip=1, scx=0, scy=0, shx=24, shy=20, sx=8, sy=8},
		{atlasOfs=93, flip=0, scx=0, scy=32, shx=9, shy=28, sx=10, sy=4},
		{atlasOfs=123, flip=0, scx=16, scy=0, shx=24, shy=20, sx=8, sy=8},
		{atlasOfs=92, flip=0, scx=64, scy=0, shx=30, shy=26, sx=2, sy=6},
		{atlasOfs=150, flip=0, scx=32, scy=0, shx=18, shy=16, sx=6, sy=8},
		[0]={atlasOfs=68, flip=0, scx=16, scy=0, shx=21, shy=30, sx=3, sy=2}
	},
	{
		[0]={atlasOfs=25, flip=0, scx=24, scy=56, shx=0, shy=20, sx=21, sy=11}
	},
	{
		{atlasOfs=35, flip=0, scx=0, scy=32, shx=24, shy=30, sx=6, sy=2},
		{atlasOfs=46, flip=0, scx=0, scy=32, shx=26, shy=30, sx=4, sy=2},
		{atlasOfs=89, flip=0, scx=24, scy=16, shx=29, shy=14, sx=3, sy=4},
		[0]={atlasOfs=57, flip=0, scx=0, scy=24, shx=28, shy=29, sx=4, sy=3}
	},
	{
		{atlasOfs=35, flip=0, scx=0, scy=32, shx=24, shy=30, sx=6, sy=2},
		{atlasOfs=46, flip=0, scx=0, scy=32, shx=26, shy=30, sx=4, sy=2},
		{atlasOfs=89, flip=0, scx=24, scy=16, shx=29, shy=14, sx=3, sy=4},
		[0]={atlasOfs=57, flip=0, scx=0, scy=24, shx=28, shy=29, sx=4, sy=3}
	},
	{
		{atlasOfs=47, flip=0, scx=0, scy=0, shx=28, shy=30, sx=4, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=8, shy=30, sx=2, sy=2},
		[0]={atlasOfs=45, flip=0, scx=0, scy=0, shx=4, shy=30, sx=4, sy=2}
	},
	{
		[0]={atlasOfs=27, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=47, flip=0, scx=0, scy=0, shx=28, shy=30, sx=4, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=156, flip=0, scx=0, scy=0, shx=22, shy=6, sx=4, sy=6},
		{atlasOfs=57, flip=0, scx=0, scy=24, shx=28, shy=29, sx=4, sy=3},
		{atlasOfs=35, flip=0, scx=0, scy=32, shx=24, shy=30, sx=6, sy=2},
		{atlasOfs=46, flip=0, scx=0, scy=32, shx=26, shy=30, sx=4, sy=2},
		{atlasOfs=89, flip=0, scx=24, scy=16, shx=29, shy=14, sx=3, sy=4},
		[0]={atlasOfs=45, flip=0, scx=0, scy=0, shx=4, shy=30, sx=4, sy=2}
	},
	{
		{atlasOfs=47, flip=0, scx=0, scy=0, shx=28, shy=30, sx=4, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=156, flip=0, scx=0, scy=0, shx=22, shy=6, sx=4, sy=6},
		{atlasOfs=57, flip=0, scx=0, scy=24, shx=28, shy=29, sx=4, sy=3},
		{atlasOfs=35, flip=0, scx=0, scy=32, shx=24, shy=30, sx=6, sy=2},
		{atlasOfs=46, flip=0, scx=0, scy=32, shx=26, shy=30, sx=4, sy=2},
		{atlasOfs=89, flip=0, scx=24, scy=16, shx=29, shy=14, sx=3, sy=4},
		[0]={atlasOfs=45, flip=0, scx=0, scy=0, shx=4, shy=30, sx=4, sy=2}
	},
	{
		[0]={atlasOfs=15, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=87, flip=1, scx=0, scy=16, shx=30, shy=14, sx=2, sy=4},
		{atlasOfs=89, flip=0, scx=24, scy=16, shx=29, shy=14, sx=3, sy=4},
		{atlasOfs=93, flip=0, scx=16, scy=40, shx=0, shy=31, sx=4, sy=1},
		{atlasOfs=57, flip=3, scx=16, scy=0, shx=28, shy=29, sx=4, sy=3},
		{atlasOfs=87, flip=2, scx=32, scy=0, shx=30, shy=14, sx=2, sy=4},
		{atlasOfs=89, flip=3, scx=0, scy=0, shx=29, shy=14, sx=3, sy=4},
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=6, shy=18, sx=6, sy=6},
		{atlasOfs=35, flip=0, scx=0, scy=32, shx=24, shy=30, sx=6, sy=2},
		{atlasOfs=46, flip=0, scx=0, scy=32, shx=26, shy=30, sx=4, sy=2},
		[0]={atlasOfs=57, flip=0, scx=0, scy=24, shx=28, shy=29, sx=4, sy=3}
	},
	{
		[0]={atlasOfs=151, flip=0, scx=0, scy=0, shx=0, shy=18, sx=7, sy=6}
	},
	{
		{atlasOfs=35, flip=0, scx=0, scy=32, shx=24, shy=30, sx=6, sy=2},
		{atlasOfs=46, flip=0, scx=0, scy=32, shx=26, shy=30, sx=4, sy=2},
		{atlasOfs=89, flip=0, scx=24, scy=16, shx=29, shy=14, sx=3, sy=4},
		[0]={atlasOfs=57, flip=0, scx=0, scy=24, shx=28, shy=29, sx=4, sy=3}
	},
	{
		{atlasOfs=87, flip=3, scx=0, scy=0, shx=30, shy=14, sx=2, sy=4},
		{atlasOfs=89, flip=2, scx=24, scy=0, shx=29, shy=14, sx=3, sy=4},
		{atlasOfs=156, flip=0, scx=16, scy=0, shx=18, shy=0, sx=4, sy=6},
		{atlasOfs=57, flip=1, scx=16, scy=24, shx=28, shy=29, sx=4, sy=3},
		{atlasOfs=87, flip=0, scx=32, scy=16, shx=30, shy=14, sx=2, sy=4},
		{atlasOfs=89, flip=1, scx=0, scy=16, shx=29, shy=14, sx=3, sy=4},
		[0]={atlasOfs=57, flip=2, scx=0, scy=0, shx=28, shy=29, sx=4, sy=3}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=28, shy=30, sx=2, sy=2}
	},
	nil,
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=100, flip=0, scx=0, scy=0, shx=28, shy=31, sx=2, sy=1},
		{atlasOfs=104, flip=0, scx=0, scy=0, shx=6, shy=31, sx=2, sy=1},
		[0]={atlasOfs=104, flip=1, scx=0, scy=0, shx=6, shy=31, sx=2, sy=1}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=97, flip=0, scx=0, scy=16, shx=12, shy=30, sx=2, sy=2},
		{atlasOfs=45, flip=0, scx=0, scy=16, shx=12, shy=30, sx=3, sy=2},
		{atlasOfs=111, flip=0, scx=0, scy=8, shx=30, shy=23, sx=2, sy=3},
		{atlasOfs=121, flip=0, scx=0, scy=8, shx=30, shy=0, sx=2, sy=3},
		[0]={atlasOfs=53, flip=0, scx=0, scy=16, shx=29, shy=30, sx=3, sy=2}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=130, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=130, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=129, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		[0]={atlasOfs=130, flip=0, scx=0, scy=0, shx=4, shy=28, sx=4, sy=4}
	},
	{
		{atlasOfs=92, flip=0, scx=48, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=155, flip=0, scx=40, scy=0, shx=6, shy=29, sx=3, sy=3},
		{atlasOfs=127, flip=0, scx=32, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=155, flip=0, scx=24, scy=0, shx=25, shy=23, sx=5, sy=5},
		{atlasOfs=154, flip=0, scx=16, scy=0, shx=18, shy=12, sx=6, sy=6},
		{atlasOfs=154, flip=0, scx=8, scy=8, shx=18, shy=6, sx=6, sy=6},
		{atlasOfs=154, flip=0, scx=0, scy=16, shx=18, shy=12, sx=6, sy=6},
		{atlasOfs=155, flip=0, scx=0, scy=24, shx=25, shy=23, sx=5, sy=5},
		{atlasOfs=127, flip=0, scx=0, scy=32, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=155, flip=0, scx=0, scy=40, shx=6, shy=29, sx=3, sy=3},
		{atlasOfs=92, flip=0, scx=0, scy=48, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=92, flip=0, scx=0, scy=48, shx=14, shy=30, sx=2, sy=2},
		[0]={atlasOfs=92, flip=3, scx=48, scy=0, shx=14, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=97, flip=0, scx=0, scy=0, shx=12, shy=30, sx=2, sy=2},
		{atlasOfs=45, flip=0, scx=0, scy=0, shx=12, shy=30, sx=3, sy=2},
		[0]={atlasOfs=53, flip=0, scx=0, scy=0, shx=29, shy=30, sx=3, sy=2}
	},
	{
		{atlasOfs=97, flip=0, scx=8, scy=8, shx=14, shy=30, sx=2, sy=2},
		{atlasOfs=124, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=123, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		[0]={atlasOfs=98, flip=0, scx=8, scy=8, shx=28, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=103, flip=0, scx=0, scy=0, shx=20, shy=30, sx=2, sy=2},
		{atlasOfs=103, flip=0, scx=0, scy=0, shx=22, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=2, shy=30, sx=2, sy=2},
		[0]={atlasOfs=103, flip=0, scx=0, scy=0, shx=30, shy=20, sx=2, sy=2}
	},
	{
		{atlasOfs=21, flip=0, scx=16, scy=0, shx=24, shy=20, sx=8, sy=11},
		{atlasOfs=64, flip=0, scx=16, scy=0, shx=16, shy=20, sx=10, sy=11},
		[0]={atlasOfs=65, flip=0, scx=0, scy=0, shx=0, shy=20, sx=10, sy=11}
	},
	{
		{atlasOfs=94, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=67, flip=3, scx=0, scy=0, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=122, flip=3, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=68, flip=0, scx=0, scy=0, shx=30, shy=16, sx=2, sy=4},
		{atlasOfs=88, flip=3, scx=0, scy=0, shx=30, shy=14, sx=2, sy=4},
		{atlasOfs=99, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=4},
		{atlasOfs=115, flip=3, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=94, flip=3, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=67, flip=0, scx=0, scy=0, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=122, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=68, flip=3, scx=16, scy=0, shx=30, shy=16, sx=2, sy=4},
		{atlasOfs=88, flip=0, scx=16, scy=0, shx=30, shy=14, sx=2, sy=4},
		{atlasOfs=99, flip=3, scx=16, scy=0, shx=30, shy=28, sx=2, sy=4},
		[0]={atlasOfs=115, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4}
	},
	{
		[0]={atlasOfs=154, flip=0, scx=0, scy=0, shx=24, shy=6, sx=6, sy=6}
	},
	{
		{atlasOfs=98, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=97, flip=0, scx=0, scy=0, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=97, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=22, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=28, shy=30, sx=2, sy=2},
		{atlasOfs=105, flip=0, scx=0, scy=0, shx=12, shy=31, sx=2, sy=1},
		[0]={atlasOfs=103, flip=0, scx=0, scy=0, shx=18, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=133, flip=0, scx=0, scy=0, shx=0, shy=20, sx=8, sy=8}
	},
	{
		{atlasOfs=85, flip=0, scx=0, scy=16, shx=30, shy=20, sx=2, sy=8},
		[0]={atlasOfs=70, flip=0, scx=0, scy=0, shx=30, shy=20, sx=2, sy=9}
	},
	{
		{atlasOfs=140, flip=0, scx=0, scy=48, shx=18, shy=16, sx=14, sy=14},
		{atlasOfs=35, flip=0, scx=16, scy=16, shx=0, shy=20, sx=16, sy=12},
		{atlasOfs=170, flip=0, scx=0, scy=0, shx=0, shy=0, sx=20, sy=15},
		{atlasOfs=145, flip=0, scx=16, scy=0, shx=0, shy=18, sx=13, sy=14},
		{atlasOfs=172, flip=0, scx=0, scy=16, shx=0, shy=0, sx=18, sy=16},
		{atlasOfs=141, flip=0, scx=16, scy=0, shx=0, shy=0, sx=18, sy=20},
		{atlasOfs=139, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=20},
		{atlasOfs=32, flip=0, scx=48, scy=16, shx=18, shy=20, sx=14, sy=12},
		[0]={atlasOfs=116, flip=0, scx=16, scy=0, shx=22, shy=0, sx=10, sy=18}
	},
	{
		[0]={atlasOfs=58, flip=0, scx=0, scy=0, shx=22, shy=20, sx=10, sy=12}
	},
	{
		{atlasOfs=58, flip=0, scx=96, scy=0, shx=0, shy=20, sx=12, sy=10},
		{atlasOfs=149, flip=0, scx=48, scy=0, shx=0, shy=0, sx=18, sy=18},
		{atlasOfs=144, flip=0, scx=0, scy=16, shx=0, shy=0, sx=20, sy=18},
		{atlasOfs=171, flip=0, scx=0, scy=32, shx=15, shy=16, sx=17, sy=16},
		{atlasOfs=171, flip=0, scx=0, scy=32, shx=15, shy=0, sx=17, sy=16},
		{atlasOfs=173, flip=0, scx=0, scy=32, shx=0, shy=0, sx=17, sy=16},
		[0]={atlasOfs=109, flip=0, scx=144, scy=0, shx=6, shy=28, sx=6, sy=4}
	},
	{
		{atlasOfs=66, flip=0, scx=0, scy=0, shx=0, shy=0, sx=30, sy=20},
		{atlasOfs=87, flip=0, scx=0, scy=0, shx=0, shy=0, sx=30, sy=18},
		{atlasOfs=84, flip=0, scx=8, scy=0, shx=0, shy=0, sx=28, sy=20},
		{atlasOfs=86, flip=0, scx=0, scy=8, shx=0, shy=0, sx=29, sy=19},
		{atlasOfs=74, flip=0, scx=0, scy=0, shx=0, shy=0, sx=29, sy=20},
		{atlasOfs=83, flip=0, scx=0, scy=0, shx=0, shy=0, sx=28, sy=20},
		{atlasOfs=92, flip=0, scx=8, scy=0, shx=0, shy=0, sx=26, sy=20},
		{atlasOfs=99, flip=0, scx=8, scy=8, shx=0, shy=0, sx=26, sy=19},
		{atlasOfs=107, flip=0, scx=8, scy=8, shx=0, shy=0, sx=24, sy=19},
		{atlasOfs=118, flip=0, scx=8, scy=8, shx=0, shy=0, sx=24, sy=18},
		{atlasOfs=135, flip=0, scx=24, scy=8, shx=0, shy=0, sx=22, sy=18},
		{atlasOfs=147, flip=0, scx=24, scy=24, shx=0, shy=16, sx=22, sy=16},
		{atlasOfs=113, flip=0, scx=104, scy=136, shx=4, shy=30, sx=2, sy=2},
		[0]={atlasOfs=96, flip=0, scx=0, scy=16, shx=0, shy=16, sx=30, sy=16}
	},
	{
		{atlasOfs=56, flip=0, scx=64, scy=64, shx=0, shy=20, sx=16, sy=8},
		{atlasOfs=99, flip=0, scx=16, scy=56, shx=0, shy=19, sx=22, sy=13},
		{atlasOfs=102, flip=0, scx=32, scy=32, shx=0, shy=18, sx=20, sy=14},
		{atlasOfs=175, flip=0, scx=64, scy=16, shx=0, shy=16, sx=16, sy=16},
		{atlasOfs=147, flip=0, scx=16, scy=16, shx=0, shy=0, sx=22, sy=16},
		{atlasOfs=90, flip=0, scx=16, scy=32, shx=0, shy=18, sx=22, sy=14},
		{atlasOfs=137, flip=0, scx=0, scy=0, shx=0, shy=16, sx=24, sy=15},
		{atlasOfs=20, flip=0, scx=0, scy=0, shx=0, shy=20, sx=24, sy=12},
		[0]={atlasOfs=58, flip=0, scx=96, scy=64, shx=0, shy=20, sx=12, sy=10}
	},
	{
		[0]={atlasOfs=59, flip=0, scx=0, scy=0, shx=10, shy=20, sx=10, sy=12}
	},
	{
		[0]={atlasOfs=91, flip=0, scx=0, scy=0, shx=0, shy=20, sx=10, sy=10}
	},
	{
		{atlasOfs=150, flip=0, scx=192, scy=56, shx=8, shy=18, sx=8, sy=6},
		{atlasOfs=111, flip=0, scx=160, scy=56, shx=9, shy=20, sx=12, sy=6},
		{atlasOfs=64, flip=0, scx=128, scy=56, shx=0, shy=20, sx=16, sy=7},
		{atlasOfs=23, flip=0, scx=96, scy=48, shx=0, shy=20, sx=20, sy=12},
		{atlasOfs=104, flip=0, scx=48, scy=16, shx=0, shy=0, sx=26, sy=18},
		{atlasOfs=85, flip=0, scx=0, scy=0, shx=0, shy=0, sx=28, sy=20},
		{atlasOfs=101, flip=0, scx=0, scy=0, shx=0, shy=0, sx=24, sy=20},
		{atlasOfs=136, flip=0, scx=0, scy=0, shx=0, shy=0, sx=20, sy=19},
		{atlasOfs=174, flip=0, scx=0, scy=8, shx=0, shy=16, sx=16, sy=16},
		{atlasOfs=62, flip=0, scx=0, scy=24, shx=0, shy=20, sx=12, sy=10},
		{atlasOfs=150, flip=0, scx=0, scy=56, shx=24, shy=8, sx=8, sy=6},
		{atlasOfs=143, flip=0, scx=0, scy=56, shx=14, shy=20, sx=4, sy=6},
		[0]={atlasOfs=136, flip=0, scx=224, scy=56, shx=28, shy=0, sx=4, sy=6}
	},
	{
		[0]={atlasOfs=46, flip=0, scx=0, scy=64, shx=12, shy=20, sx=16, sy=9}
	},
	{
		[0]={atlasOfs=106, flip=0, scx=16, scy=48, shx=0, shy=18, sx=16, sy=14}
	},
	{
		{atlasOfs=146, flip=0, scx=16, scy=0, shx=0, shy=0, sx=22, sy=16},
		{atlasOfs=106, flip=0, scx=32, scy=16, shx=0, shy=0, sx=26, sy=18},
		{atlasOfs=78, flip=0, scx=16, scy=32, shx=0, shy=18, sx=26, sy=14},
		{atlasOfs=146, flip=0, scx=16, scy=16, shx=0, shy=16, sx=22, sy=16},
		{atlasOfs=100, flip=0, scx=0, scy=16, shx=0, shy=0, sx=30, sy=16},
		{atlasOfs=76, flip=0, scx=0, scy=32, shx=0, shy=18, sx=32, sy=14},
		{atlasOfs=137, flip=1, scx=64, scy=0, shx=0, shy=16, sx=24, sy=15},
		{atlasOfs=75, flip=0, scx=0, scy=0, shx=0, shy=18, sx=32, sy=14},
		[0]={atlasOfs=130, flip=0, scx=0, scy=0, shx=0, shy=0, sx=20, sy=20}
	},
	{
		{atlasOfs=128, flip=0, scx=0, scy=0, shx=30, shy=3, sx=2, sy=3},
		{atlasOfs=128, flip=0, scx=0, scy=8, shx=30, shy=6, sx=2, sy=3},
		{atlasOfs=100, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=4},
		[0]={atlasOfs=100, flip=1, scx=0, scy=0, shx=30, shy=20, sx=2, sy=4}
	},
	{
		{atlasOfs=146, flip=0, scx=16, scy=0, shx=0, shy=0, sx=22, sy=16},
		{atlasOfs=106, flip=0, scx=32, scy=16, shx=0, shy=0, sx=26, sy=18},
		{atlasOfs=78, flip=0, scx=16, scy=32, shx=0, shy=18, sx=26, sy=14},
		{atlasOfs=146, flip=0, scx=16, scy=16, shx=0, shy=16, sx=22, sy=16},
		{atlasOfs=100, flip=0, scx=0, scy=16, shx=0, shy=0, sx=30, sy=16},
		{atlasOfs=76, flip=0, scx=0, scy=32, shx=0, shy=18, sx=32, sy=14},
		{atlasOfs=137, flip=1, scx=64, scy=0, shx=0, shy=16, sx=24, sy=15},
		{atlasOfs=75, flip=0, scx=0, scy=0, shx=0, shy=18, sx=32, sy=14},
		[0]={atlasOfs=130, flip=0, scx=0, scy=0, shx=0, shy=0, sx=20, sy=20}
	},
	{
		{atlasOfs=111, flip=0, scx=0, scy=0, shx=0, shy=0, sx=22, sy=20},
		{atlasOfs=129, flip=0, scx=8, scy=0, shx=0, shy=0, sx=20, sy=20},
		[0]={atlasOfs=110, flip=0, scx=0, scy=0, shx=0, shy=0, sx=22, sy=20}
	},
	{
		{atlasOfs=110, flip=0, scx=0, scy=0, shx=20, shy=20, sx=2, sy=2},
		{atlasOfs=110, flip=0, scx=0, scy=0, shx=20, shy=30, sx=2, sy=2},
		{atlasOfs=84, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2},
		{atlasOfs=85, flip=0, scx=0, scy=0, shx=21, shy=30, sx=2, sy=2},
		{atlasOfs=41, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=35, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2},
		[0]={atlasOfs=85, flip=0, scx=0, scy=0, shx=27, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=114, flip=0, scx=0, scy=0, shx=9, shy=28, sx=4, sy=4},
		{atlasOfs=110, flip=0, scx=0, scy=0, shx=20, shy=20, sx=2, sy=2},
		{atlasOfs=84, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2},
		{atlasOfs=85, flip=0, scx=0, scy=0, shx=21, shy=30, sx=2, sy=2},
		{atlasOfs=41, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=35, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2},
		[0]={atlasOfs=114, flip=0, scx=0, scy=0, shx=5, shy=28, sx=4, sy=4}
	},
	{
		{atlasOfs=116, flip=0, scx=0, scy=0, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=125, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=122, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=114, flip=0, scx=0, scy=0, shx=5, shy=28, sx=4, sy=4},
		{atlasOfs=114, flip=0, scx=0, scy=0, shx=9, shy=28, sx=4, sy=4},
		{atlasOfs=110, flip=0, scx=0, scy=0, shx=20, shy=20, sx=2, sy=2},
		{atlasOfs=85, flip=0, scx=0, scy=0, shx=27, shy=30, sx=2, sy=2},
		[0]={atlasOfs=116, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4}
	},
	{
		{atlasOfs=116, flip=0, scx=0, scy=0, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=125, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=122, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=150, flip=0, scx=0, scy=0, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=143, flip=0, scx=0, scy=0, shx=22, shy=28, sx=4, sy=4},
		{atlasOfs=143, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=142, flip=0, scx=0, scy=0, shx=22, shy=28, sx=4, sy=4},
		[0]={atlasOfs=116, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4}
	},
	{
		{atlasOfs=104, flip=0, scx=0, scy=0, shx=31, shy=4, sx=1, sy=2},
		{atlasOfs=85, flip=0, scx=0, scy=0, shx=15, shy=30, sx=2, sy=2},
		{atlasOfs=121, flip=0, scx=0, scy=8, shx=30, shy=15, sx=2, sy=1},
		{atlasOfs=85, flip=0, scx=0, scy=0, shx=17, shy=30, sx=2, sy=2},
		{atlasOfs=84, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2},
		{atlasOfs=85, flip=0, scx=0, scy=0, shx=21, shy=30, sx=2, sy=2},
		{atlasOfs=41, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=35, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2},
		[0]={atlasOfs=85, flip=3, scx=0, scy=0, shx=17, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=42, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=22, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=28, shy=30, sx=2, sy=2},
		{atlasOfs=105, flip=0, scx=0, scy=0, shx=12, shy=31, sx=2, sy=1},
		[0]={atlasOfs=46, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=119, flip=2, scx=0, scy=0, shx=28, shy=24, sx=4, sy=8},
		{atlasOfs=119, flip=0, scx=0, scy=0, shx=28, shy=16, sx=4, sy=8},
		{atlasOfs=119, flip=0, scx=0, scy=0, shx=28, shy=24, sx=4, sy=8},
		{atlasOfs=120, flip=0, scx=0, scy=0, shx=28, shy=18, sx=4, sy=8},
		{atlasOfs=94, flip=0, scx=0, scy=0, shx=28, shy=20, sx=4, sy=8},
		{atlasOfs=118, flip=0, scx=0, scy=0, shx=28, shy=24, sx=4, sy=8},
		{atlasOfs=68, flip=0, scx=0, scy=0, shx=28, shy=20, sx=4, sy=8},
		[0]={atlasOfs=119, flip=2, scx=0, scy=0, shx=28, shy=16, sx=4, sy=8}
	},
	{
		{atlasOfs=68, flip=0, scx=0, scy=32, shx=27, shy=30, sx=1, sy=2},
		{atlasOfs=60, flip=0, scx=0, scy=16, shx=31, shy=16, sx=1, sy=4},
		{atlasOfs=69, flip=0, scx=0, scy=0, shx=31, shy=8, sx=1, sy=6},
		[0]={atlasOfs=104, flip=0, scx=0, scy=40, shx=31, shy=10, sx=1, sy=1}
	},
	{
		{atlasOfs=85, flip=0, scx=0, scy=0, shx=27, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=12, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=14, shy=30, sx=2, sy=2},
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=0, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=91, flip=0, scx=8, scy=8, shx=20, shy=30, sx=2, sy=2},
		{atlasOfs=97, flip=1, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=128, flip=0, scx=0, scy=0, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=128, flip=0, scx=0, scy=0, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=129, flip=1, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		[0]={atlasOfs=104, flip=0, scx=8, scy=8, shx=12, shy=31, sx=2, sy=1}
	},
	{
		{atlasOfs=91, flip=0, scx=8, scy=8, shx=20, shy=30, sx=2, sy=2},
		{atlasOfs=97, flip=1, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=128, flip=0, scx=0, scy=0, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=128, flip=0, scx=0, scy=0, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=129, flip=1, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		[0]={atlasOfs=104, flip=0, scx=8, scy=8, shx=12, shy=31, sx=2, sy=1}
	},
	{
		{atlasOfs=116, flip=0, scx=0, scy=0, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=125, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=122, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=150, flip=0, scx=0, scy=0, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=143, flip=0, scx=0, scy=0, shx=22, shy=28, sx=4, sy=4},
		{atlasOfs=143, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=142, flip=0, scx=0, scy=0, shx=22, shy=28, sx=4, sy=4},
		[0]={atlasOfs=116, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4}
	},
	{
		[0]={atlasOfs=91, flip=0, scx=0, scy=0, shx=6, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=91, flip=0, scx=0, scy=0, shx=6, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=123, flip=0, scx=0, scy=0, shx=8, shy=20, sx=8, sy=8}
	},
	{
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=0, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=10, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=84, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2},
		{atlasOfs=85, flip=0, scx=0, scy=0, shx=21, shy=30, sx=2, sy=2},
		{atlasOfs=41, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=35, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2},
		[0]={atlasOfs=91, flip=0, scx=0, scy=0, shx=4, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=136, flip=0, scx=16, scy=0, shx=20, shy=0, sx=8, sy=20},
		{atlasOfs=91, flip=0, scx=24, scy=0, shx=26, shy=0, sx=6, sy=20},
		{atlasOfs=94, flip=0, scx=24, scy=0, shx=26, shy=0, sx=6, sy=20},
		{atlasOfs=149, flip=0, scx=24, scy=0, shx=24, shy=15, sx=6, sy=8},
		{atlasOfs=109, flip=0, scx=24, scy=0, shx=0, shy=28, sx=6, sy=4},
		[0]={atlasOfs=133, flip=0, scx=16, scy=0, shx=20, shy=0, sx=8, sy=20}
	},
	{
		{atlasOfs=64, flip=0, scx=8, scy=16, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=41, flip=0, scx=8, scy=16, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=139, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=133, flip=0, scx=0, scy=0, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=133, flip=0, scx=0, scy=0, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=74, flip=0, scx=8, scy=0, shx=30, shy=26, sx=2, sy=4},
		[0]={atlasOfs=46, flip=0, scx=8, scy=24, shx=26, shy=29, sx=2, sy=1}
	},
	{
		[0]={atlasOfs=27, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=92, flip=0, scx=0, scy=0, shx=6, shy=30, sx=2, sy=2},
		{atlasOfs=92, flip=0, scx=0, scy=0, shx=4, shy=30, sx=2, sy=2},
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=2, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=42, flip=0, scx=48, scy=0, shx=30, shy=20, sx=2, sy=10},
		{atlasOfs=86, flip=0, scx=48, scy=0, shx=29, shy=0, sx=3, sy=16},
		{atlasOfs=5, flip=0, scx=40, scy=0, shx=28, shy=0, sx=4, sy=20},
		{atlasOfs=3, flip=0, scx=48, scy=0, shx=29, shy=0, sx=3, sy=20},
		{atlasOfs=5, flip=0, scx=40, scy=0, shx=28, shy=0, sx=4, sy=20},
		{atlasOfs=147, flip=0, scx=40, scy=0, shx=22, shy=0, sx=5, sy=20},
		{atlasOfs=84, flip=0, scx=32, scy=0, shx=28, shy=0, sx=4, sy=20},
		{atlasOfs=83, flip=0, scx=48, scy=0, shx=28, shy=0, sx=4, sy=20},
		{atlasOfs=92, flip=0, scx=48, scy=0, shx=26, shy=0, sx=6, sy=20},
		{atlasOfs=81, flip=0, scx=16, scy=0, shx=24, shy=0, sx=8, sy=20},
		[0]={atlasOfs=100, flip=0, scx=48, scy=0, shx=30, shy=24, sx=2, sy=4}
	},
	{
		{atlasOfs=145, flip=0, scx=0, scy=0, shx=0, shy=0, sx=20, sy=18},
		[0]={atlasOfs=162, flip=0, scx=32, scy=0, shx=0, shy=0, sx=18, sy=18}
	},
	{
		{atlasOfs=104, flip=0, scx=104, scy=88, shx=31, shy=15, sx=1, sy=1},
		{atlasOfs=97, flip=0, scx=104, scy=80, shx=20, shy=30, sx=1, sy=2},
		{atlasOfs=103, flip=0, scx=96, scy=64, shx=30, shy=4, sx=2, sy=4},
		{atlasOfs=156, flip=0, scx=96, scy=48, shx=15, shy=18, sx=3, sy=6},
		{atlasOfs=6, flip=1, scx=80, scy=16, shx=28, shy=20, sx=4, sy=10},
		{atlasOfs=19, flip=0, scx=80, scy=0, shx=28, shy=20, sx=4, sy=12},
		[0]={atlasOfs=106, flip=0, scx=104, scy=88, shx=31, shy=21, sx=1, sy=1}
	},
	{
		{atlasOfs=143, flip=0, scx=48, scy=32, shx=7, shy=20, sx=7, sy=8},
		{atlasOfs=112, flip=0, scx=16, scy=40, shx=12, shy=20, sx=10, sy=7},
		{atlasOfs=111, flip=0, scx=0, scy=32, shx=21, shy=20, sx=9, sy=8},
		{atlasOfs=115, flip=0, scx=0, scy=32, shx=8, shy=20, sx=8, sy=8},
		{atlasOfs=38, flip=0, scx=0, scy=32, shx=24, shy=20, sx=8, sy=8},
		{atlasOfs=116, flip=0, scx=0, scy=32, shx=0, shy=20, sx=8, sy=8},
		{atlasOfs=124, flip=0, scx=0, scy=32, shx=0, shy=20, sx=8, sy=8},
		[0]={atlasOfs=6, flip=0, scx=80, scy=16, shx=28, shy=20, sx=4, sy=10}
	},
	{
		{atlasOfs=79, flip=0, scx=0, scy=0, shx=31, shy=30, sx=1, sy=2},
		{atlasOfs=74, flip=0, scx=0, scy=0, shx=29, shy=18, sx=1, sy=2},
		{atlasOfs=102, flip=0, scx=0, scy=0, shx=31, shy=3, sx=1, sy=2},
		[0]={atlasOfs=73, flip=0, scx=0, scy=0, shx=29, shy=18, sx=1, sy=2}
	},
	{
		{atlasOfs=57, flip=2, scx=32, scy=8, shx=14, shy=27, sx=4, sy=5},
		{atlasOfs=142, flip=2, scx=16, scy=8, shx=8, shy=27, sx=6, sy=5},
		{atlasOfs=98, flip=0, scx=0, scy=8, shx=0, shy=27, sx=8, sy=5},
		{atlasOfs=142, flip=2, scx=0, scy=8, shx=8, shy=27, sx=6, sy=5},
		{atlasOfs=57, flip=2, scx=0, scy=8, shx=14, shy=27, sx=4, sy=5},
		{atlasOfs=100, flip=2, scx=0, scy=8, shx=30, shy=6, sx=2, sy=5},
		{atlasOfs=100, flip=0, scx=0, scy=0, shx=30, shy=6, sx=2, sy=5},
		{atlasOfs=57, flip=0, scx=0, scy=0, shx=14, shy=27, sx=4, sy=5},
		{atlasOfs=142, flip=0, scx=0, scy=0, shx=8, shy=27, sx=6, sy=5},
		{atlasOfs=98, flip=2, scx=0, scy=0, shx=0, shy=27, sx=8, sy=5},
		{atlasOfs=142, flip=0, scx=16, scy=0, shx=8, shy=27, sx=6, sy=5},
		{atlasOfs=57, flip=0, scx=32, scy=0, shx=14, shy=27, sx=4, sy=5},
		{atlasOfs=100, flip=0, scx=48, scy=0, shx=30, shy=6, sx=2, sy=5},
		[0]={atlasOfs=100, flip=2, scx=48, scy=8, shx=30, shy=6, sx=2, sy=5}
	},
	{
		[0]={atlasOfs=91, flip=0, scx=0, scy=0, shx=2, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=128, flip=0, scx=0, scy=0, shx=30, shy=3, sx=2, sy=3},
		{atlasOfs=128, flip=0, scx=0, scy=8, shx=30, shy=6, sx=2, sy=3},
		{atlasOfs=100, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=4},
		[0]={atlasOfs=100, flip=1, scx=0, scy=0, shx=30, shy=20, sx=2, sy=4}
	},
	{
		[0]={atlasOfs=53, flip=0, scx=0, scy=0, shx=12, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=53, flip=0, scx=0, scy=0, shx=12, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=49, flip=0, scx=192, scy=80, shx=24, shy=20, sx=8, sy=10},
		{atlasOfs=128, flip=0, scx=96, scy=0, shx=0, shy=20, sx=8, sy=8},
		[0]={atlasOfs=50, flip=0, scx=0, scy=80, shx=24, shy=20, sx=8, sy=10}
	},
	{
		[0]={atlasOfs=127, flip=0, scx=96, scy=16, shx=8, shy=20, sx=8, sy=8}
	},
	{
		{atlasOfs=127, flip=0, scx=0, scy=0, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=127, flip=0, scx=0, scy=0, shx=16, shy=28, sx=4, sy=4},
		[0]={atlasOfs=127, flip=0, scx=0, scy=0, shx=4, shy=28, sx=4, sy=4}
	},
	{
		[0]={atlasOfs=24, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		{atlasOfs=81, flip=0, scx=8, scy=16, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=65, flip=0, scx=8, scy=8, shx=30, shy=29, sx=2, sy=3},
		{atlasOfs=93, flip=2, scx=0, scy=8, shx=27, shy=29, sx=4, sy=3},
		{atlasOfs=123, flip=0, scx=0, scy=0, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=93, flip=0, scx=0, scy=0, shx=27, shy=29, sx=4, sy=3},
		{atlasOfs=65, flip=2, scx=8, scy=0, shx=30, shy=29, sx=2, sy=3},
		{atlasOfs=81, flip=0, scx=8, scy=0, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=104, flip=0, scx=8, scy=0, shx=18, shy=31, sx=2, sy=1},
		[0]={atlasOfs=104, flip=2, scx=8, scy=24, shx=18, shy=31, sx=2, sy=1}
	},
	{
		[0]={atlasOfs=71, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2}
	},
	{
		{atlasOfs=132, flip=0, scx=0, scy=136, shx=30, shy=3, sx=2, sy=3},
		{atlasOfs=132, flip=0, scx=0, scy=136, shx=30, shy=0, sx=2, sy=3},
		{atlasOfs=103, flip=0, scx=0, scy=128, shx=30, shy=8, sx=2, sy=4},
		{atlasOfs=100, flip=0, scx=0, scy=112, shx=30, shy=0, sx=2, sy=6},
		{atlasOfs=41, flip=0, scx=0, scy=80, shx=30, shy=20, sx=2, sy=10},
		{atlasOfs=68, flip=0, scx=0, scy=32, shx=30, shy=0, sx=2, sy=16},
		{atlasOfs=65, flip=0, scx=0, scy=0, shx=30, shy=0, sx=2, sy=20},
		{atlasOfs=67, flip=0, scx=0, scy=0, shx=30, shy=0, sx=2, sy=18},
		{atlasOfs=88, flip=0, scx=0, scy=0, shx=30, shy=0, sx=2, sy=14},
		{atlasOfs=71, flip=0, scx=0, scy=0, shx=30, shy=20, sx=2, sy=8},
		{atlasOfs=85, flip=0, scx=0, scy=0, shx=23, shy=30, sx=2, sy=2},
		[0]={atlasOfs=72, flip=0, scx=0, scy=144, shx=30, shy=28, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=85, flip=0, scx=0, scy=0, shx=27, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=66, flip=0, scx=0, scy=0, shx=30, shy=18, sx=2, sy=2}
	},
	{
		{atlasOfs=64, flip=0, scx=8, scy=16, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=41, flip=0, scx=8, scy=16, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=139, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=133, flip=0, scx=0, scy=0, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=133, flip=0, scx=0, scy=0, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=74, flip=0, scx=8, scy=0, shx=30, shy=26, sx=2, sy=4},
		[0]={atlasOfs=46, flip=0, scx=8, scy=24, shx=26, shy=29, sx=2, sy=1}
	},
	{
		{atlasOfs=64, flip=0, scx=8, scy=16, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=41, flip=0, scx=8, scy=16, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=139, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=133, flip=0, scx=0, scy=0, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=133, flip=0, scx=0, scy=0, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=74, flip=0, scx=8, scy=0, shx=30, shy=26, sx=2, sy=4},
		[0]={atlasOfs=46, flip=0, scx=8, scy=24, shx=26, shy=29, sx=2, sy=1}
	},
	{
		{atlasOfs=125, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=116, flip=0, scx=0, scy=0, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=116, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=84, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2},
		{atlasOfs=85, flip=0, scx=0, scy=0, shx=21, shy=30, sx=2, sy=2},
		{atlasOfs=41, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=35, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2},
		[0]={atlasOfs=122, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4}
	},
	{
		{atlasOfs=128, flip=1, scx=0, scy=0, shx=30, shy=3, sx=2, sy=3},
		{atlasOfs=128, flip=1, scx=0, scy=8, shx=30, shy=6, sx=2, sy=3},
		{atlasOfs=100, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=4},
		[0]={atlasOfs=100, flip=0, scx=0, scy=0, shx=30, shy=20, sx=2, sy=4}
	},
	{
		[0]={atlasOfs=105, flip=0, scx=0, scy=0, shx=18, shy=31, sx=2, sy=1}
	},
	{
		{atlasOfs=128, flip=0, scx=0, scy=0, shx=30, shy=3, sx=2, sy=3},
		{atlasOfs=128, flip=0, scx=0, scy=8, shx=30, shy=6, sx=2, sy=3},
		{atlasOfs=100, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=4},
		[0]={atlasOfs=100, flip=1, scx=0, scy=0, shx=30, shy=20, sx=2, sy=4}
	},
	{
		{atlasOfs=148, flip=0, scx=8, scy=0, shx=20, shy=21, sx=6, sy=8},
		{atlasOfs=122, flip=0, scx=0, scy=0, shx=16, shy=20, sx=8, sy=8},
		{atlasOfs=122, flip=0, scx=0, scy=0, shx=24, shy=20, sx=8, sy=8},
		{atlasOfs=142, flip=0, scx=0, scy=8, shx=0, shy=26, sx=8, sy=6},
		{atlasOfs=101, flip=0, scx=0, scy=16, shx=0, shy=28, sx=8, sy=4},
		{atlasOfs=101, flip=0, scx=0, scy=16, shx=8, shy=28, sx=8, sy=4},
		{atlasOfs=108, flip=0, scx=8, scy=16, shx=0, shy=28, sx=6, sy=4},
		{atlasOfs=152, flip=0, scx=8, scy=8, shx=24, shy=14, sx=6, sy=6},
		{atlasOfs=61, flip=0, scx=16, scy=0, shx=28, shy=19, sx=4, sy=8},
		{atlasOfs=121, flip=0, scx=16, scy=0, shx=28, shy=24, sx=4, sy=8},
		{atlasOfs=118, flip=0, scx=16, scy=0, shx=28, shy=16, sx=4, sy=8},
		{atlasOfs=149, flip=0, scx=8, scy=0, shx=18, shy=15, sx=6, sy=8},
		{atlasOfs=124, flip=0, scx=0, scy=0, shx=24, shy=20, sx=8, sy=8},
		{atlasOfs=150, flip=0, scx=0, scy=8, shx=0, shy=18, sx=8, sy=6},
		{atlasOfs=149, flip=0, scx=0, scy=8, shx=14, shy=23, sx=8, sy=6},
		{atlasOfs=99, flip=0, scx=0, scy=16, shx=22, shy=28, sx=8, sy=4},
		{atlasOfs=141, flip=0, scx=16, scy=16, shx=26, shy=28, sx=4, sy=4},
		{atlasOfs=143, flip=0, scx=16, scy=16, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=97, flip=0, scx=16, scy=16, shx=21, shy=29, sx=4, sy=3},
		{atlasOfs=156, flip=0, scx=16, scy=16, shx=24, shy=26, sx=4, sy=4},
		{atlasOfs=156, flip=0, scx=16, scy=16, shx=16, shy=26, sx=4, sy=4},
		{atlasOfs=156, flip=0, scx=16, scy=16, shx=20, shy=26, sx=4, sy=4},
		{atlasOfs=156, flip=0, scx=16, scy=16, shx=8, shy=24, sx=4, sy=4},
		{atlasOfs=131, flip=0, scx=16, scy=16, shx=24, shy=29, sx=4, sy=3},
		{atlasOfs=81, flip=0, scx=24, scy=16, shx=27, shy=30, sx=3, sy=2},
		[0]={atlasOfs=125, flip=0, scx=16, scy=0, shx=16, shy=20, sx=4, sy=8}
	},
	{
		{atlasOfs=91, flip=0, scx=8, scy=8, shx=20, shy=30, sx=2, sy=2},
		{atlasOfs=97, flip=1, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=128, flip=0, scx=0, scy=0, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=128, flip=0, scx=0, scy=0, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=129, flip=1, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		[0]={atlasOfs=104, flip=0, scx=8, scy=8, shx=12, shy=31, sx=2, sy=1}
	},
	{
		[0]={atlasOfs=67, flip=0, scx=0, scy=0, shx=30, shy=18, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=67, flip=0, scx=0, scy=0, shx=30, shy=18, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=67, flip=0, scx=0, scy=0, shx=30, shy=18, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=67, flip=0, scx=0, scy=0, shx=30, shy=18, sx=2, sy=2}
	},
	{
		{atlasOfs=64, flip=0, scx=8, scy=16, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=41, flip=0, scx=8, scy=16, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=139, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=133, flip=0, scx=0, scy=0, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=133, flip=0, scx=0, scy=0, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=74, flip=0, scx=8, scy=0, shx=30, shy=26, sx=2, sy=4},
		[0]={atlasOfs=46, flip=0, scx=8, scy=24, shx=26, shy=29, sx=2, sy=1}
	},
	{
		{atlasOfs=64, flip=0, scx=8, scy=16, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=41, flip=0, scx=8, scy=16, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=139, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=133, flip=0, scx=0, scy=0, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=133, flip=0, scx=0, scy=0, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=74, flip=0, scx=8, scy=0, shx=30, shy=26, sx=2, sy=4},
		[0]={atlasOfs=46, flip=0, scx=8, scy=24, shx=26, shy=29, sx=2, sy=1}
	},
	{
		[0]={atlasOfs=126, flip=0, scx=0, scy=0, shx=20, shy=16, sx=12, sy=16}
	},
	{
		[0]={atlasOfs=149, flip=0, scx=0, scy=0, shx=0, shy=18, sx=8, sy=6}
	},
	{
		[0]={atlasOfs=82, flip=0, scx=0, scy=0, shx=26, shy=18, sx=6, sy=10}
	},
	{
		[0]={atlasOfs=94, flip=0, scx=0, scy=0, shx=0, shy=20, sx=12, sy=8}
	},
	{
		[0]={atlasOfs=152, flip=0, scx=0, scy=0, shx=0, shy=24, sx=6, sy=6}
	},
	{
		[0]={atlasOfs=122, flip=0, scx=0, scy=0, shx=0, shy=20, sx=8, sy=8}
	},
	{
		[0]={atlasOfs=98, flip=0, scx=0, scy=0, shx=12, shy=26, sx=12, sy=6}
	},
	{
		[0]={atlasOfs=135, flip=0, scx=0, scy=0, shx=28, shy=16, sx=4, sy=6}
	},
	{
		[0]={atlasOfs=91, flip=0, scx=0, scy=0, shx=0, shy=20, sx=10, sy=10}
	},
	{
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=26, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=0, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=10, shy=30, sx=2, sy=2},
		{atlasOfs=84, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2},
		{atlasOfs=85, flip=0, scx=0, scy=0, shx=21, shy=30, sx=2, sy=2},
		{atlasOfs=41, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		{atlasOfs=35, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=85, flip=0, scx=0, scy=0, shx=19, shy=30, sx=2, sy=2},
		[0]={atlasOfs=91, flip=0, scx=0, scy=0, shx=4, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=17, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=20}
	},
	{
		[0]={atlasOfs=67, flip=0, scx=0, scy=0, shx=30, shy=18, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=67, flip=0, scx=0, scy=0, shx=30, shy=18, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=106, flip=0, scx=8, scy=8, shx=31, shy=20, sx=1, sy=1}
	},
	{
		{atlasOfs=64, flip=0, scx=8, scy=16, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=41, flip=0, scx=8, scy=16, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=139, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=133, flip=0, scx=0, scy=0, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=133, flip=0, scx=0, scy=0, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=74, flip=0, scx=8, scy=0, shx=30, shy=26, sx=2, sy=4},
		[0]={atlasOfs=46, flip=0, scx=8, scy=24, shx=26, shy=29, sx=2, sy=1}
	},
	{
		{atlasOfs=64, flip=0, scx=8, scy=16, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=41, flip=0, scx=8, scy=16, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=139, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=133, flip=0, scx=0, scy=0, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=133, flip=0, scx=0, scy=0, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=74, flip=0, scx=8, scy=0, shx=30, shy=26, sx=2, sy=4},
		[0]={atlasOfs=46, flip=0, scx=8, scy=24, shx=26, shy=29, sx=2, sy=1}
	},
	{
		[0]={atlasOfs=85, flip=0, scx=0, scy=0, shx=25, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=85, flip=0, scx=0, scy=0, shx=25, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=102, flip=0, scx=0, scy=0, shx=31, shy=7, sx=1, sy=2}
	},
	{
		[0]={atlasOfs=102, flip=0, scx=0, scy=0, shx=31, shy=7, sx=1, sy=2}
	},
	{
		[0]={atlasOfs=103, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=26}
	},
	{
		[0]={atlasOfs=103, flip=2, scx=0, scy=0, shx=0, shy=0, sx=18, sy=26}
	},
	{
		[0]={atlasOfs=168, flip=0, scx=0, scy=0, shx=0, shy=0, sx=16, sy=20}
	},
	{
		[0]={atlasOfs=103, flip=2, scx=0, scy=0, shx=0, shy=0, sx=18, sy=26}
	},
	{
		[0]={atlasOfs=103, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=26}
	},
	{
		{atlasOfs=155, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=18},
		{atlasOfs=159, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=18},
		{atlasOfs=165, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=18},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=18},
		{atlasOfs=154, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=18},
		{atlasOfs=167, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=18},
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=18},
		[0]={atlasOfs=160, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=18}
	},
	{
		{atlasOfs=167, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=18},
		{atlasOfs=154, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=18},
		{atlasOfs=152, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=18},
		{atlasOfs=165, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=18},
		{atlasOfs=159, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=18},
		{atlasOfs=155, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=18},
		{atlasOfs=160, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=18},
		[0]={atlasOfs=153, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=18}
	},
	{
		{atlasOfs=116, flip=0, scx=0, scy=0, shx=8, shy=20, sx=8, sy=8},
		[0]={atlasOfs=95, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=16}
	},
	{
		{atlasOfs=116, flip=0, scx=0, scy=0, shx=8, shy=20, sx=8, sy=8},
		[0]={atlasOfs=95, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=16}
	},
	{
		[0]={atlasOfs=83, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=83, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=83, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=153, flip=0, scx=48, scy=48, shx=24, shy=0, sx=6, sy=6},
		{atlasOfs=91, flip=0, scx=32, scy=32, shx=20, shy=20, sx=10, sy=10},
		{atlasOfs=144, flip=0, scx=16, scy=16, shx=14, shy=18, sx=14, sy=14},
		{atlasOfs=164, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=18},
		{atlasOfs=163, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=18},
		{atlasOfs=157, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=18},
		{atlasOfs=150, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=18},
		{atlasOfs=151, flip=0, scx=0, scy=0, shx=0, shy=0, sx=18, sy=18},
		[0]={atlasOfs=110, flip=0, scx=64, scy=64, shx=22, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=154, flip=0, scx=0, scy=0, shx=12, shy=18, sx=6, sy=6}
	},
	{
		[0]={atlasOfs=83, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=83, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2}
	},
	{
		{atlasOfs=144, flip=0, scx=0, scy=0, shx=24, shy=14, sx=4, sy=4},
		{atlasOfs=144, flip=0, scx=0, scy=0, shx=20, shy=14, sx=4, sy=4},
		{atlasOfs=155, flip=0, scx=0, scy=0, shx=28, shy=18, sx=4, sy=4},
		[0]={atlasOfs=128, flip=0, scx=8, scy=8, shx=30, shy=0, sx=2, sy=3}
	},
	{
		{atlasOfs=150, flip=0, scx=8, scy=0, shx=18, shy=8, sx=6, sy=8},
		{atlasOfs=22, flip=0, scx=8, scy=0, shx=24, shy=20, sx=7, sy=12},
		{atlasOfs=146, flip=0, scx=0, scy=0, shx=22, shy=0, sx=6, sy=20},
		{atlasOfs=99, flip=0, scx=16, scy=0, shx=26, shy=0, sx=6, sy=20},
		{atlasOfs=65, flip=0, scx=16, scy=152, shx=20, shy=30, sx=4, sy=1},
		{atlasOfs=49, flip=0, scx=0, scy=152, shx=24, shy=30, sx=8, sy=1},
		{atlasOfs=49, flip=0, scx=0, scy=152, shx=24, shy=31, sx=8, sy=1},
		{atlasOfs=42, flip=0, scx=0, scy=152, shx=0, shy=31, sx=8, sy=1},
		{atlasOfs=21, flip=0, scx=0, scy=152, shx=24, shy=31, sx=8, sy=1},
		{atlasOfs=21, flip=0, scx=0, scy=152, shx=24, shy=31, sx=8, sy=1},
		{atlasOfs=21, flip=0, scx=0, scy=152, shx=24, shy=31, sx=8, sy=1},
		{atlasOfs=21, flip=0, scx=0, scy=152, shx=24, shy=31, sx=8, sy=1},
		[0]={atlasOfs=151, flip=0, scx=16, scy=0, shx=26, shy=8, sx=4, sy=4}
	},
	{
		[0]={atlasOfs=152, flip=0, scx=0, scy=0, shx=18, shy=14, sx=6, sy=6}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=83, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=83, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=83, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=55, flip=0, scx=0, scy=0, shx=0, shy=20, sx=16, sy=8}
	},
	{
		[0]={atlasOfs=54, flip=0, scx=0, scy=0, shx=16, shy=20, sx=16, sy=8}
	},
	{
		[0]={atlasOfs=111, flip=0, scx=0, scy=0, shx=30, shy=26, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=83, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2}
	},
	{
		{atlasOfs=116, flip=0, scx=0, scy=0, shx=8, shy=20, sx=8, sy=8},
		[0]={atlasOfs=78, flip=0, scx=0, scy=0, shx=0, shy=0, sx=32, sy=18}
	},
	{
		[0]={atlasOfs=59, flip=0, scx=0, scy=0, shx=28, shy=30, sx=4, sy=2}
	},
	{
		{atlasOfs=91, flip=0, scx=24, scy=8, shx=20, shy=30, sx=2, sy=2},
		{atlasOfs=97, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=128, flip=1, scx=0, scy=0, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=128, flip=1, scx=0, scy=0, shx=16, shy=28, sx=4, sy=4},
		{atlasOfs=129, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		[0]={atlasOfs=104, flip=0, scx=40, scy=8, shx=12, shy=31, sx=2, sy=1}
	},
	{
		{atlasOfs=113, flip=0, scx=0, scy=0, shx=2, shy=30, sx=2, sy=2},
		[0]={atlasOfs=110, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=114, flip=0, scx=0, scy=0, shx=20, shy=30, sx=2, sy=2},
		{atlasOfs=114, flip=1, scx=0, scy=0, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=114, flip=0, scx=0, scy=0, shx=16, shy=30, sx=2, sy=2},
		[0]={atlasOfs=114, flip=0, scx=0, scy=0, shx=18, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=113, flip=0, scx=0, scy=0, shx=0, shy=30, sx=2, sy=2},
		{atlasOfs=110, flip=0, scx=0, scy=0, shx=28, shy=30, sx=2, sy=2},
		{atlasOfs=110, flip=0, scx=0, scy=0, shx=26, shy=30, sx=2, sy=2},
		[0]={atlasOfs=110, flip=1, scx=0, scy=0, shx=28, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=96, flip=0, scx=32, scy=0, shx=30, shy=16, sx=2, sy=14},
		{atlasOfs=3, flip=0, scx=32, scy=0, shx=29, shy=0, sx=3, sy=20},
		{atlasOfs=5, flip=0, scx=24, scy=0, shx=28, shy=0, sx=4, sy=20},
		{atlasOfs=147, flip=1, scx=0, scy=0, shx=22, shy=0, sx=5, sy=20},
		{atlasOfs=84, flip=0, scx=16, scy=0, shx=28, shy=0, sx=4, sy=20},
		[0]={atlasOfs=92, flip=0, scx=32, scy=0, shx=30, shy=20, sx=2, sy=6}
	},
	{
		[0]={atlasOfs=85, flip=0, scx=0, scy=0, shx=28, shy=0, sx=4, sy=20}
	},
	{
		[0]={atlasOfs=81, flip=0, scx=0, scy=0, shx=24, shy=30, sx=3, sy=2}
	},
	{
		{atlasOfs=111, flip=0, scx=16, scy=8, shx=30, shy=20, sx=2, sy=3},
		{atlasOfs=121, flip=0, scx=16, scy=8, shx=30, shy=6, sx=2, sy=3},
		{atlasOfs=67, flip=0, scx=8, scy=16, shx=24, shy=30, sx=3, sy=2},
		{atlasOfs=67, flip=0, scx=8, scy=16, shx=21, shy=30, sx=3, sy=2},
		{atlasOfs=42, flip=0, scx=0, scy=16, shx=14, shy=30, sx=4, sy=2},
		{atlasOfs=93, flip=0, scx=0, scy=24, shx=4, shy=31, sx=4, sy=1},
		{atlasOfs=100, flip=0, scx=0, scy=24, shx=0, shy=31, sx=4, sy=1},
		{atlasOfs=99, flip=0, scx=0, scy=24, shx=22, shy=19, sx=4, sy=1},
		{atlasOfs=64, flip=0, scx=0, scy=24, shx=21, shy=31, sx=4, sy=1},
		{atlasOfs=104, flip=0, scx=0, scy=24, shx=10, shy=31, sx=2, sy=1},
		[0]={atlasOfs=121, flip=0, scx=16, scy=8, shx=30, shy=3, sx=2, sy=3}
	},
	{
		{atlasOfs=97, flip=0, scx=8, scy=8, shx=14, shy=30, sx=2, sy=2},
		{atlasOfs=124, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=123, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		[0]={atlasOfs=98, flip=0, scx=8, scy=8, shx=28, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=79, flip=0, scx=8, scy=0, shx=31, shy=24, sx=1, sy=6},
		{atlasOfs=69, flip=1, scx=8, scy=0, shx=31, shy=0, sx=1, sy=8},
		{atlasOfs=79, flip=0, scx=8, scy=16, shx=31, shy=24, sx=1, sy=6},
		{atlasOfs=97, flip=0, scx=8, scy=40, shx=29, shy=29, sx=1, sy=3},
		[0]={atlasOfs=97, flip=0, scx=8, scy=0, shx=29, shy=29, sx=1, sy=3}
	},
	{
		{atlasOfs=138, flip=0, scx=0, scy=16, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=139, flip=0, scx=0, scy=16, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=110, flip=0, scx=0, scy=16, shx=12, shy=28, sx=6, sy=4},
		{atlasOfs=139, flip=0, scx=16, scy=16, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=105, flip=0, scx=32, scy=16, shx=30, shy=12, sx=2, sy=4},
		{atlasOfs=156, flip=0, scx=16, scy=0, shx=4, shy=18, sx=4, sy=6},
		{atlasOfs=128, flip=0, scx=16, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=97, flip=0, scx=16, scy=0, shx=30, shy=20, sx=2, sy=6},
		{atlasOfs=98, flip=0, scx=16, scy=0, shx=24, shy=26, sx=2, sy=6},
		{atlasOfs=92, flip=0, scx=16, scy=32, shx=18, shy=30, sx=2, sy=2},
		{atlasOfs=92, flip=0, scx=16, scy=32, shx=12, shy=30, sx=2, sy=2},
		[0]={atlasOfs=98, flip=0, scx=0, scy=16, shx=26, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=92, flip=0, scx=0, scy=0, shx=10, shy=30, sx=2, sy=2},
		{atlasOfs=92, flip=0, scx=0, scy=0, shx=20, shy=30, sx=2, sy=2},
		{atlasOfs=92, flip=0, scx=0, scy=0, shx=26, shy=30, sx=2, sy=2},
		{atlasOfs=92, flip=0, scx=0, scy=0, shx=22, shy=30, sx=2, sy=2},
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=8, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=105, flip=0, scx=0, scy=0, shx=28, shy=16, sx=2, sy=2},
		[0]={atlasOfs=96, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=103, flip=0, scx=0, scy=0, shx=20, shy=30, sx=2, sy=2},
		{atlasOfs=103, flip=0, scx=0, scy=0, shx=22, shy=30, sx=2, sy=2},
		{atlasOfs=91, flip=0, scx=0, scy=0, shx=2, shy=30, sx=2, sy=2},
		[0]={atlasOfs=103, flip=0, scx=0, scy=0, shx=30, shy=20, sx=2, sy=2}
	},
	{
		{atlasOfs=106, flip=1, scx=0, scy=0, shx=30, shy=16, sx=2, sy=2},
		{atlasOfs=106, flip=0, scx=0, scy=0, shx=30, shy=16, sx=2, sy=2},
		[0]={atlasOfs=106, flip=0, scx=0, scy=0, shx=28, shy=16, sx=2, sy=2}
	},
	{
		{atlasOfs=109, flip=0, scx=8, scy=8, shx=28, shy=30, sx=2, sy=2},
		{atlasOfs=109, flip=0, scx=8, scy=8, shx=26, shy=30, sx=2, sy=2},
		{atlasOfs=131, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		{atlasOfs=131, flip=0, scx=0, scy=0, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=131, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=16, shy=27, sx=4, sy=4},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=0, shy=28, sx=4, sy=4},
		{atlasOfs=132, flip=0, scx=0, scy=0, shx=8, shy=28, sx=4, sy=4},
		[0]={atlasOfs=109, flip=0, scx=8, scy=8, shx=30, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=29, flip=0, scx=0, scy=0, shx=18, shy=30, sx=3, sy=2},
		{atlasOfs=66, flip=0, scx=0, scy=0, shx=25, shy=30, sx=3, sy=2},
		{atlasOfs=66, flip=0, scx=0, scy=0, shx=22, shy=30, sx=3, sy=2},
		{atlasOfs=67, flip=0, scx=0, scy=0, shx=18, shy=30, sx=3, sy=2},
		[0]={atlasOfs=105, flip=0, scx=0, scy=0, shx=30, shy=16, sx=2, sy=2}
	},
	{
		{atlasOfs=103, flip=0, scx=16, scy=16, shx=26, shy=30, sx=2, sy=2},
		{atlasOfs=130, flip=0, scx=8, scy=8, shx=28, shy=28, sx=4, sy=4},
		{atlasOfs=153, flip=0, scx=0, scy=0, shx=24, shy=24, sx=6, sy=6},
		[0]={atlasOfs=103, flip=0, scx=16, scy=16, shx=28, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=62, flip=0, scx=0, scy=0, shx=28, shy=31, sx=4, sy=1}
	},
	{
		[0]={atlasOfs=129, flip=0, scx=0, scy=0, shx=16, shy=28, sx=4, sy=4}
	},
	{
		{atlasOfs=103, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2},
		[0]={atlasOfs=103, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=105, flip=0, scx=0, scy=0, shx=26, shy=16, sx=2, sy=2},
		{atlasOfs=64, flip=0, scx=0, scy=0, shx=6, shy=31, sx=4, sy=1},
		{atlasOfs=105, flip=1, scx=16, scy=0, shx=26, shy=16, sx=2, sy=2},
		{atlasOfs=103, flip=1, scx=16, scy=0, shx=30, shy=30, sx=2, sy=2},
		{atlasOfs=64, flip=2, scx=0, scy=8, shx=6, shy=31, sx=4, sy=1},
		[0]={atlasOfs=103, flip=0, scx=0, scy=0, shx=30, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=148, flip=0, scx=32, scy=8, shx=28, shy=29, sx=3, sy=3},
		{atlasOfs=130, flip=0, scx=24, scy=8, shx=24, shy=28, sx=4, sy=4},
		{atlasOfs=155, flip=0, scx=16, scy=8, shx=23, shy=18, sx=5, sy=5},
		{atlasOfs=155, flip=0, scx=8, scy=16, shx=23, shy=18, sx=5, sy=5},
		{atlasOfs=130, flip=0, scx=8, scy=24, shx=24, shy=28, sx=4, sy=4},
		{atlasOfs=148, flip=0, scx=8, scy=32, shx=28, shy=29, sx=3, sy=3},
		{atlasOfs=106, flip=0, scx=8, scy=40, shx=26, shy=16, sx=2, sy=2},
		{atlasOfs=146, flip=0, scx=16, scy=16, shx=28, shy=12, sx=4, sy=6},
		[0]={atlasOfs=106, flip=0, scx=40, scy=8, shx=26, shy=16, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=85, flip=0, scx=0, scy=0, shx=25, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=83, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=83, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=92, flip=0, scx=0, scy=0, shx=24, shy=30, sx=2, sy=2}
	},
	{
		{atlasOfs=138, flip=0, scx=16, scy=16, shx=4, shy=28, sx=4, sy=4},
		{atlasOfs=153, flip=0, scx=8, scy=8, shx=24, shy=6, sx=6, sy=6},
		{atlasOfs=113, flip=0, scx=0, scy=0, shx=7, shy=20, sx=8, sy=8},
		[0]={atlasOfs=110, flip=0, scx=24, scy=24, shx=24, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=85, flip=0, scx=0, scy=0, shx=25, shy=30, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=44, flip=0, scx=112, scy=48, shx=16, shy=28, sx=4, sy=4}
	},
	{
		[0]={atlasOfs=42, flip=0, scx=0, scy=8, shx=8, shy=31, sx=2, sy=1}
	},
	{
		[0]={atlasOfs=83, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=83, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=83, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=83, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=83, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=83, flip=0, scx=0, scy=0, shx=30, shy=28, sx=2, sy=2}
	},
	{
		[0]={atlasOfs=46, flip=0, scx=0, scy=64, shx=12, shy=20, sx=16, sy=9}
	},
	[0]={
		{atlasOfs=155, flip=0, scx=40, scy=0, shx=12, shy=29, sx=3, sy=3},
		{atlasOfs=115, flip=0, scx=32, scy=0, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=155, flip=0, scx=24, scy=0, shx=20, shy=23, sx=5, sy=5},
		{atlasOfs=152, flip=0, scx=16, scy=0, shx=24, shy=8, sx=6, sy=6},
		{atlasOfs=146, flip=3, scx=8, scy=0, shx=22, shy=20, sx=7, sy=7},
		{atlasOfs=125, flip=0, scx=0, scy=0, shx=8, shy=20, sx=8, sy=8},
		{atlasOfs=146, flip=0, scx=0, scy=8, shx=22, shy=20, sx=7, sy=7},
		{atlasOfs=152, flip=0, scx=0, scy=16, shx=24, shy=8, sx=6, sy=6},
		{atlasOfs=155, flip=3, scx=0, scy=24, shx=20, shy=23, sx=5, sy=5},
		{atlasOfs=115, flip=0, scx=0, scy=32, shx=12, shy=28, sx=4, sy=4},
		{atlasOfs=155, flip=3, scx=0, scy=40, shx=12, shy=29, sx=3, sy=3},
		{atlasOfs=148, flip=0, scx=0, scy=48, shx=30, shy=12, sx=2, sy=2},
		[0]={atlasOfs=148, flip=0, scx=48, scy=0, shx=30, shy=12, sx=2, sy=2}
	}
}

local BattleAnimFrame = class()
BattleAnimFrame.draw = |:, paletteOffset, paletteBlobIndex|do
	local pushpal = peek(ramaddr'paletteBlobIndex')
	poke(ramaddr'paletteBlobIndex', paletteBlobIndex)

	spr(
		self.spriteIndex,	-- spriteIndex
		self.scx,			-- screen x
		self.scy,			-- screen y
		self.sx,			-- width in tiles
		self.sy,			-- height in tiles
		self.orient2D,		-- orientation 2D
		1,					-- scale x
		1,					-- scale y
		paletteOffset		-- palette offset
	)

	poke(ramaddr'paletteBlobIndex', pushpal)
end


local orientation2DForFlip = {
	[0] = 0,
	[1] = 1,
	[2] = 5,
	[3] = 4,
}

local BattleAnimEffect = class()

BattleAnimEffect.numThreads = 1

BattleAnimEffect.init = |:, args|do
	self.index = args!.index
	self.numFrames = args!.numFrames
	self.width = args!.width
	self.height = args!.height
	self.script = args!.script
	self.frames = args.frames
	self.numThreads = args.numThreads

	if self.frames then
		for _,frame in pairs(self.frames) do
			setmetatable(frame, BattleAnimFrame)
			frame.spriteIndex = frame.shx
				| (frame.shy << 5)
				| ((frame.atlasOfs + battleAnimEffectSheetBaseIndex) << 10)
			frame.orient2D = orientation2DForFlip[frame.flip]
			frame.flip = nil
		end
	end
end

BattleAnimEffect.draw = |:, frameIndex, ...|do
	if not self.frames then return end
	local frameInfo = self.frames[frameIndex]
	if not frameInfo then return end
	frameInfo:draw(...)
end


-- doesn't block, just returns threads.
BattleAnimEffect.run = |:,
	noScript, palette, layer,
	client, ent, target, isHit
|do
	local cb = self!.script
	if noScript then
		-- sometimes there will still be a script that has the iniital setSpeedAndAlign
		local initBattleAnimFunc = cb
		cb = ||do
			local env = setmetatable({}, {__index=battleAnimEnv})
			setfenv(1, env)
			if initBattleAnimFunc then
				initBattleAnimFunc()
			else
				setSpeedAndAlign(0, 0)
			end
			for i=0,self.numFrames-1 do
				showFrame(i)
			end
		end
	end

	if not cb then
print('!!! WARNING !!! missing BattleAnimEffect['..self.index..']')
		return
	end

assert.le(0, palette, 'palette')
	local paletteIndex = palette << 3
	local paletteOffset = paletteIndex & 0xff
	local paletteBlobIndex = (paletteIndex >> 8) + battleAnimPalBaseIndex

	local ths = table()
	local numThreads = noScript and 1 or self.numThreads
	for threadIndex=0,numThreads-1 do
--print('creaeting thread', threadIndex)
		local th = coroutine.create(cb)
--print('inserting')
		ths:insert(th)
--print('creating ctx')
		battleAnimEnv.contextPerThread[th] = {
			-- BattleAnimEffect extrinsic
			client = client,
			numThreads = numThreads,
			frameIndexOffset = 0,	-- anim_loop offsets this, then showFrame() adds this to the index
			effect = self,
			paletteOffset = paletteOffset,
			paletteBlobIndex = paletteBlobIndex,
			layer = layer,
			pos2DX = 0,	-- set by move()
			pos2DY = 0,
			pos3DX = target.pos.x,
			pos3DY = target.pos.y,
			pos3DZ = target.pos.z,
			-- vector ... 2D or 3D?
			from3DX = 0,
			from3DY = 0,
			from3DZ = 0,
			to3DX = 0,
			to3DY = 0,
			to3DZ = 0,
			moveDist = 0,
			-- BattleAnimEffect intrinsic
			colorMath = 0,

			-- TODO get rid of one of these...
			target = target,
			attacker = ent,
			-- oh wait is this the animated sprite itself?
			ent = ent,
			isHit = isHit,

			threadIndex = threadIndex,
			attackerIndex = 0,
			targetIndex = 0,
			battleTypeIndex = 0,	--0==normal, 1==backOrSide34, 2==pincerOrSide12
			swdtechHitIndex = 0,
		}
		-- call setSpeedAndAlign...
		local success, msg = coroutine.resume(th)
		if not success then
			print('BattleAnimEffect.run index='..self.index..' failed: '..tostring(msg))
			print(traceback(th))
			return
		end
--print('adding to client.drawThreads')
		client.drawThreads.threads:insert(th)
		--]]
	end
	return ths
end

-- what about when one of these overlaps with another battle anim not in this list?
local numThreadsForAnim = {
	[0x7d] = 3,
	[0x7a] = 8,
	[0x78] = 4,
	[0x75] = 3,
	[0x74] = 1,
	[0x5b] = 3,
	[0x56] = 3,
	[0x53] = 6,
	[0x4d] = 3,
	[0x4c] = 8,
	[0x4a] = 8,
	[0x47] = 4,
	[0x1e] = 6,
	[0x20] = 6,
	[0x31] = 3,
	[0x1a] = 6,
	[0x15] = 6,
	[0x30] = 8,
	[0x22] = 6,
	[0x2e] = 6,
	[0x21] = 6,
	[0x14] = 6,
	[0x1c] = 4,
	[0x28] = 6,	-- = {1,6,3,2,2,1,1} ... meteor is weird
	[0x18] = 6,
	[0x25] = 3,
	[0x17] = 2,
}

-- 0-based, doesn't include the palette or wait info, that is in the battleAnims[] and their .effect[]s
local battleAnimEffects = range(0,numBattleAnimEffects-1):mapi(|effectIndex|do
	local effectAddr = battleAnimEffectBlobAddr + battleAnimEffectSize * effectIndex
	local numFrames = peek(effectAddr) & 0x3f
	local width = peek(effectAddr + 4)
	local height = peek(effectAddr + 5)
	return BattleAnimEffect{
		index = effectIndex,
		numFrames = numFrames,
		numThreads = numThreadsForAnim[effectIndex],
		frames = battleAnimEffectFrameInfo[effectIndex],
		width = width,
		height = height,
		script = battleAnim![effectIndex],
	}, effectIndex
end)

return battleAnimEffects
