local env = require 'ff6.event-env'
setfenv(1, env)

local map = {touch={}, npc={}}
---------------- map397_ ----------------
-- Solitary Island: House Interior

local commonEvents = require 'ff6.event.common'
local _0ac7f1 = commonEvents!._0ac7f1
local _0ac810 = commonEvents!._0ac810
local MoveToFaceDownAtNPC = commonEvents!.MoveToFaceDownAtNPC
local MoveToFaceUpAtNPC = commonEvents!.MoveToFaceUpAtNPC

local SolitaryIslandInitFish = require 'ff6.event.floating-continent'!.SolitaryIslandInitFish

local _0a5713=||do
	stopTimer(0)
	dialog"CID: I feel much better!\nThanks, [CELES]!"

	if mapFlagGet(179) then return end	-- 179 = SolitaryIsland_CidRecovered
	mapFlagSet(179, true)

	sleep(3/4)
	objScript{objIndex=49, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objMove(objIndex, 2, 1)
		objSetDir(objIndex, 0)
		sleep(8/15)
		objSetDir(objIndex, 3)
	end}
	objScript{objIndex=16, block=true, cb=|objIndex|do
		changeLayerPriority(0)
		objMove(objIndex, 3, 5)
		objSetDir(objIndex, 2)
		sleep(6/15)
	end}
	dialog"[CELES]: What's up?[CLEAR]CID: [CELES]…the project that kept me going over the past year is down below. Go have a look at it!"
	playSound(44)
	objSetVisible(18, false)
	objScript{objIndex=16, block=true, cb=|objIndex|do
		objMove(objIndex, 1, 4)
		objSetDir(objIndex, 2)
	end}
	mapFlagSet(872, false)
	mapFlagSet(871, false)
	mapFlagSet(878, true)
end -- return

