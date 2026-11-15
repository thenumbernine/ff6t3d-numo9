local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map172_ ----------------
-- Nikeah: Cafe

local commonEvents = require 'ff6.event.common'
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local MoveToFaceRightAtNPC = commonEvents!.MoveToFaceRightAtNPC
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

local _0a91b1=||do
	if eventFlagGet(171)
	or not eventFlagGet(167)
	or not eventFlagGet(168)
	or not eventFlagGet(169)
	or not eventFlagGet(170)
	then
		return
	end

	eventFlagSet(171, true)
	objScript{objIndex=22, block=true, cb=|objIndex|do
		changeLayerPriority(0)
		objMoveDiag(objIndex, 0)
	end}
	dialog"All right, let's go!"
	objScript{objIndex=22, cb=|objIndex|do
		objMove(objIndex, 1, 1)
		objMoveDiag(objIndex, 1)
		objMove(objIndex, 2, 2)
		objSetVisible(objIndex, false)
	end}
	eventFlagSet(884, false)
	eventFlagSet(885, true)
	eventFlagSet(886, true)
	eventFlagSet(887, true)
end

map.npc[0]=||do
	if not eventFlagGet(164) then
		dialog"There used to be ships sailing to the southern continent.\nTzen, Albrook, Maranda…\nThey've all been smashed."
	else
		dialog"I understand they escaped from Figaro Castle's prison."
	end
end

map.npc[1]=||do
	dialog"Ya met that odd man, lives near the Lete River? His wife bore 'im a son 13 years ago.[CLEAR]It was a problem birth, and the woman passed away. The man totally lost it.[CLEAR]He thought the newborn was a monster. Wonder what happened to the poor little baby?"
end

