local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map115_ ----------------
-- Crazy Old Man's House: Exterior (WoB)

local commonEvents = require 'ff6.event.common'
local _0ad015 = commonEvents!._0ad015
local _0ad00f = commonEvents!._0ad00f
local PartyHideAllExceptLeaderAndGiveUserControl = commonEvents!.PartyHideAllExceptLeaderAndGiveUserControl
local ShadowJoined = commonEvents!.ShadowJoined

map.npc[0]=||do
	setCharSwitchFlags(0xde)
	dialog"[SABIN]: You…on a journey?\nI got separated from my friends. Say, can you tell me how to get to Narshe?"
	if eventFlagGet(11) then
		--_0b0ab9
		-- if you have already met shadow:
		dialog"[SHADOW]: Imperial soldiers have built a base somewhere beyond the forest.[CLEAR][SABIN]: …Already!?\n[SHADOW]: They seem to have their sights set on Doma Castle.[CLEAR][SABIN]: So Doma's next, huh?\nI have to reach Narshe immediately![CLEAR][SHADOW]: Your only hope is through Doma.\nI'll show you the way.[CLEAR]Just know that I may take off at any time, if I feel like it."
	else
		-- if you hvaen't met shadow yet:
		dialog"MAN: The Empire has set up a base somewhere beyond the forest, and to the east.\n[SABIN]: …Empire!?[CLEAR]MAN: They seem to have their sights set on Doma Castle.[CLEAR][SABIN]: Doma, huh?\nI have to reach Narshe immediately![CLEAR]MAN: Your only chance is through Doma.\nI'll show you the way.[CLEAR]Just know that I may take off at any time, if I feel like it."
		_0ad00f()
		objSetVisible(5, false)
		objSetVisible(17, false)
		objScript{objIndex=16, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objDisableAnimation(objIndex)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
			objMoveDiag(objIndex, 0)
		end}
		sleep(6/4)
		dialog("He owes allegiance to no one, \nand will do anything for money.\nHe comes and goes like the wind…", {hideBG=true,bottomOfScreen=true})
		sleep(2/4)
		charResetStats(3, 3)
		createObj(3)
		sortObjects()
		objSetSprite(3, 3)
		objSetPal(3, 4)
		charSetName(3, 3)
		charNameChange(3)
		fadeIn(8)
		objScript{objIndex=16, cb=|objIndex|do
			objSetPos(objIndex, 4, 12)
			objEnableAnimation(objIndex)
		end}
		objSetVisible(5, true)
		objSetVisible(17, true)
		objScript{objIndex=5, block=true, cb=|objIndex|do
			objSetDir(objIndex, 2)
		end}
		_0ad015()
		sleep(6/4)
		eventFlagSet(11, true)
	end
	dialog"Welcome a partner?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			--_0b0aca
			dialog"[SHADOW]: The Reaper is always just a step behind me…"
			battleFlagSet(75, true)
			eventFlagSet(739, true)	-- charInit_shadow
			charResetStats(3, 3)
			createObj(3)
			charSetParty(3, 1)
			sortObjects()
			objSetFullHPMP(3)

			ShadowJoined()

			objStatusAnd(3, 0x0000)
			objStatusOr(3, 0x4000)
			objIncHP(3, math.huge)
			objIncMP(3, math.huge)
			fadeOut()
			waitForFade()
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetPos(objIndex, 4, 12)
				objSetDir(objIndex, 2)
			end}
			PartyHideAllExceptLeaderAndGiveUserControl()
			setUserControl(false)
			eventFlagSet(1062, false)
			eventFlagSet(1063, false)
			objSetVisible(16, false)
			objSetVisible(17, false)
			updateParty()
			eventFlagSet(354, true)
			fadeIn()
		end,
		||do
			--_0b0b07
			deleteObj(3)
			sortObjects()
			PartyHideAllExceptLeaderAndGiveUserControl()
			updateParty()
		end
	)
end

map.npc[1]=||do
	if eventFlagGet(433) then
		--_0b0b2a
		playSound(151)
		objScript{objIndex=49, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objAction(objIndex, 31, false)
			sleep(1/15)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 3)
			objMove(objIndex, 0, 1)
			objAction(objIndex, 9, false)
		end}
		dialog"Whoa…\nThe dog just can't stand strangers."
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
	else
		playSound(151)
		objScript{objIndex=49, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			objAction(objIndex, 31, false)
			sleep(1/15)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 0, 1)
			objAction(objIndex, 9, false)
		end}
		dialog"Whoa…\nThe dog just can't stand strangers."
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetDir(objIndex, 3)
		end}
	end
end

map.start=||do
	if eventFlagGet(438) then return end
	if not eventFlagGet(164) or eventFlagGet(374) then
		--_0b0b51
		objSetSolid(18, true)
		objScript{objIndex=18, cb=|objIndex|do
			objSetSpeed(objIndex, 3)
			if math.random() < .5 then
				objSetSpeed(objIndex, 4)
			end
			if math.random() < .5 then
				objSetSpeed(objIndex, 5)
			end
			if math.random() < .5 then
				objSetSpeed(objIndex, 3)
			end
			objMove(objIndex, 3, 5)
			objMoveDiag(objIndex, 3)
			objMoveDiag(objIndex, 3)
			objDisableAnimation(objIndex)
			objSetDir(objIndex, 2)
			objMove(objIndex, 3, 1)
			objEnableAnimation(objIndex)
			sleep(32/15)
			objMove(objIndex, 2, 5)
			objSetVisible(objIndex, false)
		end}
	end
	--_0b0b6b
	setCharSwitchFlags(0xde)
	if eventFlagGet(419) or eventFlagGet(57) then
		--_0b0b7b
		playSong(43)
	else
		playSong(7)
	end
end

map.npc[2]=||do
	if eventFlagGet(361) then
		--_0b0ba1
		dialog"MERCHANT: Welcome!\nNeed anything?\n[PROMPT] What have you?\n[PROMPT] No thanks."
	else
		eventFlagSet(361, true)
		setCharSwitchFlags(0xe2)
		if not eventFlagGet(419) then
			dialog"Who're you?"
		end
		dialog"MERCHANT: Howdy. I own the dry goods business out here!"
		dialog"MERCHANT: You're…not from these parts, huh?"
		dialog"MERCHANT: We'll, no matter!\n[PROMPT] See the goods\n[PROMPT] Not interested"
	end
	return callForDialogResult(
		||do
			--_0b0bac
			openShopMenu(39)
			objSetSolid(18, false)
			dialog"MERCHANT: See you around."
		end,
		||do
			--_0b0bb4
			objSetSolid(18, false)
		end
	)
end

return map
