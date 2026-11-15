local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map86_ ----------------
--- South Figaro: Other Rooms

local commonEvents = require 'ff6.event.common'
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local MoveToFaceRightAtNPC = commonEvents!.MoveToFaceRightAtNPC
local SetPartyForCharFlag = commonEvents!.SetPartyForCharFlag

local southFigaroEvents = require 'ff6.event.south-figaro'
local LockeGottaStealClothes = southFigaroEvents!.LockeGottaStealClothes
local HeeeeeresKefka = southFigaroEvents!.HeeeeeresKefka

-- map.touch[1] only
local _0a797a=||do
	objSetVisible(49, false)
	fadeIn()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
		objMoveDiag(objIndex, 11)
	end}
end

-- map86 only
local _0a79d2=||do
	objSetVisible(49, true)
	fadeIn()
	setUserControl(true)
end

-- map.touch[2] only
local _0a79be=||do
	objSetVisible(49, false)
	fadeIn()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
	end}
end

-- used by map.npc[4] only
local _0a7c28=||do
	dialog"You're an Imperial spy!\nCan't fool me!"
	fadeOut()
	waitForFade()
	playSound(61)
	sleep(16/4)
	LockeGottaStealClothes()
end

-- used by map.npc[4] & map.start
local _0aed21=||do
	setMapLayer{layer=2, x=3, y=13, w=3, h=1, data={11, 12, 13}, refresh=true}
	setMapLayer{layer=1, x=4, y=15, w=1, h=2, data={224, 8}, refresh=true}
end

map.touch[1]=||do
	if eventFlagGet(164) then
		--_0a7965
		setMap{mapIndex=74, zUpper=true, dir=2, pos={0x21, 0x25}, noFadeIn=true}
	else
		setMap{mapIndex=75, zUpper=true, dir=2, pos={0x21, 0x25}, noFadeIn=true}
	end
	_0a797a()
	setMap{mapIndex=86, zUpper=true, dir=0, pos={0x06, 0x24}, noFadeIn=true}
	_0a79d2()
end

map.touch[2]=||do
	if eventFlagGet(164) then
		--_0a79a9
		setMap{mapIndex=74, zUpper=true, dir=2, pos={0x16, 0x0d}, noFadeIn=true}
	else
		setMap{mapIndex=75, zUpper=true, dir=2, pos={0x16, 0x0d}, noFadeIn=true}
	end
	_0a79be()
	setMap{mapIndex=86, zUpper=true, dir=1, pos={0x04, 0x34}, noFadeIn=true}
	_0a79d2()
end