map.npc[0]=map.npc[1]:=||do
	SolitaryIslandInitFish()

	if mapFlagGet(179) then	-- 179 = SolitaryIsland_CidRecovered
		return _0a5713()
	end

	if mapFlagGet(180) then	-- 180 = SolitaryIsland_CidDied
		--_0a5419
		dialog"……"

		if mapFlagGet(178) then return end	-- 178 = SolitaryIsland_FoundDeadCid
		mapFlagSet(178, true)

		stopTimer(0)
		MoveToFaceUpAtNPC()
		dialog"[CELES]: Granddad.\nYou have to eat, or else…[CLEAR]W…what's the matter?"
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 1)
		end}
		sleep(2)
		for i=1,2 do _0ac810() end
		sleep(1/2)
		dialog"[CELES]: Cid…"
		playSong(18)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 0)
			objMove(objIndex, 3, 1)
			objAction(objIndex, 34, true)
			sleep(24/15)
			objAction(objIndex, 9, true)
		end}
		sleep(10/4)
		dialog"[CELES]: No…NO!!\nYou promised you'd stay here with me!!"
		sleep(6/4)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 34, true)
			sleep(1/15)
			objSetDir(objIndex, 1)
			sleep(2/15)
			objEnableAnimation(objIndex)
			objSetSpeed(objIndex, 2)
			objMoveDiag(objIndex, 1)
			objMove(objIndex, 1, 1)
			objSetDir(objIndex, 0)
		end}
		objScript{objIndex=49, cb=|objIndex|do
			repeat
				objAction(objIndex, 27, false)
				sleep(1/15)
				objAction(objIndex, 28, false)
				sleep(1/15)
			until false
		end}
		dialog"[CELES]: Granddad, ANSWER ME!\nTell me you're just joking!"
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 33, false)
		end}
		sleep(2)
		setScreenLocked(true)
		objScript{objIndex=49, cb=|objIndex|do
			objAction(objIndex, 11, true)
			objDisableAnimation(objIndex)
			objSetSpeed(objIndex, 0)
			objMoveDiag(objIndex, 2)
		end}
		createObj(20)
		objSetVisible(20, true)
		sortObjects()
		objScript{objIndex=20, cb=|objIndex|do
			objMoveDiag(objIndex, 0)
			objSetVisible(objIndex, false)
		end}
		sleep(26/60)
		createObj(21)
		objSetVisible(21, true)
		sortObjects()
		objScript{objIndex=21, cb=|objIndex|do
			objMoveDiag(objIndex, 0)
			objSetVisible(objIndex, false)
		end}
		objWaitFor(49)
		sleep(1/4)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objEnableAnimation(objIndex)
			objSetSpeed(objIndex, 3)
			objMove(objIndex, 2, 2)
			objMoveDiag(objIndex, 7)
			objMove(objIndex, 2, 2)
		end}
		sleep(1)
		setScreenLocked(false)
		mapFlagSet(880, true)
		mapFlagSet(881, false)
		mapFlagSet(460, true)
		setParentMap{mapIndex=1, dir=3, pos={73, 231}}
		setMap{mapIndex=1, dir=0, pos={0x4b, 0xf0}}
		worldScript{cb=|objIndex|do
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 0)
			objMove(objIndex, 0, 7)
			objMove(objIndex, 0, 0)
			setMap{mapIndex=399, zUpper=true, dir=0, pos={0x0c, 0x19}, useStartEvent=true}
		end}
		return
	end

	if not mapFlagGet(496) then return end	-- localControl

	if mapFlagGet(466)	-- rareItem_yummyFish
	or mapFlagGet(467)	-- rareItem_normalFish
	or mapFlagGet(468)	-- rareItem_rottenFish
	or mapFlagGet(469)	-- rareItem_fish
	then
		if mapFlagGet(466) then		-- rareItem_yummyFish
			mapFlagSet(466, false)	-- rareItem_yummyFish
			eventVars[7] += 32
		end
		if mapFlagGet(467) then		-- rareItem_normalFish
			mapFlagSet(467, false)	-- rareItem_normalFish
			eventVars[7] += 16
		end
		if mapFlagGet(468) then		-- rareItem_rottenFish
			mapFlagSet(468, false)	-- rareItem_rottenFish
			eventVars[7] -= 4
		end
		if mapFlagGet(469) then		-- rareItem_fish
			mapFlagSet(469, false)	-- rareItem_fish
			eventVars[7] -= 16
		end
		dialog"[CELES]: Granddad, here's a fish! Eat up!\nCID: Oh! Yum…\nChomp, munch, chew…"
	end

	-- eventVar[7] = Cid's health
	eventVarCmp(eventVars[7], 256)
	if mapFlagGet(417) then return _0a5713() end

	eventVarCmp(eventVars[7], 230)
	if mapFlagGet(417) then
		--_0a5746
		dialog"CID: My dear,\nI…feel I'm not going to be around much longer…"
		return
	end
	eventVarCmp(eventVars[7], 200)
	if mapFlagGet(417) then
		--_0a574a
		dialog"CID: [CELES], thanks for all you've done for me!"
		return
	end
	eventVarCmp(eventVars[7], 160)
	if mapFlagGet(417) then
		--_0a574e
		dialog"CID: Hackack!!\nI feel a little better!"
		return
	end
	eventVarCmp(eventVars[7], 120)
	if mapFlagGet(417) then
		--_0a5752
		dialog"CID: Cough…wheeze.\nI can't bear this any longer…"
		return
	end
	eventVarCmp(eventVars[7], 90)
	if mapFlagGet(417) then
		--_0a5756
		dialog"CID: I…I'm not long for this cruel new world…"
		return
	end
	eventVarCmp(eventVars[7], 60)
	if mapFlagGet(417) then
		--_0a575a
		dialog"CID: My worst nightmare is to think of you alone here on this wretched island…hack…wheeze!!"
		return
	end

	-- eventVarCmp(x, y); mapFlagGet(416) <-> x == y
	-- eventVarCmp(x, y); mapFlagGet(417) <-> x > y
	-- eventVarCmp(x, y); mapFlagGet(418) <-> x < y
	-- so this is "if eventVars[7] > 30"
	eventVarCmp(eventVars[7], 30)
	if mapFlagGet(417) then
		--_0a575e
		dialog"CID: Cough…hack…ACK!!\nWhile I can still talk, I…wheeze…pant…want to thank you…cough!"
	else
		dialog"CID: Good-bye."
	end
end

map.npc[6]=||do
	dialog("You need to leave! The others are surely waiting for you![CLEAR]Find the stairs next to the stove. Down them lies your road to freedom.\n[TAB 11]Love, Granddad[END]", {hideBG=true})
end

