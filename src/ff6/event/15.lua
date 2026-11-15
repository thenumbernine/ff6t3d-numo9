local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map15_ ----------------
-- Chocobo Stable

local commonEvents = require 'ff6.event.common'
local _0cd2e4 = commonEvents!._0cd2e4
local NotEnoughGP = commonEvents!.NotEnoughGP
local Return = commonEvents!.Return

map.npc[1]=||do
	if not eventFlagGet(308) then
		_0cd2e4()
		sleep(1/2)
	end
	if eventFlagGet(164) then
		dialog"The Chocobo is the noblest of creatures!"
		sleep(1/4)
		playSound(106)
		objScript{objIndex=17, cb=|objIndex|do
			changeLayerPriority(2)
			objJumpHigh(objIndex)
			objSetDir(objIndex, 0)
			sleep(1/15)
			objSetDir(objIndex, 3)
			sleep(1/15)
			objSetDir(objIndex, 2)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(6/15)
			changeLayerPriority(0)
		end}
		objWaitFor(17)
		sleep(1/2)
	end
	dialog("Chocobo ride, 100 GP!\nHow about it?\n[PROMPT] Yes\n[PROMPT] No", {bottomOfScreen=true})
	return callForDialogResult(
		||do
			takeGP(100)
			if eventFlagGet(446)	-- notEnoughGP
			then return NotEnoughGP() end

			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 1, 1)
				objMove(objIndex, 2, 3)
			end}
			if not eventFlagGet(164) then
				--_0c335f
				setMap{mapIndex=14, dir=2, pos={0x08, 0x08}, async=true}
			else
				setMap{mapIndex=16, dir=2, pos={0x08, 0x08}}
				if eventFlagGet(559) then return end
			end
			--_0c3365
			objSetVehicle(49, 1, true)
			fadeIn()
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objMove(objIndex, 2, 3)
				objMove(objIndex, 1, 1)
				objSetSpeed(objIndex, 2)
				objMoveDiag(objIndex, 1)
				objMoveDiag(objIndex, 2)
				objMove(objIndex, 3, 2)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 0)
				objMove(objIndex, 1, 1)
				objSetDir(objIndex, 2)
			end}
			sleep(1/2)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 2, 6)
			end}
			fadeOut()
			waitForFade()
			objSetVehicle(49, 0, false)
			setUserControl(true)
			setMap{mapIndex=511, zUpper=true, dir=2, pos={0x00, 0x00}, vehicle=2, async=true}
		end,
		assert(Return)
	)
end

map.npc[2]=||do
	playSound(217)
	sleep(1/2)
end

map.touch[0]=map.touch[1]:=map.touch[2]:=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=16, dir=2, pos={0x08, 0x09}}
end

return map
