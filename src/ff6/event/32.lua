local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map32_ ----------------
-- Narshe: South Exterior (WoR)

local commonEvents = require 'ff6.event.common'
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

local _0c0a9a=||do
	dialog"Locked!"
end

-- Locke-unlocke
local _0c0a22=||do
	SetPartyForCharFlag()
	PartySetNotSolid()
	-- wait does this rearrange the old party while excluding them from eventPartyCharIndexes?
	partySetChars(1, 255, 255, 255)
	-- wait so this is making 50,51,52 == previous non-#1 members?
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
		sleep(8/15)
	end}
	for i=1,2 do
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objAction(objIndex, 27, false)
		end}
		sleep(2/60)
		objScript{objIndex=1, block=true, cb=|objIndex|do
			objAction(objIndex, 28, false)
		end}
		sleep(2/60)
	end
	playSound(166)
	sleep(1/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 20, false)
	end}
	sleep(1/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 0)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 3)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		sleep(6/15)
	end}
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	PartySetSolid()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 0)
	end}
	setUserControl(true)
end


map.npc[1]=||do
	setCharSwitchFlags(0xde)
	if not eventFlagGet(417) then return _0c0a9a() end
	_0c0a22()
	objSetVisible(17, false)
	eventFlagSet(1728, false)
end
map.npc[2]=||do
	setCharSwitchFlags(0xde)
	if not eventFlagGet(417) then return _0c0a9a() end
	_0c0a22()
	objSetVisible(18, false)
	eventFlagSet(1729, false)
end
map.npc[3]=||do
	setCharSwitchFlags(0xde)
	if not eventFlagGet(417) then return _0c0a9a() end
	_0c0a22()
	objSetVisible(19, false)
	eventFlagSet(1730, false)
end
map.npc[4]=||do
	setCharSwitchFlags(0xde)
	if not eventFlagGet(417) then return _0c0a9a() end
	_0c0a22()
	objSetVisible(20, false)
	eventFlagSet(1731, false)
end
map.npc[5]=||do
	setCharSwitchFlags(0xde)
	if not eventFlagGet(417) then return _0c0a9a() end
	_0c0a22()
	objSetVisible(21, false)
	eventFlagSet(1732, false)
end
map.npc[6]=||do
	setCharSwitchFlags(0xde)
	if not eventFlagGet(417) then return _0c0a9a() end
	_0c0a22()
	objSetVisible(22, false)
	eventFlagSet(1733, false)
end

-- also map33_start
map.start=||do
	eventFlagSet(672, true)
	for i=1,31 do
		changeBackgroundPalette{func=4, color=7, intensity=3, 5, 7}
	end
	for i=1,2 do
		changeBackgroundPalette{func=1, color=7, intensity=3, 7, 7}
	end
	for i=1,3 do
		changeBackgroundPalette{func=1, color=7, intensity=3, 6, 6}
	end
	for i=1,4 do
		changeBackgroundPalette{func=1, color=7, intensity=3, 5, 5}
	end
end

map.touch[0]=map.touch[1]:=map.touch[2]:=||do
	if eventFlagGet(667) then return end
	createObj(16)
	sortObjects()
	objSetVisible(16, true)
	objSetSolid(16, false)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 3)
	end}
	sleep(1/2)
	dialog"PICKPOCKET: Eh!?\nWhat're you doing here? [PAUSE]\nDoesn't matter, really…\nnothing left anyway…[CLEAR]There's only one Moogle still around, and only a treasure hunter could pick that lock…"
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 4)
	end}
	objSetVisible(16, false)
	sortObjects()
	eventFlagSet(667, true)
	setUserControl(true)
end

map.touch[3]=||do
	if eventFlagGet(496) or not eventFlagGet(436) or not eventFlagGet(432) then return end
	setMapLayer{layer=1, x=14, y=54, w=3, h=3, data={246, 247, 210, 82, 0, 248, 98, 0, 97}}
	setMapLayer{layer=2, x=14, y=54, w=3, h=3, data={219, 219, 1, 219, 219, 219, 219, 251, 240}}
	refreshMapLayerChanges()
	playSound(187)
	shakeScreen(243)
	sleep(1/2)
	eventFlagSet(496, true)
end

return map
