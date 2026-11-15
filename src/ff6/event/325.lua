local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map325_ ----------------
-- Albrook: Inn

local commonEvents = require 'ff6.event.common'
local NotEnoughGP = commonEvents!.NotEnoughGP
local RestoreParty = commonEvents!.RestoreParty
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local InnFadeIn = commonEvents!.InnFadeIn
local InnNormal = commonEvents!.InnNormal
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local Return = commonEvents!.Return

map.start = require 'ff6.event.albrook'!.Start

map.touch[0]=||do
	if eventFlagGet(164) then
		setMap{mapIndex=324, dir=2, pos={0x36, 0x0e}, useStartEvent=true}
	else
		setMap{mapIndex=323, dir=2, pos={0x36, 0x0e}, useStartEvent=true}
	end
end

map.npc[0]=||do
	if not eventFlagGet(133) or eventFlagGet(135) then
		--_0c62a6
		dialog"300 GP if you wanna stay.\nHow 'bout it?\n[PROMPT] Yes\n[PROMPT] No"
		return callForDialogResult(
			||do
				takeGP(300)
				if eventFlagGet(446) then return NotEnoughGP() end
				if eventFlagGet(432) then
					objScript{objIndex=49, block=true, cb=|objIndex|do
						objSetSpeed(objIndex, 3)
						objMove(objIndex, 1, 2)
						objMove(objIndex, 0, 2)
					end}
				end
				--_0c62c6
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objSetSpeed(objIndex, 3)
					objMoveDiag(objIndex, 0)
					objMove(objIndex, 0, 1)
				end}
				setMapLayer{layer=1, x=59, y=47, w=1, h=2, data={4, 20}, refresh=true}
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objMove(objIndex, 0, 8)
					objMove(objIndex, 0, 2)
					objMove(objIndex, 3, 4)
					objSetDir(objIndex, 2)
				end}
				sleep(1/2)
				InnNormal()
				setMap{mapIndex=325, zUpper=true, dir=2, pos={0x37, 0x27}, noFadeIn=true, async=true}
				objScript{objIndex=49, block=true, cb=|objIndex|do
					objSetPos(objIndex, 57, 37)
					objSetDir(objIndex, 2)
				end}
				InnFadeIn()
				setUserControl(true)
			end,
			assert(Return)
		)
	end
	dialog"General Leo told us about you. By all means…"
	sleep(1/2)
	if eventFlagGet(432) then
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 0, 2)
		end}
	end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 1)
	end}
	setMapLayer{layer=1, x=59, y=47, w=1, h=2, data={4, 20}, refresh=true}
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 8)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 4)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	SetPartyForCharFlag()
	partySetChars(1, 0, 255, 255)
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 1)
		objMove(objIndex, 3, 1)
	end}
	fadeOutSong(128)
	fadeOut(4)
	waitForFade()
	sleep(2)
	setMapLayer{layer=1, x=59, y=47, w=1, h=2, data={5, 21}, refresh=true}
	for i=1,10 do
		changeBackgroundPalette{func=4, color=6, intensity=3}
	end
	eventFlagSet(460, true)
	playSong(0)
	eventFlagSet(1630, false)
	eventFlagSet(1631, false)
	eventFlagSet(1632, true)
	objSetVisible(16, false)
	fadeIn(8)
	waitForFade()
	sleep(2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		sleep(8/15)
		objMove(objIndex, 2, 2)
		sleep(5/15)
		objAction(objIndex, 35, false)
		sleep(8/15)
		objMove(objIndex, 1, 3)
		objMove(objIndex, 2, 8)
	end}
	setMapLayer{layer=1, x=59, y=47, w=1, h=2, data={4, 20}, refresh=true}
	sleep(1/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 6)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 4)
	end}
	fadeOut()
	waitForFade()
	setMap{mapIndex=323, dir=2, pos={0x36, 0x0e}, noFadeIn=true, async=true}
	objSetVisible(0, false)
	objSetVisible(1, true)
	sortObjects()
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objScrollTo(objIndex)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objAction(objIndex, 32, false)
	end}
	for i=1,7 do
		changeBackgroundPalette{func=4, color=6, intensity=3}
	end
	setScreenLocked(true)
	fadeIn()
	waitForFade()
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	playSong(18)
	sleep(6/4)
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 4)
	end}
	sleep(6/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 4)
		objSetDir(objIndex, 2)
	end}
	setScreenLocked(false)
	sleep(6/4)
	dialog"[LOCKE]: [CELES]…"
	sleep(6/4)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(6/4)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	sleep(2)
	dialog"[LOCKE]: Come on…! [PAUSE]\nWhy won't you speak to me?"
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	sleep(2)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(1)
	dialog"[LOCKE]: Even if it was only a little…\nI doubted you… [PAUSE]\nBut I'm still your friend…"
	sleep(1)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 3)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	sleep(1/4)
	dialog"[LOCKE]: [CELES]!"
	sleep(1)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objAction(objIndex, 21, false)
	end}
	sleep(2)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	objScript{objIndex=28, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 2)
		objMove(objIndex, 2, 8)
	end}
	sleep(6/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
	end}
	sleep(16/4)
	fadeOutSong(160)
	fadeOut(4)
	waitForFade()
	sleep(16/4)
	eventFlagSet(1630, true)
	eventFlagSet(1631, true)
	eventFlagSet(1632, false)
	setMap{mapIndex=325, dir=2, pos={0x37, 0x27}, noFadeIn=true, async=true}
	updateParty()
	setScreenLocked(true)
	objSetVisible(0, true)
	objSetVisible(1, true)
	sortObjects()
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetPos(objIndex, 57, 37)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetPos(objIndex, 53, 37)
		objSetDir(objIndex, 2)
	end}
	PartySetNotSolid()
	fadeIn()
	waitForFade()
	sleep(1)
	objScript{objIndex=1, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMove(objIndex, 2, 1)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 2)
	end}
	PartyHideAllExceptLeaderAndGiveUserControl()
	setUserControl(false)
	RestoreParty()
	PartySetSolid()
	eventFlagSet(460, false)
	playSong(42)
	eventFlagSet(135, true)
	setScreenLocked(false)
	setUserControl(true)
end

return map
