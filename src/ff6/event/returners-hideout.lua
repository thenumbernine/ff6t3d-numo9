local env = require 'ff6.events-env'
setfenv(1, env)

local M = {}
-- returners hideout common scripts

local commonEvents = require 'ff6.event.common'
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl

-- called by map108_npc0, map109_npc4, map109_npc5, map109_npc6, map109_npc7, map109_npc8, map109_npc9
--_0b0072
M.MakeNPCs_1_4_5=||do
	createObj(4)
	createObj(5)
	createObj(1)
	sortObjects()
	objSetVisible(4, true)
	objSetVisible(5, true)
	objSetVisible(1, true)
end

-- called by map108_npc0, map109_npc4, map109_npc5, map109_npc6, map109_npc7, map109_npc8, map109_npc9
--_0afff0
M.HeadedToNarshe=||do
	setScreenLocked(false)
	fadeOut()

	--_0afd9e()
	--_0afd9e=||do
	mapFlagSet(1047, false)
	mapFlagSet(1048, false)
	mapFlagSet(1049, false)
	mapFlagSet(1050, false)
	mapFlagSet(1051, false)
	mapFlagSet(1052, false)
	mapFlagSet(1055, false)
	mapFlagSet(1056, false)
	mapFlagSet(1045, true)
	mapFlagSet(1054, true)
	mapFlagSet(1059, true)
	mapFlagSet(1060, true)
	mapFlagSet(1064, true)
	--end

	createObj(4)
	charSetParty(4, 1)
	createObj(5)
	charSetParty(5, 1)
	charSetParty(1, 0)
	deleteObj(1)
	objSetVisible(1, false)
	sortObjects()
	fadeOutSong(128)
	waitForSPC(3)
	sleep(1)
	setMap{mapIndex=112, dir=2, pos={0x07, 0x2a}, noFadeIn=true, async=true}
	fadeOutSong(255)
	spcInterrupt(0x801e10)
	mapFlagSet(460, false)

	--_0afdb9()
	--_0afdb9=||do
	charResetStats(14, 14)
	charSetName(14, 14)
	createObj(14)
	charSetParty(14, 1)
	objSetSprite(14, 17)
	objSetPal(14, 3)
	--end

	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
	end}
	fadeIn(8)
end

return M