map.npc[0]=||do
	if eventFlagGet(164) then
		--_0a7b2c
		dialog"DUNCAN'S WIFE: No, dear! Duncan's still alive and well! He's meditating just north of Narshe."
		return
	end
	if eventFlagGet(630) then
		--_0a7b30
		dialog"Peace has been restored, but my husband never returned."
		return
	end
	if eventFlagGet(261) then
		--_0a7b28
		dialog"DUNCAN'S WIFE: I'm sure there's a hidden passage under the rich man's house. Find the room that's drafty."
		return
	end
	if eventFlagGet(76) then
		--_0a7b24
		dialog"[SABIN]: For 10 years you've treated me like a son. I am eternally grateful!"
		return
	end
	setCharSwitchFlags(0xde)
	if not eventFlagGet(16) or not eventFlagGet(421) then
		--_0a7b20
		dialog"My husband, Duncan, is a\nworld-famous martial artist![CLEAR]He's taking his disciples to\nMt. Kolts for meditation and training."
		return
	end
	MoveToFaceRightAtNPC()
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	SetPartyForCharFlag()
	partySetChars(5, 255, 255, 255)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	dialog"[SABIN], where's Vargas?\nWhere's my husband?"
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	sleep(1/2)
	dialog"[SABIN]: Master was…\nVargas…"
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(4/15)
	end}
	dialog"DUNCAN'S WIFE: I'll never understand Vargas…[CLEAR]Fortunately, my husband taught his most secret techniques to you."
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"[SABIN]: For 10 years you've treated me like a son. I am eternally grateful!"
	objScript{objIndex=5, block=true, cb=|objIndex|do
		sleep(2/15)
		objAction(objIndex, 34, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(4/15)
	end}
	objSetSolid(50, false)
	objSetSolid(51, false)
	objSetSolid(52, false)
	objScript{objIndex=50, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
	end}
	sleep(1)
	objSetSolid(50, true)
	objSetSolid(51, true)
	objSetSolid(52, true)
	PartyHideAllExceptLeaderAndGiveUserControl()
	eventFlagSet(76, true)
end

map.npc[0]=||do
	if eventFlagGet(164) then
		--_0a7b2c
		dialog"DUNCAN'S WIFE: No, dear! Duncan's still alive and well! He's meditating just north of Narshe."
		return
	end
	if eventFlagGet(630) then
		--_0a7b30
		dialog"Peace has been restored, but my husband never returned."
		return
	end
	if eventFlagGet(261) then
		--_0a7b28
		dialog"DUNCAN'S WIFE: I'm sure there's a hidden passage under the rich man's house. Find the room that's drafty."
		return
	end
	if eventFlagGet(76) then
		--_0a7b24
		dialog"[SABIN]: For 10 years you've treated me like a son. I am eternally grateful!"
		return
	end
	setCharSwitchFlags(0xde)
	if not eventFlagGet(16) or not eventFlagGet(421) then
		--_0a7b20
		dialog"My husband, Duncan, is a\nworld-famous martial artist![CLEAR]He's taking his disciples to\nMt. Kolts for meditation and training."
		return
	end
	MoveToFaceRightAtNPC()
	objScript{objIndex=16, cb=|objIndex|do
		objSetDir(objIndex, 3)
	end}
	SetPartyForCharFlag()
	partySetChars(5, 255, 255, 255)
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
		objSetSpeed(objIndex, 2)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMoveDiag(objIndex, 2)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=50, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	dialog"[SABIN], where's Vargas?\nWhere's my husband?"
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
	end}
	sleep(1/2)
	dialog"[SABIN]: Master was…\nVargas…"
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
		sleep(4/15)
	end}
	dialog"DUNCAN'S WIFE: I'll never understand Vargas…[CLEAR]Fortunately, my husband taught his most secret techniques to you."
	objScript{objIndex=5, block=true, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	dialog"[SABIN]: For 10 years you've treated me like a son. I am eternally grateful!"
	objScript{objIndex=5, block=true, cb=|objIndex|do
		sleep(2/15)
		objAction(objIndex, 34, true)
		sleep(1/15)
		objSetDir(objIndex, 1)
		sleep(4/15)
	end}
	objSetSolid(50, false)
	objSetSolid(51, false)
	objSetSolid(52, false)
	objScript{objIndex=50, cb=|objIndex|do
		objMove(objIndex, 1, 1)
	end}
	objScript{objIndex=52, cb=|objIndex|do
		objMove(objIndex, 0, 1)
	end}
	objScript{objIndex=51, cb=|objIndex|do
		objMoveDiag(objIndex, 0)
	end}
	sleep(1)
	objSetSolid(50, true)
	objSetSolid(51, true)
	objSetSolid(52, true)
	PartyHideAllExceptLeaderAndGiveUserControl()
	eventFlagSet(76, true)
end

map.npc[1]=||do
	if eventFlagGet(164) then
		--_0a7bc1
		dialog"I'm so relieved to know my grandchild's alive!"
	elseif eventFlagGet(630) then
		--_0a7bc5
		dialog"Now I can relax and drink my cider."
	elseif eventFlagGet(464) then
		--_0a7bae
		if not eventFlagGet(263) then
			dialog"Ah! Cider!\nGlug, glug, …[CLEAR]Huh? Secret passage?\nWell, there is one that leads to the rich man's house."
		end
		--_0a7bb7
		dialog"Go downstairs and give my grandson the password. It's…uh, umm…\nI forget!"
		eventFlagSet(263, true)
	elseif eventFlagGet(260) then
		--_0a7baa
		dialog"What?!\nNo cider?!"
	elseif eventFlagGet(259) then
		--_0a7bbd
		dialog"Hurumph…DOG!"
	else
		dialog"I don't like strangers.\nBring me some cider, and maybe I'll talk to you."
	end
end

map.npc[2]=||do
	dialog"My grandfather was a servant for the richest man in town."
end

map.npc[4]=||do
	if eventFlagGet(164) then
		HeeeeeresKefka()
	elseif eventFlagGet(497) then
		--_0a7c36
		dialog"Good luck!"
	elseif eventFlagGet(263) then
		--_0a7c03
		dialog"The password is…\n[PROMPT]“Rose bud”\n[PROMPT]“Courage”\n[PROMPT]“Failure”"
		return callForDialogResult(
			assert(_0a7c28),
			||do
				dialog"Secret entrance."
				objScript{objIndex=20, block=true, cb=|objIndex|do
					objMoveDiag(objIndex, 8)
					objMoveDiag(objIndex, 2)
					objSetDir(objIndex, 2)
				end}
				sleep(1/2)
				playSound(187)
				_0aed21()
				objScript{objIndex=20, block=true, cb=|objIndex|do
					objMoveDiag(objIndex, 0)
				end}
				eventFlagSet(497, true)
			end,
			assert(_0a7c28)
		)
	else
		dialog"My grandfather was a servant for the richest man in town."

		if eventFlagGet(496)
		or not eventFlagGet(261)
		then return end

		if eventFlagGet(260) then
			--_0a7bf8
			dialog"Merchant, right?\nYou may proceed."
			eventFlagSet(496, true)
			objScript{objIndex=20, cb=|objIndex|do
				objMove(objIndex, 2, 1)
				objSetDir(objIndex, 0)
			end}
		else
			dialog"Only people dressed as merchants may pass through."
		end
	end
end

map.npc[3]=||do
	if eventFlagGet(496) then return end
	dialog"I'm off work.\nGet lost!"
	eventFlagSet(496, true)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 2)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 1)
	end}
	eventFlagSet(258, true)
	eventFlagSet(775, true)
	eventFlagSet(778, false)
	objScript{objIndex=19, cb=|objIndex|do
		objMove(objIndex, 0, 6)
		objMove(objIndex, 1, 2)
		objMove(objIndex, 0, 2)
		objMove(objIndex, 1, 6)
		objMove(objIndex, 2, 8)
		objMove(objIndex, 2, 7)
		objSetVisible(objIndex, false)
	end}
