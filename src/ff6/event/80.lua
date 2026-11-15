local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map80_ ----------------
--- South Figaro: Chocobo Stable

local commonEvents = require 'ff6.event.common'
local _0cd2e4 = commonEvents!._0cd2e4
local NotEnoughGP = commonEvents!.NotEnoughGP
local Return = commonEvents!.Return

map.npc[1]=||do
	dialog"Chocobo ride for 80 GP.\nHop aboard?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			if not eventFlagGet(308) then
				_0cd2e4()
			end
			--_0a7a4b
			takeGP(80)
			if eventFlagGet(446) then return NotEnoughGP() end	-- notEnoughGP
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMoveDiag(objIndex, 1)
				objMove(objIndex, 2, 1)
			end}
			if eventFlagGet(164) then
				goto _0a7a6b
			end
			setMap{mapIndex=75, zUpper=true, dir=2, pos={0x09, 0x20}, noFadeIn=true}
			if not eventFlagGet(295) then
				goto _0a7a71
			end
::_0a7a6b::
			setMap{mapIndex=74, zUpper=true, dir=2, pos={0x09, 0x20}, noFadeIn=true}
::_0a7a71::
			objSetVehicle(49, 1, true)
			fadeIn()
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 2, 3)
				objMoveDiag(objIndex, 2)
				objMove(objIndex, 3, 2)
				objMoveDiag(objIndex, 3)
				objMoveDiag(objIndex, 3)
				objMove(objIndex, 0, 5)
				objMove(objIndex, 3, 5)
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

-- chocobo stable common:
-- also used map173_npc1, map205_npc0
map.npc[0]=||do
	playSound(217)
end

map.touch[0]=map.touch[1]:=map.touch[2]:=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=74, zUpper=true, dir=2, pos={0x09, 0x21}, useStartEvent=true}
end

-- chocobo stable common:
-- also map205_start
map.start=||do
	if eventFlagGet(438) then return end
	--_0b69e9
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		repeat
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 2)
			objMove(objIndex, 2, 2)
			objSetDir(objIndex, 1)
			objMove(objIndex, 1, 2)
			objSetDir(objIndex, 2)
			objMove(objIndex, 2, 1)
			objSetDir(objIndex, 3)
			objMove(objIndex, 3, 4)
			objSetDir(objIndex, 0)
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 1)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 0)
			objMove(objIndex, 0, 2)
		until false
	end}
end

return map
