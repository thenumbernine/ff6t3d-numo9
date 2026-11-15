local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map217_ ----------------
-- Esper World: Exterior

local commonEvents = require 'ff6.event.common'
local Return = commonEvents!.Return

local _0a9eaa = require 'ff6.event.esperville'!._0a9eaa

map.npc[0]=||do
	if eventFlagGet(110) then
		--_0a9d4a
		dialog"YOUTH: What's wrong, Maduin?"
		if eventFlagGet(496) or eventFlagGet(434) then return end
		eventFlagSet(496, true)
		objSetSolid(16, false)
		objSetSolid(49, false)
		objScript{objIndex=16, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 1)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 3)
		end}
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 0, 3)
		end}
	elseif eventFlagGet(108) then
		dialog"Elder's orders…\nNo one passes through the gate."
	else
		dialog"Emergency!\nSomething's coming through the gate!"
	end
end

map.npc[5]=||do
	dialog"ELDER: Everything all right?\nWHAT? The human's gone?"
end
map.npc[9]=||do
	dialog"ELDER: Where are you going?! D' goh!\nMADUIN: Madonna's getting drawn into the next world…![CLEAR]ELDER: Impossible!\nIt's too late! I've already begun casting the barrier. There's no turning back![CLEAR]MADUIN: That fool…"
end

map.npc[2]=||do
	if eventFlagGet(110) then
		dialog"If this generation of humans knew about our abilities…\nAnd decided they wanted to utilize our powers…[CLEAR]It would be a total disaster!"
	else
		dialog"They say a human girl's here…"
	end
end

map.npc[3]=||do
	if eventFlagGet(110) then
		_0a9eaa()
	else
		dialog"……"
	end
end

map.npc[4]=||do
	dialog"Why has this happened now after all these years?"
end

map.npc[1]=||do
	dialog"MADUIN: Listen well, and think clearly![CLEAR]What will you do?\n[PROMPT](Return together?)\n[PROMPT](Leave her here?)"
	return callForDialogResult(
		||do
			objSetSolid(49, false)
			objSetSolid(17, false)
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objMove(objIndex, 0, 1)
			end}
			objSetVisible(17, false)
			sortObjects()
			objSetSolid(49, true)
			sleep(1/2)
			objScript{objIndex=49, cb=|objIndex|do
				objSetDir(objIndex, 1)
				sleep(1/15)
				objSetDir(objIndex, 2)
				sleep(8/15)
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 2, 8)
				objMove(objIndex, 2, 4)
			end}
			sleep(12/4)
			fadeOut()
			waitForFade()
			objWaitFor(49)
			shakeScreen(248)
			eventFlagSet(825, true)
			eventFlagSet(826, true)
			setMap{mapIndex=219, zUpper=true, dir=2, pos={0x2e, 0x2c}, noFadeIn=true, async=true}
			setScreenLocked(true)
			objScript{objIndex=19, cb=|objIndex|do
				objSetPos(objIndex, 41, 51)
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=49, cb=|objIndex|do
				objSetPos(objIndex, 45, 49)
				objSetDir(objIndex, 1)
			end}
			objScript{objIndex=18, block=true, cb=|objIndex|do
				objSetPos(objIndex, 47, 42)
				objSetDir(objIndex, 3)
			end}
			fadeIn()
			sleep(12/4)
			objScript{objIndex=18, cb=|objIndex|do
				objMove(objIndex, 2, 2)
				objMove(objIndex, 3, 1)
				objSetDir(objIndex, 0)
				sleep(8/15)
				objMove(objIndex, 2, 5)
				objSetDir(objIndex, 3)
			end}
			objScript{objIndex=48, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 1)
				objMoveDiag(objIndex, 8)
				objMove(objIndex, 2, 3)
			end}
			dialog"She's pretty weak.\nBetter let her rest for a moment."
			objScript{objIndex=18, cb=|objIndex|do
				objMove(objIndex, 0, 2)
				objMoveDiag(objIndex, 4)
				objSetDir(objIndex, 2)
			end}
			setScreenLocked(false)
			eventFlagSet(108, true)
			eventFlagSet(824, false)
			eventFlagSet(823, true)
			eventFlagSet(829, true)
		end,
		assert(Return)
	)
end

map.start=||do
	if eventFlagGet(824) then
		objScript{objIndex=17, cb=|objIndex|do
			objAction(objIndex, 45, false)
		end}
	end
	if eventFlagGet(108) and not eventFlagGet(111) then return end
	for i=1,7 do
		changeBackgroundPalette{func=4, color=6, intensity=3}
		changeSpritePalette{func=4, color=6, intensity=3}
	end
	if not eventFlagGet(823) or eventFlagGet(108) then return end
	eventFlagSet(823, false)
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 4)
		objMove(objIndex, 3, 3)
		objMove(objIndex, 2, 4)
		objMove(objIndex, 3, 4)
		objSetDir(objIndex, 2)
	end}
end

return map