map.npc[3]=||do
	clearOverlay()
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 1)
	end}
	MoveToFaceDownAtNPC()
	if not mapFlagGet(180) then
		createObj(16)
		objSetVisible(16, true)
		objScript{objIndex=16, block=true, cb=|objIndex|do
			changeLayerPriority(3)
			objSetPos(objIndex, 87, 48)
			objMove(objIndex, 3, 1)
			objSetDir(objIndex, 2)
		end}
		sleep(1)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 1)
		end}
		dialog("[CELES]: Granddad.[CLEAR]CID: [CELES]…\nYou must leave this place.\nYou have to find your friends![CLEAR][CELES]: I know…\nBut I'll bring 'em all back to meet you![CLEAR]CID: That [LOCKE] fellow, too, no doubt…", {bottomOfScreen=true})
		sleep(1)
		playSong(52)
		objScript{objIndex=49, block=true, cb=|objIndex|do
			objAction(objIndex, 33, false)
			sleep(2/15)
			objSetDir(objIndex, 0)
			sleep(10/15)
			objMove(objIndex, 2, 1)
		end}
		mapFlagSet(460, true)
		sleep(1/2)
	end
	objSetSolid(49, false)
	objSetSolid(19, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 22, false)
		sleep(5/15)
		objSetDir(objIndex, 2)
		objDisableAnimation(objIndex)
		objSetSpeed(objIndex, 0)
	end}
	for i=1,2 do
		objScript{objIndex=49, cb=|objIndex|do
			objMove(objIndex, 0, 1)
		end}
		objScript{objIndex=19, block=true, cb=|objIndex|do
			objMove(objIndex, 0, 1)
		end}
		sleep(1/4)
	end
	setMap{mapIndex=400, zUpper=true, dir=0, pos={0x06, 0x07}, noFadeIn=true, useStartEvent=true}
	createObj(16)
	objSetVisible(16, true)
	objSetSolid(49, false)
	objSetSolid(16, false)
	if not mapFlagGet(180) then
		createObj(17)
		objSetVisible(17, true)
		objScript{objIndex=49, cb=|objIndex|do
			repeat
				objAction(objIndex, 27, false)
				sleep(1/15)
				objAction(objIndex, 28, false)
				sleep(1/15)
			until false
		end}
		fadeIn(8)
		sleep(16/4)
		if not mapFlagGet(295) then goto _0a5679_2 end
	end
	--_0a5679
	fadeIn(8)
	sleep(24/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objAction(objIndex, 33, false)
	end}
	sleep(12/4)
	dialog("[CELES]: I'll make you proud of me.Granddad…", {hideBG=true})
::_0a5679_2::
	sleep(10/4)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objEnableAnimation(objIndex)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objMoveDiag(objIndex, 1)
		objSetDir(objIndex, 3)
		sleep(6/15)
		objSetSpeed(objIndex, 0)
		objAction(objIndex, 9, false)
		objDisableAnimation(objIndex)
	end}
	for i=1,4 do
		objScript{objIndex=49, cb=|objIndex|do
			objMove(objIndex, 1, 1)
		end}
		objScript{objIndex=16, block=true, cb=|objIndex|do
			objMove(objIndex, 1, 1)
		end}
		sleep(1/4)
	end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 2)
		objEnableAnimation(objIndex)
		objMove(objIndex, 3, 1)
		objSetDir(objIndex, 2)
	end}
	sleep(8/60)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objJump(objIndex)
		objMove(objIndex, 2, 1)
		changeLayerPriority(0)
	end}
	objSetVehicle(6, 3, true)
	objSetVisible(16, false)
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetSpeed(objIndex, 0)
		objMoveDiag(objIndex, 1)
		objSetSpeed(objIndex, 1)
		objMoveDiag(objIndex, 7)
		objMoveDiag(objIndex, 7)
		objMove(objIndex, 2, 3)
	end}
	objSetSolid(49, true)
	objSetVehicle(6, 0, false)
	setMap{mapIndex=1, dir=1, pos={0x4b, 0xf5}, vehicle=1}
	vehicleScript{cb=|objIndex|do
		objSetVisible(objIndex, false)
		miniMapVisible = true
		vehicleMove(32, 48)
		unknown_c0(32)
		changeCameraDir(0)
		changeMoveDir(290)
		airshipMoveFwd(180)
		sleep(240/60)
		changeMoveDir(300)
		sleep(192/60)
		vehicleMove(64, 48)
	end}
	setMap{mapIndex=3, zUpper=true, dir=0, pos={0x08, 0x08}, noFadeIn=true}
	fadeOutSong(64)
	waitForSPC(3)
	mapFlagSet(460, false)
	_0ac7f1()
	mapFlagSet(877, false)
	mapFlagSet(871, false)
	mapFlagSet(883, false)
	mapFlagSet(884, true)
	mapFlagSet(889, false)
	mapFlagSet(890, true)
	mapFlagSet(896, false)
	mapFlagSet(897, false)
	mapFlagSet(898, true)
	mapFlagSet(919, true)
	mapFlagSet(630, true)
	mapFlagSet(695, true)
	setMap{mapIndex=1, dir=0, pos={0x92, 0xd4}, async=true}
	worldScript{cb=|objIndex|do
		objSetVisible(objIndex, true)
		miniMapVisible = false
		objAction(objIndex, 40, false)
		endScript()
	end}
end

map.start=||do
	changeMapPalette(15, 11)
	if mapFlagGet(438) or mapFlagGet(179) or mapFlagGet(180) then return end
	eventVarCmp(eventVars[7], 30)
	if not mapFlagGet(417) then
		mapFlagSet(180, true)
		return
	end
	objScript{objIndex=16, cb=|objIndex|do
		changeLayerPriority(0)
		objSetPos(objIndex, 97, 38)
		objMove(objIndex, 1, 2)
		objDisableAnimation(objIndex)
		objSetDir(objIndex, 3)
		sleep(1/15)
		changeLayerPriority(2)
		objMove(objIndex, 1, 1)
		objSetDir(objIndex, 2)
		objEnableAnimation(objIndex)
		mapFlagSet(496, true)	-- localControl
	end}
end

return map
