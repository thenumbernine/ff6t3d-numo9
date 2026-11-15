local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map76_ ----------------
-- South Figaro: Inn/Relic Shop

local commonEvents = require 'ff6.event.common'
local NotEnoughGP = commonEvents!.NotEnoughGP
local _0acf98 = commonEvents!._0acf98
local InnNormal = commonEvents!.InnNormal
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC
local Return = commonEvents!.Return

local southFigaroEvents = require 'ff6.event.south-figaro'
local LockeGottaStealClothes = southFigaroEvents!.LockeGottaStealClothes

map.npc[2]=||do
	if eventFlagGet(164) then
		--_0a7881
		openShopMenu(62)
	else
		openShopMenu(7)
	end
end

map.npc[1]=||do
	dialog"The Empire attacked Figaro Castle?![CLEAR]Now we'll all be drawn into the battle!"
end

map.npc[3]=||do
	dialog"80 GP per night!\nWell?\n[PROMPT] Yes\n[PROMPT] No"
	return callForDialogResult(
		||do
			takeGP(80)
			if eventFlagGet(446) then return NotEnoughGP() end	-- notEnoughGP
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetSpeed(objIndex, 3)
				objMove(objIndex, 3, 4)
				objMove(objIndex, 0, 2)
			end}
			playSound(44)
			setMapLayer{layer=1, x=77, y=15, w=1, h=2, data={4, 20}, refresh=true}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objMove(objIndex, 0, 8)
				objMove(objIndex, 1, 4)
			end}
			InnNormal()
			setMap{mapIndex=76, zUpper=true, dir=2, pos={0x51, 0x09}, noFadeIn=true, async=true}
			objScript{objIndex=49, block=true, cb=|objIndex|do
				objSetPos(objIndex, 83, 7)
				objSetDir(objIndex, 2)
			end}
			if not eventFlagGet(261) and not eventFlagGet(30) then
				eventFlagSet(460, false)
			end
			--_0a78d7
			_0acf98()
		end,
		assert(Return)
	)
end

map.npc[4]=||do
	MoveToFaceUpAtNPC()
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	dialog"Equip relics to gain a variety of abilities![CLEAR]These double my walking speed!"
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objDisableAnimation(objIndex)
		objAction(objIndex, 10, true)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 1)
		objSetSpeed(objIndex, 1)
		objMove(objIndex, 3, 1)
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 1, 7)
	end}
	playSound(96)
	shakeScreen(243)
	objScript{objIndex=20, block=true, cb=|objIndex|do
		objAction(objIndex, 31, false)
		objDisableAnimation(objIndex)
		objJump(objIndex)
		objMove(objIndex, 3, 2)
		objAction(objIndex, 40, false)
		objEnableAnimation(objIndex)
		sleep(12/15)
		objMove(objIndex, 1, 1)
		objMove(objIndex, 0, 4)
		objMove(objIndex, 3, 1)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objMove(objIndex, 3, 2)
		objMoveDiag(objIndex, 3)
		objMoveDiag(objIndex, 3)
		objSetVisible(objIndex, false)
	end}
	sleep(1)
	eventFlagSet(856, false)
	--_0cd2f6
	eventFlagSet(460, true)
	setMap{mapIndex=5, dir=3, pos={0x08, 0x07}, noFadeIn=true}
	objSetVisible(49, false)
	sortObjects()
	createObj(16)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetPos(objIndex, 16, 7)
	end}
	objSetVisible(16, true)
	sortObjects()
	fadeIn()
	waitForFade()
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 3)
		objMove(objIndex, 3, 8)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 32, false)
		sleep(3/15)
		objSetDir(objIndex, 2)
	end}
	sleep(1/2)
	dialog"Relics give your party members a variety of abilities.\nFor example.[CLEAR]“Sprint Shoes” double your speed.\n“True Knight” lets you shield others during battle.[CLEAR]“Dragoon Boots” add the “Jump” command to your battle list.[CLEAR]“Gauntlet” allows you to hold a sword with both hands.\nUse the Main Menu to equip up to 2 relics per person."
	sleep(1/2)
	setMap{mapIndex=76, dir=2, pos={0x33, 0x0c}, noFadeIn=true}
	updateParty()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetDir(objIndex, 2)
	end}
	fadeIn()
	waitForFade()
	eventFlagSet(460, false)
end

map.touch[0]=||do
	if not eventFlagGet(164) then return end
	setMap{mapIndex=74, zUpper=true, dir=2, pos={0x0f, 0x27}, useStartEvent=true}
end

map.npc[5]=||do
	if eventFlagGet(496) then return end
	eventFlagSet(496, true)
	dialog"GERAD: Let's go help 'em…\nHang on a sec… [PAUSE] ……?\n[PAUSE]Are you people STILL here?[CLEAR][CELES]: Be polite now…\n[EDGAR]!"
	objScript{objIndex=21, block=true, cb=|objIndex|do
		objAction(objIndex, 35, false)
	end}
	createObj(22)
	objSetVisible(22, true)
	sortObjects()
	objScript{objIndex=22, block=true, cb=|objIndex|do
		objMove(objIndex, 0, 8)
	end}
	dialog"Boss, everything's ready.\nLet's go![CLEAR]GERAD: Case of mistaken identity, my dear.\nGive it up!"
	local _0a80aa=|objIndex|do
		objMove(objIndex, 2, 8)
		objSetVisible(objIndex, false)
	end
	objScript{objIndex=22, cb=_0a80aa}
	sleep(1/2)
	objScript{objIndex=21, cb=|objIndex|do
		changeLayerPriority(0)
		objMoveDiag(objIndex, 2)
		return _0a80aa(objIndex)
	end}
	eventFlagSet(894, false)
	eventFlagSet(890, false)
	eventFlagSet(895, true)
	eventFlagSet(920, true)
end

-- called by map.npc[0] & map85_npc0 & _0a85fb
local _0a861d=||do
	dialog"MERCHANT: Sorry!"
	eventFlagSet(504, true)
end

-- map.npc[0] & map85_npc0
local _0a85fb = ||do
	eventBattle{eventBattleOptionsIndex=10, background=43}
	if not battleFlagGet(64) then return LockeGottaStealClothes() end
	--_0a8608
	if not battleFlagGet(76) then
		objSetSprite(1, 19)
		objSetPal(1, 1)
		eventFlagSet(260, true)
		eventFlagSet(259, false)
	end
	--_0a8617
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objAction(objIndex, 40, false)
	end}
	fadeIn()
	waitForFade()
	_0a861d()
end

-- also map85_npc0
map.npc[0]=||do
	if eventFlagGet(504) then return _0a861d() end
	if eventFlagGet(259) then
		--_0a8623
		dialog"MERCHANT: Look!\nAs luck would have it, I'm fresh out of merchandise![CLEAR][PROMPT](I'm gonna pound your face!)\n[PROMPT](Guess I'm out of luck!)"
		return callForDialogResult(
			_0a85fb,
			assert(Return)
		)
	elseif eventFlagGet(260) then
		--_0a862e
		dialog"MERCHANT: Thanks to the Empire, my business is up!"
	else
		dialog"MERCHANT: You're that thief,\n[LOCKE], aren't you?[CLEAR][LOCKE]: Hey!\nCall me a treasure hunter,\nor I'll rip your lungs out!"
		_0a85fb()
	end
end

return map
