local class = require 'ext.class'
local vec2 = require 'vec.vec2'
local box2 = require 'vec.box2'
local sheetBlobIndexForName = require 'blobs'.sheetBlobIndexForName

local sheetIndex = sheetBlobIndexForName.generic

-- divide 8 cuz font size is 8
local UI = class()

UI.size = vec2(60, 34)	-- later use aspect ratio
UI.bbox = box2(1, UI.size)
--	center=(UI.size/2):ceil(),
-- used for both game and ui
UI.drawWindow = |:,b|do
	local bmin = b.min
	local bmax = b.max
	drawbrush(
		1,								-- brush #
		8*(bmin.x-.5), 8*(bmin.y-.5),	-- screen pos
		math.max(2, bmax.x - bmin.x),	-- tiles wide
		math.max(2, bmax.y - bmin.y),	-- tiles high
		nil,							-- orientation
		nil,							-- draw16x16
		sheetIndex)						-- sheetBlobIndex
end

return UI
