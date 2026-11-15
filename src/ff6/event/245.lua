local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map245_ ----------------
-- Vector: Inn

local commonEvents = require 'ff6.event.common'
local RestoreParty = commonEvents!.RestoreParty
local PartySetNotSolid = commonEvents!.PartySetNotSolid
local PartySetSolid = commonEvents!.PartySetSolid
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag
local Return = commonEvents!.Return

map.touch[0]=||do
	if eventFlagGet(123) then
		setMap{mapIndex=253, dir=2, pos={0x1e, 0x34}, useStartEvent=true}
	else
		setMap{mapIndex=242, dir=2, pos={0x1e, 0x34}, useStartEvent=true}
	end
end

map.npc[0]=||do
	dialog"Guess I'll stay here and volunteer to be a soldier…"
end
map.npc[1]=||do
	dialog"In the army that destroyed our village??? What about your promise to begin anew in Maranda?"
end

map.npc[2]=||do
	dialog"It's on the house.\nHave a snooze!\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 3, 3)
				objMoveDiag(objIndex, 3)
				objMove(objIndex, 0, 8)
				objMove(objIndex, 0, 1)
				objMove(objIndex, 1, 4)
				objSetDir(objIndex, 2)
			end}
			setScreenLocked(true)
			PartySetNotSolid()
			SetPartyForCharFlag()
			objScript{objIndex=52, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMoveDiag(objIndex, 0)
				objMove(objIndex, 0, 1)
				objMove(objIndex, 1, 1)
			end}
			objScript{objIndex=50, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMoveDiag(objIndex, 1)
				objMove(objIndex, 2, 1)
				objMove(objIndex, 1, 1)
			end}
			objScript{objIndex=51, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMoveDiag(objIndex, 3)
				objMove(objIndex, 0, 1)
				objMove(objIndex, 3, 1)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMoveDiag(objIndex, 2)
				objMove(objIndex, 2, 1)
				objMove(objIndex, 3, 1)
				sleep(6/15)
			end}
			fadeOut(4)
			waitForFade()
			fadeOutSong(8)
			sleep(1)
			playSong(56)
			waitForSPC(3)
			if math.random() < .5 then
				setFixedColorMathSub(6, 3, 1)
				sleep(1/2)
				fadeIn()
				waitForFade()
				sleep(1)
				objScript{objIndex=48, block=true, cb=|objIndex|do
					objSetSpeed(objIndex, 2)
					objMove(objIndex, 2, 3)
				end}
				objScript{objIndex=18, block=true, cb=|objIndex|do
					objSetSpeed(objIndex, 3)
					objMove(objIndex, 3, 1)
					objJump(objIndex)
					objMove(objIndex, 3, 3)
					objMove(objIndex, 0, 8)
					objMove(objIndex, 1, 5)
					objMove(objIndex, 0, 2)
					objSetDir(objIndex, 1)
				end}
				sleep(1/2)
				objScript{objIndex=18, block=true, cb=|objIndex|do
					objMove(objIndex, 2, 4)
					objSetDir(objIndex, 1)
				end}
				sleep(1/2)
				objScript{objIndex=18, block=true, cb=|objIndex|do
					objMove(objIndex, 3, 2)
					objSetDir(objIndex, 3)
				end}
				sleep(1/2)
				objScript{objIndex=18, block=true, cb=|objIndex|do
					objMove(objIndex, 0, 4)
					objSetDir(objIndex, 3)
				end}
				sleep(1/2)
				objScript{objIndex=18, block=true, cb=|objIndex|do
					objMove(objIndex, 1, 1)
					objMove(objIndex, 2, 2)
				end}
				sleep(1/2)
				takeGP(1000)
				if not eventFlagGet(446) then
					dialog"1000 GP stolen!"
					sleep(1/2)
				end
				--_0c94e1
				objScript{objIndex=18, block=true, cb=|objIndex|do
					objMove(objIndex, 3, 4)
					objMove(objIndex, 2, 8)
					objMove(objIndex, 1, 1)
					objJump(objIndex)
					objMove(objIndex, 1, 3)
					objSetDir(objIndex, 2)
				end}
				fadeOut()
				waitForFade()
				disableFixedColorMath()
				objScript{objIndex=48, block=true, cb=|objIndex|do
					objSetSpeed(objIndex, 2)
					objMove(objIndex, 0, 3)
				end}
			end
			--_0c94f2
			fadeIn(4)
			waitForFade()
			objScript{objIndex=52, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 3, 1)
				objMoveDiag(objIndex, 2)
				objMove(objIndex, 2, 1)
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=50, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 3, 1)
				objMoveDiag(objIndex, 3)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=51, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 1)
				objMoveDiag(objIndex, 1)
				objMove(objIndex, 2, 1)
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 2)
				objMove(objIndex, 1, 1)
				objMoveDiag(objIndex, 0)
				objMove(objIndex, 0, 1)
				objSetDir(objIndex, 2)
				sleep(6/15)
			end}
			RestoreParty()
			PartySetSolid()
			PartyHideAllExceptLeaderAndGiveUserControl()
			fadeInPrevSong(64)
			setScreenLocked(false)
		end,
		assert(Return)
	)
end

return map
