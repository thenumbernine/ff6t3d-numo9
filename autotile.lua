
-- autotile between sand and dark-green grass
local autotile_sheet9_sand_corners4bit = {
	-- 0 = no corners = undefined
	[ 1] = 0x102,	-- 1 = UL corner
	[ 2] = 0x106,	-- 2 = UR corner
	[ 4] = 0x104,	-- 4 = LL corner
	[ 8] = 0x0de,	-- 8 = LR corner
	[12] = 0x112,	--       LL LR
	[10] = 0x11c,	--    UR    LR
	[ 5] = 0x118,	-- UL    LL
	[ 3] = 0x110,	-- UL UR
	-- 6 = UR & LL = undefined
	-- 9 = UL & LR = undefined
	[ 7] = 0x10a,	-- UL UR LL
	[11] = 0x10e,	-- UL UR    LR
	[13] = 0x10c,	-- UL    LL LR
	[14] = 0x108,	--    UR LL LR
	[15] = 0x00c,	-- UL UR LL LR
}
local autotile_sheet9_sand_corners4bit_inv = buildAutotileInv(autotile_sheet9_sand_corners4bit)

autotile_sheet9_field_corners4bit = {
	[15] = 0x006,	-- UL UR LL LR
	[ 7] = 0x094,	-- UL UR LL
	[11] = 0x096,	-- UL UR    LR
	[13] = 0x098,	-- UL    LL LR
	[14] = 0x08e,	--    UR LL LR
	[ 3] = 0x0cc,	-- UL UR
	[ 5] = 0x084,	-- UL    LL
	[10] = 0x088,	--    UR    LR
	[12] = 0x0ce,   --       LL LR
	[ 1] = 0x08a,	-- UL
	[ 2] = 0x090,	--    UR
	[ 4] = 0x092,	--       LL
	[ 8] = 0x086,	--          LR
}
local autotile_sheet9_field_corners4bit_inv = buildAutotileInv(autotile_sheet9_field_corners4bit)

-- water
autotile_sheet9_water_corners4bit = {
	[15] = 0,				-- UL UR LL LR
	[ 7] = {0x4e, 0xd0},	-- UL UR LL
	[11] = {0x48, 0xca},	-- UL UR    LR
	[13] = {0x18, 0xd2},	-- UL    LL LR
	[14] = {0x4c, 0xc8},	--    UR LL LR
	[ 3] = 0x58,			-- UL UR
	[ 5] = {0x4a, 0xc2},	-- UL    LL
	[10] = {0x46, 0x9c},	--    UR    LR
	[12] = 0x5a, 			--       LL LR
	[ 1] = 0x1e,			-- UL
	[ 2] = 0x14,			--    UR
	[ 4] = 0x12,			--       LL
	[ 8] = 0x16,			--          LR
}
local autotile_sheet9_water_corners4bit_inv = buildAutotileInv(autotile_sheet9_water_corners4bit)

-- mountains
-- mountain template is up, down, left, right
autotile_sheet9_mountains_sides4bit = {
	[15] = {4, 8, 0xa, 0x10, 0x40, 0x50, 0x52, 0x54, 0x56},	-- R U L D ... lots of solid mountain tiles, proly to make white caps in certain places ... they proly should get their own autotile ...
	[ 1] = 0x80,	-- R
	[ 2] = 0x82,	--   U
	[ 4] = 0x5e,	--     L
	[ 8] = 0x8c,	--       D

	[ 3] = 0x1a,	-- R U
	--  5 is R L is undefined
	[ 9] = 0x42,	-- R     D
	[ 6] = 0x44,	---  U L
	-- 10 is U D is undefined
	[12] = 0x1c,	--     L D
	-- any 3 sides is undefined
}
local autotile_sheet9_mountains_sides4bit_inv = buildAutotileInv(autotile_sheet9_mountains_sides4bit)

-- forest - 4bit-side template ... has the opposite 3bit vs 1bit than mountains provided ...
autotile_sheet9_forest_sides4bit = {
	-- 4 sides:
	[15] = 0x0e,	-- R U L D
	-- 3 sides:
	[14] = 0xd6,	--   U L D
	[13] = 0xda,	-- R   L D
	[11] = 0xd4,	-- R U   D
	[ 7] = 0xd8,	-- R U L
	-- 2 sides:
	[ 3] = 0xc4,	-- R U
	--  5 is R L is undefined
	[ 9] = 0x9e,	-- R     D
	[ 6] = 0xc0,	---  U L
	-- 10 is U D is undefined
	[12] = 0xc6,	--     L D
	-- any 1 side is undefined
}
local autotile_sheet9_forest_sides4bit_inv = buildAutotileInv(autotile_sheet9_forest_sides4bit)


numo9_autotile = {
	AutotileCorners4bit{
		t = autotile_sheet9_sand_corners4bit,
		tinv = autotile_sheet9_sand_corners4bit_inv,
	},
	AutotileCorners4bit{
		t = autotile_sheet9_field_corners4bit,
		tinv = autotile_sheet9_field_corners4bit_inv,
	},
	AutotileCorners4bit{
		t = autotile_sheet9_water_corners4bit,
		tinv = autotile_sheet9_water_corners4bit_inv,
	},
	AutotileSides4bit{
		t = autotile_sheet9_mountains_sides4bit,
		tinv = autotile_sheet9_mountains_sides4bit_inv,
	},
	AutotileSides4bit{
		t = autotile_sheet9_forest_sides4bit,
		tinv = autotile_sheet9_forest_sides4bit_inv,
	},
}





local _9patch = |x,y,w,h, ul, u, c|
	-- corners
	x == 0 and y == 0 and ul
	or x == w-1 and y == 0 and ul | (2 << 13)
	or x == w-1 and y == h-1 and ul | (4 << 13)
	or x == 0 and y == h-1 and ul | (6 << 13)
	-- edges
	or y == 0 and u
	or x == w-1 and u | (2 << 13)
	or y == h-1 and u | (4 << 13)
	or x == 0 and u | (6 << 13)
	-- center
	or c

numo9_brushes = {
	|x,y,w,h| _9patch(x,y,w,h, 384, 385, 386),	-- for sheet 8...
}