end

map.touch[3]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=74, zUpper=true, dir=0, pos={0x16, 0x0d}, useStartEvent=true}
end

map.touch[4]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=74, zUpper=true, dir=2, pos={0x22, 0x22}, useStartEvent=true}
end

map.touch[5]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=74, zUpper=true, dir=2, pos={0x25, 0x2a}, useStartEvent=true}
end

map.touch[6]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=74, zUpper=true, dir=2, pos={0x2e, 0x29}, useStartEvent=true}
end

map.touch[7]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=74, zUpper=true, dir=2, pos={0x30, 0x24}, useStartEvent=true}
end

map.touch[0]=||do
	if not eventFlagGet(29) or eventFlagGet(27) then return end
	SetPartyForCharFlag()
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 1)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 3)
	end}
	dialog"[CELES]: Why are you helping me?\n[LOCKE]: You remind me of someone…"
	sleep(3/4)
	objScript{objIndex=1, block=true, cb=|objIndex|do
		objAction(objIndex, 34, true)
		sleep(8/15)
		objSetDir(objIndex, 1)
	end}
	sleep(1)
	dialog"[LOCKE]: But what's it matter, anyway?\nI just want to, okay?!"
	objSetSolid(1, false)
	objSetSolid(6, false)
	objScript{objIndex=1, cb=|objIndex|do
		objSetDir(objIndex, 0)
	end}
	objScript{objIndex=6, block=true, cb=|objIndex|do
		objMove(objIndex, 3, 1)
	end}
	PartyHideAllExceptLeaderAndGiveUserControl()
	objSetSolid(1, true)
	objSetSolid(6, true)
	eventFlagSet(27, true)
end

map.start=||do
	if not eventFlagGet(497) then return end
	return _0aed21()
end

return map
