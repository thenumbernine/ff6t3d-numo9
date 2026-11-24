local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map28_ ----------------
-- Narshe: Inn

local commonEvents = require 'ff6.event.common'
local NotEnoughGP = commonEvents!.NotEnoughGP
local InnFadeIn = commonEvents!.InnFadeIn
local InnNormal = commonEvents!.InnNormal
local Return = commonEvents!.Return

local narsheEvents = require 'ff6.event.narshe'
local InitSong = narsheEvents!.InitSong

map.touch[0]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=32, dir=2, pos={0x29, 0x26}, useStartEvent=true}
end

map.start = InitSong

map.npc[0]=||do
	dialog"200 GP per night!\nNeed a rest?\n[PROMPT] Sure\n[PROMPT] Nope"
	return callForDialogResult(
		||do
			takeGP(200)
			if eventFlagGet(446) then return NotEnoughGP() end
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 3, 4)
				objMove(objIndex, 0, 2)
			end}
			setMapLayer{layer=1, x=4, y=36, w=1, h=2, data={4, 20}, refresh=true}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 0, 8)
				objMove(objIndex, 1, 4)
			end}
			sleep(1/2)
			InnNormal()
			setMap{mapIndex=28, zUpper=true, dir=2, pos={0x08, 0x1e}, noFadeIn=true, async=true}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetPos(objIndex, 10, 28)
				objSetDir(objIndex, 2)
			end}
			InnFadeIn()
			setUserControl(true)
		end,
		assert(Return)
	)
end

return map
