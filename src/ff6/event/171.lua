local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map171_ ----------------
-- Nikeah: Inn

local commonEvents = require 'ff6.event.common'
local NotEnoughGP = commonEvents!.NotEnoughGP
local InnFadeIn = commonEvents!.InnFadeIn
local InnNormal = commonEvents!.InnNormal
local Return = commonEvents!.Return

map.start=||do
	if eventFlagGet(164) then
		playSong(29)
	else
		playSong(42)
	end
end

map.npc[0]=||do
	dialog"Good mattress for 150 GP!\nStay a while?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			takeGP(150)
			if eventFlagGet(446) then return NotEnoughGP() end
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 3, 5)
				objMove(objIndex, 0, 2)
			end}
			playSound(44)
			setMapLayer{layer=1, x=41, y=46, w=1, h=2, data={4, 20}, refresh=true}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 0, 8)
				objMove(objIndex, 1, 4)
			end}
			InnNormal()
			setMap{mapIndex=171, zUpper=true, dir=2, pos={0x2d, 0x28}, noFadeIn=true, async=true}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetPos(objIndex, 47, 38)
				objSetDir(objIndex, 2)
			end}
			InnFadeIn()
		end,
		assert(Return)
	)
end

return map
