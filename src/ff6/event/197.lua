local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map197_ ----------------
-- Kohlingen: Rachel's House

local commonEvents = require 'ff6.event.common'
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

-- used by map.touch[0] only
local _0c6ce4=||do
	setMapLayer{layer=1, x=4, y=17, w=1, h=1, data={162}, refresh=true}
	setMapLayer{layer=1, x=6, y=16, w=3, h=3, data={66, 67, 68, 71, 5, 193, 162, 21, 121}, refresh=true}
	setMapLayer{layer=2, x=1, y=15, w=2, h=4, data={153, 153, 169, 169, 185, 185, 201, 201}, refresh=true}
	setMapLayer{layer=2, x=3, y=14, w=3, h=4, data={153, 38, 27, 169, 20, 43, 185, 11, 12, 201, 38, 38}, refresh=true}
	setMapLayer{layer=2, x=6, y=15, w=2, h=1, data={39, 40}, refresh=true}
end

map.touch[1]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=189, dir=2, pos={0x04, 0x09}, useStartEvent=true}
end

map.touch[0]=||do
	if eventFlagGet(164) then return end
	if eventFlagGet(77) then return end	-- Kohlingen_RachelFlashbackDone
	setCharSwitchFlags(0xde)
	if not eventFlagGet(417) then return end
	eventFlagSet(729, true)
	fadeOutSong(128)
	SetPartyForCharFlag()
	partySetChars(1, 255, 255, 255)
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	sleep(1)
	dialog"[LOCKE]: …wasn't able to… [PAUSE]\nsave her when she needed me."
	eventFlagSet(460, true)
	playSong(14)
	sleep(6/4)
	pixelateScreen(2)
	sleep(2)
	fadeOut()
	waitForFade()
	setMap{mapIndex=100, dir=2, pos={0x1e, 0x36}, noFadeIn=true, useStartEvent=true, async=true}
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	partySetChars(1, 255, 255, 255)
	objSetVisible(1, true)
	sortObjects()
	createObj(16)
	objSetVisible(16, true)
	sortObjects()
	tintColors(3, 4, 119)
	tintColors(3, 128, 255)
	fadeIn()
	waitForFade()
	objScript{objIndex=16, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 1, 3)
	end}
	dialog"RACHEL: [LOCKE]!\nWhat are we off to find today?"
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(1/15)
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"[LOCKE]: Soon, you'll…"
	sleep(1/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 26, false)
	end}
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	dialog"[LOCKE]: You're not going to believe what awaits us up here!\nCome on, it's worth a fortune!"
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		sleep(4/15)
		objMove(objIndex, 1, 3)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 5)
	end}
	shakeScreen(242)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 19, false)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	shakeScreen(246)
	sleep(1/2)
	dialog"RACHEL: [LOCKE]!\nLook out!"
	sleep(1/2)
	setScreenLocked(true)
	objSetSolid(16, false)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 4)
	end}
	objScript{objIndex=16, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 4)
		objAction(objIndex, 9, false)
	end}
	shakeScreen(243)
	setMapLayer{layer=1, x=37, y=53, w=3, h=4, data={1, 80, 1, 11, 96, 11, 77, 11, 42, 11, 1, 58}, refresh=true}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objSetDir(objIndex, 2)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 8)
	end}
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 1)
		objAction(objIndex, 9, false)
	end}
	sleep(1/2)
	dialog"[LOCKE]: RACHEL!!"
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 15, false)
		objJump(objIndex)
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 4)
		objMove(objIndex, 2, 8)
	end}
	sleep(1)
	fadeOut(8)
	waitForFade()
	setMap{mapIndex=197, dir=2, pos={0x26, 0x0b}, noFadeIn=true, useStartEvent=true, async=true}
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	objSetVisible(1, true)
	sortObjects()
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objEnableAnimation(objIndex)
		objAction(objIndex, 34, false)
	end}
	setScreenLocked(false)
	createObj(16)
	objSetVisible(16, true)
	sortObjects()
	tintColors(3, 4, 119)
	tintColors(3, 128, 255)
	fadeIn(4)
	waitForFade()
	sleep(12/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(4/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"[LOCKE]: Rachel!\nAre you awake?"
	sleep(1)
	objSetSolid(16, false)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 1, 1)
	end}
	sleep(6/4)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	dialog"RACHEL: … [PAUSE]\n……? [PAUSE]\nI… [PAUSE]\nI can't remember anything…"
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(1/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 1)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	sleep(2)
	fadeOut(4)
	waitForFade()
	eventFlagSet(1615, false)
	setMap{mapIndex=188, dir=0, pos={0x04, 0x07}, noFadeIn=true, useStartEvent=true, async=true}
	_0c6ce4()
	setScreenLocked(true)
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	objSetVisible(1, false)
	sortObjects()
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetPos(objIndex, 4, 7)
	end}
	tintColors(3, 4, 119)
	tintColors(3, 128, 255)
	fadeIn(8)
	waitForFade()
	sleep(1)
	setMapLayer{layer=1, x=4, y=6, w=1, h=2, data={4, 20}, refresh=true}
	objSetVisible(1, true)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 11, false)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 2, 5)
	end}
	sleep(1/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	createObj(27)
	objSetVisible(27, true)
	sortObjects()
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
	end}
	sleep(1/2)
	dialog"RACHEL'S DAD: Get outta here!\nIt's your fault she's lost her memory![CLEAR][LOCKE]: Wait a minute!\nShe said “Yes!” We were gonna…"
	sleep(1/2)
	objScript{objIndex=27, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	createObj(24)
	objSetVisible(24, true)
	sortObjects()
	objScript{objIndex=24, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"RACHEL: Go!\nI don't know who you are, but ever since you came here my parents have been upset!"
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	sleep(6/4)
	fadeOut(8)
	waitForFade()
	setMap{mapIndex=188, dir=0, pos={0x04, 0x0b}, noFadeIn=true, useStartEvent=true, async=true}
	_0c6ce4()
	objSetVisible(50, false)
	objSetVisible(51, false)
	objSetVisible(52, false)
	objSetVisible(1, true)
	objSetVisible(29, false)
	sortObjects()
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objSetDir(objIndex, 0)
	end}
	createObj(25)
	objSetVisible(25, true)
	sortObjects()
	tintColors(3, 4, 119)
	tintColors(3, 128, 255)
	fadeIn(8)
	waitForFade()
	sleep(12/4)
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 6)
		objMove(objIndex, 3, 4)
		objMove(objIndex, 0, 1)
	end}
	sleep(1/2)
	objScript{objIndex=25, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	dialog"You'd best leave Rachel alone.[CLEAR]She's going to have to make a new start of it.\n[LOCKE]…\nYour being here doesn't help."
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	sleep(2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	setScreenLocked(true)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 2, 4)
		objMoveDiag(objIndex, 2)
		objMove(objIndex, 3, 3)
	end}
	fadeOut(4)
	waitForFade()
	objSetVisible(1, false)
	updateParty()
	eventFlagSet(1615, true)
	setMap{mapIndex=197, dir=0, pos={0x27, 0x11}, noFadeIn=true, useStartEvent=true, async=true}
	setScreenLocked(false)
	SetPartyForCharFlag()
	PartySetNotSolid()
	partySetChars(1, 255, 255, 255)
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 2)
	end}
	fadeIn(8)
	waitForFade()
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	sleep(1)
	dialog"A year passed…\nWhen I returned here, I learned that Rachel had perished in an Imperial attack.[CLEAR]Her memory returned just before she passed away.\nThe last thing she uttered was… [PAUSE]my name.[CLEAR]I should never have left her side.[CLEAR]I… [PAUSE]\nI failed her…"
	fadeOutSong(160)
	sleep(1)
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 0, 1)
	end}
	sleep(6/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1/2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(6/4)
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	sleep(1)
	eventFlagSet(729, false)
	eventFlagSet(460, false)
	eventFlagSet(77, true)	-- Kohlingen_RachelFlashbackDone
	PartySetSolid()
	PartyHideAllExceptLeaderAndGiveUserControl()
	playSong(0)
end

local map195_npc2 = require 'ff6.event.196'.npc![2]
map.npc[2] = map195_npc2
map.npc[3] = map195_npc3

map.start = require 'ff6.event.194'!.start

return map
