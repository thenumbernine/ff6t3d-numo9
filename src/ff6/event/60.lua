local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map60_ ----------------
-- Figaro Castle Library

map.npc[0]=||do
	if eventFlagGet(164) then
		--_0a6c5a
		dialog"Magicite gives humans magical powers?\nAmazing!"
	elseif eventFlagGet(72) then
		--_0a6c56
		dialog"Wanna get past the mountains?\nThis castle can't fly, but it can submerge! Find the person in charge of the Engine Room!"
	else
		dialog"Long ago, a force called “magic” existed.[CLEAR]People who used magic were called “Mage Knights.”"
	end
end

map.npc[1]=||do
	if eventFlagGet(735) then
		--_0a6c72
		dialog"Ancient texts I'm studying speak of a “1000 year-old city beneath the sand.”[CLEAR]I wonder what this means, [CLEAR]“…when the queen stands and takes 5 steps…”"
	elseif eventFlagGet(164) then
		--_0a6c6e
		dialog"Has magic really made a comeback…"
	else
		dialog"Scholars the world over are doing research on magic.\nSilly people, scholars…"
	end
end

map.start=||do
	if eventFlagGet(438) then return end
	if not eventFlagGet(8) then return end
	createObj(18)
	objSetVisible(18, true)
	sortObjects()
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 0, 5)
		objMove(objIndex, 3, 4)
		objMove(objIndex, 2, 3)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetVisible(objIndex, false)
	end}
	eventFlagSet(8, false)
end

return map
