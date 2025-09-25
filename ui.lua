-- divide 8 cuz font size is 8
local UISize = vec2(60, 34)	-- TODO use aspect ratio? meh
UI=class{
	size=UISize,
	bbox=box2(1, UISize),
	center=(UISize/2):ceil(),
	-- used for both game and ui
	drawWindow=|:,b|do
		local mins = b.min
		local maxs = b.max
		drawbrush(
			1,								-- brush #
			8*(mins.x-.5), 8*(mins.y-.5),	-- screen pos
			math.max(2, maxs.x - mins.x),	-- tiles wide
			math.max(2, maxs.y - mins.y),	-- tiles high
			nil,							-- orientation
			nil,							-- draw16x16
			8)								-- sheetBlobIndex
	end,
}
ui=UI()
