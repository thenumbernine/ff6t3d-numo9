local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map205_ ----------------
-- Jidoor: Chocobo Stable

local commonEvents = require 'ff6.event.common'
local _0cd2e4 = commonEvents!._0cd2e4
local NotEnoughGP = commonEvents!.NotEnoughGP
local Return = commonEvents!.Return

local map80 = require 'ff6.event.80'
map.start = map80!.start
map.npc[0] = map80.npc![0]

map.npc[1]=||do
	dialog"250 GP for a Chocobo ride!\nWell?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			if not eventFlagGet(308) then
				_0cd2e4()
			end
			takeGP(250)
			if eventFlagGet(446) then return NotEnoughGP() end
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMoveDiag(objIndex, 1)
				objMove(objIndex, 2, 1)
			end}
			setMap{mapIndex=198, zUpper=true, dir=2, pos={0x18, 0x38}, noFadeIn=true}
			objSetVehicle(49, 1, true)
			fadeIn()
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 2, 7)
			end}
			fadeOut()
			waitForFade()
			objSetVehicle(49, 0, false)
			setUserControl(true)
			setMap{mapIndex=511, zUpper=true, dir=2, pos={0x00, 0x00}, vehicle=2, async=true}
			endScript()
		end,
		assert(Return)
	)
end

return map
