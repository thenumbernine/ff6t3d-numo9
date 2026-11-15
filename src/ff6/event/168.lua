local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map168_ ----------------
-- Crescent Mountain: Exterior

local commonEvents = require 'ff6.event.common'
local Return = commonEvents!.Return

local _0a8ae3 = require 'ff6.event.crescent-mountain'!._0a8ae3

local map156_touch19 = require 'ff6.event.156'.touch![19]
map.touch[2] = map156_touch19
map.touch[3] = map156_touch19

map.touch[0]=map.touch[1]:=||do
	if not eventFlagGet(65) then return end
	if eventFlagGet(496) then return end
	eventFlagSet(496, true)
	dialog"Jump?\n[PROMPT](Why not?)\n[PROMPT](You crazy?)"
	return callForDialogResult(
		||do
			setScreenLocked(true)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objAction(objIndex, 22, false)
				objDisableAnimation(objIndex)
				objSetSpeed(objIndex, 3)
				objJumpHigh(objIndex)
				objMove(objIndex, 2, 8)
				objEnableAnimation(objIndex)
			end}
			setScreenLocked(false)
			eventFlagSet(443, false)
			if not eventFlagGet(295) then return _0a8ae3() end
		end,
		assert(Return)
	)
end

return map