map.npc[2]=||do
	if eventFlagGet(164) then
		dialog"I've been chatting with the boss of this gang, Gerad.\nHe's kinda handsome!"
		return
	end

	dialog"DANCER: Yoo hoo!\nYou handsome thing.\nHow 'bout joining me?\nTee hee!"
	setCharSwitchFlags(0xde)
	if eventFlagGet(67) or not eventFlagGet(418) then return end
	MoveToFaceRightAtNPC()
	objScript{objIndex=18, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	SetPartyForCharFlag()
	partySetChars(2, 255, 255, 255)
	charSwitch{
		{5, ||do
			partySetChars(2, 5, 255, 255)
		end},
	}
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 31, false)
		objJump(objIndex)
		objMoveDiag(objIndex, 2)
		sleep(6/15)
		objAction(objIndex, 24, false)
	end}
	sleep(1)
	dialog("[CYAN]: H…how dare you…\nyou licentious howler!", {bottomOfScreen=true})
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 3)
	end}
	dialog("DANCER: Geez,\ndon't blow an artery, baby!", {bottomOfScreen=true})
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 2)
		objDisableAnimation(objIndex)
	end}
	objSetSolid(2, false)
	objSetSolid(18, false)
	setScreenLocked(true)
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 1, 2)
		objEnableAnimation(objIndex)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 2)
	end}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		changeLayerPriority(2)
		objAction(objIndex, 31, false)
		objJumpHigh(objIndex)
		objSetDir(objIndex, 2)
		objAction(objIndex, 31, false)
		sleep(6/15)
		objJump(objIndex)
		objSetDir(objIndex, 2)
		objAction(objIndex, 31, false)
		sleep(6/15)
		objSetSpeed(objIndex, 3)
		objAction(objIndex, 11, true)
		objMove(objIndex, 3, 4)
	end}
	playSound(219)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objJumpHigh(objIndex)
		objMove(objIndex, 1, 1)
		objAction(objIndex, 40, false)
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 2)
		changeLayerPriority(0)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	sleep(1/2)
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 9, false)
		sleep(1/15)
		objSetDir(objIndex, 2)
	end}
	objScript{objIndex=18, cb=|objIndex|do
		objMove(objIndex, 3, 2)
	end}
	for i=1,5 do
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objAction(objIndex, 35, false)
		end}
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objAction(objIndex, 35, true)
		end}
	end
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
	end}
	dialog("[CYAN]: B…baby?!", {bottomOfScreen=true})
	charSwitch{
		{5, ||do
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objMoveDiag(objIndex, 2)
				objMove(objIndex, 3, 1)
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=51, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=52, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
			objScript{objIndex=2, block=true, cb=|objIndex|do
				objSetDir(objIndex, 0)
			end}
			dialog("[SABIN]: [CYAN]…\nDon't let it get to you.[CLEAR][CYAN]: I'm not like that!", {bottomOfScreen=true})
			sleep(1/2)
			objScript{objIndex=5, block=true, cb=|objIndex|do
				objAction(objIndex, 37, false)
			end}
			sleep(1/2)
			dialog("[SABIN]: No one thinks you are. Just let it go.", {bottomOfScreen=true})
			objScript{objIndex=5, cb=|objIndex|do
				repeat
					objAction(objIndex, 29, false)
					sleep(1/15)
					objAction(objIndex, 30, false)
					sleep(1/15)
				until false
			end}
			sleep(2)
		end},
	}
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=18, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 2)
	end}
	dialog("DANCER: Stop whispering!\nMy ears are burnin', baby!", {bottomOfScreen=true})
	objScript{objIndex=50, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	for i=1,6 do
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objAction(objIndex, 31, false)
		end}
		objScript{objIndex=2, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
	end
	objScript{objIndex=2, cb=|objIndex|do
		objAction(objIndex, 24, false)
		sleep(32/15)
		repeat
			objSetDir(objIndex, 1)
			sleep(1/15)
			objAction(objIndex, 34, true)
			sleep(1/15)
		until false
	end}
	sleep(1/4)
	dialog("[CYAN]: Enough!\nHave you no shame?\nI'll have you know…etc…etc.", {bottomOfScreen=true})
	objScript{objIndex=51, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	if not eventFlagGet(421) then
		objScript{objIndex=50, cb=|objIndex|do
			objMoveDiag(objIndex, 2)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 2)
		end}
	end
	sleep(1)
	objScript{objIndex=50, cb=|objIndex|do
		repeat
			objAction(objIndex, 29, false)
			sleep(1/15)
			objAction(objIndex, 30, false)
			sleep(1/15)
		until false
	end}
	dialog("Goodness!", {bottomOfScreen=true})
	objScript{objIndex=2, block=true, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	sleep(1)
	objSetSolid(50, false)
	objSetSolid(51, false)
	objSetSolid(52, false)
	objScript{objIndex=2, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 2, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objMoveDiag(objIndex, 2)
	end}
	objScript{objIndex=48, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 3)
	end}
	sleep(1/4)
	setScreenLocked(false)
	objSetSolid(49, true)
	objSetSolid(50, true)
	objSetSolid(51, true)
	objSetSolid(52, true)
	PartyHideAllExceptLeaderAndGiveUserControl()
	eventFlagSet(67, true)
end
map.npc[3]=||do
	eventFlagSet(167, true)
	dialog"From out of nowhere a bunch of huge sandworms burrowed into the prison![CLEAR]We followed their tunnels back to the surface and escaped."
	_0a91b1()
end
map.npc[4]=||do
	eventFlagSet(168, true)
	dialog"Our last boss perished that day. We met up with Gerad in this town."
	_0a91b1()
end
map.npc[5]=||do
	eventFlagSet(169, true)
	dialog"The boss wants to sneak into Figaro Castle. He wants to get our booty back from the storage room there."
	_0a91b1()
end
map.npc[6]=||do
	eventFlagSet(170, true)
	dialog"We'll enter da castle through a secret cave dat only we knows about!"
	_0a91b1()
end

map.start=||do
	if eventFlagGet(438) then return end
	if eventFlagGet(164) then
		playSong(29)
	else
		playSong(42)
	end
end

return map
