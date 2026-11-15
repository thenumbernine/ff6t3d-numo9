local env = require 'ff6.event-env'
setfenv(1, env)

local M = {}
-- south figaro common scripts

-- used by map75 & map78
--_0a7e50
M.SouthFigaroSoldierTalk=||do
	if not eventFlagGet(260) then
		--_0a7e5a
		dialog"Scram, you blockhead."
	else
		dialog"I'm not buying anything!"
	end
end

-- used by map75, map78, _0a85fb (76 & 85), _0a7c28
--_0a85ba
M.LockeGottaStealClothes=||do
	clearOverlay()
	setMap{mapIndex=75, zUpper=true, dir=0, pos={0x2f, 0x2b}, noFadeIn=true, useStartEvent=true, async=true}
	objSetSprite(1, 1)
	objSetPal(1, 1)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	fadeIn(2)
	sleep(16/4)
	dialog"[LOCKE]: Ouch!!\nI gotta steal me some new clothes, fast!!"
	eventFlagSet(260, false)
	eventFlagSet(259, false)
	eventFlagSet(792, true)
	eventFlagSet(793, true)
	objStatusAnd(1, 0x4008)
	objIncHP(1, math.huge)
end

-- used by map77 & map85
--_0a7f0d
M.UhHuh=||do
	dialog"Uh huh!"
end

-- used by map78 & map81
--_0a7d75
M.ImSoRelieved=||do
	dialog"I'm so relieved the Empire's finally outta here!"
end

-- map81 & map86
--_0a79f4
M.HeeeeeresKefka=||do
	dialog"Just when we thought the Empire was gone…heeeeeres Kefka!"
end

return M
