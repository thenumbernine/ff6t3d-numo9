local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map308_ ----------------
-- Tzen: Inn

local commonEvents = require 'ff6.event.common'
local NotEnoughGP = commonEvents!.NotEnoughGP
local RestoreParty = commonEvents!.RestoreParty
local InnFadeIn = commonEvents!.InnFadeIn
local InnNormal = commonEvents!.InnNormal
local Return = commonEvents!.Return

map.touch[0]=||do
	if eventFlagGet(164) then
		setMap{mapIndex=305, dir=2, pos={0x1c, 0x14}, useStartEvent=true}
	else
		setMap{mapIndex=306, dir=2, pos={0x1c, 0x14}, useStartEvent=true}
	end
end

map.npc[0]=||do
	if eventFlagGet(637) and not eventFlagGet(650) then
		flashScreenColor(128)
		playSound(233)
		sleep(1/2)
		dialog"All I can do now is restore your health.\nPlease…go back inside and save that child!!"
		RestoreParty()
		setUserControl(true)
		return
	end
	--_0c5ca3
	dialog("350 GP per night!\nRest a while?\n[PROMPT] Yes\n[PROMPT] No", {bottomOfScreen=true})
	return callForDialogResult(
		||do
			takeGP(350)
			if eventFlagGet(446) then return NotEnoughGP() end
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 1, 4)
				objMove(objIndex, 0, 2)
			end}
			setMapLayer{layer=1, x=18, y=51, w=1, h=2, data={4, 20}, refresh=true}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 0, 6)
				objMove(objIndex, 3, 5)
				objMove(objIndex, 0, 4)
				objSetDir(objIndex, 2)
			end}
			sleep(1/2)
			InnNormal()
			setMap{mapIndex=308, zUpper=true, dir=2, pos={0x0d, 0x2b}, noFadeIn=true, async=true}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetPos(objIndex, 15, 41)
				objSetDir(objIndex, 2)
			end}
			InnFadeIn()
			setUserControl(true)
		end,
		assert(Return)
	)
end

map.start = require 'ff6.event.tzen'!.Start

return map
