-- divide 8 cuz font size is 8
UI=class()
UI.size = vec2(60, 34)	-- TODO use aspect ratio? meh
UI.bbox=box2(1, UI.size)
--	center=(UI.size/2):ceil(),
-- used for both game and ui
UI.drawWindow=|:,b|do
	local bmin = b.min
	local bmax = b.max
	drawbrush(
		1,								-- brush #
		8*(bmin.x-.5), 8*(bmin.y-.5),	-- screen pos
		math.max(2, bmax.x - bmin.x),	-- tiles wide
		math.max(2, bmax.y - bmin.y),	-- tiles high
		nil,							-- orientation
		nil,							-- draw16x16
		8)								-- sheetBlobIndex
end

ui=UI()
