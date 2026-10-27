local env = require 'ff6.events-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map111_ ----------------
-- Returner's Hideout: Inn

local commentEvents = require 'ff6.event.common'
local InnFadeIn = commentEvents!.InnFadeIn
local InnNormal = commentEvents!.InnNormal
local Return = commentEvents!.Return

map.npc[0]=||do
	dialog"Take a nap?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			if not mapFlagGet(433) then
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objSetSpeed(objIndex, 2)
					objMove(objIndex, 3, 2)
					objMove(objIndex, 2, 1)
					objMove(objIndex, 3, 3)
					objSetDir(objIndex, 2)
				end}
			end
			--_0af667
			if mapFlagGet(433) then
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objSetSpeed(objIndex, 2)
					objMove(objIndex, 0, 1)
					objMove(objIndex, 3, 3)
					objSetDir(objIndex, 2)
				end}
			end
			--_0af674
			InnNormal()
			setMap{mapIndex=111, zUpper=true, dir=2, pos={0x26, 0x36}, noFadeIn=true, async=true}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetPos(objIndex, 40, 52)
				objSetDir(objIndex, 2)
			end}
			InnFadeIn()
		end,
		assert(Return)
	)
end

map.start = require 'ff6.event.109'!.start

return map
