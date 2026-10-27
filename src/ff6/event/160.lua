local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map160_ ----------------
-- Mobliz: Inn

local commonEvents = require 'ff6.event.common'
local _0c6928 = commonEvents!._0c6928
local NotEnoughGP = commonEvents!.NotEnoughGP
local InnFadeIn = commentEvents!.InnFadeIn
local InnNormal = commentEvents!.InnNormal
local NotEnoughGP = commonEvents!.NotEnoughGP
local Return = commonEvents!.Return
local InnNormal = commonEvents!.InnNormal
local InnFadeIn = commonEvents!.InnFadeIn
local _0c6928 = commonEvents!._0c6928

map.npc[0]=||do
	dialog"You look tired!\n100 GP for a snooze.\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			takeGP(100)
			if mapFlagGet(446) then return NotEnoughGP() end
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 3, 3)
				objMove(objIndex, 0, 2)
				objMove(objIndex, 3, 5)
				objMove(objIndex, 2, 1)
				objMove(objIndex, 3, 3)
				objSetDir(objIndex, 2)
			end}
			sleep(1/2)
			InnNormal()
			setMap{mapIndex=160, zUpper=true, dir=2, pos={0x0d, 0x10}, noFadeIn=true, async=true}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetPos(objIndex, 15, 14)
				objSetDir(objIndex, 2)
			end}
			InnFadeIn()
			_0c6928()
			setUserControl(true)
		end,
		Return
	)
end

return map
