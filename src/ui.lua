local class = require 'ext.class'
local vec2 = require 'vec.vec2'
local box2 = require 'vec.box2'
local sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName

local sheetIndex = sheetBlobIndexForName.generic
-- same as src/autotile.lua's 'numo9_brushes[1]' uses:
local upperLeftSprite = 384 | (sheetIndex << 10)
local upperSprite = 385 | (sheetIndex << 10)
local centerSprite = 386 | (sheetIndex << 10)

-- divide 8 cuz font size is 8
local UI = class()

UI.size = vec2(60, 34)	-- later use aspect ratio
UI.bbox = box2(1, UI.size)
--	center=(UI.size/2):ceil(),
-- used for both game and ui
UI.drawWindow = |:,b|do
	local bmin = b.min
	local bmax = b.max
	local x = 8 * (bmin.x - .5)
	local y = 8 * (bmin.y - .5)
	-- tiles wide, high
	local w = math.max(2, bmax.x - bmin.x)
	local h = math.max(2, bmax.y - bmin.y)
	--[[ is it slow? tiling all the middle tiles might be...
	drawbrush(
		1,			-- brush #
		x, y,		-- screen pos
		w,			-- tiles wide
		h,			-- tiles high
		nil,		-- orientation
		nil,		-- draw16x16
		sheetIndex)	-- sheetBlobIndex
	--]]
	-- [[ drawbrush runs slow, cuz it issues a zillion spr() commands: one per-tile
	-- drawbrush doesnt run on the gpu because it depends on a lua function
	-- however you can get around this with blitbrush() which will draw to a tilemap, which will run on the gpu
	-- but if all I'm doing is this 9-patch then meh no need just yet
	pokew(ramaddr'blendColor', 0xbdef)	-- 15,15,15
	blend(7)	-- subtract-then-half with solid color
	spr(centerSprite, x, y, 1, 1, 0, w, h)	-- whole window region
	--blend(0)	-- add
	blend(1)	-- average
	--blend(2)	-- subtract ... doesnt subtract enuf from white text so it interrupts too much
	--blend(3)	-- subtract-then-half
	spr(centerSprite, x+8, y+8, 1, 1, 0, w-2, h-2)	-- center area only
	spr(upperSprite, x+8, y, 1, 1, 0, w-2, 1)
	spr(upperSprite, x+8, y+(h-1)*8, 1, 1, 5, w-2, 1)
	spr(upperSprite, x, y+8, 1, 1, 6, 1, h-2)
	spr(upperSprite, x+(w-1)*8, y+8, 1, 1, 2, 1, h-2)
	spr(upperLeftSprite, x, y, 1, 1)
	spr(upperLeftSprite, x+(w-1)*8, y, 1, 1, 1)
	spr(upperLeftSprite, x, y+(h-1)*8, 1, 1, 5)
	spr(upperLeftSprite, x+(w-1)*8, y+(h-1)*8, 1, 1, 4)
	blend(-1)
	--]]
end

return UI
