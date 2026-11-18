local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map98_ ----------------
--- Mt. Kolts: Vargas' Area

local commonEvents = require 'ff6.event.common'
local PostBattle = commonEvents!.PostBattle
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local MoveToFaceRightAtNPC = commonEvents!.MoveToFaceRightAtNPC
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

map.touch[0]=map.touch[1]:=||do
	if eventFlagGet(266) then return end
	eventFlagSet(266, true)
	eventFlagSet(796, true)
	createObj(16)
	objSetVisible(16, true)
	sortObjects()
	objScript{objIndex=16, cb=|objIndex|do
		objSetPos(objIndex, 29, 35)
		sleep(12/15)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 0, 3)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 2)
		objMoveDiag(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 2)
		sleep(4/15)
		objJumpHigh(objIndex)
		objMove(objIndex, 2, 2)
		objMove(objIndex, 1, 3)
		objSetDir(objIndex, 3)
	end}
end

map.npc[0]=||do
	MoveToFaceRightAtNPC()
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"VARGAS: [SABIN] sent you, right?"
	objScript{objIndex=16, cb=|objIndex|do
		objJump(objIndex)
		objMoveDiag(objIndex, 0)
		sleep(3/15)
		objJumpHigh(objIndex)
		objMoveDiag(objIndex, 9)
	end}
	sleep(56/60)
	SetPartyForCharFlag()
	partySetChars(4, 255, 255, 255)
	objScript{objIndex=0, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objDisableAnimation(objIndex)
		objAction(objIndex, 40, false)
		objMove(objIndex, 2, 2)
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objDisableAnimation(objIndex)
		objAction(objIndex, 31, false)
		objMoveDiag(objIndex, 8)
		objAction(objIndex, 40, false)
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objDisableAnimation(objIndex)
		objAction(objIndex, 31, false)
		objMoveDiag(objIndex, 9)
		objAction(objIndex, 9, false)
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		sleep(6/15)
		objAction(objIndex, 9, false)
		sleep(8/15)
		objSetDir(objIndex, 0)
	end}
	dialog"[LOCKE]: Who're YOU?"
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(4/15)
		objSetDir(objIndex, 1)
	end}
	dialog"[EDGAR]: [SABIN]?\nIs he here?"
	sleep(1/2)
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
		sleep(1/15)
		objAction(objIndex, 28, false)
	end}
	sleep(3/4)
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
	end}
	dialog"[LOCKE]: You were shadowing us earlier, right?\nVARGAS: Brilliant!"
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(5/15)
		objSetDir(objIndex, 0)
	end}
	dialog"VARGAS: And how unlucky it is that you have run into me.!"
	charResetStats(5, 5)
	objStatusAnd(5, 0x4008)
	objIncHP(5, math.huge)
	createObj(5)
	charSetParty(5, 0)
	eventFlagSet(741, true)
	eventFlagSet(757, true)

	local gameState = require 'ff6.gamestate'
	gameState.unlockJob'Monk'
	-- now unlock Pummel for Sabin or else you can't get out of his intro battle
	gameState.client.ents[6].skillsUnlocked[require 'skills'.Pummel.index] = true

	eventBattle{eventBattleOptionsIndex=66, background=11}
	PostBattle()
	charSetParty(5, 1)
	objSetVisible(16, false)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetPos(objIndex, 22, 32)
		objAction(objIndex, 34, true)
		objSetSpeed(objIndex, 2)
	end}
	objSetVisible(5, true)
	fadeIn()
	sleep(12/4)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
	end}
	dialog"[EDGAR]: [SABIN]!!!"
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
		sleep(2/15)
		objAction(objIndex, 35, false)
		sleep(12/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	for i=1,2 do
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objAction(objIndex, 19, false)
		end}
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	sleep(1)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	sleep(2)
	dialog"[SABIN]: Big brother?"
	objScript{objIndex=1, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objAction(objIndex, 27, false)
		sleep(2/15)
		objAction(objIndex, 28, false)
		sleep(4/15)
		objMove(objIndex, 3, 1)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objAction(objIndex, 34, true)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(2/15)
		objAction(objIndex, 34, true)
		sleep(2/15)
		objSetDir(objIndex, 1)
		sleep(3/15)
		objAction(objIndex, 35, false)
		sleep(5/15)
		objAction(objIndex, 35, true)
	end}
	objWaitFor(1)
	sleep(1/2)
	dialog"[LOCKE]: The brothers are reunited!"
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 3)
		sleep(4/15)
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
		sleep(2/15)
		objAction(objIndex, 34, false)
		sleep(2/15)
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	dialog"[TERRA]: Younger…\n“brother”?\nAt first glance I thought he was some bodybuilder who had strayed from his gym…"
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objAction(objIndex, 24, false)
	end}
	sleep(1/2)
	dialog"[SABIN]: Bodybuilder?!"
	sleep(1/2)
	for i=1,6 do
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objAction(objIndex, 29, false)
		end}
		sleep(2/60)
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objAction(objIndex, 30, false)
		end}
		sleep(2/60)
	end
	dialog"[SABIN]: I'll…take that as a compliment…"
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	sleep(1)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	sleep(1/2)
	dialog"[SABIN]: Anyway, brother, what are you doing here?\n[EDGAR]: We're on the way to the Sabil mountains.[CLEAR][SABIN]: To the Returner hideout, no doubt?"
	sleep(1/4)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	sleep(3/4)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 3)
		objMove(objIndex, 0, 2)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	dialog"[SABIN]: I've been watching from afar, hoping that the world might regain some sanity…[CLEAR]At this rate, Figaro will be reduced to a puppet state."
	for i=1,3 do
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		sleep(6/60)
		objScript{objIndex=4, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
		sleep(6/60)
	end
	sleep(1/2)
	objScript{objIndex=5, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 3)
	end}
	dialog("[EDGAR]: Our time to strike back has arrived.[CLEAR]The Empire's going to pay for what it has done…", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(3/15)
		objAction(objIndex, 22, false)
		sleep(1/15)
		objAction(objIndex, 24, false)
	end}
	sleep(1/2)
	dialog("[SABIN]: Think a “bear” like me could help you in your fight?", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	sleep(1)
	dialog("[EDGAR]: You'd…join us?\n[SABIN]…!!", {bottomOfScreen=true})
	sleep(1/2)
	objScript{objIndex=5, cb=|objIndex|do
		objMove(objIndex, 2, 2)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 3)
	end}
	sleep(6/4)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
	end}
	sleep(3/4)
	objScript{objIndex=4, block=true, cb=|objIndex|do
		objAction(objIndex, 34, false)
		sleep(1/15)
		objSetDir(objIndex, 3)
	end}
	sleep(1)
	dialog("[SABIN]: I think Duncan would rest easier if he knew his disciple played a part in bringing peace to the world.", {bottomOfScreen=true})
	objScript{objIndex=4, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		sleep(2/15)
		objMoveDiag(objIndex, 2)
	end}
	sleep(1/2)
	dialog("[LOCKE]: Let's get going!", {bottomOfScreen=true})
	objSetSolid(1, false)
	objSetSolid(4, false)
	objSetSolid(0, false)
	objSetSolid(5, false)
	objScript{objIndex=5, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=1, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=0, block=true, cb=|objIndex|do
		objMoveDiag(objIndex, 9)
	end}
	objSetSolid(1, true)
	objSetSolid(4, true)
	objSetSolid(0, true)
	objSetSolid(5, true)
	PartyHideAllExceptLeaderAndGiveUserControl()
	eventFlagSet(796, false)
	eventFlagSet(774, false)
	eventFlagSet(16, true)
	eventFlagSet(773, false)
end

return map
