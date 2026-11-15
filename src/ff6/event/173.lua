local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map173_ ----------------
-- Nikeah: Chocobo Stable

local commonEvents = require 'ff6.event.common'
local _0cd2e4 = commonEvents!._0cd2e4
local NotEnoughGP = commonEvents!.NotEnoughGP
local Return = commonEvents!.Return

map.npc[1] = require 'ff6.event.80'.npc![0]

map.npc[0]=||do
	dialog"Chocobo ride for 80 GP.\nHop aboard?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			if not eventFlagGet(308) then
				_0cd2e4()
			end
			--_0a8fc9
			takeGP(150)
			if eventFlagGet(446)	-- notEnoughGP
			then return NotEnoughGP()

			end
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMoveDiag(objIndex, 1)
				objMove(objIndex, 2, 1)
			end}
			setMap{mapIndex=169, zUpper=true, dir=2, pos={0x18, 0x15}, noFadeIn=true}
			objSetVehicle(49, 1, true)
			fadeIn()
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 2, 3)
				objMove(objIndex, 1, 3)
				objMoveDiag(objIndex, 1)
				objMoveDiag(objIndex, 1)
				objMove(objIndex, 1, 2)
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

map.start=||do
	if eventFlagGet(164) then
		playSong(29)
	else
		playSong(42)
	end
end

return map
