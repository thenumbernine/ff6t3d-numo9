local env = require 'ff6.events-env'
setfenv(1, env)

local M = {}
-- thamasa common

-- called by map343_start, map345_start, map346_start, map347_start, map348_start, map349_start, map350_start
--_0bd65f
M.InitSong=||do
	if mapFlagGet(164) then
		playSong(8)
	elseif mapFlagGet(156) then
		playSong(29)
	elseif mapFlagGet(394) then
		playSong(22)
	elseif mapFlagGet(459) then
		playSong(15)
	elseif mapFlagGet(144) or not mapFlagGet(142) then
		playSong(8)
	else
		playSong(74)
	end
end

-- consolidated function
M.Start=||do
	M.InitSong()
	if not mapFlagGet(144) and mapFlagGet(142) then 
		M.SetNightPal()
	end
end

-- called by 343, 348, 345, 347, 350
--_0bd801
M.IveNeverSeenYouBefore=||do
	dialog("I've never seen you before.", {bottomOfScreen=true})
end

-- 343, 348
--_0bd87b
M.SayFIRE=||do
	dialog"FIRE!!"
end

-- called by 343, 347
--_0bd82f
M.SayRight=||do
	dialog"…… [PAUSE]Right!"
end

-- called by 341, 345, 346, 347, 348, 349, 350
--_0b6a03
M.SetNightPal=||do
	for i=1,8 do
		changeBackgroundPalette{func=4, color=6, intensity=3}
	end
end

return M
