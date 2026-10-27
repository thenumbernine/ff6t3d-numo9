local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map288_ ----------------
-- Maranda: Inn

local commentEvents = require 'ff6.event.common'
local NotEnoughGP = commonEvents!.NotEnoughGP
local InnFadeIn = commentEvents!.InnFadeIn
local InnNormal = commentEvents!.InnNormal
local Return = commentEvents!.Return

map.start = require 'ff6.event.196'!.start

map.npc[1]=||do
	dialog"I'm a former thief. My old accomplice used to mumble this in his sleep, “To the right of the treasure chest…”"
end

map.npc[0]=||do
	dialog"200 GP per night!\nNeed a rest?\n[PROMPT] Sure\n[PROMPT] Nope"
	return callForDialogResult(
		||do
			takeGP(200)
			if mapFlagGet(446) then return NotEnoughGP() end
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 3, 5)
				objMove(objIndex, 0, 2)
			end}
			setMapLayer{layer=1, x=41, y=46, w=1, h=2, data={4, 20}, refresh=true}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 0, 8)
				objMove(objIndex, 1, 4)
				objSetDir(objIndex, 2)
			end}
			sleep(1/2)
			InnNormal()
			setMap{mapIndex=288, zUpper=true, dir=2, pos={0x2d, 0x28}, noFadeIn=true, async=true}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetPos(objIndex, 47, 38)
				objSetDir(objIndex, 2)
			end}
			InnFadeIn()
			setUserControl(true)
		end,
		assert(Return)
	)
end

return map
