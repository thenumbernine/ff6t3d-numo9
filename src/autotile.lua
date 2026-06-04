local AutotileCorners4bit = require 'numo9.autotile'.AutotileCorners4bit
local AutotileSides4bit = require 'numo9.autotile'.AutotileSides4bit

-- autotile between sand and dark-green grass
local autotile_sheet9_sand_corners4bit = {
	-- 0 = no corners = undefined
				-- there's two options for the single-corner tiles ... but they are identical so :shrug:
	[ 1] = 158,-- 792},	-- UL corner = 1
	[ 2] = 154,-- 788},	--    UR corner = 2
	[ 4] = 30,-- 664},	--       LL corner = 4
	[ 8] = 26,-- 660},	--          LR corner = 8
	[ 3] = 156,			-- UL UR
	[ 5] = 94,			-- UL    LL
	[10] = 90,			--    UR    LR
	[12] = 28,			--       LL LR
	-- 6 = UR & LL = undefined
	-- 9 = UL & LR = undefined
	[ 7] = 472,			-- UL UR LL
	[11] = 470,			-- UL UR    LR
	[13] = 408,			-- UL    LL LR
	[14] = 406,			--    UR LL LR
	[15] = 92,			-- UL UR LL LR
}

local autotile_sheet9_field_corners4bit = {
	[ 1] = 152,-- 986},		-- UL
	[ 2] = 148,-- 982},		--    UR
	[ 4] = 24,-- 858},		--       LL
	[ 8] = 20,-- 854},		--          LR
	[ 3] = 150,-- 984},		-- UL UR
	[ 5] = 88,-- 922},		-- UL    LL
	[10] = 84,-- 918},		--    UR    LR
	[12] = 22,-- 856},	   --       LL LR
	[ 7] = 476,-- 990},		-- UL UR LL
	[11] = 474,-- 988},		-- UL UR    LR
	[13] = 412,-- 926},		-- UL    LL LR
	[14] = 410,-- 924},		--    UR LL LR
	[15] = 86,-- 920},		-- UL UR LL LR
}

local autotile_sheet9_saltwater_corners4bit = {
	[ 1] = 74,-- 398, 796, 896},	-- UL
	[ 2] = 76,-- 396, 798, 898},	--    UR
	[ 4] = 138,-- 334, 860, 960},	--       LL
	[ 8] = 140,-- 332, 862, 962},	--          LR
	[ 3] = 16,-- 338, 606},			-- UL UR
	[ 5] = 78,						-- UL    LL
	[10] = 82,						--    UR    LR
	[12] = 144,-- 466, 734}, 		--       LL LR
	[ 7] = 14,						-- UL UR LL
	[11] = 18,						-- UL UR    LR
	[13] = 142,						-- UL    LL LR
	[14] = 146,						--    UR LL LR
	[15] = 12,						-- UL UR LL LR
}

local autotile_sheet9_freshwater_corners4bit = {
	-- 1-corner is same as saltwater
	[ 1] = 74,-- 398, 796, 896},	-- UL
	[ 2] = 76,-- 396, 798, 898},	--    UR
	[ 4] = 138,-- 334, 860, 960},	--       LL
	[ 8] = 140,-- 332, 862, 962},	--          LR
	-- vertical sides is same as saltwater.  horz is different.
	[ 3] = 16,-- 338, 606},			-- UL UR
	[ 5] = 400,						-- UL    LL
	[10] = 404,						--    UR    LR
	[12] = 144,-- 466, 734}, 		--       LL LR
	[ 7] = 336,						-- UL UR LL
	[11] = 340,						-- UL UR    LR
	[13] = 464,						-- UL    LL LR
	[14] = 468,						--    UR LL LR
	[15] = 402,						-- UL UR LL LR
}

-- forest - 4bit-side template ... has the opposite 3bit vs 1bit than mountains provided ...
local autotile_sheet9_forest_sides4bit = {
	-- any 1 side is undefined
	-- 2 sides:
	[ 3] = 346,		-- R U
	--  5 is R L is undefined
	[ 9] = 218,		-- R     D
	[ 6] = 350,		--   U L
	-- 10 is U D is undefined
	[12] = 222,		--     L D
	-- 3 sides:
	[ 7] = 348,		-- R U L
	[11] = 282,		-- R U   D
	[13] = 220,		-- R   L D
	[14] = 286,		--   U L D
	-- 4 sides:
	[15] = 284,		-- R U L D
}

-- mountains
-- FF6 has...
-- ...one mountain autotile with center-plus that also autotiles - for 16x16-tile region (0,0)-(4,4).  Where is this used?  In fact, it is most prevalent in WoB and is combined with the white-cap 2x2's interspersed.
-- ...two mountain autotile with center that is just plain 1x1 mountains - tile region (0,8)-(4,12) and also region (6,11)-(10-15), tho its diagonals aren't there, and just have single-mountain tiles in their place.
-- ...also a 2x2 tile patch for white-cap mountains in tile region (0,5)-(1,6)
-- ...and then the single-mountain tiles that are tileable ... there's about 30 copies of them in the tile sheet ... but i honestly can't find a single one in the WoB.  Just lots of center-plus mountains, and lots of 2x2 whitecaps.
-- so
-- I'm going to skip the whitecap and skip the 1x1 repeating mountain tile, and just use the one with the center-plus since it is most used.

local autotile_sheet9_mountains_sides4bit = {
	[ 1] = 128,		-- R
	[ 2] = 260,		--   U
	[ 4] = 136,		--     L
	[ 8] = 4,		--       D

	[ 3] = 194,		-- R U
	--  5 is R L is undefined
	[ 9] = 66,		-- R     D
	[ 6] = 198,		---  U L
	-- 10 is U D is undefined
	[12] = 70,		--     L D
	-- any 3 sides is undefined

	[15] = {		-- R U L D
		-- here's that center-plus that should be its own autotile ...
		68, 130, 132, 134, 196,
		-- here's the whitecap that should be its own autotile... or just use it as a stamp...
		--320, 322, 384, 386,
		-- and then there's a bunch of these that were probably the default tile before the artists filled the rest in ...
		--0
	},
}


-- FC API
numo9_autotile = {
	AutotileCorners4bit{
		t = autotile_sheet9_sand_corners4bit,
	},
	AutotileCorners4bit{
		t = autotile_sheet9_field_corners4bit,
	},
	AutotileCorners4bit{
		t = autotile_sheet9_saltwater_corners4bit,
	},
	AutotileCorners4bit{
		t = autotile_sheet9_freshwater_corners4bit,
	},
	AutotileSides4bit{
		t = autotile_sheet9_mountains_sides4bit,
	},
	AutotileSides4bit{
		t = autotile_sheet9_forest_sides4bit,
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

-- FC API
numo9_brushes = {
	|x,y,w,h| _9patch(x,y,w,h, 384, 385, 386),	-- window border, goes with sheet 8, used in client.lua
}
