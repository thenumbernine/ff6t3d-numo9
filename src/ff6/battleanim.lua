local battleAnimEnv = require 'ff6.battleanim-env'

-- hidden ... or should I just write all globals back to battleAnimEnv?
local env = setmetatable({}, {__index=battleAnimEnv})
setfenv(1, env)

local BattleAnimEffect = {}

-- equivalent of ../../../other/everything8215-ff6/src/btlgfx/attack_anim_script.asm

-- 🔴W Wind 1
BattleAnimEffect[233]=||do
-- 🔴W Wind 1
	setSpeedAndAlign(0, 32)
	playSoundDefault()
	setFixedDrawOrder(1)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	setScrollHDMA(0, 0x08)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	moveToAttacker_85()
	move(ctx().ent, 6, 32)
	move(ctx().ent, 6, 32)
	setTargetPos(100, 96)
	setVecFromAttackerToTarget()
	setVectorOffset(0)
	initTornado()
	moveTornadoToThreadPos()
	move(ctx().ent, 7, 32)
	move(ctx().ent, 7, 32)
	move(ctx().ent, 7, 32)
	move(ctx().ent, 7, 32)
	for i=1,17 do
		move(ctx().ent, 0, 2)
		tornadoUpdate(258)
		rotatePalette(12567)
		changeSprite2PaletteSub{func='sub', intensity=0x02, red=true, green=true, blue=true}
		updateObjSpriteTilePriorityForTornado()
		showFrame(0)
		moveThreadToVectorPosition()
	end
	waitForScanline(160)
	setBlend(258, 16)
	for i=1,45 do
		move(ctx().ent, 0, 2)
		tornadoUpdate(258)
		rotatePalette(12567)
		changeSprite2PaletteSub{func='sub', intensity=0x02, red=true, green=true, blue=true}
		changeSprite3PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		updateObjSpriteTilePriorityForTornado()
		showFrame(0)
		moveThreadToVectorPosition()
	end
	repeat
		moveTornadoToThreadPos()
		tornadoUpdate(258)
		rotatePalette(12567)
		updateObjSpriteTilePriorityForTornado()
		showFrame(0)
	until moveAlongVecUntil(1)
	for i=1,97 do
		tornadoUpdate(258)
		rotatePalette(12567)
		updateObjSpriteTilePriorityForTornado()
		showFrame(0)
	end
	waitForScanline(160)
	setBlend(258, 18)
	for i=1,20 do
		tornadoUpdate(258)
		rotatePalette(12567)
		changeSprite2PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		updateObjSpriteTilePriorityForTornado()
		showFrame(0)
	end
	setScrollHDMA(0, 0x03)
	initTornado()
	endScript()
end
-- Goner 1
BattleAnimEffect[418]=||do
-- Goner 1
	setSpeedAndAlign(0, 32)
	playSound(0x8f) panCenter()
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,32 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=false, green=true, blue=true}
		showFrame(31)
	end
	for i=1,32 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=false, green=false, blue=true}
		showFrame(31)
	end
	for i=1,32 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=false, blue=false}
		showFrame(31)
	end
	playSound(0x74) panCenter()
	for i=1,32 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=false, blue=false}
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=false, green=false, blue=true}
		showFrame(31)
	end
	waitForScanline(160)
	changeMonsterPaletteSubAbs{intensity=0x00, red=false, green=true, blue=true}
	for i=1,32 do
		changeMonsterPaletteSub{func='add', intensity=0x01, red=false, green=true, blue=true}
		move(ctx().attacker, 4, 0x02)
		showFrame(15)
		move(ctx().attacker, 3, 0x02)
		showFrame(15)
		move(ctx().attacker, 4, 0x02)
		showFrame(15)
		move(ctx().attacker, 3, 0x02)
		showFrame(15)
		move(ctx().attacker, 4, 0x02)
		showFrame(15)
		move(ctx().attacker, 3, 0x02)
		showFrame(15)
	end
	setKefkaHeadShakeEnabled(0)
	setAllObjsSpriteData(32)
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(1)
	setCharColorPalUpdates(true)
	playSound(0x00) panCenter()
	waitForScanline(160)
	changeBackgroundPaletteSub{func='add', intensity=0x0f, red=true, green=false, blue=false}
	changeMonsterPaletteSub{func='add', intensity=0x0f, red=true, green=false, blue=false}
	changeSprite2PaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeSprite3PaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeMonsterPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeCharPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	setScrollHDMA(0, 0x00)
	for i=1,16 do
		changeSprite2PaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		changeSprite3PaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		bg1ScrollGoner()
		showFrame(0)
		setThreadVisible(1, false) -- 160
	end
	for i=1,48 do
		bg1ScrollGoner()
		showFrame(0)
	end
	set_BG34_window_mask(0xcc)
	set_BG12_mask_register(60)
	circleSeProps(0, 200, 80, 16639, 255, 0)
	for i=1,4 do
		circleMoveAndResize(0, 0, -4)
		bg1ScrollGoner()
		circleUpdate()
		showFrame(0)
	end
	setCircleShape(0x06)
	for i=1,4 do
		circleMoveAndResize(0, 0, -4)
		bg1ScrollGoner()
		circleUpdate()
		showFrame(0)
	end
	setWindow2Size(72)
	bg1ScrollGoner()
	showFrame(0)
	setWindow2Size(74)
	bg1ScrollGoner()
	showFrame(0)
	setWindow2Size(76)
	bg1ScrollGoner()
	showFrame(0)
	setWindow2Size(72)
	bg1ScrollGoner()
	showFrame(0)
	setWindow2Size(64)
	bg1ScrollGoner()
	showFrame(0)
	setWindow2Size(56)
	bg1ScrollGoner()
	showFrame(0)
	setWindow2Size(48)
	bg1ScrollGoner()
	showFrame(0)
	setWindow2Size(40)
	bg1ScrollGoner()
	showFrame(0)
	setWindow2Size(32)
	bg1ScrollGoner()
	showFrame(0)
	setWindow2Size(24)
	bg1ScrollGoner()
	showFrame(0)
	setWindow2Size(16)
	bg1ScrollGoner()
	showFrame(0)
	setWindow2Size(8)
	bg1ScrollGoner()
	showFrame(0)
	setWindow2Size(0)
	for i=1,65 do
		bg1ScrollGoner()
		showFrame(0)
	end
	setThreadVisible(1, true) -- 128
	for i=1,16 do
		showFrame(15)
		changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		showFrame(15)
		changeMonsterPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		showFrame(15)
		changeCharPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
	end
	waitForScanline(160)
	setScrollHDMA(0, 0x03)
	setCharColorPalUpdates(false)
	playSound(0xff)
	endScript()
end
-- Goner 2
BattleAnimEffect[419]=||do
-- Goner 2
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(3)
	for i=1,32 do
		showFrame(9)
		showFrame(9)
		showFrame(9)
		showFrame(9)
		showFrame(9)
		showFrame(9)
		showFrame(9)
		showFrame(9)
		showFrame(9)
		showFrame(9)
	end
	setAnimSpeed(4)
	for k=0,5+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for k=0,5+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for k=0,5+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	setAnimSpeed(2)
	for i=1,13 do
		showFrame(9)
	end
	waitForScanline(160)
	setScrollHDMA(2, 0x07)
	initScrollWave(33, 72)
	for i=1,33 do
		updateScrollWave(65)
		showFrame(9)
	end
	for i=1,32 do
		move(ctx().ent, 4, 8)
		updateScrollWave(65)
		changeSprite2PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		changeSprite3PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(9)
	end
	waitForScanline(160)
	setScrollHDMA(2, 0x05)
	clear_BG3_HDMA_scrolldata()
	endScript()
end
-- MONSTER_STEAL 1
BattleAnimEffect[648]=||do
-- MONSTER_STEAL 1
	setSpeedAndAlign(0, 32)
	moveToAttacker_85()
	initMonsterJumpPos()
	showFrame(15)
	calcVelJump()
	showFrame(15)
	moveVecMonsterFwd(12, 3)
	showFrame(15)
	moveVecMonsterBack(8, 3)
	endScript()
end
-- BabaBreath 0
BattleAnimEffect[647]=||do
-- BabaBreath 0
	setSpeedAndAlign(0, 32)
	for i=1,32 do
		showFrame(31)
	end
	for i=1,32 do
		move(ctx().target, 3, 0x02)
		showFrame(31)
		move(ctx().target, 4, 0x02)
		showFrame(31)
	end
	if attackHit() then
		--_1001ed
		for i=1,22 do
			move(ctx().target, 3, 0x08)
			showFrame(31)
		end
		targetSetVisible(false)
	end
end
-- CONTROL 1
BattleAnimEffect[646]=||do
-- CONTROL 1
	setSpeedAndAlign(0, 32)
	_107067()
	setAttackerSprite(7, 7)
	if attackHit() then
		playSound(0xfc)
		setAnimSpeed(5)
		for i=1,8 do
			setMonsterFlip(1)
			showFrame(15)
			setMonsterFlip(1)
			showFrame(15)
		end
		setAttackerSprite(0, 0)
	else
		for i=1,32 do
			showFrame(15)
		end
		setAttackerSprite(0, 0)
	end
end
BattleAnimEffect[645]=||do
	setSpeedAndAlign(0, 32)
	_107019()
	setAttackerSprite(7, 7)
	for i=1,65 do
		showFrame(31)
	end
	setAttackerSprite(0, 0)
	_107040()
	endScript()
end
-- KEFKA_DEATH 1
BattleAnimEffect[644]=||do
-- KEFKA_DEATH 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	spc(0x81, 0xe0, 0x00)
	for i=1,129 do
		showFrame(15)
	end
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	playSound(0xe3)
	for i=1,8 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
		showFrame(15)
	end
	for i=1,65 do
		showFrame(15)
	end
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	playSound(0xe3)
	for i=1,8 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
		showFrame(15)
	end
	for i=1,65 do
		showFrame(15)
	end
	playSound(0xa5)
	setKefkaHeadShakeEnabled(0)
	changeBackgroundPaletteSubAbs{intensity=0x00, red=false, green=true, blue=true}
	for i=1,16 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(15)
		showFrame(15)
		showFrame(15)
		showFrame(15)
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=false, green=true, blue=true}
		showFrame(15)
		showFrame(15)
		showFrame(15)
		showFrame(15)
	end
	endScript()
end
-- MONSTER_GLOW_SHORT 1
BattleAnimEffect[643]=||do
-- MONSTER_GLOW_SHORT 1
	setSpeedAndAlign(0, 32)
	setThreadVisible(1, false) -- 160
	moveThreadToThisThreadPos(1)
	changeSprite2PaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,15 do
		showFrame(15)
		changeSprite2PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
	end
	for i=1,5 do
		showFrame(15)
		changeSprite2PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=false}
	end
	for i=1,17 do
		showFrame(15)
	end
	for i=1,5 do
		showFrame(15)
		changeSprite2PaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=false}
	end
	for i=1,15 do
		showFrame(15)
		changeSprite2PaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
	end
	endScript()
end
-- MONSTER_GLOW_LONG 1
BattleAnimEffect[642]=||do
-- MONSTER_GLOW_LONG 1
	setSpeedAndAlign(0, 32)
	setThreadVisible(1, false) -- 160
	moveThreadToThisThreadPos(1)
	changeMonsterPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,11 do
		showFrame(15)
		changeMonsterPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
	end
	for i=1,5 do
		showFrame(15)
		changeMonsterPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=false}
	end
	for i=1,5 do
		rotatePalette(33235)
		showFrame(15)
		showFrame(15)
		showFrame(15)
		showFrame(15)
		showFrame(15)
		showFrame(15)
	end
	for i=1,9 do
		rotatePalette(33235)
		showFrame(15)
		showFrame(15)
		showFrame(15)
		showFrame(15)
	end
	for i=1,16 do
		rotatePalette(33235)
		showFrame(15)
		showFrame(15)
	end
	for i=1,33 do
		rotatePalette(33235)
		showFrame(15)
	end
	for i=1,16 do
		rotatePalette(33235)
		showFrame(15)
		showFrame(15)
	end
	for i=1,9 do
		rotatePalette(33235)
		showFrame(15)
		showFrame(15)
		showFrame(15)
		showFrame(15)
		showFrame(15)
	end
	for i=1,5 do
		rotatePalette(33235)
		showFrame(15)
		showFrame(15)
		showFrame(15)
		showFrame(15)
		showFrame(15)
		showFrame(15)
	end
	for i=1,5 do
		showFrame(15)
		changeMonsterPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=false}
	end
	for i=1,11 do
		showFrame(15)
		changeMonsterPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
	end
	endScript()
end
-- KEFKA_HEAD 1
BattleAnimEffect[641]=||do
-- KEFKA_HEAD 1
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(1)
	setAllObjsSpriteData(32)
	move(ctx().ent, 3, 17)
	move(ctx().ent, 1, 17)
	move(ctx().ent, 1, 21)
	changeSprite2PaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	for i=1,32 do
		changeSprite2PaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	setKefkaHeadShakeEnabled(1)
	for i=1,65 do
		showFrame(0)
	end
	waitForScanline(160)
	setBlend(258, 18)
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	endScript()
end
-- KEFKA_ENTRY 0
BattleAnimEffect[640]=||do
-- KEFKA_ENTRY 0
	setSpeedAndAlign(0, 32)
	setThreadFacingDirToMatchAttacker()
	setFixedDrawOrder(1)
	for i=1,5 do
		move(ctx().target, 6, 0x20)
	end
	validateMonsterEntry(1)
	for i=1,160 do
		move(ctx().target, 1, 0x01)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		showFrame(31)
	end
	for i=1,65 do
		showFrame(31)
	end
	spc(0x10, 0x50, 0xff)
	endScript()
end
-- Flash 1
BattleAnimEffect[639]=||do
-- Flash 1
	setSpeedAndAlign(16, 32)
	playSoundDefault()
	showFrame(0)
	showFrame(1)
	showFrame(2)
	for i=1,19 do
		showFrame(3)
	end
	endScript()
end
-- CHARDARNOOK_ENTRY 0
BattleAnimEffect[576]=||do
-- CHARDARNOOK_ENTRY 0
	setSpeedAndAlign(0, 32)
	chadarnookSavePos()
	showFrame(31)
	validateMonsterEntry(1)
	endScript()
end
-- CHARDARNOOK_EXIT 1
BattleAnimEffect[577]=||do
-- CHARDARNOOK_EXIT 1
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(1)
	setFixedDrawOrder(1)
	setThreadVisible(1, false) -- 160
	waitForScanline(160)
	setAllObjsSpriteData(32)
	chadarnookExit(0x84)
	changeMonsterPaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	chadarnookExit(0x85)
	showFrame(1)
	showFrame(15)
	showFrame(15)
	showFrame(15)
	chadarnookExit(0x85)
	showFrame(0)
	waitForScanline(160)
	setBlend(258, 18)
	for i=1,32 do
		changeMonsterPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(15)
		showFrame(15)
		showFrame(15)
		chadarnookExit(0x85)
		showFrame(2)
		showFrame(15)
		showFrame(15)
		showFrame(15)
		chadarnookExit(0x85)
		showFrame(0)
	end
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(15)
		showFrame(15)
		showFrame(15)
		chadarnookExit(0x85)
		showFrame(2)
		showFrame(15)
		showFrame(15)
		showFrame(15)
		chadarnookExit(0x85)
		showFrame(0)
	end
	waitForScanline(160)
	setMainScreenDesignation(18)
	targetSetVisible(true)
	endScript()
end
-- 🔴Ultima 0, 🔴Quake 0, 🔴W Wind 0, 🔵Shell 0, 🔵Vanish 0, 🔵Warp 0, Fader 0, Fire Skean 0, Bolt Edge 0, Spiraler 0, Rage 0, Sand Storm 0, Antlion 0, Snare 0, Bio Blast 0, Condemned 0, CleanSweep 0, Aqua Rake 0, Revenge 0, ForceField 0, Sour Mouth 0, Pep Up 0, GrandTrain 0, Clear 0, ChokeSmoke 0, Acid Rain 0, Megazerk 0, Slimer 0, Absolute 0 0, Flash Rain 0, Mind Blast 0, Train 0, Bomblet 0, Zinger 0, Goner 0, Scar Beam 0, Lifeshaver 0, Back Blade 0, ShadowFang 0, RoyalShock 0, SabreSoul 0, Red Card 0, X-Meteo 0, Lagomorph 0, POSSESS 0, JUMP_MONSTER_DOWN 0, JUMP_MONSTER_MISS 0, THROW_FIRE_SKEAN 0, THROW_BOLT_EDGE 0, THROW_INVIZ_EDGE 0, THROW_UNUSED 0, WARP_STONE 0
BattleAnimEffect[638]=||do
-- 🔴Ultima 0, 🔴Quake 0, 🔴W Wind 0, 🔵Shell 0, 🔵Vanish 0, 🔵Warp 0, Fader 0, Fire Skean 0, Bolt Edge 0, Spiraler 0, Rage 0, Sand Storm 0, Antlion 0, Snare 0, Bio Blast 0, Condemned 0, CleanSweep 0, Aqua Rake 0, Revenge 0, ForceField 0, Sour Mouth 0, Pep Up 0, GrandTrain 0, Clear 0, ChokeSmoke 0, Acid Rain 0, Megazerk 0, Slimer 0, Absolute 0 0, Flash Rain 0, Mind Blast 0, Train 0, Bomblet 0, Zinger 0, Goner 0, Scar Beam 0, Lifeshaver 0, Back Blade 0, ShadowFang 0, RoyalShock 0, SabreSoul 0, Red Card 0, X-Meteo 0, Lagomorph 0, POSSESS 0, JUMP_MONSTER_DOWN 0, JUMP_MONSTER_MISS 0, THROW_FIRE_SKEAN 0, THROW_BOLT_EDGE 0, THROW_INVIZ_EDGE 0, THROW_UNUSED 0, WARP_STONE 0
	setSpeedAndAlign(0, 32)
	endScript()
end
-- Atom Edge 1, True Edge 1
BattleAnimEffect[287]=||do
-- Atom Edge 1, True Edge 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	setThreadVisible(1, false) -- 160
	moveThreadToThisThreadPos(1)
	_105516()
	setThreadVisible(1, false) -- 160
	for i=1,32 do
		showFrame(15)
	end
	playSoundDefault()
	if isLeft() then
		set_MODE7_register(false, false)
		for i=1,5 do
			move(ctx().ent, 4, 32)
		end
	else
		set_MODE7_register(false, true)
		for i=1,5 do
			move(ctx().ent, 3, 32)
		end
	end
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	initBlueGradient(15)
	waitForScanline(160)
	setBlend(8736, 0)
	for i=1,15 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		updateBlueGradient(255)
		showFrame(15)
	end
	for i=1,17 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		updateBlueGradient(0)
		showFrame(15)
	end
	move(ctx().ent, 6, 5)
	updateBlueGradient(0)
	showFrame(15)
	shrinkBG1AndMove(0,0, 96,0)
	waitForScanline(160)
	setMainScreenDesignation(17)
	setScreenMode(0x07)
	setAllObjsSpriteData(48)
	waitForScanline(160)
	for i=1,16 do
		shrinkBG1AndMove(-8,-8, 0,0)
		updateBlueGradient(0)
		showFrame(15)
	end
	setAllObjsSpriteData(0)
	for i=1,16 do
		shrinkBG1AndMove(-8,-8, 0,0)
		updateBlueGradient(0)
		showFrame(15)
	end
	setAllObjsSpriteData(48)
	updateBlueGradient(0)
	showFrame(15)
	waitForScanline(160)
	setMainScreenDesignation(22)
	setScreenMode(0x01)
	setThreadVisible(1, true) -- 128
	updateBlueGradient(0)
	showFrame(15)
	setBGScreenPos(129)
	updateBlueGradient(0)
	showFrame(15)
	setBGScreenPos(130)
	updateBlueGradient(0)
	showFrame(15)
	setBGScreenPos(131)
	updateBlueGradient(0)
	showFrame(15)
	setThreadVisible(1, false) -- 160
	for i=1,17 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		updateBlueGradient(0)
		showFrame(15)
	end
	for i=1,15 do
		updateBlueGradient(1)
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(15)
	end
	clearFixedColorValueHDMAData()
	_105549()
	_102ca0()
end
-- MOVE_FORWARD_64 0
BattleAnimEffect[636]=||do
-- MOVE_FORWARD_64 0
	setSpeedAndAlign(0, 32)
	move(ctx().target, 3, 0x20)
	move(ctx().target, 3, 0x20)
	showFrame(31)
	endScript()
end
-- MOVE_BACK_64 0
BattleAnimEffect[637]=||do
-- MOVE_BACK_64 0
	setSpeedAndAlign(0, 32)
	move(ctx().target, 4, 0x20)
	move(ctx().target, 4, 0x20)
	showFrame(31)
	endScript()
end
-- BOSS_DEATH 1
BattleAnimEffect[635]=||do
-- BOSS_DEATH 1
	setSpeedAndAlign(0, 32)
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	playSound(0xe3)
	for i=1,8 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
		showFrame(15)
	end
	for i=1,65 do
		showFrame(15)
	end
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeMonsterPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	playSound(0xe3)
	waitForScanline(160)
	setBlend(514, 16)
	setAllObjsSpriteData(0)
	setAllCharsSpritePriority(3)
	for i=1,8 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
		changeMonsterPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(15)
	end
	for i=1,24 do
		changeMonsterPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(15)
	end
	changeMonsterPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,32 do
		showFrame(15)
	end
	playSound(0xf6)
	for i=1,16 do
		enemyMoveX(1)
		showFrame(15)
		enemyMoveX(-1)
		showFrame(15)
	end
	setAnimSpeed(3)
	for i=1,16 do
		bossDeathSetPal(33, 16, 0)
		enemyMoveX(1)
		showFrame(15)
		enemyMoveX(-1)
		showFrame(15)
		bossDeathSetPal(33, 16, 0)
		bossDeathSetPal(65, 16, 0)
		enemyMoveX(1)
		showFrame(15)
		enemyMoveX(-1)
		showFrame(15)
	end
	for i=1,16 do
		bossDeathSetPal(65, 16, 0)
		enemyMoveX(2)
		showFrame(15)
		enemyMoveX(-2)
		showFrame(15)
		bossDeathSetPal(129, 16, 0)
		enemyMoveX(2)
		showFrame(15)
		enemyMoveX(-2)
		showFrame(15)
	end
	for i=1,8 do
		bossDeathSetPal(129, 16, 0)
		enemyMoveX(3)
		showFrame(15)
		enemyMoveX(-3)
		showFrame(15)
		bossDeathSetPal(129, 16, 0)
		enemyMoveX(3)
		showFrame(15)
		enemyMoveX(-3)
		showFrame(15)
	end
	hideAllMonsters()
	showFrame(15)
	playSound(0xff)
	endScript()
end
BattleAnimEffect[634]=||do
	setSpeedAndAlign(0, 32)
	playSoundDefault()
	for k=0,6+1 do ctx().frameIndexOffset=k
		showFrame(0)
		showFrame(0)
	end
	for i=1,65 do
		showFrame(8)
	end
	endScript()
end
BattleAnimEffect[631]=||do
	setSpeedAndAlign(0, 0)
	for i=1,5 do
		move(ctx().ent, 6, 32)
	end
	playSoundDefault()
	for i=1,20 do
		move(ctx().ent, 1, 8)
		showFrame(0)
	end
	setTargetSprite(22, 22)
	for i=1,16 do
		move(ctx().ent, 4, 3)
		showFrame(0)
		move(ctx().ent, 3, 3)
		showFrame(0)
	end
	setTargetSprite(0, 0)
	endScript()
end
BattleAnimEffect[630]=||do
	setSpeedAndAlign(0, 32)
	playSoundDefault()
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	repeat
		showFrame(0)
	until moveAlongVecUntil(8)
	resetFrameOffset()
	_10072f()
	endScript()
end
BattleAnimEffect[629]=||do
	setSpeedAndAlign(32, 32)
	playSoundDefault()
	for k=0,2+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for i=1,8 do
		showFrame(3)
	end
	showFrame(2)
	showFrame(1)
	showFrame(0)
	endScript()
end
BattleAnimEffect[628]=||do
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	playSoundDefault()
	moveToAttacker_85()
	showFrame(0)
	showFrame(0)
	showFrame(0)
	showFrame(1)
	showFrame(1)
	showFrame(1)
	setVecFromAttackerToTarget()
	repeat
		waitAndIncFrame(1, 3)
		showFrame(2)
	until moveAlongVecUntil(8)
	resetFrameOffset()
	_10072f()
	endScript()
end
BattleAnimEffect[627]=||do
	setSpeedAndAlign(48, 32)
	setFixedDrawOrder(1)
	playSoundDefault()
	move(ctx().ent, 5, 16)
	setTargetSprite(22, 22)
	moveRandomly(31, 31)
	for k=0,8+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	moveRandomly(31, 31)
	for k=0,8+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	setTargetSprite(0, 0)
	endScript()
end
BattleAnimEffect[626]=||do
	setSpeedAndAlign(0, 0)
	setFixedDrawOrder(1)
	move(ctx().ent, 4, 32)
	move(ctx().ent, 4, 32)
	move(ctx().ent, 4, 32)
	playSoundDefault()
	for i=1,18 do
		move(ctx().ent, 3, 4)
		waitAndIncFrame(1, 3)
		showFrame(0)
	end
	setTargetSprite(22, 22)
	move(ctx().ent, 3, 4)
	move(ctx().ent, 6, 5)
	waitAndIncFrame(1, 3)
	showFrame(0)
	move(ctx().ent, 3, 4)
	move(ctx().ent, 6, 4)
	waitAndIncFrame(1, 3)
	showFrame(0)
	move(ctx().ent, 3, 4)
	move(ctx().ent, 6, 3)
	waitAndIncFrame(1, 3)
	showFrame(0)
	move(ctx().ent, 3, 4)
	move(ctx().ent, 6, 2)
	waitAndIncFrame(1, 3)
	showFrame(0)
	move(ctx().ent, 3, 4)
	move(ctx().ent, 1, 2)
	waitAndIncFrame(1, 3)
	showFrame(0)
	move(ctx().ent, 3, 4)
	move(ctx().ent, 1, 2)
	waitAndIncFrame(1, 3)
	showFrame(0)
	move(ctx().ent, 3, 4)
	move(ctx().ent, 1, 2)
	waitAndIncFrame(1, 3)
	showFrame(0)
	move(ctx().ent, 3, 4)
	move(ctx().ent, 1, 3)
	waitAndIncFrame(1, 3)
	showFrame(0)
	move(ctx().ent, 3, 4)
	move(ctx().ent, 1, 4)
	waitAndIncFrame(1, 3)
	showFrame(0)
	move(ctx().ent, 3, 4)
	move(ctx().ent, 1, 5)
	waitAndIncFrame(1, 3)
	showFrame(0)
	setTargetSprite(0, 0)
	for i=1,27 do
		move(ctx().ent, 3, 4)
		waitAndIncFrame(1, 3)
		showFrame(0)
	end
	endScript()
end
BattleAnimEffect[625]=||do
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	playSoundDefault()
	repeat
		updateVecWave()
		waitAndIncFrame(4, 2)
		showFrame(0)
	until moveAlongVecUntil(2)
	resetFrameOffset()
	updateVecWave()
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	_10072f()
	endScript()
end
BattleAnimEffect[624]=||do
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	playSoundDefault()
	repeat
		updateVecWave()
		waitAndIncFrame(4, 2)
		showFrame(0)
	until moveAlongVecUntil(2)
	resetFrameOffset()
	updateVecWave()
	_10072f()
	endScript()
end
BattleAnimEffect[623]=||do
	setSpeedAndAlign(32, 32)
	playSoundDefault()
	move(ctx().ent, 5, 8)
	for i=1,4 do
		moveRandomly(15, 15)
		showFrame(0)
		showFrame(1)
		showFrame(2)
		showFrame(3)
		showFrame(4)
		setTargetSprite(22, 22)
	end
	_10072f()
	playSound(0xff)
	endScript()
end
BattleAnimEffect[622]=||do
	setSpeedAndAlign(32, 32)
	playSoundDefault()
	setTargetSprite(22, 22)
	move(ctx().ent, 3, 5)
	for k=0,10+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	_10072f()
	endScript()
end
BattleAnimEffect[621]=||do
	setSpeedAndAlign(32, 32)
	playSoundDefault()
	setTargetSprite(22, 22)
	move(ctx().ent, 3, 5)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	_10072f()
	endScript()
end
BattleAnimEffect[620]=||do
	setSpeedAndAlign(48, 32)
	playSoundDefault()
	setTargetSprite(22, 22)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	_10072f()
	endScript()
end
BattleAnimEffect[619]=||do
	setSpeedAndAlign(64, 0)
	playSoundDefault()
	move(ctx().ent, 1, 1)
	showFrame(10)
	showFrame(9)
	showFrame(8)
	showFrame(7)
	showFrame(6)
	showFrame(5)
	move(ctx().ent, 3, 8)
	showFrame(4)
	showFrame(3)
	showFrame(2)
	showFrame(1)
	showFrame(0)
	showFrame(0)
	showFrame(0)
	showFrame(0)
	showFrame(0)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	move(ctx().ent, 4, 8)
	showFrame(5)
	showFrame(6)
	showFrame(7)
	showFrame(8)
	showFrame(9)
	showFrame(10)
	_10072f()
	endScript()
end
BattleAnimEffect[618]=||do
	setSpeedAndAlign(0, 32)
	playSoundDefault()
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	repeat
		showFrame(0)
	until moveAlongVecInArcUntil(8)
	setTargetSprite(22, 22)
	move(ctx().target, 3, 0x08)
	repeat
		showFrame(0)
	until moveAlongVecInArcUntil(8)
	for i=1,5 do
		move(ctx().target, 3, 0x01)
		move(ctx().ent, 3, 1)
		showFrame(15)
		move(ctx().target, 4, 0x01)
		move(ctx().ent, 4, 1)
		showFrame(15)
	end
	move(ctx().target, 4, 0x08)
	setTargetSprite(0, 0)
	endScript()
end
BattleAnimEffect[617]=||do
	setSpeedAndAlign(0, 0)
	setTargetSprite(22, 22)
	move(ctx().ent, 1, 5)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	playSoundDefault()
	for i=1,16 do
		rotatePalette(12823)
		showFrame(0)
		changeSprite2PaletteSub{func='sub', intensity=0x02, red=true, green=true, blue=true}
	end
	for i=1,49 do
		rotatePalette(12823)
		showFrame(0)
	end
	setTargetSprite(0, 0)
	for i=1,16 do
		rotatePalette(12823)
		showFrame(0)
		changeSprite2PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
	end
	endScript()
end
BattleAnimEffect[616]=||do
	setSpeedAndAlign(32, 0)
	playSoundDefault()
	for k=0,4+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	_10072f()
	endScript()
end
BattleAnimEffect[614]=BattleAnimEffect[615]:=||do
	setSpeedAndAlign(0, 32)
	playSoundDefault()
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	repeat
		waitAndIncFrame(2, 4)
		showFrame(0)
	until moveAlongVecUntil(8)
	resetFrameOffset()
	_10072f()
	endScript()
end
_10072f=||do
	setAnimSpeed(2)
	setTargetSprite(22, 22)
	for i=1,4 do
		move(ctx().target, 3, 0x01)
		showFrame(15)
		move(ctx().target, 4, 0x01)
		showFrame(15)
	end
	setTargetSprite(0, 0)
end
BattleAnimEffect[613]=||do
	setSpeedAndAlign(64, 64)
	move(ctx().ent, 6, 12)
	move(ctx().ent, 4, 12)
	playSoundDefault()
	setTargetSprite(22, 22)
	showFrame(0)
	move(ctx().ent, 3, 8)
	for i=1,4 do
		showFrame(1)
	end
	setTargetSprite(0, 0)
	endScript()
end
BattleAnimEffect[612]=||do
	setSpeedAndAlign(32, 32)
	inkHitVirite()
	move(ctx().ent, 4, 16)
	setTargetSprite(22, 22)
	playSoundDefault()
	for k=0,4+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	setTargetSprite(0, 0)
	endScript()
end
BattleAnimEffect[611]=||do
	setSpeedAndAlign(0, 32)
	playSoundDefault()
	move(ctx().ent, 4, 32)
	move(ctx().ent, 4, 32)
	move(ctx().ent, 4, 32)
	for i=1,12 do
		move(ctx().ent, 3, 8)
		showFrame(0)
	end
	setTargetSprite(22, 22)
	move(ctx().ent, 6, 8)
	move(ctx().ent, 4, 32)
	move(ctx().ent, 4, 32)
	for i=1,4 do
		move(ctx().ent, 3, 8)
		move(ctx().target, 3, 0x01)
		showFrame(0)
		move(ctx().ent, 3, 8)
		move(ctx().target, 4, 0x01)
		showFrame(0)
	end
	move(ctx().ent, 1, 16)
	move(ctx().ent, 4, 32)
	move(ctx().ent, 4, 32)
	for i=1,4 do
		move(ctx().ent, 3, 8)
		move(ctx().target, 3, 0x01)
		showFrame(0)
		move(ctx().ent, 3, 8)
		move(ctx().target, 4, 0x01)
		showFrame(0)
	end
	setTargetSprite(0, 0)
	endScript()
end
-- SKETCH 1
BattleAnimEffect[219]=||do
-- SKETCH 1
	setSpeedAndAlign(0, 32)
	if attackHit() then
		setThreadVisible(1, false) -- 160
		showFrame(15)
		showFrame(15)
		waitForScanline(160)
		setBG1TilemapLocation(0x2800)
		moveToAttacker_85()
		sketch()
		waitForScanline(160)
		setMainScreenDesignation(23)
		loadSketchedMonsterPalette()
		setBGScreenPos(132)
		move(ctx().ent, 3, 32)
		move(ctx().ent, 3, 32)
		move(ctx().ent, 6, 4)
		setThreadVisible(1, true) -- 128
		showFrame(1)
		setThreadVisible(1, false) -- 160
		for i=1,96 do
			showFrame(1)
		end
		for i=1,17 do
			waitForScanline(160)
			setMainScreenDesignation(23)
			showFrame(1)
			waitForScanline(160)
			setMainScreenDesignation(22)
			showFrame(1)
		end
	end
	waitForScanline(160)
	setMainScreenDesignation(22)
	setThreadVisible(1, true) -- 128
	setBGScreenPos(132)
	showFrame(15)
	setBGScreenPos(129)
	showFrame(15)
	setBGScreenPos(130)
	showFrame(15)
	setBGScreenPos(131)
	showFrame(15)
	waitForScanline(160)
	setBG1TilemapLocation(0x0c00)
	endScript()
end
-- SKETCH 2
BattleAnimEffect[610]=||do
-- SKETCH 2
	setSpeedAndAlign(0, 0)
	if not attackHit() then return endScript() end
	moveToAttacker_85()
	move(ctx().ent, 3, 32)
	move(ctx().ent, 3, 32)
	move(ctx().ent, 4, 32)
	move(ctx().ent, 4, 32)
	move(ctx().ent, 1, 1)
	waitForScanline(160)
	setBlend(1026, 18)
	setScrollHDMA(2, 0x07)
	initScrollWave(34, 71)
	updateWindowHDMA()
	showFrame(0)
	setBGScreenPos(65)
	showFrame(1)
	for i=1,65 do
		move(ctx().ent, 3, 4)
		updateScrollWave(65)
		alignBG3VScroll()
		showFrame(0)
		setMainScreenDesignation(23)
	end
	waitForScanline(160)
	validateMonsterEntry(1)
	setScrollHDMA(2, 0x05)
	clear_BG3_HDMA_scrolldata()
	setBGScreenPos(65)
	showFrame(9)
end -- return
-- Confuser 0
BattleAnimEffect[609]=||do
-- Confuser 0
	setSpeedAndAlign(32, 32)
	for i=1,8 do
		showFrame(31)
	end
	if not attackHit() then return endScript() end
	for i=1,8 do
		setMonsterFlip(1)
		showFrame(31)
		showFrame(31)
		setMonsterFlip(1)
		showFrame(31)
		showFrame(31)
	end
end -- return
-- Engulf 0
BattleAnimEffect[608]=||do
-- Engulf 0
	setSpeedAndAlign(0, 32)
	swapTargetAndAttacker()
	moveToAttacker_85()
	for i=1,32 do
		move(ctx().attacker, 3, 0x03)
		showFrame(31)
		move(ctx().attacker, 4, 0x03)
		showFrame(31)
	end
	if not attackHit() then return endScript() end
	calcVecFromAttackerToTarget()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(12, 0)
	attackerSetVisible(0)
end -- return
-- Engulf 1
BattleAnimEffect[606]=||do
-- Engulf 1
	setSpeedAndAlign(0, 32)
	moveToAttacker_85()
	move(ctx().ent, 3, 32)
	move(ctx().ent, 3, 32)
	for i=1,129 do
		showFrame(0)
	end
	endScript()
end
-- Engulf 2
BattleAnimEffect[607]=||do
-- Engulf 2
	setSpeedAndAlign(0, 32)
	playSoundDefault()
	moveToAttacker_85()
	move(ctx().ent, 3, 32)
	move(ctx().ent, 3, 32)
	move(ctx().ent, 1, 1)
	for i=1,129 do
		rotatePalette{numcolors=7, offset=1, speed=1, paletteIndex=1}
		showFrame(0)
	end
	endScript()
end
-- CHARS_RUN_LEFT 1
BattleAnimEffect[604]=||do
-- CHARS_RUN_LEFT 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	for i=1,56 do
		runToLeftSideOfScreen()
		showFrame(15)
	end
	flipAllChars()
	endScript()
end
-- CHARS_RUN_RIGHT 1
BattleAnimEffect[605]=||do
-- CHARS_RUN_RIGHT 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	for i=1,56 do
		runToRightSideOfScreen()
		showFrame(15)
	end
	flipAllChars()
	endScript()
end
-- Discard 0
BattleAnimEffect[603]=||do
-- Discard 0
	setSpeedAndAlign(0, 32)
	if not attackHit() then return endScript() end
	discard()
	showFrame(31)
end -- return
-- Spin Edge 1
BattleAnimEffect[241]=||do
-- Spin Edge 1
	setSpeedAndAlign(16, 32)
	move(ctx().ent, 6, 16)
	for k=0,3+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	move(ctx().ent, 1, 16)
	for k=0,3+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	move(ctx().ent, 1, 16)
	for k=0,3+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
BattleAnimEffect[477]=||do
	setSpeedAndAlign(0, 0)
	saveAttackingCharacterPosition()
	playSoundDefault()
	setAttackerSprite(7, 7)
	moveToAttacker_85()
	calcVecFromAttackerToTarget()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(12, 16)
	setAttackerSprite(0, 0)
	move(ctx().ent, 1, 5)
	unpauseLayer(128)
	for i=1,6 do
		playSound(0x2e)
		setAttackerSprite(4, 4)
		showFrame(0)
		showFrame(0)
		move(ctx().ent, 4, 11)
		setAttackerSprite(3, 3)
		showFrame(1)
		showFrame(1)
		move(ctx().ent, 4, 19)
		setAttackerSprite(54, 54)
		showFrame(2)
		showFrame(2)
		move(ctx().ent, 3, 30)
		setAttackerSprite(16, 16)
		showFrame(31)
		showFrame(31)
	end
	setAttackerSprite(55, 55)
	showFrame(31)
	cmd_e6()
	showFrame(12)
	showFrame(3)
	showFrame(16)
	restoreAttackerPosAndResetOffsets()
	attackerAction(0)
	setAttackerSprite(0, 0)
	endScript()
end
-- UMARO_THROW 0
BattleAnimEffect[602]=||do
-- UMARO_THROW 0
	setSpeedAndAlign(0, 32)
	saveAttackingCharacterPosition()
	playSoundDefault()
	setAttackerSprite(7, 7)
	moveToAttacker_85()
	calcVecFromAttackerToTarget()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(4, 16)
	setAttackerSprite(7, 7)
	showFrame(31)
	showFrame(31)
	showFrame(31)
	showFrame(31)
	unpauseLayer(128)
	setAttackerSprite(6, 6)
	for i=1,17 do
		showFrame(31)
	end
	setAttackerSprite(55, 55)
	showFrame(31)
	cmd_e6()
	showFrame(4)
	showFrame(3)
	showFrame(16)
	restoreAttackerPosAndResetOffsets()
	attackerAction(0)
	setAttackerSprite(0, 0)
	endScript()
end
-- UMARO_THROW 1
BattleAnimEffect[551]=||do
-- UMARO_THROW 1
	setSpeedAndAlign(0, 32)
	saveAttackingCharacterPosition()
	playSoundDefault()
	moveToAttacker_85()
	calcVecFromAttackerToTarget()
	setAttackerSprite(20, 20)
	repeat
		showFrame(15)
	until moveCharAlongVecUntil(12, 0)
	playSound(0xdb)
	for i=1,8 do
		move(ctx().target, 3, 0x02)
		showFrame(15)
		move(ctx().target, 4, 0x02)
		showFrame(15)
	end
	setAttackerSprite(55, 55)
	showFrame(15)
	cmd_e6()
	showFrame(12)
	showFrame(3)
	use8x8BG1Tiles()
	setAttackerSprite(0, 0)
	restoreAttackerPosAndResetOffsets()
	attackerAction(0)
	setAttackerSprite(0, 0)
	endScript()
end
-- CAPTURE_TO 0
BattleAnimEffect[600]=||do
-- CAPTURE_TO 0
	setSpeedAndAlign(0, 224)
	saveAttackingCharacterPosition()
	moveToAttacker_85()
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionArmsUp()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(12, 32)
	resetPositionOffsetsForAttackingCharacter()
	setAttackerSprite(20, 20)
	endScript()
end
-- CAPTURE_FROM 0
BattleAnimEffect[601]=||do
-- CAPTURE_FROM 0
	setSpeedAndAlign(0, 224)
	restoreAttackerPos()
	attackerAction(0)
	setAttackerSprite(0, 0)
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionArmsUp()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(12, 32)
	restoreAttackerPosAndResetOffsets()
	attackerAction(0)
	setAttackerSprite(0, 0)
	endScript()
end
-- UMARO_TACKLE 0
BattleAnimEffect[550]=||do
-- UMARO_TACKLE 0
	setSpeedAndAlign(0, 32)
	if not currentEntHasSteppedForwardToAttack() then
		_107019()
	end
	setAttackerSprite(7, 7)
	playSoundDefault()
	moveToAttacker_85()
	calcVecFromAttackerToTarget()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(8, 0)
	playSound(0xa9)
	for i=1,8 do
		move(ctx().target, 3, 0x02)
		showFrame(31)
		move(ctx().target, 4, 0x02)
		showFrame(31)
	end
	setAttackerSprite(55, 55)
	showFrame(31)
	cmd_e6()
	showFrame(8)
	showFrame(3)
	use8x8BG1Tiles()
	setAttackerSprite(0, 0)
	endScript()
end
-- Bio Blast 0, SUPER_BALL 0
BattleAnimEffect[526]=||do
-- Bio Blast 0, SUPER_BALL 0
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	for i=1,25 do
		showFrame(31)
	end
	playSoundDefault()
	moveToAttacker_85()
	move(ctx().ent, 3, 24)
	setVecFromAttackerToTarget()
	repeat
		superball(96, 8, 128)
		showFrame(0)
	until moveAlongVecInArcUntil(4)
	setTargetColorPalToAnimPal()
	showFrame(0)
	setTargetColorPaletteToNormal()
	repeat
		superball(96, 8, 128)
		showFrame(0)
	until moveAlongVecInArcUntil(4)
	endScript()
end
-- MOVE_FORWARD_8 0
BattleAnimEffect[595]=||do
-- MOVE_FORWARD_8 0
	setSpeedAndAlign(0, 32)
	move(ctx().target, 3, 0x08)
	showFrame(31)
	endScript()
end
-- MOVE_BACK_8 0
BattleAnimEffect[596]=||do
-- MOVE_BACK_8 0
	setSpeedAndAlign(0, 32)
	move(ctx().target, 4, 0x08)
	showFrame(31)
	endScript()
end
-- THREE_DICE 0, TWO_DICE 0
BattleAnimEffect[18]=||do
-- THREE_DICE 0, TWO_DICE 0
	setSpeedAndAlign(0, 32)
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	if ctx().threadIndex == 0 then
		setFixedDrawOrder(1)
		_107019()
		setAttackerSprite(18, 19)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		setAttackerSprite(4, 6)
		playSoundDefault()
		repeat
			showFrame(0)
		until moveAlongVecUntil(6)
		playSound(0xf3)
		setAttackerSprite(0, 0)
		showFrame(0)
		move(ctx().ent, 4, 2)
		move(ctx().ent, 6, 4)
		showFrame(0)
		move(ctx().ent, 4, 2)
		move(ctx().ent, 6, 4)
		showFrame(1)
		move(ctx().ent, 4, 2)
		move(ctx().ent, 6, 3)
		showFrame(1)
		move(ctx().ent, 4, 2)
		move(ctx().ent, 6, 2)
		showFrame(1)
		move(ctx().ent, 4, 2)
		move(ctx().ent, 6, 1)
		showFrame(2)
		move(ctx().ent, 4, 2)
		move(ctx().ent, 6, 1)
		showFrame(2)
		move(ctx().ent, 4, 2)
		move(ctx().ent, 6, 1)
		showFrame(2)
		move(ctx().ent, 4, 2)
		move(ctx().ent, 1, 2)
		showFrame(1)
		move(ctx().ent, 4, 2)
		move(ctx().ent, 1, 2)
		showFrame(1)
		move(ctx().ent, 4, 2)
		move(ctx().ent, 1, 3)
		showFrame(1)
		move(ctx().ent, 4, 2)
		move(ctx().ent, 1, 3)
		showFrame(0)
		move(ctx().ent, 4, 2)
		move(ctx().ent, 1, 3)
		showFrame(0)
		move(ctx().ent, 4, 2)
		move(ctx().ent, 1, 3)
		showFrame(0)
		move(ctx().ent, 4, 2)
		move(ctx().ent, 1, 3)
		showFrame(3)
		move(ctx().ent, 4, 2)
		move(ctx().ent, 1, 3)
		showFrame(3)
		setDiceGraphics(0x01)
		for i=1,65 do
			showFrame(0)
		end
		_107040()
	elseif ctx().threadIndex == 1 then
		if not currentEntHasSteppedForwardToAttack() then
			move(ctx().ent, 3, 24)
			for i=1,12 do
				showFrame(31)
			end
		end
		showFrame(31)
		showFrame(31)
		showFrame(31)
		repeat
			showFrame(1)
		until moveAlongVecUntil(6)
		showFrame(2)
		move(ctx().ent, 4, 1)
		move(ctx().ent, 6, 5)
		showFrame(2)
		move(ctx().ent, 4, 1)
		move(ctx().ent, 6, 4)
		showFrame(2)
		move(ctx().ent, 4, 1)
		move(ctx().ent, 6, 3)
		showFrame(3)
		move(ctx().ent, 4, 1)
		move(ctx().ent, 6, 2)
		showFrame(3)
		move(ctx().ent, 4, 1)
		move(ctx().ent, 6, 1)
		showFrame(3)
		move(ctx().ent, 4, 1)
		move(ctx().ent, 6, 1)
		showFrame(0)
		move(ctx().ent, 4, 1)
		move(ctx().ent, 6, 1)
		showFrame(0)
		move(ctx().ent, 4, 1)
		move(ctx().ent, 1, 2)
		showFrame(0)
		move(ctx().ent, 4, 1)
		move(ctx().ent, 1, 3)
		showFrame(1)
		move(ctx().ent, 4, 1)
		move(ctx().ent, 1, 3)
		showFrame(1)
		move(ctx().ent, 4, 1)
		move(ctx().ent, 1, 4)
		showFrame(1)
		move(ctx().ent, 4, 1)
		move(ctx().ent, 1, 4)
		showFrame(2)
		move(ctx().ent, 4, 1)
		move(ctx().ent, 1, 5)
		showFrame(2)
		move(ctx().ent, 4, 1)
		move(ctx().ent, 1, 5)
		showFrame(2)
		move(ctx().ent, 4, 1)
		move(ctx().ent, 1, 5)
		showFrame(2)
		setDiceGraphics(0x02)
		for i=1,65 do
			showFrame(0)
		end
	elseif ctx().threadIndex == 2 then
		if not currentEntHasSteppedForwardToAttack() then
			move(ctx().ent, 3, 24)
			for i=1,12 do
				showFrame(31)
			end
		end
		showFrame(31)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		repeat
			showFrame(2)
		until moveAlongVecUntil(6)
		showFrame(0)
		move(ctx().ent, 3, 1)
		move(ctx().ent, 6, 4)
		showFrame(0)
		move(ctx().ent, 3, 1)
		move(ctx().ent, 6, 4)
		showFrame(0)
		move(ctx().ent, 3, 1)
		move(ctx().ent, 6, 3)
		showFrame(1)
		move(ctx().ent, 3, 1)
		move(ctx().ent, 6, 2)
		showFrame(1)
		move(ctx().ent, 3, 1)
		move(ctx().ent, 6, 1)
		showFrame(1)
		move(ctx().ent, 3, 1)
		move(ctx().ent, 6, 1)
		showFrame(0)
		move(ctx().ent, 3, 1)
		move(ctx().ent, 6, 1)
		showFrame(0)
		move(ctx().ent, 3, 1)
		move(ctx().ent, 1, 2)
		showFrame(0)
		move(ctx().ent, 3, 1)
		move(ctx().ent, 1, 2)
		showFrame(1)
		move(ctx().ent, 3, 1)
		move(ctx().ent, 1, 3)
		showFrame(1)
		move(ctx().ent, 3, 1)
		move(ctx().ent, 1, 3)
		showFrame(1)
		move(ctx().ent, 3, 1)
		move(ctx().ent, 1, 4)
		showFrame(0)
		move(ctx().ent, 3, 1)
		move(ctx().ent, 1, 4)
		showFrame(0)
		move(ctx().ent, 3, 1)
		move(ctx().ent, 1, 4)
		showFrame(0)
		move(ctx().ent, 3, 1)
		move(ctx().ent, 1, 4)
		setDiceGraphics(0x00)
		for i=1,65 do
			showFrame(0)
		end
	end
end

-- MOVE_FORWARD_SLOW 0
BattleAnimEffect[590]=||do
-- MOVE_FORWARD_SLOW 0
	setSpeedAndAlign(0, 32)
	for i=1,8 do
		showFrame(31)
		showFrame(31)
		move(ctx().target, 1, 0x01)
		showFrame(31)
		showFrame(31)
		move(ctx().target, 6, 0x01)
		showFrame(31)
		showFrame(31)
		move(ctx().target, 1, 0x01)
		showFrame(31)
		showFrame(31)
		move(ctx().target, 6, 0x01)
		showFrame(31)
		showFrame(31)
		move(ctx().target, 3, 0x01)
	end
	endScript()
end
-- MOVE_BACK_SLOW 0
BattleAnimEffect[591]=||do
-- MOVE_BACK_SLOW 0
	setSpeedAndAlign(0, 32)
	for i=1,8 do
		showFrame(31)
		showFrame(31)
		move(ctx().target, 1, 0x01)
		showFrame(31)
		showFrame(31)
		move(ctx().target, 6, 0x01)
		showFrame(31)
		showFrame(31)
		move(ctx().target, 1, 0x01)
		showFrame(31)
		showFrame(31)
		move(ctx().target, 6, 0x01)
		showFrame(31)
		showFrame(31)
		move(ctx().target, 4, 0x01)
	end
	endScript()
end
-- FLASH_RED 1
BattleAnimEffect[589]=||do
-- FLASH_RED 1
	setSpeedAndAlign(0, 32)
	setThreadVisible(1, false) -- 160
	moveThreadToThisThreadPos(1)
	changeSprite2PaletteSubAbs{intensity=0x00, red=false, green=true, blue=true}
	for i=1,32 do
		showFrame(15)
		changeSprite2PaletteSub{func='add', intensity=0x01, red=false, green=true, blue=true}
	end
	for i=1,32 do
		showFrame(15)
	end
	for i=1,32 do
		showFrame(15)
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=false, green=true, blue=true}
	end
	endScript()
end
-- HORZ_FADE_ENTRY 2
BattleAnimEffect[587]=||do
-- HORZ_FADE_ENTRY 2
	setSpeedAndAlign(0, 0)
	setThreadFacingDirToMatchAttacker()
	playSoundDefault()
	move(ctx().ent, 4, 32)
	move(ctx().ent, 4, 32)
	move(ctx().ent, 1, 1)
	waitForScanline(160)
	setBlend(1026, 18)
	setScrollHDMA(2, 0x07)
	initScrollWave(34, 71)
	updateWindowHDMA()
	showFrame(0)
	setBGScreenPos(65)
	showFrame(1)
	for i=1,129 do
		move(ctx().ent, 3, 2)
		updateScrollWave(65)
		alignBG3VScroll()
		showFrame(0)
		setMainScreenDesignation(23)
	end
	waitForScanline(160)
	validateMonsterEntry(1)
	setScrollHDMA(2, 0x05)
	clear_BG3_HDMA_scrolldata()
	setBGScreenPos(65)
	showFrame(9)
	endScript()
end
-- HORZ_FADE_EXIT 2
BattleAnimEffect[588]=||do
-- HORZ_FADE_EXIT 2
	setSpeedAndAlign(0, 0)
	playSoundDefault()
	setThreadFacingDirToMatchAttacker()
	move(ctx().ent, 1, 1)
	for i=1,6 do
		move(ctx().ent, 3, 32)
	end
	waitForScanline(160)
	setBlend(1026, 18)
	initScrollWave(33, 71)
	setScrollHDMA(2, 0x07)
	showFrame(9)
	updateScrollWave(65)
	alignBG3VScroll()
	setBGScreenPos(65)
	showFrame(1)
	for i=1,128 do
		move(ctx().ent, 4, 2)
		updateScrollWave(65)
		alignBG3VScroll()
		showFrame(0)
		setMainScreenDesignation(23)
	end
	waitForScanline(160)
	setMainScreenDesignation(22)
	targetSetVisible(true)
	setScrollHDMA(2, 0x05)
	clear_BG3_HDMA_scrolldata()
	setBGScreenPos(65)
	showFrame(9)
	endScript()
end
-- MATERIALIZE_ENTRY 2
BattleAnimEffect[585]=||do
-- MATERIALIZE_ENTRY 2
	setSpeedAndAlign(0, 0)
	setThreadFacingDirToMatchAttacker()
	waitForScanline(160)
	setBlend(1026, 18)
	setScrollHDMA(2, 0x07)
	initScrollWave(33, 68)
	updateWindowHDMA()
	playSoundDefault()
	for k=0,6+1 do ctx().frameIndexOffset=k
		updateScrollWave(65)
		alignBG3VScroll()
		showFrame(0)
		setMainScreenDesignation(23)
		updateScrollWave(65)
		alignBG3VScroll()
		showFrame(0)
		updateScrollWave(65)
		alignBG3VScroll()
		showFrame(0)
		updateScrollWave(65)
		alignBG3VScroll()
		showFrame(0)
	end
	waitForScanline(160)
	validateMonsterEntry(1)
	setScrollHDMA(2, 0x05)
	clear_BG3_HDMA_scrolldata()
	endScript()
end
-- MATERIALIZE_EXIT 2
BattleAnimEffect[586]=||do
-- MATERIALIZE_EXIT 2
	setSpeedAndAlign(0, 0)
	playSoundDefault()
	setThreadFacingDirToMatchAttacker()
	waitForScanline(160)
	setBlend(1026, 18)
	setScrollHDMA(2, 0x07)
	initScrollWave(33, 68)
	showFrame(9)
	for k=0,6+1 do ctx().frameIndexOffset=k
		updateScrollWave(65)
		alignBG3VScroll()
		showFrame(0)
		setMainScreenDesignation(23)
		updateScrollWave(65)
		alignBG3VScroll()
		showFrame(0)
		updateScrollWave(65)
		alignBG3VScroll()
		showFrame(0)
		updateScrollWave(65)
		alignBG3VScroll()
		showFrame(0)
	end
	waitForScanline(160)
	setMainScreenDesignation(22)
	targetSetVisible(true)
	setScrollHDMA(2, 0x05)
	clear_BG3_HDMA_scrolldata()
	endScript()
end
-- FADE_UP_ENTRY 2
BattleAnimEffect[583]=||do
-- FADE_UP_ENTRY 2
	setSpeedAndAlign(0, 0)
	playSoundDefault()
	setThreadFacingDirToMatchAttacker()
	move(ctx().ent, 1, 32)
	move(ctx().ent, 1, 32)
	move(ctx().ent, 1, 16)
	waitForScanline(160)
	setBlend(1026, 18)
	setScrollHDMA(2, 0x07)
	initScrollWave(33, 68)
	updateWindowHDMA()
	for i=1,129 do
		move(ctx().ent, 6, 2)
		updateScrollWave(65)
		alignBG3VScroll()
		showFrame(0)
		setMainScreenDesignation(23)
	end
	waitForScanline(160)
	validateMonsterEntry(1)
	setScrollHDMA(2, 0x05)
	clear_BG3_HDMA_scrolldata()
	endScript()
end
-- FADE_UP_EXIT 2
BattleAnimEffect[584]=||do
-- FADE_UP_EXIT 2
	setSpeedAndAlign(0, 0)
	playSoundDefault()
	setThreadFacingDirToMatchAttacker()
	waitForScanline(160)
	setBlend(1026, 18)
	setScrollHDMA(2, 0x07)
	initScrollWave(33, 68)
	for i=1,6 do
		move(ctx().ent, 1, 32)
	end
	move(ctx().ent, 1, 16)
	showFrame(9)
	for i=1,104 do
		move(ctx().ent, 6, 2)
		updateScrollWave(65)
		alignBG3VScroll()
		showFrame(0)
		setMainScreenDesignation(23)
	end
	waitForScanline(160)
	setMainScreenDesignation(22)
	targetSetVisible(true)
	setScrollHDMA(2, 0x05)
	clear_BG3_HDMA_scrolldata()
	endScript()
end
-- FADE_DOWN_ENTRY 2
BattleAnimEffect[580]=||do
-- FADE_DOWN_ENTRY 2
	setSpeedAndAlign(0, 0)
	playSoundDefault()
	setThreadFacingDirToMatchAttacker()
	waitForScanline(160)
	setBlend(1026, 18)
	setScrollHDMA(2, 0x07)
	initScrollWave(33, 68)
	updateWindowHDMA()
	for i=1,128 do
		move(ctx().ent, 1, 2)
		updateScrollWave(65)
		alignBG3VScroll()
		showFrame(0)
		setMainScreenDesignation(23)
	end
	waitForScanline(160)
	validateMonsterEntry(1)
	setScrollHDMA(2, 0x05)
	clear_BG3_HDMA_scrolldata()
	endScript()
end
-- FADE_DOWN_EXIT 2
BattleAnimEffect[581]=||do
-- FADE_DOWN_EXIT 2
	setSpeedAndAlign(0, 64)
	playSoundDefault()
	setThreadFacingDirToMatchAttacker()
	waitForScanline(160)
	setBlend(1026, 18)
	setScrollHDMA(2, 0x07)
	initScrollWave(33, 68)
	for i=1,6 do
		move(ctx().ent, 6, 32)
	end
	move(ctx().ent, 6, 16)
	showFrame(9)
	for i=1,137 do
		move(ctx().ent, 1, 2)
		updateScrollWave(65)
		alignBG3VScroll()
		showFrame(0)
		setMainScreenDesignation(23)
	end
	waitForScanline(160)
	setMainScreenDesignation(22)
	targetSetVisible(true)
	setScrollHDMA(2, 0x05)
	clear_BG3_HDMA_scrolldata()
	endScript()
end
-- RUNIC_ABSORB 1
BattleAnimEffect[579]=||do
-- RUNIC_ABSORB 1
	setSpeedAndAlign(0, 32)
	if not currentEntHasSteppedForwardToAttack() then
		_107067()
	end
	endScript()
end
-- RUNIC_ABSORB 0
BattleAnimEffect[578]=||do
-- RUNIC_ABSORB 0
	setSpeedAndAlign(0, 32)
	playSoundDefault()
	move(ctx().ent, 6, 13)
	move(ctx().ent, 4, 7)
	setTargetSprite(7, 7)
	showFrame(31)
	showFrame(31)
	showFrame(31)
	for i=1,32 do
		showFrame(0)
	end
	setTargetSprite(0, 0)
	endScript()
end
-- Lifeshaver 1
BattleAnimEffect[582]=||do
-- Lifeshaver 1
	setSpeedAndAlign(0, 0)
	setTargetSpriteTilePriority()
	setFixedDrawOrder(1)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	for i=1,9 do
		move(ctx().ent, 1, 16)
	end
	showFrame(0)
	setThreadVisible(1, false) -- 160
	playSoundDefault()
	for i=1,32 do
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12822)
		showFrame(0)
		setThreadVisible(1, false) -- 160
	end
	for i=1,9 do
		setTargetSprite(7, 23)
		rotatePalette(12822)
		showFrame(0)
		rotatePalette(12822)
		showFrame(0)
		setTargetSprite(24, 55)
		rotatePalette(12822)
		showFrame(0)
		rotatePalette(12822)
		showFrame(0)
		setTargetSprite(55, 24)
		rotatePalette(12822)
		showFrame(0)
		rotatePalette(12822)
		showFrame(0)
		setTargetSprite(23, 7)
		rotatePalette(12822)
		showFrame(0)
		rotatePalette(12822)
		showFrame(0)
	end
	setTargetSprite(0, 0)
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12822)
		showFrame(0)
	end
	endScript()
end
-- SAND_ENTRY 0
BattleAnimEffect[574]=||do
-- SAND_ENTRY 0
	setSpeedAndAlign(0, 0)
	_105f25()
	setThreadFacingDirToMatchAttacker()
	move(ctx().ent, 1, 8)
	if ctx().threadIndex == 1 then
		move(ctx().target, 1, 0x10)
		validateMonsterEntry(1)
		for i=1,4 do
			move(ctx().target, 6, 0x04)
			showFrame(0)
		end
		setAnimSpeed(4)
		showFrame(1)
		showFrame(2)
		showFrame(3)
		showFrame(4)
		showFrame(5)
		showFrame(6)
		showFrame(1)
		showFrame(0)
	elseif ctx().threadIndex == 2
	or ctx().threadIndex == 3
	then
		if ctx().threadIndex == 2 then
			move(ctx().ent, 3, 16)
		end
		setAnimSpeed(4)
		showFrame(0)
		showFrame(1)
		showFrame(2)
		showFrame(3)
		showFrame(4)
		showFrame(5)
		showFrame(6)
		showFrame(1)
		showFrame(0)
	end
end
-- SAND_EXIT 0
BattleAnimEffect[575]=||do
-- SAND_EXIT 0
	setSpeedAndAlign(0, 0)
	setThreadFacingDirToMatchAttacker()
	_105f25()
	setFixedDrawOrder(1)
	move(ctx().ent, 1, 8)
	for i=1,4 do
		move(ctx().target, 1, 0x04)
		showFrame(31)
	end
	targetSetVisible(true)
	showFrame(31)
	setAnimSpeed(4)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	showFrame(5)
	showFrame(6)
	showFrame(1)
	showFrame(0)
	move(ctx().target, 6, 0x10)
	endScript()
end
-- Seize 1
BattleAnimEffect[573]=||do
-- Seize 1
	setSpeedAndAlign(0, 0)
	moveThreadToThisThreadPos(1)
	setThreadVisible(1, false) -- 160
	setFixedDrawOrder(1)
	setScrollHDMA(0, 0x00)
	for i=1,5 do
		seize(84)
		showFrame(15)
	end
	for i=1,8 do
		showFrame(15)
	end
	for i=1,5 do
		seize(172)
		showFrame(15)
	end
	if not attackHit() then
		clear_BG1_HDMA_scrolldata()
		setScrollHDMA(0, 0x03)
		return endScript()
	end
	seize()
	clear_BG1_HDMA_scrolldata()
	setScrollHDMA(0, 0x03)
end -- return
-- Seize 0
BattleAnimEffect[532]=||do
-- Seize 0
	setSpeedAndAlign(0, 32)
	for i=1,5 do
		showFrame(31)
	end
	playSoundDefault()
	for k=0,12+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
-- FLOAT_EXIT 0
BattleAnimEffect[572]=||do
-- FLOAT_EXIT 0
	setSpeedAndAlign(0, 32)
	setThreadFacingDirToMatchAttacker()
	setFixedDrawOrder(1)
	circleReset()
	moveToPolar(0x40, 0x80)
	for i=1,20 do
		move(ctx().target, 6, 0x08)
		moveToPolar(0x00, 0x06)
		showFrame(31)
	end
	targetSetVisible(true)
	showFrame(31)
	for i=1,5 do
		move(ctx().target, 1, 0x20)
	end
	endScript()
end
-- FLOAT_ENTRY 0
BattleAnimEffect[571]=||do
-- FLOAT_ENTRY 0
	setSpeedAndAlign(0, 32)
	setThreadFacingDirToMatchAttacker()
	setFixedDrawOrder(1)
	circleReset()
	moveToPolar(0x40, 0x80)
	for i=1,5 do
		move(ctx().target, 6, 0x20)
	end
	validateMonsterEntry(1)
	_100e56()
	_100e56()
	endScript()
end
_100e56=||do
	move(ctx().target, 1, 0x02)
	move(ctx().target, 3, 0x03)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 3, 0x03)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 3, 0x03)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 3, 0x02)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 3, 0x02)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 3, 0x02)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 3, 0x01)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 3, 0x01)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 3, 0x01)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 4, 0x01)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 4, 0x01)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 4, 0x01)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 4, 0x02)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 4, 0x02)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 4, 0x02)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 4, 0x03)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 4, 0x03)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 4, 0x03)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 4, 0x03)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 4, 0x03)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 4, 0x03)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 4, 0x02)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 4, 0x02)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 4, 0x02)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 4, 0x01)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 4, 0x01)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 4, 0x01)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 3, 0x01)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 3, 0x01)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 3, 0x01)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 3, 0x02)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 3, 0x02)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 3, 0x02)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 3, 0x03)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 3, 0x03)
	showFrame(31)
	move(ctx().target, 1, 0x02)
	move(ctx().target, 3, 0x03)
	showFrame(31)
end
-- TRANSFORM_MAGICITE 2
BattleAnimEffect[570]=||do
-- TRANSFORM_MAGICITE 2
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(3)
	showFrame(0)
	setThreadVisible(3, false) -- 80
	playSound(0x24)
	circleSeProps(0, 228, 80, 33023, 222, 0)
	moveCircleToTarget()
	setScrollHDMA(2, 0x07)
	initScrollWave(34, 68)
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeSprite3PaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	setTargetSpriteTilePriority()
	for i=1,38 do
		circleMoveAndResize(0, 0, -1)
		circleUpdate()
		updateScrollWave(65)
		changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		changeSprite3PaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		showFrame(0)
	end
	for i=1,19 do
		circleMoveAndResize(0, 0, -2)
		circleUpdate()
		updateScrollWave(65)
		changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		changeSprite3PaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		showFrame(0)
	end
	setScrollHDMA(2, 0x05)
	targetSetVisible(true)
	endScript()
end
-- TRANSFORM_MAGICITE 0
BattleAnimEffect[569]=||do
-- TRANSFORM_MAGICITE 0
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	if ctx().threadIndex == 0 then
		playSoundDefault()
		setAttackerSprite(7, 7)
		repeat
			transformIntoMagicite()
			showFrame(0)
		until moveAlongVecUntil(1)
		moveToTargetPos()
		setAttackerSprite(0, 0)
		move(ctx().ent, 5, 16)
		playSoundDefault()
		for i=1,65 do
			moveRandomly(31, 31)
			showFrame(31)
		end
		unpauseLayer(64)
		for i=1,65 do
			moveRandomly(31, 31)
			showFrame(31)
		end
		playSound(0x47)
		move(ctx().ent, 2, 16)
		moveRandomly(0, 0)
		showFrame(31)
		showFrame(8)
		move(ctx().ent, 6, 4)
		move(ctx().ent, 3, 2)
		showFrame(31)
		showFrame(8)
		move(ctx().ent, 6, 3)
		move(ctx().ent, 3, 2)
		showFrame(31)
		showFrame(8)
		move(ctx().ent, 6, 2)
		move(ctx().ent, 3, 2)
		showFrame(31)
		showFrame(8)
		move(ctx().ent, 6, 2)
		move(ctx().ent, 3, 2)
		showFrame(31)
		showFrame(8)
		move(ctx().ent, 1, 2)
		move(ctx().ent, 3, 2)
		showFrame(31)
		showFrame(8)
		move(ctx().ent, 1, 2)
		move(ctx().ent, 3, 2)
		showFrame(31)
		showFrame(8)
		move(ctx().ent, 1, 3)
		move(ctx().ent, 3, 2)
		showFrame(31)
		showFrame(8)
		move(ctx().ent, 1, 4)
		move(ctx().ent, 3, 2)
		showFrame(31)
		showFrame(8)
		for i=1,32 do
			showFrame(31)
			showFrame(8)
		end
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		transformIntoMagicite()
		repeat
			showFrame(8)
		until moveCharAlongVecUntil(1, 0)
		attackerAction(0)
		setAttackerSprite(6, 6)
		for i=1,16 do
			move(ctx().ent, 4, 1)
			showFrame(8)
			showFrame(8)
			showFrame(8)
		end
		setAttackerSprite(0, 0)
	elseif ctx().threadIndex < 8 then
		setAnimSpeed(4)
		for i=1,6 do
			moveToFirstThread()
			showFrame(0)
			showFrame(1)
			showFrame(2)
			showFrame(3)
			showFrame(4)
			showFrame(5)
			showFrame(6)
			showFrame(7)
		end
	end
end
-- EVENT_BAHAMUT 1, EVENT_ZONESEEK 1, EVENT_FENRIR 1, EVENT_TERRATO 1, EVENT_SHIVA 1, EVENT_KIRIN 1, EVENT_BISMARK 1, EVENT_CARBUNKL 1, EVENT_PHANTOM 1, KEFKA_LEO_SMOKE 1, GESTAHL_LIGHTNING 1, GESTAHL_BLACK_MAGIC 1
BattleAnimEffect[560]=BattleAnimEffect[561]:=BattleAnimEffect[562]:=BattleAnimEffect[563]:=BattleAnimEffect[564]:=BattleAnimEffect[565]:=BattleAnimEffect[566]:=BattleAnimEffect[567]:=BattleAnimEffect[568]:=BattleAnimEffect[597]:=BattleAnimEffect[598]:=BattleAnimEffect[599]:=||do
-- EVENT_BAHAMUT 1, EVENT_ZONESEEK 1, EVENT_FENRIR 1, EVENT_TERRATO 1, EVENT_SHIVA 1, EVENT_KIRIN 1, EVENT_BISMARK 1, EVENT_CARBUNKL 1, EVENT_PHANTOM 1, KEFKA_LEO_SMOKE 1, GESTAHL_LIGHTNING 1, GESTAHL_BLACK_MAGIC 1
	setSpeedAndAlign(0, 32)
	endScript()
end
-- WATER_ENTRY 0
BattleAnimEffect[558]=||do
-- WATER_ENTRY 0
	setSpeedAndAlign(0, 0)
	_105f25()
	setThreadFacingDirToMatchAttacker()
	move(ctx().ent, 1, 32)
	if ctx().threadIndex == 1 then
		move(ctx().target, 1, 0x20)
		validateMonsterEntry(1)
		for i=1,4 do
			move(ctx().target, 6, 0x04)
			showFrame(0)
		end
		for i=1,4 do
			move(ctx().target, 6, 0x04)
			showFrame(1)
		end
		setAnimSpeed(4)
		showFrame(2)
		showFrame(3)
		showFrame(4)
		showFrame(5)
		showFrame(6)
		showFrame(1)
		showFrame(0)
		return endScript()
	elseif ctx().threadIndex == 2 then
		move(ctx().ent, 3, 16)
	elseif ctx().threadIndex == 3 then
		move(ctx().ent, 4, 16)
	else
		return
	end
	setAnimSpeed(4)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	showFrame(5)
	showFrame(6)
	showFrame(1)
	showFrame(0)
	return endScript()
end
-- WATER_EXIT 0
BattleAnimEffect[559]=||do
-- WATER_EXIT 0
	setSpeedAndAlign(0, 0)
	setThreadFacingDirToMatchAttacker()
	setFixedDrawOrder(1)
	_105f25()
	move(ctx().ent, 1, 32)
	for i=1,8 do
		move(ctx().target, 1, 0x04)
		showFrame(31)
	end
	targetSetVisible(true)
	showFrame(31)
	setAnimSpeed(4)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	showFrame(5)
	showFrame(6)
	showFrame(1)
	showFrame(0)
	move(ctx().target, 6, 0x20)
	endScript()
end
-- SIDE_ENTRY 0, SIDE_ENTRY_INSTANT 0
BattleAnimEffect[556]=||do
-- SIDE_ENTRY 0, SIDE_ENTRY_INSTANT 0
	setSpeedAndAlign(0, 32)
	setThreadFacingDirToMatchAttacker()
	setFixedDrawOrder(1)
	for i=1,8 do
		move(ctx().target, 4, 0x20)
	end
	validateMonsterEntry(1)
	for i=1,16 do
		move(ctx().target, 3, 0x10)
		showFrame(31)
	end
	endScript()
end
-- SIDE_EXIT 0, SIDE_EXIT_INSTANT 0
BattleAnimEffect[557]=||do
-- SIDE_EXIT 0, SIDE_EXIT_INSTANT 0
	setSpeedAndAlign(0, 32)
	setThreadFacingDirToMatchAttacker()
	setFixedDrawOrder(1)
	for i=1,32 do
		move(ctx().target, 4, 0x08)
		showFrame(31)
	end
	targetSetVisible(true)
	showFrame(31)
	for i=1,8 do
		move(ctx().target, 3, 0x20)
	end
	endScript()
end
-- CEILING_EXIT 0
BattleAnimEffect[555]=||do
-- CEILING_EXIT 0
	setSpeedAndAlign(0, 32)
	setThreadFacingDirToMatchAttacker()
	setFixedDrawOrder(1)
	for i=1,20 do
		move(ctx().target, 6, 0x08)
		showFrame(31)
	end
	targetSetVisible(true)
	showFrame(31)
	for i=1,5 do
		move(ctx().target, 1, 0x20)
	end
	endScript()
end
-- CEILING_ENTRY 0
BattleAnimEffect[554]=||do
-- CEILING_ENTRY 0
	setSpeedAndAlign(0, 32)
	setThreadFacingDirToMatchAttacker()
	setFixedDrawOrder(1)
	for i=1,5 do
		move(ctx().target, 6, 0x20)
	end
	validateMonsterEntry(1)
	for i=1,20 do
		move(ctx().target, 1, 0x08)
		showFrame(31)
	end
	endScript()
end
-- SMOKE_ENTRY 0
BattleAnimEffect[553]=||do
-- SMOKE_ENTRY 0
	setSpeedAndAlign(64, 32)
	setThreadFacingDirToMatchAttacker()
	move(ctx().ent, 5, 16)
	moveRandomly(31, 31)
	playSoundDefault()
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	showFrame(5)
	moveRandomly(31, 31)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	validateMonsterEntry(1)
	showFrame(3)
	showFrame(4)
	showFrame(5)
	endScript()
end
-- Heal Force 0
BattleAnimEffect[552]=||do
-- Heal Force 0
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	for i=1,25 do
		showFrame(31)
	end
	setAnimSpeed(4)
	playSoundDefault()
	for k=0,15+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	playSound(0x29)
	showFrame(17)
	showFrame(18)
	showFrame(19)
	showFrame(20)
	showFrame(21)
	showFrame(22)
	showFrame(23)
	showFrame(24)
	showFrame(25)
	endScript()
end
-- POSSESS 1
BattleAnimEffect[549]=||do
-- POSSESS 1
	setSpeedAndAlign(0, 32)
	if not attackHit() then
		_107067()
		return endScript()
	end
	attackerSetVisible(0)
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	setVectorOffset(0)
	updateSpriteLayerPriorityBasedOnTarget()
	setTargetSpriteTilePriority()
	if ctx().attackerIndex == 0 then
		playSoundDefault()
		repeat
			updateVecWave()
			showFrame(0)
		until moveAlongVecUntil(2)
		updateVecWave()
		waitForScanline(160)
		setBlend(258, 18)
		changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
		for i=1,32 do
			changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
			showFrame(0)
		end
	elseif ctx().attackerIndex == 1 then
		playSoundDefault()
		repeat
			updateVecWave()
			showFrame(1)
		until moveAlongVecUntil(2)
		updateVecWave()
		setBlend(258, 18)
		changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
		for i=1,32 do
			changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
			showFrame(1)
		end
	elseif ctx().attackerIndex == 2 then
		playSoundDefault()
		repeat
			updateVecWave()
			showFrame(2)
		until moveAlongVecUntil(2)
		updateVecWave()
		setBlend(258, 18)
		changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
		for i=1,32 do
			changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
			showFrame(2)
		end
	elseif ctx().attackerIndex == 3 then
		playSoundDefault()
		repeat
			updateVecWave()
			showFrame(3)
		until moveAlongVecUntil(2)
		updateVecWave()
		setBlend(258, 18)
		changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
		for i=1,32 do
			changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
			showFrame(3)
		end
	else
		return
	end
end

-- ⚪Cure 3 0
BattleAnimEffect[548]=||do
-- ⚪Cure 3 0
	setSpeedAndAlign(0, 32)
	circleReset()
	polarMove(48, 0)
	if ctx().threadIndex == 0 then
		setFixedDrawOrder(1)
		playSoundDefault()
		showFrame(31)
		showFrame(31)
		showFrame(31)
		polarMove(0, -128)
		for i=1,17 do
			polarMove(0, -6)
			showFrame(0)
		end
		for i=1,17 do
			polarMove(0, -6)
			showFrame(1)
		end
		for i=1,17 do
			polarMove(0, -6)
			showFrame(2)
		end
		for i=1,17 do
			polarMove(0, -6)
			showFrame(3)
		end
		playSound(0x7d)
	elseif ctx().threadIndex == 1 then
		for i=1,17 do
			-- unknown/nop 0x80 0x65
			polarMove(0, -6)
			showFrame(0)
		end
		for i=1,17 do
			-- unknown/nop 0x80 0x65
			polarMove(0, -6)
			showFrame(1)
		end
		for i=1,17 do
			-- unknown/nop 0x80 0x65
			polarMove(0, -6)
			showFrame(2)
		end
		for i=1,17 do
			-- unknown/nop 0x80 0x65
			polarMove(0, -6)
			showFrame(3)
		end
		return
	elseif ctx().threadIndex == 2
	or ctx().threadIndex == 3
	then
		for i=1,65 do
			showFrame(31)
		end
	else
		return
	end

	setAnimSpeed(3)
	for i=1,6 do
		moveRandomly(31, 31)
		showFrame(4)
		showFrame(5)
		showFrame(6)
		showFrame(7)
	end
	endScript()
end
-- Meteo 2
BattleAnimEffect[450]=||do
-- Meteo 2
	setSpeedAndAlign(0, 32)
	setThreadVisible(3, false) -- 80
	changeBackgroundPaletteAddAbs{intensity=0x00, red=true, green=false, blue=false}
	for i=1,32 do
		changeBackgroundPaletteAdd{func='add', intensity=0x01, red=true, green=false, blue=false}
		showFrame(9)
	end
	for i=1,81 do
		showFrame(9)
	end
	for i=1,32 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=true, green=false, blue=false}
		showFrame(9)
	end
	endScript()
end
-- Magnitude8 0
BattleAnimEffect[443]=||do
-- Magnitude8 0
	setSpeedAndAlign(0, 32)
	for i=1,32 do
		showFrame(31)
	end
	for i=1,32 do
		move(ctx().target, 3, 0x02)
		showFrame(31)
		move(ctx().target, 4, 0x02)
		showFrame(31)
	end
	endScript()
end
-- 🔵Slow 2, 🔵Slow 2 2
BattleAnimEffect[398]=||do
-- 🔵Slow 2, 🔵Slow 2 2
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	playSoundDefault()
	moveThreadToThisThreadPos(3)
	showFrame(9)
	waitForScanline(160)
	setMainScreenDesignation(19)
	setScrollHDMA(2, 0x07)
	initScrollWave(33, 68)
	changeSprite3PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	updateScrollWave(65)
	showFrame(0)
	setBGScreenPos(65)
	showFrame(0)
	updateScrollWave(65)
	setThreadVisible(3, false) -- 80
	waitForScanline(160)
	setMainScreenDesignation(23)
	for i=1,32 do
		move(ctx().ent, 3, 1)
		changeSprite3PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		updateScrollWave(65)
		showFrame(0)
	end
	for i=1,65 do
		move(ctx().ent, 3, 1)
		updateScrollWave(65)
		showFrame(0)
	end
	for i=1,32 do
		move(ctx().ent, 3, 1)
		changeSprite3PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		updateScrollWave(65)
		showFrame(0)
	end
	waitForScanline(160)
	setScrollHDMA(2, 0x05)
	setThreadVisible(3, true) -- 64
	setBGScreenPos(65)
	clear_BG3_HDMA_scrolldata()
	showFrame(9)
	endScript()
end
-- WaveCannon 0
BattleAnimEffect[385]=||do
-- WaveCannon 0
	setSpeedAndAlign(32, 32)
	setAllObjsSpriteData(32)
	for i=1,22 do
		showFrame(31)
	end
	move(ctx().ent, 5, 16)
	moveRandomly(31, 31)
	for k=0,7+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
-- WaveCannon 1
BattleAnimEffect[307]=||do
-- WaveCannon 1
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(1)
	setFixedDrawOrder(1)
	playSoundDefault()
	setAllObjsSpriteData(32)
	circleSeProps(128, 128, 0, 33023, 255, 0)
	circleMoveToAttacker()
	updateSpriteLayerPriorityBasedOnTarget()
	setThreadLayer(1)
	setAllObjsSpriteData(32)
	setBGScreenPos(129)
	showFrame(0)
	showFrame(0)
	for i=1,51 do
		circleMoveAndResize(0, 0, 4)
		circleMove(-4, 0)
		move(ctx().ent, 3, 16)
		waitForScanline(208)
		circleUpdate()
		showFrame(0)
	end
	for i=1,65 do
		move(ctx().ent, 3, 16)
		waitForScanline(208)
		circleUpdate()
		showFrame(0)
	end
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		move(ctx().ent, 3, 16)
		waitForScanline(208)
		circleUpdate()
		showFrame(0)
	end
	setBGScreenPos(129)
	showFrame(15)
	endScript()
end
-- Purifier 1
BattleAnimEffect[538]=||do
-- Purifier 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	setThreadVisible(1, false) -- 160
	_105516()
	moveThreadToThisThreadPos(1)
	playSound(0x00) panCenter()
	for i=1,209 do
		showFrame(15)
	end
	if not isLeft() then
		set_MODE7_register(false, true)
		move(ctx().ent, 3, 32)
		move(ctx().ent, 3, 32)
		move(ctx().ent, 3, 32)
		move(ctx().ent, 6, 32)
		move(ctx().ent, 6, 8)
	else
		set_MODE7_register(false, false)
		move(ctx().ent, 4, 32)
		move(ctx().ent, 4, 32)
		move(ctx().ent, 4, 32)
		move(ctx().ent, 6, 32)
		move(ctx().ent, 6, 8)
	end
	waitForScanline(160)
	setMainScreenDesignation(17)
	setScreenMode(0x07)
	setAllObjsSpriteData(48)
	shrinkBG1AndMove(0,0, -70,-70)
	shrinkBG1AndMove(0,0, -40,33)
	for i=1,31 do
		shrinkBG1AndMove(-4,-4, 3,2)
		showFrame(15)
	end
	setAllObjsSpriteData(0)
	for i=1,30 do
		shrinkBG1AndMove(-4,-4, 3,2)
		showFrame(15)
	end
	waitForScanline(160)
	setAllObjsSpriteData(48)
	showFrame(15)
	waitForScanline(160)
	setMainScreenDesignation(18)
	setScreenMode(0x01)
	for i=1,49 do
		showFrame(15)
		showFrame(15)
	end
	_105549()
	_102ca0()
	setCharColorPalUpdates(false)
	restoreCharPals()
end
-- Purifier 2
BattleAnimEffect[175]=||do
-- Purifier 2
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(3)
	if isLeft() then
		circleSeProps(64, 232, 64, 33023, 255, 0)
	else
		circleSeProps(192, 232, 64, 33023, 255, 0)
	end
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,33 do
		showFrame(9)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='add', intensity=0x02, red=false, green=true, blue=true}
		showFrame(9)
	end
	for i=1,45 do
		showFrame(9)
	end
	waitForScanline(160)
	setBlend(1026, 18)
	for i=1,31 do
		circleMoveAndResize(0, 0, -2)
		circleMove(-2, 0)
		circleUpdate()
		showFrame(8)
	end
	setCircleShape(0x07)
	for i=1,25 do
		circleMoveAndResize(0, 0, 4)
		circleUpdate()
		showFrame(8)
	end
	set_BG34_window_mask(0xcc)
	for k=0,6+1 do ctx().frameIndexOffset=k
		showFrame(0)
		showFrame(0)
		showFrame(0)
	end
	for k=0,6+1 do ctx().frameIndexOffset=k
		showFrame(0)
		showFrame(0)
		showFrame(0)
	end
	showFrame(9)
	for i=1,32 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=false, blue=false}
		showFrame(9)
	end
	for i=1,129 do
		showFrame(9)
	end
	for i=1,32 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(9)
	end
	endScript()
end
BattleAnimEffect[537]=||do
	setSpeedAndAlign(0, 32)
	moveSpriteTo(128, 72)
	for i=1,37 do
		showFrame(31)
	end
	setCharColorPalUpdates(true)
	showFrame(31)
	if ctx().threadIndex == 0 then
		showFrame(31)
		showFrame(31)
		purifier()
		purifierInvizEdge()
		setPalette(0x06)
		move(ctx().ent, 1, 16)
		move(ctx().ent, 6, 32)
		move(ctx().ent, 6, 32)
		move(ctx().ent, 6, 32)
		move(ctx().ent, 6, 32)
		for i=1,16 do
			showFrame(31)
		end
		for i=1,16 do
			move(ctx().ent, 1, 8)
			showFrame(2)
		end
		for i=1,169 do
			showFrame(2)
		end
		return endScript()
	elseif ctx().threadIndex == 1 then
		showFrame(31)
		loadExtraEsperPalette()
		setPalette(0x07)
		move(ctx().ent, 7, 8)
		showFrame(31)
		move(ctx().ent, 0, 32)
		move(ctx().ent, 0, 32)
		move(ctx().ent, 0, 32)
		move(ctx().ent, 0, 32)
		for i=1,16 do
			showFrame(31)
		end
		for i=1,16 do
			move(ctx().ent, 7, 8)
			showFrame(0)
		end
		for i=1,89 do
			showFrame(0)
			showFrame(0)
		end
		setThreadSpriteTilePriorityTo(0)
		for i=1,24 do
			showFrame(0)
			showFrame(0)
		end
		setThreadSpriteTilePriorityTo(3)
		for i=1,24 do
			showFrame(0)
			showFrame(0)
		end
		for i=1,16 do
			move(ctx().ent, 0, 8)
			showFrame(0)
		end
	elseif ctx().threadIndex == 2 then
		move(ctx().ent, 3, 8)
		showFrame(31)
		showFrame(31)
		move(ctx().ent, 2, 32)
		move(ctx().ent, 2, 32)
		move(ctx().ent, 2, 32)
		move(ctx().ent, 2, 32)
		for i=1,16 do
			showFrame(31)
		end
		for i=1,16 do
			move(ctx().ent, 5, 8)
			showFrame(1)
		end
		for i=1,137 do
			showFrame(1)
			showFrame(1)
		end
		for i=1,16 do
			move(ctx().ent, 2, 8)
			showFrame(1)
		end
	end
end
-- Tek Laser 0
BattleAnimEffect[358]=||do
-- Tek Laser 0
	setSpeedAndAlign(48, 32)
	playSound(0x85)
	if ctx().threadIndex == 0 then
		for k=0,19+1 do ctx().frameIndexOffset=k
			showFrame(0)
		end
	end
end
-- Tek Laser 1
BattleAnimEffect[357]=||do
-- Tek Laser 1
	setSpeedAndAlign(32, 32)
	setFixedDrawOrder(1)
	playSoundDefault()
	for i=1,4 do
		move(ctx().ent, 4, 31)
	end
	for k=0,5+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	unpauseLayer(96)
	setTargetSprite(22, 22)
	showFrame(7)
	showFrame(8)
	showFrame(9)
	for i=1,16 do
		showFrame(15)
	end
	setTargetSprite(0, 0)
	endScript()
end
-- ChokeSmoke 1
BattleAnimEffect[373]=||do
-- ChokeSmoke 1
	setSpeedAndAlign(32, 0)
	move(ctx().ent, 4, 16)
	playSoundDefault()
	for k=0,4+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	move(ctx().ent, 4, 8)
	showFrame(6)
	showFrame(7)
	showFrame(8)
	showFrame(9)
	showFrame(10)
	showFrame(11)
	setAnimSpeed(2)
	for i=1,16 do
		move(ctx().ent, 3, 1)
		showFrame(11)
	end
	waitForScanline(160)
	setBlend(258, 18)
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(11)
	end
	endScript()
end
-- HyperDrive 0
BattleAnimEffect[524]=||do
-- HyperDrive 0
	setSpeedAndAlign(0, 0)
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	move(ctx().ent, 3, 32)
	setVectorOffset(0)
	if ctx().threadIndex == 1 then
		for i=1,2 do
			showFrame(31)
		end
		repeat
			showFrame(1)
			showFrame(2)
		until moveAlongVecUntil(16)
	elseif ctx().threadIndex == 2 then
		for i=1,4 do
			showFrame(31)
		end
		repeat
			showFrame(2)
			showFrame(3)
		until moveAlongVecUntil(16)
	elseif ctx().threadIndex == 3 then
		for i=1,6 do
			showFrame(31)
		end
		repeat
			showFrame(3)
			showFrame(4)
		until moveAlongVecUntil(16)
	elseif ctx().threadIndex == 4 then
		for i=1,8 do
			showFrame(31)
		end
		repeat
			showFrame(4)
			showFrame(5)
		until moveAlongVecUntil(16)
	elseif ctx().threadIndex == 5 then
		for i=1,10 do
			showFrame(31)
		end
		repeat
			showFrame(5)
			showFrame(6)
		until moveAlongVecUntil(16)
	elseif ctx().threadIndex == 0 then
		playSoundDefault()
		repeat
			showFrame(0)
			showFrame(1)
		until moveAlongVecUntil(16)
		waitForScanline(160)
		setBlend(258, 18)
		playSound(0x19)
		circleSeProps(128, 128, 0, 33023, 255, 0)
		moveCircleToTarget()
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		for i=1,25 do
			circleMoveAndResize(0, 0, 2)
			circleUpdate()
			showFrame(0)
		end
		changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
		for i=1,16 do
			circleMoveAndResize(0, 0, 2)
			circleUpdate()
			changeSprite2PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
			showFrame(0)
		end
	end
end
-- GrandTrain 1
BattleAnimEffect[203]=||do
-- GrandTrain 1
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(1)
	waitForScanline(160)
	setBlend(1026, 17)
	set_BG12_mask_register(60)
	for i=1,138 do
		rotatePalette{numcolors=7, offset=1, speed=2, paletteIndex=1}
		showFrame(0)
	end
	endScript()
end
-- GrandTrain 2
BattleAnimEffect[212]=||do
-- GrandTrain 2
	setSpeedAndAlign(0, 160)
	moveThreadToThisThreadPos(3)
	setAllObjsSpriteData(32)
	initTriangle(128, 80, 0, 0)
	showFrame(0)
	setThreadVisible(3, false) -- 80
	playSound(0x00) panCenter()
	for i=1,57 do
		modifyTriangle(0, 0, 3, 4)
		rotateTriangle3D()
		showFrame(0)
	end
	for i=1,49 do
		modifyTriangle(0, 0, 0, 4)
		rotateTriangle3D()
		showFrame(0)
	end
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	changeSprite3PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		changeSprite3PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		modifyTriangle(0, 0, 0, 4)
		rotateTriangle3D()
		showFrame(0)
	end
	endScript()
end
-- Wild Fang 0
BattleAnimEffect[480]=||do
-- Wild Fang 0
	setSpeedAndAlign(0, 0)
	for i=1,8 do
		move(ctx().ent, 4, 32)
	end
	_101555()
	playSound(0xc3)
	setAnimSpeed(5)
	showFrame(1)
	showFrame(3)
	showFrame(4)
	showFrame(3)
	showFrame(1)
	setAnimSpeed(2)
	_101555()
	endScript()
end
_101555=||do
	for i=1,5 do
		playSoundDefault()
		move(ctx().ent, 3, 4)
		showFrame(0)
		move(ctx().ent, 3, 4)
		showFrame(0)
		move(ctx().ent, 3, 4)
		showFrame(0)
		move(ctx().ent, 3, 4)
		showFrame(0)
		move(ctx().ent, 3, 4)
		showFrame(1)
		move(ctx().ent, 3, 4)
		showFrame(1)
		move(ctx().ent, 3, 4)
		showFrame(1)
		move(ctx().ent, 3, 4)
		showFrame(1)
		move(ctx().ent, 3, 4)
		showFrame(2)
		move(ctx().ent, 3, 4)
		showFrame(2)
		move(ctx().ent, 3, 4)
		showFrame(2)
		move(ctx().ent, 3, 4)
		showFrame(2)
	end
end
-- Takedown 0
BattleAnimEffect[484]=||do
-- Takedown 0
	setSpeedAndAlign(0, 0)
	for i=1,8 do
		move(ctx().ent, 4, 32)
	end
	_101555()
	unpauseLayer(128)
	_101555()
	endScript()
end
-- Takedown 1
BattleAnimEffect[485]=||do
-- Takedown 1
	setSpeedAndAlign(64, 32)
	playSound(0x94)
	for k=0,2+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
-- L? Pearl 0
BattleAnimEffect[393]=||do
-- L? Pearl 0
	setSpeedAndAlign(16, 0)
	for i=1,5 do
		move(ctx().ent, 7, 32)
	end
	playSoundDefault()
	for i=1,10 do
		move(ctx().ent, 0, 16)
		showFrame(4)
	end
	showFrame(3)
	showFrame(2)
	showFrame(1)
	showFrame(0)
	updateSpriteLayerPriorityBasedOnTarget()
	setThreadLayer(1)
	lqpearl()
	playSound(0x85)
	setAnimSpeed(4)
	for k=0,12+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
-- Aero 1
BattleAnimEffect[397]=||do
-- Aero 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(1)
	setAllObjsSpriteData(32)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeSprite3PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	waitForScanline(160)
	setBlend(1282, 18)
	playSoundDefault()
	setScrollHDMA(2, 0x02)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	for i=1,32 do
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		changeSprite3PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette{numcolors=7, offset=1, speed=1, paletteIndex=1}
		showFrame(0)
	end
	for i=1,129 do
		rotatePalette{numcolors=7, offset=1, speed=1, paletteIndex=1}
		showFrame(0)
	end
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		changeSprite3PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette{numcolors=7, offset=1, speed=1, paletteIndex=1}
		showFrame(0)
	end
	waitForScanline(160)
	setScrollHDMA(2, 0x05)
	endScript()
end
-- Aero 2
BattleAnimEffect[401]=||do
-- Aero 2
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(3)
	showFrame(0)
	setThreadVisible(3, false) -- 80
	for i=1,193 do
		scrollBG3Random(0)
		showFrame(0)
	end
	clear_BG3_HDMA_scrolldata()
	endScript()
end
-- Aero 0, Cyclonic 0
BattleAnimEffect[407]=BattleAnimEffect[423]:=||do
-- Aero 0, Cyclonic 0
	setSpeedAndAlign(0, 32)
	for i=1,16 do
		showFrame(31)
	end
	setAnimSpeed(3)
	setTargetSprite(22, 70)
	for i=1,7 do
		showFrame(0)
		showFrame(1)
		showFrame(2)
	end
	setTargetSprite(0, 0)
	endScript()
end
-- Big Guard 0
BattleAnimEffect[434]=||do
-- Big Guard 0
	setSpeedAndAlign(0, 32)
	if ctx().threadIndex == 0 then
		playSoundDefault()
		for k=0,9+1 do ctx().frameIndexOffset=k
			showFrame(0)
			showFrame(0)
			showFrame(0)
			showFrame(0)
		end
	elseif ctx().threadIndex == 1 then
		move(ctx().ent, 2, 8)
		for i=1,29 do
			showFrame(31)
		end
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		for i=1,65 do
			rotatePalette(13335)
			showFrame(0)
		end
	end
end

BattleAnimEffect[386]=||do
	setSpeedAndAlign(32, 32)
	for i=1,21 do
		showFrame(31)
	end
	for k=0,9+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
-- Train 1
BattleAnimEffect[387]=||do
-- Train 1
	setSpeedAndAlign(0, 160)
	moveThreadToThisThreadPos(1)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	showFrame(0)
	setThreadVisible(1, false) -- 160
	playSoundDefault()
	for i=1,32 do
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12567)
		showFrame(0)
	end
	for i=1,73 do
		rotatePalette(12567)
		showFrame(0)
	end
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12567)
		showFrame(0)
	end
	endScript()
end
-- Train 2
BattleAnimEffect[388]=||do
-- Train 2
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(3)
	setAllObjsSpriteData(32)
	initTriangle(128, 80, 0, 0)
	showFrame(0)
	setThreadVisible(3, false) -- 80
	for i=1,57 do
		modifyTriangle(0, 0, 3, 4)
		rotateTriangle3D()
		showFrame(0)
	end
	for i=1,49 do
		modifyTriangle(0, 0, 0, 4)
		rotateTriangle3D()
		showFrame(0)
	end
	changeSprite3PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,32 do
		changeSprite3PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		modifyTriangle(0, 0, 0, 4)
		rotateTriangle3D()
		showFrame(0)
	end
	endScript()
end
-- Aqua Rake 1
BattleAnimEffect[399]=||do
-- Aqua Rake 1
	setSpeedAndAlign(64, 32)
	setAllObjsSpriteData(32)
	playSoundDefault()
	for k=0,13+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for k=0,13+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
-- CleanSweep 1
BattleAnimEffect[384]=||do
-- CleanSweep 1
	setSpeedAndAlign(0, 32)
	playSoundDefault()
	setAllObjsSpriteData(48)
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(1)
	move(ctx().ent, 1, 32)
	move(ctx().ent, 1, 32)
	move(ctx().ent, 1, 16)
	for i=1,37 do
		move(ctx().ent, 6, 1)
		move(ctx().ent, 4, 2)
		waitAndIncFrame(2, 4)
		showFrame(11)
		move(ctx().ent, 3, 2)
		waitAndIncFrame(2, 4)
		showFrame(11)
	end
	for i=1,9 do
		move(ctx().ent, 6, 3)
		move(ctx().ent, 4, 2)
		waitAndIncFrame(2, 4)
		showFrame(11)
		move(ctx().ent, 6, 3)
		move(ctx().ent, 3, 2)
		waitAndIncFrame(2, 4)
		showFrame(11)
	end
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=false}
	initScrollWave(65, 66)
	for i=1,9 do
		waitAndIncFrame(2, 4)
		updateScrollWave(66)
		waitForScanline(160)
		changeBackgroundPaletteSub{func='add', intensity=0x04, red=true, green=true, blue=false}
		showFrame(11)
	end
	resetFrameOffset()
	waitForScanline(160)
	setScrollHDMA(0, 0x03)
	moveThreadToThisThreadPos(1)
	set_BG12_mask_register(51)
	for i=1,9 do
		move(ctx().ent, 4, 32)
	end
	setAllObjsSpriteData(32)
	_101725()
	_101725()
	setMainScreenDesignation(18)
	for i=1,32 do
		changeBackgroundPaletteSub{func='sub', intensity=0x04, red=true, green=true, blue=false}
		updateScrollWave(66)
		showFrame(15)
	end
	waitForScanline(160)
	initScrollWave(64, 64)
	updateScrollWave(66)
	endScript()
end
_101725=||do
	for k=0,9+1 do ctx().frameIndexOffset=k
		updateScrollWave(66)
		move(ctx().ent, 3, 4)
		showFrame(0)
		updateScrollWave(66)
		move(ctx().ent, 3, 4)
		showFrame(0)
		updateScrollWave(66)
		move(ctx().ent, 3, 4)
		showFrame(0)
		updateScrollWave(66)
		move(ctx().ent, 3, 4)
		showFrame(0)
		updateScrollWave(66)
		move(ctx().ent, 3, 4)
		showFrame(0)
		updateScrollWave(66)
		move(ctx().ent, 3, 4)
		showFrame(0)
	end
end
-- Wall 0
BattleAnimEffect[249]=||do
-- Wall 0
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	setThreadSpriteTilePriorityTo(0)
	for i=1,65 do
		showFrame(31)
	end
	playSoundDefault()
	for i=1,65 do
		showFrame(0)
	end
	setAnimSpeed(5)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	showFrame(5)
	showFrame(6)
	showFrame(7)
	endScript()
end
-- Wall 1
BattleAnimEffect[250]=||do
-- Wall 1
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	setAllObjsSpriteData(32)
	moveSpriteTo(128, 80)
	playSound(0x18) panCenter()
	changeSprite2PaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	for i=1,32 do
		changeSprite2PaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(46103)
		showFrame(0)
	end
	setThreadVisible(1, false) -- 160
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,16 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=false, green=true, blue=true}
		rotatePalette(46103)
		showFrame(15)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=false, green=true, blue=false}
		rotatePalette(46103)
		showFrame(15)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=false, blue=false}
		rotatePalette(46103)
		showFrame(15)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=false, green=false, blue=true}
		rotatePalette(46103)
		showFrame(15)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=false, green=true, blue=false}
		rotatePalette(46103)
		showFrame(15)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=false, blue=false}
		rotatePalette(46103)
		showFrame(15)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=false, green=true, blue=false}
		rotatePalette(46103)
		showFrame(15)
	end
	for i=1,129 do
		rotatePalette(46103)
		showFrame(0)
	end
	playSound(0x18)
	for i=1,16 do
		changeSprite2PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(46103)
		showFrame(0)
		changeSprite2PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(46103)
		showFrame(15)
	end
	endScript()
end
-- 🔵Bserk 0
BattleAnimEffect[176]=||do
-- 🔵Bserk 0
	setSpeedAndAlign(48, 32)
	setFixedDrawOrder(1)
	playSound(0xd3)
	for k=0,6+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	playSound(0x47)
	showFrame(8)
	showFrame(9)
	showFrame(10)
	showFrame(11)
	setAnimSpeed(2)
	waitForScanline(160)
	setBlend(256, 0)
	playSound(0x67)
	updateRainbowGradient(11)
	_101823()
	updateRainbowGradient(7)
	_101823()
	updateRainbowGradient(3)
	_101823()
	for i=1,65 do
		updateRainbowGradient(0)
		showFrame(31)
	end
	updateRainbowGradient(3)
	_101823()
	updateRainbowGradient(7)
	_101823()
	updateRainbowGradient(11)
	_101823()
	updateRainbowGradient(15)
	_101823()
	clearFixedColorValueHDMAData()
	endScript()
end
_101823=||do
	for i=1,8 do
		updateRainbowGradient(0)
		showFrame(31)
	end
end
-- 🔴Bio 0
BattleAnimEffect[201]=||do
-- 🔴Bio 0
	setSpeedAndAlign(0, 32)
	playSoundDefault()
	if ctx().threadIndex == 0 then
		setThreadSpriteTilePriorityTo(3)
		setAnimSpeed(6)
		showFrame(0)
		showFrame(1)
		showFrame(2)
		showFrame(3)
		showFrame(4)
		showFrame(5)
		showFrame(6)
	elseif ctx().threadIndex == 1 then
		waitForScanline(160)
		setBlend(0, 0)
		changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		waitForScanline(160)
		setScrollHDMA(0, 0x06)
		initScrollWave(129, 196)
		setAnimSpeed(2)
		for i=1,17 do
			updateScrollWave(196)
			showFrame(0)
			showFrame(0)
		end
		waitForScanline(160)
		setBlend(258, 18)
		for i=1,4 do
			changeSprite2PaletteSub{func='add', intensity=0x04, red=true, green=true, blue=true}
			updateScrollWave(196)
			showFrame(0)
			changeSprite2PaletteSub{func='add', intensity=0x04, red=true, green=true, blue=true}
			showFrame(0)
		end
		waitForScanline(160)
		setScrollHDMA(0, 0x03)
		clear_BG1_HDMA_scrolldata()
	end
end
-- WATER_SPLASH_SPRITE 0
BattleAnimEffect[547]=||do
-- WATER_SPLASH_SPRITE 0
	setSpeedAndAlign(0, 32)
	moveSpriteTo(96, 96)
	move(ctx().ent, 3, 8)
	if ctx().threadIndex == 1 then
	elseif ctx().threadIndex == 2 then
		move(ctx().ent, 3, 16)
	elseif ctx().threadIndex == 3 then
		move(ctx().ent, 4, 16)
	else
		return
	end
	setAnimSpeed(5)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	showFrame(5)
	showFrame(6)
	showFrame(1)
	showFrame(0)
	endScript()
end
-- WATER_SPLASH_BG1 1
BattleAnimEffect[546]=||do
-- WATER_SPLASH_BG1 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveSpriteTo(96, 96)
	for i=1,54 do
		showFrame(15)
	end
	move(ctx().ent, 0, 8)
	setAnimSpeed(5)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	showFrame(5)
	showFrame(6)
	showFrame(1)
	showFrame(0)
	endScript()
end
-- 🔴Pearl 0
BattleAnimEffect[228]=||do
-- 🔴Pearl 0
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	for i=1,16 do
		showFrame(31)
	end
	circleReset()
	move(ctx().ent, 6, 32)
	move(ctx().ent, 6, 32)
	move(ctx().ent, 6, 32)
	move(ctx().ent, 6, 32)
	move(ctx().ent, 6, 32)
	if ctx().threadIndex == 0 then
		playSoundDefault()
		moveToPolar(0x40, 0x00)
	elseif ctx().threadIndex == 1 then
		moveToPolar(0x40, 0x55)
	elseif ctx().threadIndex == 2 then
		moveToPolar(0x40, 0xaa)
	else
		return
	end
	for i=1,161 do
		moveToPolar(0x00, 0x04)
		move(ctx().ent, 1, 1)
		updateRotatingSpriteLayerPriority()
		showFrame(0)
	end
	moveToPolar(0xc0, 0x04)
	unpauseLayer(128)
	setAnimSpeed(3)
	move(ctx().ent, 5, 16)
	for i=1,3 do
		moveRandomly(31, 31)
		showFrame(1)
		showFrame(2)
		showFrame(3)
		showFrame(4)
		showFrame(5)
		showFrame(6)
		showFrame(7)
		showFrame(8)
	end
	endScript()
end
-- 🔴Pearl 1
BattleAnimEffect[229]=||do
-- 🔴Pearl 1
	setSpeedAndAlign(32, 32)
	for k=0,12+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	changeBackgroundPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	for k=0,12+1 do ctx().frameIndexOffset=k
		showFrame(0)
		changeBackgroundPaletteAdd{func='add', intensity=0x02, red=true, green=true, blue=true}
	end
	setAnimSpeed(2)
	for i=1,33 do
		showFrame(15)
	end
	for i=1,28 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(15)
	end
	endScript()
end
-- 🔴Pearl 2
BattleAnimEffect[230]=||do
-- 🔴Pearl 2
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	holyInitBG3ScrollX()
	holyInitBG3ScrollY()
	changeSprite3PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	moveThreadToThisThreadPos(3)
	holyUpdateBG3Scroll()
	setScrollHDMA(2, 0x02)
	setBGScreenPos(66)
	showFrame(0)
	setBGScreenPos(65)
	showFrame(0)
	setBGScreenPos(67)
	showFrame(0)
	for i=1,8 do
		changeBackgroundPaletteSub{func='add', intensity=0x02, red=true, green=true, blue=false}
		showFrame(0)
	end
	for i=1,32 do
		changeSprite3PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		holyUpdateBG3Scroll()
		showFrame(0)
	end
	for i=1,225 do
		holyUpdateBG3Scroll()
		showFrame(0)
	end
	for i=1,32 do
		changeSprite3PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		holyUpdateBG3Scroll()
		showFrame(0)
	end
	setBGScreenPos(65)
	showFrame(9)
	setBGScreenPos(66)
	showFrame(9)
	setBGScreenPos(67)
	showFrame(9)
	setScrollHDMA(2, 0x05)
	clear_BG3_HDMA_scrolldata()
	endScript()
end
-- 🔴Ice 3 0
BattleAnimEffect[224]=||do
-- 🔴Ice 3 0
	setSpeedAndAlign(32, 32)
	setFixedDrawOrder(1)
	playSoundDefault()
	move(ctx().ent, 1, 8)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	showFrame(5)
	showFrame(6)
	showFrame(7)
	showFrame(8)
	showFrame(9)
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	showFrame(10)
	changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
	showFrame(11)
	changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
	showFrame(12)
	changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
	showFrame(13)
	changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
	showFrame(14)
	changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
	showFrame(15)
	changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
	showFrame(16)
	changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
	showFrame(17)
	changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
	showFrame(18)
	showFrame(19)
	showFrame(20)
	showFrame(21)
	showFrame(22)
	setAnimSpeed(2)
	showFrame(31)
	showFrame(31)
	showFrame(31)
	alignBottomOfThreadWithBottomOfTarget()
	move(ctx().ent, 1, 16)
	setThreadLayer(1)
	updateSpriteLayerPriorityBasedOnTarget()
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	waitForScanline(160)
	setBlend(258, 18)
	waitForScanline(160)
	setBlend(258, 16)
	for i=1,16 do
		showFrame(0)
	end
	waitForScanline(160)
	setBlend(258, 18)
	for i=1,8 do
		changeSprite2PaletteSub{func='add', intensity=0x04, red=true, green=true, blue=true}
		showFrame(0)
	end
	endScript()
end
-- 🔴Fire 3 0
BattleAnimEffect[196]=||do
-- 🔴Fire 3 0
	setSpeedAndAlign(0, 0)
	setFixedDrawOrder(1)
	for i=1,5 do
		move(ctx().ent, 7, 32)
	end
	if ctx().threadIndex == 0 then
		playSoundDefault()
		for i=1,20 do
			move(ctx().ent, 0, 8)
			showFrame(0)
		end
		setAnimSpeed(4)
		changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=false, blue=false}
		waitForScanline(160)
		setBlend(0, 0)
		changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
		setThreadLayer(1)
		updateSpriteLayerPriorityBasedOnTarget()
		showFrame(0)
		showFrame(1)
		showFrame(2)
		showFrame(3)
		showFrame(4)
		showFrame(5)
		setAnimSpeed(2)
		waitForScanline(160)
		setBlend(258, 18)
		move(ctx().ent, 6, 16)
		for i=1,8 do
			changeSprite2PaletteSub{func='add', intensity=0x04, red=true, green=true, blue=true}
			changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=false, blue=false}
			showFrame(6)
		end
	elseif ctx().threadIndex == 1 then
		showFrame(31)
		for i=1,20 do
			move(ctx().ent, 0, 8)
			showFrame(1)
		end
	elseif ctx().threadIndex == 2 then
		showFrame(31)
		showFrame(31)
		for i=1,20 do
			move(ctx().ent, 0, 8)
			showFrame(2)
		end
	elseif ctx().threadIndex == 3 then
		showFrame(31)
		showFrame(31)
		showFrame(31)
		for i=1,20 do
			move(ctx().ent, 0, 8)
			showFrame(3)
		end
	end
end
-- 🔵Sleep 1
BattleAnimEffect[237]=||do
-- 🔵Sleep 1
	setSpeedAndAlign(0, 32)
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	setThreadVisible(1, false) -- 160
	for i=1,8 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(15)
	end
	for i=1,129 do
		showFrame(15)
	end
	for i=1,8 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(15)
	end
	endScript()
end
-- 🔵Sleep 0
BattleAnimEffect[168]=||do
-- 🔵Sleep 0
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	move(ctx().ent, 6, 16)
	if ctx().threadIndex == 0 then
		playSoundDefault()
		for i=1,65 do
			showFrame(0)
		end
		return endScript()
	elseif ctx().threadIndex == 1 then
	elseif ctx().threadIndex == 2 then
		move(ctx().ent, 3, 8)
	elseif ctx().threadIndex == 3 then
		return
	end
	move(ctx().ent, 4, 8)
	move(ctx().ent, 1, 8)
	for k=0,5+1 do ctx().frameIndexOffset=k
		move(ctx().ent, 1, 1)
		showFrame(1)
		move(ctx().ent, 1, 1)
		showFrame(1)
		move(ctx().ent, 1, 1)
		showFrame(1)
		move(ctx().ent, 1, 1)
		showFrame(1)
		move(ctx().ent, 1, 1)
		showFrame(1)
		move(ctx().ent, 1, 1)
		showFrame(1)
	end
end
-- 🔵Slow 2 1
BattleAnimEffect[214]=||do
-- 🔵Slow 2 1
	setSpeedAndAlign(0, 32)
	waitForScanline(160)
	setBlend(1026, 18)
	endScript()
end
-- 🔵Safe 1
BattleAnimEffect[213]=||do
-- 🔵Safe 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	for i=1,32 do
		rotatePalette{numcolors=7, offset=1, speed=3, paletteIndex=1}
		showFrame(0)
	end
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,32 do
		rotatePalette{numcolors=7, offset=1, speed=3, paletteIndex=1}
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	endScript()
end
-- 🔵Safe 0
BattleAnimEffect[169]=||do
-- 🔵Safe 0
	setSpeedAndAlign(0, 32)
	playSoundDefault()
	for i=1,65 do
		showFrame(31)
	end
	setAnimSpeed(7)
	for k=0,4+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
-- 🔴Demi 0, 🔴Quartr 0, Reflect??? 0
BattleAnimEffect[211]=||do
-- 🔴Demi 0, 🔴Quartr 0, Reflect??? 0
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	if not attackHit() then return endScript() end
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	if ctx().threadIndex == 0 then
		playSoundDefault()
		repeat
			updateVecWave()
			showFrame(3)
		until moveAlongVecUntil(2)
		updateVecWave()
		showFrame(4)
		move(ctx().ent, 5, 8)
		showFrame(5)
		showFrame(6)
		showFrame(7)
		for i=1,65 do
			showFrame(7)
		end
		setAnimSpeed(4)
		showFrame(7)
		showFrame(6)
		showFrame(5)
		move(ctx().ent, 2, 8)
		showFrame(4)
		showFrame(3)
		showFrame(2)
		showFrame(1)
		showFrame(0)
	elseif ctx().threadIndex == 1 then
		repeat
			updateVecWave()
			showFrame(2)
		until moveAlongVecUntil(2)
		updateVecWave()
	elseif ctx().threadIndex == 2 then
		repeat
			updateVecWave()
			showFrame(1)
		until moveAlongVecUntil(2)
		updateVecWave()
	end
end
-- Step Mine 1
BattleAnimEffect[167]=||do
-- Step Mine 1
	setSpeedAndAlign(0, 32)
	moveToAttacker_85()
	updateSpriteLayerPriorityBasedOnAttacker()
	showFrame(0)
	showFrame(0)
	showFrame(0)
	showFrame(0)
	showFrame(1)
	showFrame(1)
	showFrame(1)
	showFrame(1)
	showFrame(2)
	showFrame(2)
	showFrame(2)
	showFrame(2)
	showFrame(3)
	showFrame(3)
	showFrame(3)
	showFrame(3)
	for i=1,40 do
		move(ctx().ent, 6, 4)
		showFrame(3)
	end
	endScript()
end
-- Storm 0
BattleAnimEffect[545]=||do
-- Storm 0
	setSpeedAndAlign(0, 32)
	setTargetSpriteTilePriority()
	showFrame(31)
	endScript()
end
-- Storm 1
BattleAnimEffect[540]=||do
-- Storm 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(1)
	circleSeProps(128, 128, 0, 33023, 255, 0)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	circleMoveToAttacker()
	playSoundDefault()
	for i=1,43 do
		circleMove(-2, 0)
		circleMoveAndResize(0, 0, 2)
		rotatePalette(12566)
		waitForScanline(216)
		circleUpdate()
		showFrame(0)
	end
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,49 do
		circleMove(-2, 0)
		circleMoveAndResize(0, 0, 2)
		rotatePalette(12566)
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		waitForScanline(216)
		circleUpdate()
		showFrame(0)
	end
	endScript()
end
-- 7-Flush 1
BattleAnimEffect[544]=||do
-- 7-Flush 1
	setSpeedAndAlign(0, 0)
	setFixedDrawOrder(1)
	setThreadVisible(1, false) -- 160
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,16 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=false, green=true, blue=true}
		showFrame(15)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=false, green=true, blue=false}
		showFrame(15)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=false, blue=false}
		showFrame(15)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=false, green=false, blue=true}
		showFrame(15)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=false, green=true, blue=false}
		showFrame(15)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=false, blue=false}
		showFrame(15)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=false, green=true, blue=false}
		showFrame(15)
	end
	endScript()
end
-- 7-Flush 0
BattleAnimEffect[543]=||do
-- 7-Flush 0
	setSpeedAndAlign(0, 0)
	setThreadSpriteTilePriorityTo(0)
	playSoundDefault()
	if ctx().threadIndex == 0 then
		moveRandomly(0, 15)
	elseif ctx().threadIndex == 1 then
		moveRandomly(0, 15)
		move(ctx().ent, 3, 16)
	elseif ctx().threadIndex == 2 then
		moveRandomly(0, 15)
		move(ctx().ent, 4, 16)
	else
		return
	end
	playSoundDefault()
	for k=0,10+1 do ctx().frameIndexOffset=k
		-- unknown/nop 0x80 0x65
		showFrame(0)
		-- unknown/nop 0x80 0x65
		showFrame(0)
		-- unknown/nop 0x80 0x65
		showFrame(0)
	end
end
-- H-Bomb 0
BattleAnimEffect[541]=||do
-- H-Bomb 0
	setSpeedAndAlign(32, 32)
	for i=1,47 do
		showFrame(31)
	end
	move(ctx().ent, 5, 16)
	for i=1,2 do
		moveRandomly(31, 31)
		showFrame(0)
		showFrame(1)
		showFrame(2)
		showFrame(3)
		showFrame(4)
		showFrame(5)
		showFrame(6)
		showFrame(7)
		showFrame(8)
	end
	endScript()
end
-- H-Bomb 1
BattleAnimEffect[542]=||do
-- H-Bomb 1
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	setThreadVisible(1, false) -- 160
	moveThreadToThisThreadPos(1)
	playSoundDefault()
	waitForScanline(160)
	changeBackgroundPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,32 do
		changeBackgroundPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(15)
	end
	waitForScanline(160)
	set_MODE7_register(false, false)
	shrinkBG1AndMove(0,0, 64,80)
	shrinkBG1AndMove(0,0, 56,80)
	for i=1,4 do
		shrinkBG1AndMove(-64,-64, 0,0)
	end
	setMainScreenDesignation(16)
	setScreenMode(0x07)
	showFrame(15)
	setMainScreenDesignation(17)
	setAllObjsSpriteData(0)
	for i=1,96 do
		shrinkBG1AndMove(2,2, 0,-1)
		showFrame(15)
	end
	setAllObjsSpriteData(48)
	for i=1,96 do
		shrinkBG1AndMove(2,2, 0,-1)
		showFrame(15)
	end
	waitForScanline(160)
	setMainScreenDesignation(18)
	setScreenMode(0x01)
	for i=1,32 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(15)
	end
	_102ca0()
	endScript()
end
-- Chocobop 0
BattleAnimEffect[539]=||do
-- Chocobop 0
	setSpeedAndAlign(0, 0)
	setFixedDrawOrder(1)
	playSoundDefault()
	if ctx().threadIndex == 0 then
		move(ctx().ent, 1, 5)
	elseif ctx().threadIndex == 1 then
		setSpriteLayerPriority(1)
		move(ctx().ent, 4, 32)
		move(ctx().ent, 6, 8)
	else
		return
	end
	for i=1,8 do
		move(ctx().ent, 4, 32)
	end
	for i=1,64 do
		move(ctx().ent, 3, 4)
		waitAndIncFrame(2, 3)
		showFrame(0)
	end
	for i=1,8 do
		move(ctx().ent, 3, 4)
		waitAndIncFrame(2, 3)
		move(ctx().target, 3, 0x03)
		showFrame(0)
		move(ctx().ent, 3, 4)
		waitAndIncFrame(2, 3)
		move(ctx().target, 4, 0x03)
		showFrame(0)
	end
	for i=1,48 do
		move(ctx().ent, 3, 4)
		waitAndIncFrame(2, 3)
		showFrame(0)
	end
end
BattleAnimEffect[536]=||do
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	playSoundDefault()
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,16 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=false, blue=false}
		showFrame(31)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=false, green=true, blue=false}
		showFrame(31)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=false, blue=false}
		showFrame(31)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=false, green=false, blue=true}
		showFrame(31)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=false, green=true, blue=false}
		showFrame(31)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=false, blue=false}
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=false, green=false, blue=true}
		showFrame(31)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=false, blue=false}
		showFrame(31)
	end
	endScript()
end
-- Magnitude8 1
BattleAnimEffect[535]=||do
-- Magnitude8 1
	setSpeedAndAlign(0, 32)
	setThreadVisible(1, false) -- 160
	playSoundDefault()
	for i=1,16 do
		scrollBG(1, 0)
		showFrame(9)
		scrollBG(-1, 0)
		showFrame(9)
	end
	for i=1,33 do
		scrollBG(2, 0)
		showFrame(9)
		scrollBG(-2, 0)
		showFrame(9)
	end
	for i=1,16 do
		scrollBG(1, 0)
		showFrame(9)
		scrollBG(-1, 0)
		showFrame(9)
	end
	scrollBG(0, 0)
	playSound(0xff)
	endScript()
end
-- Soul Out 0
BattleAnimEffect[531]=||do
-- Soul Out 0
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	setVectorOffset(0)
	playSound(0x7a)
	repeat
		waitAndIncFrame(2, 4)
		showFrame(0)
	until moveAlongVecUntil(6)
	if ctx().targetIndex == 0 then
		playSoundDefault()
		unpauseLayer(128)
		for i=1,16 do
			move(ctx().ent, 0, 1)
			waitAndIncFrame(2, 4)
			showFrame(0)
		end
	elseif ctx().targetIndex == 1 then
		for i=1,16 do
			move(ctx().ent, 2, 1)
			waitAndIncFrame(2, 4)
			showFrame(0)
		end
	elseif ctx().targetIndex == 2 then
		for i=1,16 do
			move(ctx().ent, 5, 1)
			waitAndIncFrame(2, 4)
			showFrame(0)
		end
	elseif ctx().targetIndex == 3 then
		for i=1,16 do
			move(ctx().ent, 7, 1)
			waitAndIncFrame(2, 4)
			showFrame(0)
		end
	else
		return
	end
	for i=1,33 do
		waitAndIncFrame(2, 4)
		showFrame(0)
	end
end
-- Soul Out 1
BattleAnimEffect[534]=||do
-- Soul Out 1
	setSpeedAndAlign(0, 32)
	waitForScanline(160)
	setBlend(258, 18)
	updateSpriteLayerPriorityBasedOnTarget()
	setTargetSpriteTilePriority()
	if ctx().threadIndex == 0 then
		for i=1,32 do
			move(ctx().ent, 3, 1)
			showFrame(0)
		end
		changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
		for i=1,32 do
			move(ctx().ent, 3, 1)
			changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
			showFrame(0)
		end
	elseif ctx().threadIndex == 1 then
		for i=1,32 do
			move(ctx().ent, 3, 1)
			showFrame(1)
		end
		changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
		for i=1,32 do
			move(ctx().ent, 3, 1)
			changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
			showFrame(1)
		end
	elseif ctx().threadIndex == 2 then
		for i=1,32 do
			move(ctx().ent, 3, 1)
			showFrame(2)
		end
		changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
		for i=1,32 do
			move(ctx().ent, 3, 1)
			changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
			showFrame(2)
		end
	elseif ctx().threadIndex == 3 then
		for i=1,32 do
			move(ctx().ent, 3, 1)
			showFrame(3)
		end
		changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
		for i=1,32 do
			move(ctx().ent, 3, 1)
			changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
			showFrame(3)
		end
	end
end
-- Shock Wave 0
BattleAnimEffect[529]=||do
-- Shock Wave 0
	setSpeedAndAlign(16, 0)
	setThreadSpriteTilePriorityTo(0)
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	setVectorOffset(0)
	move(ctx().ent, 3, 32)
	move(ctx().ent, 3, 8)
	if ctx().threadIndex == 0 then
		waitForScanline(160)
		setBlend(514, 16)
		unpauseLayer(128)
		repeat
			playSoundDefault()
			showFrame(3)
			showFrame(4)
		until moveAlongVecUntil(16)
		moveToTargetPos()
		shockWave()
		move(ctx().ent, 3, 32)
		playSound(0x62)
		setAnimSpeed(5)
		showFrame(3)
		showFrame(4)
		showFrame(5)
		showFrame(6)
		setTargetSprite(22, 22)
		waitForScanline(160)
		setBlend(258, 18)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		for k=0,6+1 do ctx().frameIndexOffset=k
			showFrame(0)
		end
		setTargetSprite(0, 0)
	elseif ctx().threadIndex == 1 then
		for i=1,2 do
			showFrame(31)
		end
		repeat
			showFrame(4)
			showFrame(3)
		until moveAlongVecUntil(16)
	elseif ctx().threadIndex == 2 then
		for i=1,4 do
			showFrame(31)
		end
		repeat
			showFrame(3)
			showFrame(2)
		until moveAlongVecUntil(16)
	elseif ctx().threadIndex == 3 then
		for i=1,6 do
			showFrame(31)
		end
		repeat
			showFrame(2)
			showFrame(1)
		until moveAlongVecUntil(16)
	elseif ctx().threadIndex == 4 then
		for i=1,8 do
			showFrame(31)
		end
		repeat
			showFrame(1)
			showFrame(0)
		until moveAlongVecUntil(16)
	elseif ctx().threadIndex == 5 then
		for i=1,10 do
			showFrame(31)
		end
		repeat
			showFrame(0)
			showFrame(0)
		until moveAlongVecUntil(16)
	end
end
-- Phantasm 0
BattleAnimEffect[527]=||do
-- Phantasm 0
	setSpeedAndAlign(0, 0)
	for i=1,82 do
		showFrame(31)
	end
	playSoundDefault()
	for k=0,9+1 do ctx().frameIndexOffset=k
		showFrame(0)
		showFrame(0)
	end
	endScript()
end
-- Phantasm 2
BattleAnimEffect[528]=||do
-- Phantasm 2
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(3)
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	playSound(0xe3)
	for i=1,16 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(9)
	end
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeSprite3PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,8 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
		changeSprite3PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		showFrame(0)
	end
	for i=1,8 do
		changeBackgroundPaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		changeSprite3PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		showFrame(9)
	end
	for i=1,32 do
		showFrame(9)
	end
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeSprite3PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	playSound(0xcc)
	for i=1,8 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
		changeSprite3PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		showFrame(1)
	end
	for i=1,8 do
		changeBackgroundPaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		changeSprite3PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		showFrame(9)
	end
	for i=1,23 do
		showFrame(9)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(9)
	end
	endScript()
end
-- Zinger 1
BattleAnimEffect[533]=||do
-- Zinger 1
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(1)
	if not attackHit() then return endScript() end
	setThreadVisible(1, false) -- 160
	waitForScanline(160)
	setBlend(258, 18)
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	playSoundDefault()
	for i=1,16 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(15)
	end
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		move(ctx().ent, 3, 1)
		showFrame(15)
		move(ctx().ent, 3, 1)
		showFrame(15)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(15)
	end
	setMainScreenDesignation(18)
	attackerSetVisible(128)
	playSound(0xff)
end -- return
-- Cold Dust 1
BattleAnimEffect[523]=||do
-- Cold Dust 1
	setSpeedAndAlign(48, 0)
	waitForScanline(160)
	setBlend(258, 18)
	set_BG12_mask_register(51)
	for k=0,4+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
-- Cold Dust 0
BattleAnimEffect[522]=||do
-- Cold Dust 0
	setSpeedAndAlign(0, 32)
	if ctx().threadIndex == 0 then
		playSoundDefault()
		moveToAttacker_85()
		for i=1,5 do
			setFixedDrawOrder(1)
			setAttackerSprite(7, 7)
			showFrame(3)
			move(ctx().ent, 3, 8)
		end
		gravBombCalcVec()
		showFrame(3)
		moveVecGravBomb(8, 3)
		playSound(0x18)
		unpauseLayer(128)
		setAttackerSprite(0, 0)
	elseif ctx().threadIndex < 6 then
		setAnimSpeed(4)
		for i=1,2 do
			moveToFirstThread()
			showFrame(3)
			showFrame(2)
			showFrame(1)
			showFrame(0)
		end
		moveToTargetPos()
		move(ctx().ent, 5, 16)
		for i=1,8 do
			showFrame(31)
		end
		playSound(0x1e)
		setAnimSpeed(6)
		for i=1,5 do
			moveRandomly(31, 31)
			showFrame(4)
			showFrame(5)
			showFrame(6)
			showFrame(7)
		end
	end
end
-- Sneeze 0
BattleAnimEffect[521]=||do
-- Sneeze 0
	setSpeedAndAlign(0, 32)
	moveToAttacker_85()
	playSoundDefault()
	setThreadSpriteTilePriorityTo(0)
	setVecFromAttackerToTarget()
	setVectorOffset(0)
	rotatePalette(45335)
	repeat
		showFrame(0)
	until moveAlongVecUntil(6)
	for i=1,27 do
		move(ctx().target, 6, 0x06)
		move(ctx().target, 3, 0x04)
		move(ctx().ent, 3, 6)
		rotatePalette(12567)
		showFrame(0)
	end
	targetSetVisible(false)
	endScript()
end
-- N. Cross 2
BattleAnimEffect[520]=||do
-- N. Cross 2
	setSpeedAndAlign(0, 32)
	setThreadVisible(3, false) -- 80
	changeBackgroundPaletteAddAbs{intensity=0x00, red=false, green=false, blue=true}
	for i=1,8 do
		changeBackgroundPaletteAdd{func='add', intensity=0x02, red=false, green=false, blue=true}
		showFrame(9)
	end
	for i=1,129 do
		showFrame(9)
	end
	for i=1,8 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=false, green=false, blue=true}
		showFrame(9)
	end
	endScript()
end
-- ECHO_SCREEN 0, SMOKE_EXIT 0
BattleAnimEffect[516]=||do
-- ECHO_SCREEN 0, SMOKE_EXIT 0
	setSpeedAndAlign(64, 32)
	setThreadFacingDirToMatchAttacker()
	move(ctx().ent, 5, 16)
	moveRandomly(31, 31)
	playSoundDefault()
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	showFrame(5)
	moveRandomly(31, 31)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	showFrame(5)
	endScript()
end
-- SMOKE_BOMB 0
BattleAnimEffect[517]=||do
-- SMOKE_BOMB 0
	setSpeedAndAlign(64, 32)
	setThreadFacingDirToMatchAttacker()
	move(ctx().ent, 5, 16)
	moveRandomly(31, 31)
	playSoundDefault()
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	showFrame(5)
	moveRandomly(31, 31)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	if not attackHit() then
		showFrame(3)
		showFrame(4)
		showFrame(5)
		return endScript()
	end
	targetSetVisible(false)
	targetSetVisible(true)
	showFrame(3)
	showFrame(4)
	showFrame(5)
end -- return
-- GREEN_CHERRY 0
BattleAnimEffect[513]=||do
-- GREEN_CHERRY 0
	setSpeedAndAlign(48, 0)
	setThreadSpriteTilePriorityTo(0)
	playSoundDefault()
	for k=0,6+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
-- REMEDY 0
BattleAnimEffect[514]=||do
-- REMEDY 0
	setSpeedAndAlign(0, 0)
	setThreadSpriteTilePriorityTo(0)
	move(ctx().ent, 3, 16)
	if ctx().threadIndex == 0 then
		playSoundDefault()
	end
	if ctx().threadIndex >= 6 then
		return
	end
	for i=1,4 do
		moveRandomly(31, 0)
		-- unknown/nop 0x80 0x65
		showFrame(0)
		-- unknown/nop 0x80 0x65
		showFrame(0)
		-- unknown/nop 0x80 0x65
		showFrame(1)
		-- unknown/nop 0x80 0x65
		showFrame(1)
		-- unknown/nop 0x80 0x65
		showFrame(2)
		-- unknown/nop 0x80 0x65
		showFrame(2)
		-- unknown/nop 0x80 0x65
		showFrame(3)
		-- unknown/nop 0x80 0x65
		showFrame(3)
		for i=1,10 do
			move(ctx().ent, 6, 16)
			-- unknown/nop 0x80 0x65
			showFrame(3)
			-- unknown/nop 0x80 0x65
			showFrame(3)
		end
		move(ctx().ent, 1, 32)
		move(ctx().ent, 1, 32)
		move(ctx().ent, 1, 32)
		move(ctx().ent, 1, 32)
		move(ctx().ent, 1, 32)
	end
end
-- ANTIDOTE 0, SOFT 0
BattleAnimEffect[512]=||do
-- ANTIDOTE 0, SOFT 0
	setSpeedAndAlign(64, 32)
	setThreadSpriteTilePriorityTo(0)
	setThreadFacingDirToMatchAttacker()
	move(ctx().ent, 5, 16)
	for i=1,2 do
		playSoundDefault()
		moveRandomly(31, 31)
		showFrame(0)
		showFrame(1)
		showFrame(2)
		showFrame(3)
		showFrame(4)
		showFrame(5)
	end
	endScript()
end
-- REVIVIFY 0, EYEDROP 0
BattleAnimEffect[515]=||do
-- REVIVIFY 0, EYEDROP 0
	setSpeedAndAlign(0, 0)
	if ctx().threadIndex == 0 then
		playSoundDefault()
		unpauseLayer(128)
		move(ctx().ent, 6, 32)
		move(ctx().ent, 6, 32)
		for i=1,32 do
			move(ctx().ent, 1, 2)
			showFrame(0)
		end
		for i=1,8 do
			eyedropUpdate(32, 4, 128)
			move(ctx().ent, 3, 1)
			showFrame(0)
		end
		for i=1,8 do
			eyedropUpdate(32, 4, 128)
			move(ctx().ent, 3, 1)
			showFrame(1)
		end
		for i=1,8 do
			eyedropUpdate(32, 4, 128)
			move(ctx().ent, 3, 1)
			showFrame(2)
		end
		for i=1,8 do
			eyedropUpdate(32, 4, 128)
			move(ctx().ent, 3, 1)
			showFrame(3)
		end
	elseif ctx().threadIndex == 1 then
		for i=1,32 do
			showFrame(31)
		end
		for i=1,8 do
			eyedropUpdate(32, 4, 128)
			move(ctx().ent, 4, 1)
			showFrame(0)
		end
		for i=1,8 do
			eyedropUpdate(32, 4, 128)
			move(ctx().ent, 4, 1)
			showFrame(1)
		end
		for i=1,8 do
			eyedropUpdate(32, 4, 128)
			move(ctx().ent, 4, 1)
			showFrame(2)
		end
		for i=1,8 do
			eyedropUpdate(32, 4, 128)
			move(ctx().ent, 4, 1)
			showFrame(3)
		end
	elseif ctx().threadIndex == 2 then
		for i=1,32 do
			showFrame(31)
		end
		for i=1,4 do
			eyedropUpdate(32, 4, 128)
			move(ctx().ent, 0, 1)
			showFrame(0)
			eyedropUpdate(32, 4, 128)
			showFrame(0)
		end
		for i=1,4 do
			eyedropUpdate(32, 4, 128)
			move(ctx().ent, 0, 1)
			showFrame(1)
			eyedropUpdate(32, 4, 128)
			showFrame(1)
		end
		for i=1,4 do
			eyedropUpdate(32, 4, 128)
			move(ctx().ent, 0, 1)
			showFrame(2)
			eyedropUpdate(32, 4, 128)
			showFrame(2)
		end
		for i=1,4 do
			eyedropUpdate(32, 4, 128)
			move(ctx().ent, 0, 1)
			showFrame(3)
			eyedropUpdate(32, 4, 128)
			showFrame(3)
		end
	elseif ctx().threadIndex == 3 then
		for i=1,32 do
			showFrame(31)
		end
		for i=1,4 do
			eyedropUpdate(32, 4, 128)
			move(ctx().ent, 2, 1)
			showFrame(0)
			eyedropUpdate(32, 4, 128)
			showFrame(0)
		end
		for i=1,4 do
			eyedropUpdate(32, 4, 128)
			move(ctx().ent, 2, 1)
			showFrame(1)
			eyedropUpdate(32, 4, 128)
			showFrame(1)
		end
		for i=1,4 do
			eyedropUpdate(32, 4, 128)
			move(ctx().ent, 2, 1)
			showFrame(2)
			eyedropUpdate(32, 4, 128)
			showFrame(2)
		end
		for i=1,4 do
			eyedropUpdate(32, 4, 128)
			move(ctx().ent, 2, 1)
			showFrame(3)
			eyedropUpdate(32, 4, 128)
			showFrame(3)
		end
	elseif ctx().threadIndex == 4 then
		for i=1,32 do
			showFrame(31)
		end
		for i=1,4 do
			eyedropUpdate(32, 4, 128)
			move(ctx().ent, 5, 1)
			showFrame(0)
			eyedropUpdate(32, 4, 128)
			showFrame(0)
		end
		for i=1,4 do
			eyedropUpdate(32, 4, 128)
			move(ctx().ent, 5, 1)
			showFrame(1)
			eyedropUpdate(32, 4, 128)
			showFrame(1)
		end
		for i=1,4 do
			eyedropUpdate(32, 4, 128)
			move(ctx().ent, 5, 1)
			showFrame(2)
			eyedropUpdate(32, 4, 128)
			showFrame(2)
		end
		for i=1,4 do
			eyedropUpdate(32, 4, 128)
			move(ctx().ent, 5, 1)
			showFrame(3)
			eyedropUpdate(32, 4, 128)
			showFrame(3)
		end
	elseif ctx().threadIndex == 5 then
		for i=1,32 do
			showFrame(31)
		end
		for i=1,4 do
			eyedropUpdate(32, 4, 128)
			move(ctx().ent, 7, 1)
			showFrame(0)
			eyedropUpdate(32, 4, 128)
			showFrame(0)
		end
		for i=1,4 do
			eyedropUpdate(32, 4, 128)
			move(ctx().ent, 7, 1)
			showFrame(1)
			eyedropUpdate(32, 4, 128)
			showFrame(1)
		end
		for i=1,4 do
			eyedropUpdate(32, 4, 128)
			move(ctx().ent, 7, 1)
			showFrame(2)
			eyedropUpdate(32, 4, 128)
			showFrame(2)
		end
		for i=1,4 do
			eyedropUpdate(32, 4, 128)
			move(ctx().ent, 7, 1)
			showFrame(3)
			eyedropUpdate(32, 4, 128)
			showFrame(3)
		end
	end
end
-- FENIX_DOWN 0
BattleAnimEffect[511]=||do
-- FENIX_DOWN 0
	setSpeedAndAlign(64, 32)
	move(ctx().ent, 3, 16)
	if ctx().threadIndex == 0 then
		playSoundDefault()
	end
	moveRandomly(31, 15)
	move(ctx().ent, 6, 25)
	for i=1,3 do
		move(ctx().ent, 1, 1)
		showFrame(3)
		move(ctx().ent, 1, 1)
		showFrame(2)
		move(ctx().ent, 1, 1)
		showFrame(1)
		move(ctx().ent, 1, 1)
		showFrame(0)
		move(ctx().ent, 1, 1)
		showFrame(0)
		move(ctx().ent, 1, 1)
		showFrame(1)
		move(ctx().ent, 1, 1)
		showFrame(2)
		move(ctx().ent, 1, 1)
		showFrame(3)
		move(ctx().ent, 1, 1)
		showFrame(4)
		move(ctx().ent, 1, 1)
		showFrame(4)
	end
	showFrame(5)
	showFrame(6)
	showFrame(7)
	showFrame(8)
	if ctx().threadIndex == 5 then
		playSound(0xff)
	end
end
-- MEGALIXIR 0
BattleAnimEffect[518]=||do
-- MEGALIXIR 0
	setSpeedAndAlign(0, 32)
	setThreadSpriteTilePriorityTo(0)
	circleReset()
	if ctx().threadIndex == 0 then
		playSoundDefault()
		moveToPolar(0x28, 0x00)
		for i=1,65 do
			moveToPolar(0x00, 0xfc)
			updateRotatingSpriteLayerPriority()
			waitAndIncFrame(4, 8)
			-- unknown/nop 0x80 0x65
			showFrame(0)
		end
	elseif ctx().threadIndex == 1 then
		moveToPolar(0x28, 0x80)
		for i=1,65 do
			moveToPolar(0x00, 0xfc)
			updateRotatingSpriteLayerPriority()
			waitAndIncFrame(4, 8)
			showFrame(0)
		end
	end
end
-- ELIXIR 0
BattleAnimEffect[510]=||do
-- ELIXIR 0
	setSpeedAndAlign(0, 32)
	setThreadSpriteTilePriorityTo(0)
	circleReset()
	if ctx().threadIndex == 0 then
		playSoundDefault()
		moveToPolar(0x28, 0x00)
	elseif ctx().threadIndex == 1 then
		moveToPolar(0x28, 0x80)
	else
		return
	end
	for i=1,65 do
		moveToPolar(0x00, 0xfc)
		updateRotatingSpriteLayerPriority()
		waitAndIncFrame(4, 8)
		showFrame(0)
	end
end
-- X_POTION 2, X_ETHER 2, REVIVIFY 2, EYEDROP 2
BattleAnimEffect[519]=||do
-- X_POTION 2, X_ETHER 2, REVIVIFY 2, EYEDROP 2
	setSpeedAndAlign(0, 32)
	setThreadVisible(3, false) -- 80
	setFixedDrawOrder(1)
	waitForScanline(160)
	setBlend(256, 0)
	for i=1,65 do
		waitForScanline(160)
		updateRainbowGradient(0)
		showFrame(9)
	end
	for i=1,8 do
		waitForScanline(160)
		updateRainbowGradient(3)
		showFrame(9)
	end
	for i=1,8 do
		waitForScanline(160)
		updateRainbowGradient(6)
		showFrame(9)
	end
	for i=1,8 do
		waitForScanline(160)
		updateRainbowGradient(10)
		showFrame(9)
	end
	for i=1,8 do
		waitForScanline(160)
		updateRainbowGradient(14)
		showFrame(9)
	end
	clearFixedColorValueHDMAData()
	endScript()
end
-- X_POTION 0, X_ETHER 0
BattleAnimEffect[509]=||do
-- X_POTION 0, X_ETHER 0
	setSpeedAndAlign(64, 32)
	if ctx().threadIndex < 3 then
		setThreadFacingDirToMatchAttacker()
		move(ctx().ent, 5, 16)
		for i=1,2 do
			moveRandomly(31, 31)
			playSoundDefault()
			showFrame(0)
			showFrame(1)
			showFrame(2)
			showFrame(3)
			showFrame(4)
			showFrame(5)
			move(ctx().ent, 2, 8)
			showFrame(6)
			showFrame(7)
			move(ctx().ent, 5, 8)
		end
	end
end
-- POTION 0, ETHER 0
BattleAnimEffect[508]=||do
-- POTION 0, ETHER 0
	setSpeedAndAlign(64, 32)
	setThreadSpriteTilePriorityTo(0)
	setThreadFacingDirToMatchAttacker()
	move(ctx().ent, 5, 16)
	if ctx().threadIndex < 3 then
		for i=1,2 do
			moveRandomly(31, 31)
			playSoundDefault()
			showFrame(0)
			showFrame(1)
			move(ctx().ent, 2, 8)
			showFrame(2)
			showFrame(3)
			showFrame(4)
			showFrame(5)
			showFrame(6)
			move(ctx().ent, 5, 8)
		end
	end
end
-- TONIC 0, TINCTURE 0
BattleAnimEffect[507]=||do
-- TONIC 0, TINCTURE 0
	setSpeedAndAlign(64, 32)
	setThreadSpriteTilePriorityTo(0)
	setThreadFacingDirToMatchAttacker()
	move(ctx().ent, 5, 16)
	for i=1,2 do
		moveRandomly(31, 31)
		playSoundDefault()
		showFrame(0)
		showFrame(1)
		showFrame(2)
		showFrame(3)
		showFrame(4)
		showFrame(5)
		showFrame(6)
	end
	endScript()
end
-- THROW_INVIZ_EDGE 1
BattleAnimEffect[506]=||do
-- THROW_INVIZ_EDGE 1
	setSpeedAndAlign(0, 32)
	if not currentEntHasSteppedForwardToAttack() then _107067() end
	return _1048f5()
end
-- THROW_SHADOW_EDGE 0
BattleAnimEffect[504]=||do
-- THROW_SHADOW_EDGE 0
	showFrame(0)
	use8x8BG1Tiles()
	purifierInvizEdge()
	circleReset()
	if ctx().threadIndex == 0 then
		waitForScanline(160)
		setBlend(16642, 2)
		if not currentEntHasSteppedForwardToAttack() then
			_107019()
		end
		moveToPolar(0x20, 0x00)
	else
		if ctx().threadIndex == 1 then
			moveToPolar(0x20, 0x40)
		elseif ctx().threadIndex == 2 then
			moveToPolar(0x20, 0x80)
		elseif ctx().threadIndex == 3 then
			moveToPolar(0x20, 0xc0)
		else
			return
		end
		if not currentEntHasSteppedForwardToAttack() then
			move(ctx().ent, 3, 3)
		end
		showFrame(31)
		for i=1,7 do
			move(ctx().ent, 3, 3)
			showFrame(31)
		end
	end
	if ctx().targetIndex == 0 then
		setPalette(0x04)
		for i=1,129 do
			moveToPolar(0x00, 0xfc)
			updateRotatingSpriteLayerPriority()
			showFrame(0)
		end
	elseif ctx().targetIndex == 1 then
		setPalette(0x05)
		for i=1,129 do
			moveToPolar(0x00, 0xfc)
			updateRotatingSpriteLayerPriority()
			showFrame(1)
		end
	elseif ctx().targetIndex == 2 then
		setPalette(0x06)
		for i=1,129 do
			moveToPolar(0x00, 0xfc)
			updateRotatingSpriteLayerPriority()
			showFrame(2)
		end
	elseif ctx().targetIndex == 3 then
		setPalette(0x07)
		for i=1,129 do
			moveToPolar(0x00, 0xfc)
			updateRotatingSpriteLayerPriority()
			showFrame(3)
		end
	end
end

-- Bolt Edge 2, THROW_BOLT_EDGE 2
BattleAnimEffect[505]=||do
-- Bolt Edge 2, THROW_BOLT_EDGE 2
	setSpeedAndAlign(0, 32)
	if not currentEntHasSteppedForwardToAttack() then
		for i=1,8 do
			showFrame(9)
		end
	end
	moveThreadToThisThreadPos(3)
	for i=1,13 do
		showFrame(9)
	end
	for k=0,7+1 do ctx().frameIndexOffset=k
		showFrame(0)
		showFrame(0)
		showFrame(0)
	end
	endScript()
end
-- Bolt Edge 1, THROW_BOLT_EDGE 1
BattleAnimEffect[503]=||do
-- Bolt Edge 1, THROW_BOLT_EDGE 1
	setSpeedAndAlign(0, 32)
	if not currentEntHasSteppedForwardToAttack() then
		_107067()
	end
	playSoundDefault()
	moveThreadToThisThreadPos(1)
	for k=0,7+1 do ctx().frameIndexOffset=k
		showFrame(0)
		showFrame(0)
		showFrame(0)
	end
	endScript()
end
BattleAnimEffect[501]=||do
	setSpeedAndAlign(0, 32)
	if not currentEntHasSteppedForwardToAttack() then
		for i=1,8 do
			showFrame(31)
		end
	end
	changeBackgroundPaletteAddAbs{intensity=0x00, red=false, green=false, blue=true}
	for i=1,8 do
		changeBackgroundPaletteAdd{func='add', intensity=0x02, red=false, green=false, blue=true}
		showFrame(31)
	end
	moveSpriteTo(128, 72)
	for i=1,8 do
		move(ctx().ent, 4, 32)
	end
	for i=1,97 do
		moveRandomly(11, 3)
		move(ctx().ent, 3, 4)
		showFrame(0)
	end
	for i=1,8 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=false, green=false, blue=true}
		showFrame(31)
	end
	endScript()
end
-- THROW_WATER_EDGE 1
BattleAnimEffect[502]=||do
-- THROW_WATER_EDGE 1
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	if not currentEntHasSteppedForwardToAttack() then
		_107067()
	end
	moveThreadToThisThreadPos(1)
	playSoundDefault()
	for i=1,8 do
		move(ctx().ent, 4, 32)
	end
	for i=1,97 do
		moveRandomly(11, 3)
		move(ctx().ent, 3, 4)
		showFrame(0)
	end
	playSound(0xff)
	endScript()
end
-- Water Edge 1
BattleAnimEffect[649]=||do
-- Water Edge 1
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	if not currentEntHasSteppedForwardToAttack() then
		_107067()
	end
	moveThreadToThisThreadPos(1)
	playSoundDefault()
	for i=1,8 do
		move(ctx().ent, 4, 32)
	end
	for i=1,97 do
		moveRandomly(11, 3)
		move(ctx().ent, 3, 4)
		showFrame(0)
	end
	playSound(0xff)
	if not currentEntHasSteppedForwardToAttack() then
		_10708e()
	end
	endScript()
end
-- Fire Skean 1, THROW_FIRE_SKEAN 1
BattleAnimEffect[500]=||do
-- Fire Skean 1, THROW_FIRE_SKEAN 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	if not currentEntHasSteppedForwardToAttack() then
		_107067()
	end
	playSoundDefault()
	changeBackgroundPaletteSubAbs{intensity=0x00, red=false, green=true, blue=true}
	for i=1,8 do
		changeBackgroundPaletteSub{func='add', intensity=0x02, red=false, green=true, blue=true}
		showFrame(15)
	end
	moveThreadToThisThreadPos(1)
	setAnimSpeed(4)
	setAllObjsSpriteData(32)
	for k=0,11+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for i=1,8 do
		changeBackgroundPaletteSub{func='sub', intensity=0x02, red=false, green=true, blue=true}
		showFrame(15)
	end
	endScript()
end
BattleAnimEffect[475]=||do
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveToAttacker_85()
	move(ctx().ent, 1, 8)
	attackerPriority(0)
	calcVecFromAttackerToTarget()
	repeat
		showFrame(0)
	until moveCharAlongVecUntil(8, 0)
	attackerPriority(48)
	setAttackerSprite(55, 55)
	showFrame(31)
	cmd_e6()
	showFrame(8)
	showFrame(3)
	use8x8BG1Tiles()
	setAttackerSprite(0, 0)
	endScript()
end
-- TigerBreak 1
BattleAnimEffect[460]=||do
-- TigerBreak 1
	setSpeedAndAlign(0, 32)
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	move(ctx().ent, 1, 8)
	playSound(0x5b)
	setVectorOffset(0)
	repeat
		showFrame(0)
	until moveAlongVecInArcUntil(8)
	playSoundDefault()
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	for i=1,8 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		move(ctx().target, 3, 0x04)
		showFrame(15)
		changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		showFrame(15)
	end
	for i=1,4 do
		move(ctx().target, 4, 0x08)
		showFrame(15)
	end
	endScript()
end
BattleAnimEffect[487]=||do
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	setThreadSpriteTilePriorityTo(0)
	if isLeft() then
		moveSpriteTo(248, 96)
	else
		moveSpriteTo(8, 96)
	end
	if ctx().threadIndex == 0 then
		playSoundDefault()
		waitForScanline(160)
		setBlend(514, 16)
		for i=1,129 do
			move(ctx().ent, 3, 2)
			evilTootFader()
			use8x8BG1Tiles()
			showFrame(4)
			showFrame(0)
			moveInNarrowVertSineWave(4)
			showFrame(0)
		end
	elseif ctx().threadIndex == 1 then
		for i=1,129 do
			move(ctx().ent, 6, 1)
			move(ctx().ent, 3, 2)
			evilTootFader()
			use8x8BG1Tiles()
			showFrame(4)
			showFrame(0)
			moveInNarrowVertSineWave(4)
			showFrame(1)
		end
	elseif ctx().threadIndex == 2 then
		for i=1,129 do
			move(ctx().ent, 1, 1)
			move(ctx().ent, 3, 2)
			evilTootFader()
			use8x8BG1Tiles()
			showFrame(4)
			showFrame(0)
			moveInNarrowVertSineWave(4)
			showFrame(2)
		end
	end
end
-- Fader 1
BattleAnimEffect[499]=||do
-- Fader 1
	setSpeedAndAlign(0, 32)
	setAllObjsSpriteData(32)
	setFixedDrawOrder(1)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,8 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(15)
	end
	if isLeft() then
		moveSpriteTo(208, 128)
	else
		moveSpriteTo(48, 128)
	end
	playSoundDefault()
	for i=1,32 do
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		move(ctx().ent, 5, 1)
		evilTootFader()
		use8x8BG1Tiles()
		showFrame(4)
		showFrame(0)
		showFrame(0)
	end
	for i=1,65 do
		move(ctx().ent, 5, 1)
		evilTootFader()
		use8x8BG1Tiles()
		showFrame(4)
		showFrame(0)
		showFrame(0)
	end
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		move(ctx().ent, 5, 1)
		evilTootFader()
		use8x8BG1Tiles()
		showFrame(4)
		showFrame(0)
		showFrame(0)
	end
	for i=1,8 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(15)
	end
	endScript()
end
-- Tri-Dazer 1
BattleAnimEffect[496]=||do
-- Tri-Dazer 1
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(1)
	setAllObjsSpriteData(32)
	for i=1,72 do
		showFrame(15)
	end
	changeBackgroundPaletteAddAbs{intensity=0x00, red=false, green=false, blue=true}
	for i=1,8 do
		changeBackgroundPaletteAdd{func='add', intensity=0x01, red=false, green=false, blue=true}
		showFrame(15)
	end
	setAnimSpeed(7)
	for k=0,12+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	setAnimSpeed(2)
	for i=1,8 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=false, green=false, blue=true}
		showFrame(15)
	end
	endScript()
end
-- Tri-Dazer 2
BattleAnimEffect[497]=||do
-- Tri-Dazer 2
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(3)
	for i=1,80 do
		showFrame(9)
	end
	setAnimSpeed(7)
	for k=0,7+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
BattleAnimEffect[498]=||do
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	_1054b8()
	waitForScanline(160)
	setBlend(1282, 18)
	if isLeft() then
		moveSpriteTo(208, 72)
	else
		moveSpriteTo(48, 72)
	end
	_104ccb()
	playSoundDefault()
	for i=1,65 do
		showFrame(0)
	end
	_1054e7()
	endScript()
end
-- True Edge 2
BattleAnimEffect[495]=||do
-- True Edge 2
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(3)
	for i=1,32 do
		showFrame(9)
	end
	playSound(0x3d)
	setAnimSpeed(3)
	for k=0,5+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
BattleAnimEffect[492]=||do
	setSpeedAndAlign(0, 32)
	if ctx().battleTypeIndex == 0 then		-- normal
		moveSpriteTo(208, 80)
	elseif ctx().battleTypeIndex == 1 then	-- back or side 34
		moveSpriteTo(48, 80)
	elseif ctx().battleTypeIndex == 2 then	-- pincer or side 12
		moveSpriteTo(128, 80)
	end
	for i=1,5 do
		move(ctx().ent, 6, 32)
	end
	for i=1,13 do
		move(ctx().ent, 1, 12)
		showFrame(0)
	end
	for i=1,65 do
		showFrame(1)
	end
	endScript()
end
-- Metamorph 2
BattleAnimEffect[493]=||do
-- Metamorph 2
	setSpeedAndAlign(0, 32)
	if ctx().battleTypeIndex == 0 then
		moveSpriteTo(208, 96)
	elseif ctx().battleTypeIndex == 1 then
		moveSpriteTo(48, 96)
	elseif ctx().battleTypeIndex == 2 then
		moveSpriteTo(128, 96)
	end
	for i=1,13 do
		showFrame(9)
	end
	setAnimSpeed(4)
	for k=0,7+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for k=0,7+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
-- Metamorph 1
BattleAnimEffect[494]=||do
-- Metamorph 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	_105516()
	playSoundDefault()
	setThreadVisible(1, false) -- 160
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,8 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=false, green=true, blue=true}
		showFrame(15)
	end
	for i=1,21 do
		showFrame(15)
	end
	changeSprite2PaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	for i=1,32 do
		changeSprite2PaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(15)
	end
	for i=1,25 do
		showFrame(15)
	end
	for i=1,8 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=false, green=true, blue=true}
		showFrame(15)
	end
	return _105549()
end
-- Earth Wall 0
BattleAnimEffect[490]=||do
-- Earth Wall 0
	setSpeedAndAlign(48, 32)
	for i=1,9 do
		showFrame(31)
	end
	if ctx().battleTypeIndex == 0 then
		moveSpriteTo(208, 80)
	elseif ctx().battleTypeIndex == 1 then
		moveSpriteTo(48, 80)
	elseif ctx().battleTypeIndex == 2 then
		moveSpriteTo(128, 80)
	end
	_1025de()
	_1025de()
	endScript()
end
_1025de=||do
	moveRandomly(7, 3)
	for k=0,6+1 do ctx().frameIndexOffset=k
		showFrame(0)
		move(ctx().ent, 4, 8)
	end
	move(ctx().ent, 3, 32)
	move(ctx().ent, 3, 32)
end
-- Earth Wall 1
BattleAnimEffect[491]=||do
-- Earth Wall 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	_105516()
	playSoundDefault()
	if ctx().battleTypeIndex == 0 then
		moveSpriteTo(208, 112)
	elseif ctx().battleTypeIndex == 1 then
		moveSpriteTo(48, 112)
	elseif ctx().battleTypeIndex == 2 then
		moveSpriteTo(128, 112)
	end
	changeSprite2PaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeSprite1PaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	for i=1,32 do
		changeSprite2PaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		changeSprite1PaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	for i=1,65 do
		showFrame(0)
	end
	return _105549()
end
-- Cat Rain 0
BattleAnimEffect[488]=||do
-- Cat Rain 0
	setSpeedAndAlign(0, 32)
	setThreadSpriteTilePriorityTo(0)
	for i=1,72 do
		showFrame(31)
	end
	return _103f39()
end
-- Cat Rain 1
BattleAnimEffect[489]=||do
-- Cat Rain 1
	showFrame(0)
	use8x8BG1Tiles()
	setFixedDrawOrder(1)
	waitForScanline(160)
	setBlend(514, 16)
	moveSpriteTo(128, 88)
	for i=1,8 do
		move(ctx().ent, 4, 32)
	end
	playSound(0xca)
	for i=1,16 do
		move(ctx().ent, 3, 4)
		eyedropUpdate(64, 8, 128)
		showFrame(0)
	end
	playSound(0xca)
	for i=1,16 do
		move(ctx().ent, 3, 4)
		eyedropUpdate(64, 8, 128)
		showFrame(0)
	end
	playSound(0xca)
	for i=1,16 do
		move(ctx().ent, 3, 4)
		eyedropUpdate(64, 8, 128)
		showFrame(0)
	end
	playSound(0xca)
	for i=1,16 do
		move(ctx().ent, 3, 4)
		eyedropUpdate(64, 8, 128)
		showFrame(0)
	end
	playSound(0xca)
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	for i=1,32 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		eyedropUpdate(112, 4, 128)
		move(ctx().ent, 3, 4)
		showFrame(0)
	end
	for i=1,32 do
		showFrame(0)
		eyedropUpdate(112, 4, 128)
		move(ctx().ent, 3, 4)
	end
	endScript()
end
-- Charm 0
BattleAnimEffect[486]=||do
-- Charm 0
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	if ctx().threadIndex == 0 then
		playSoundDefault()
		repeat
			updateVecWave()
			showFrame(0)
		until moveAlongVecUntil(2)
		updateVecWave()
	elseif ctx().threadIndex == 1 then
		repeat
			updateVecWave()
			showFrame(1)
		until moveAlongVecUntil(2)
		updateVecWave()
	elseif ctx().threadIndex == 2 then
		repeat
			updateVecWave()
			showFrame(2)
		until moveAlongVecUntil(2)
		updateVecWave()
	elseif ctx().threadIndex == 3 then
		repeat
			updateVecWave()
			showFrame(3)
		until moveAlongVecUntil(2)
		updateVecWave()
	end
end
-- Shrapnel 0
BattleAnimEffect[482]=||do
-- Shrapnel 0
	setSpeedAndAlign(0, 32)
	circleReset()
	playSoundDefault()
	moveToPolar(0x20, 0x00)
	for i=1,65 do
		waitAndIncFrame(2, 4)
		moveToPolar(0x00, 0xfc)
		updateRotatingSpriteLayerPriority()
		showFrame(0)
	end
	resetFrameOffset()
	playSound(0x8b)
	updateSpriteLayerPriorityBasedOnTarget()
	setThreadLayer(1)
	setTargetSprite(22, 22)
	for k=0,11+1 do ctx().frameIndexOffset=k
		move(ctx().target, 3, 0x03)
		showFrame(0)
		move(ctx().target, 4, 0x03)
		showFrame(0)
	end
	setTargetSprite(0, 0)
	endScript()
end
-- Mirager 1
BattleAnimEffect[479]=||do
-- Mirager 1
	setSpeedAndAlign(0, 160)
	moveThreadToThisThreadPos(1)
	setThreadVisible(1, false) -- 160
	for i=1,16 do
		move(ctx().ent, 3, 3)
		showFrame(15)
		move(ctx().ent, 4, 3)
		showFrame(15)
	end
	endScript()
end
-- Mirager 0
BattleAnimEffect[478]=||do
-- Mirager 0
	setSpeedAndAlign(0, 128)
	saveAttackingCharacterPosition()
	enableEchoSprites(129)
	playSound(0x5b)
	attackerPriority(48)
	moveToAttacker_85()
	calcVecFromAttackerToTarget()
	setAttackerSprite(7, 7)
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(8, 32)
	resetPositionOffsetsForAttackingCharacter()
	setFixedDrawOrder(1)
	playSoundDefault()
	setAttackerSprite(20, 20)
	for i=1,3 do
		move(ctx().attacker, 3, 0x08)
		showFrame(31)
	end
	unpauseLayer(128)
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	for i=1,16 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		showFrame(31)
	end
	playSound(0xff)
	resetPositionOffsetsForAttackingCharacter()
	setAttackerSprite(55, 55)
	restoreAttackerPos()
	calcVecFromAttackerToTarget()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(8, 32)
	setAttackerSprite(0, 0)
	restoreAttackerPosAndResetOffsets()
	enableEchoSprites(1)
	endScript()
end
-- SabreSoul 1
BattleAnimEffect[476]=||do
-- SabreSoul 1
	setSpeedAndAlign(0, 128)
	moveThreadToThisThreadPos(1)
	setThreadVisible(1, false) -- 160
	waitForScanline(160)
	setMainScreenDesignation(18)
	playSound(0x5b)
	moveToAttacker_85()
	calcVecFromAttackerToTarget()
	setAttackerSprite(7, 7)
	repeat
		showFrame(15)
	until moveCharAlongVecUntil(8, 32)
	playSoundDefault()
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(1)
	showFrame(15)
	setMainScreenDesignation(19)
	setTargetSpriteTilePriority()
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	setAttackerSprite(20, 20)
	for i=1,16 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		showFrame(15)
	end
	for i=1,10 do
		move(ctx().ent, 6, 4)
		showFrame(15)
	end
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,16 do
		move(ctx().ent, 6, 4)
		changeSprite2PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		showFrame(15)
	end
	setFixedDrawOrder(0)
	setAttackerSprite(55, 55)
	showFrame(15)
	cmd_e6()
	showFrame(8)
	showFrame(3)
	use8x8BG1Tiles()
	waitForScanline(160)
	moveThreadToThisThreadPos(1)
	setMainScreenDesignation(18)
	setAttackerSprite(0, 0)
	endScript()
end
-- Star Prism 1
BattleAnimEffect[474]=||do
-- Star Prism 1
	setSpeedAndAlign(0, 160)
	moveThreadToThisThreadPos(1)
	setThreadVisible(1, false) -- 160
	setFixedDrawOrder(1)
	attackerAction(4)
	for i=1,8 do
		move(ctx().attacker, 3, 0x03)
		showFrame(15)
	end
	attackerAction(0)
	waitForScanline(160)
	setBlend(256, 0)
	for i=1,65 do
		waitForScanline(160)
		updateRainbowGradient(0)
		showFrame(15)
	end
	for i=1,8 do
		waitForScanline(160)
		updateRainbowGradient(3)
		showFrame(15)
	end
	for i=1,8 do
		waitForScanline(160)
		updateRainbowGradient(6)
		showFrame(15)
	end
	for i=1,8 do
		waitForScanline(160)
		updateRainbowGradient(10)
		showFrame(15)
	end
	for i=1,8 do
		waitForScanline(160)
		updateRainbowGradient(14)
		showFrame(15)
	end
	attackerAction(3)
	for i=1,8 do
		move(ctx().attacker, 4, 0x03)
		showFrame(15)
	end
	attackerAction(0)
	clearFixedColorValueHDMAData()
	endScript()
end
-- Star Prism 0
BattleAnimEffect[459]=||do
-- Star Prism 0
	setSpeedAndAlign(0, 0)
	setThreadSpriteTilePriorityTo(2)
	circleReset()
	if ctx().threadIndex == 0 then
		playSoundDefault()
		moveToPolar(0x40, 0x00)
	elseif ctx().threadIndex == 1 then
		moveToPolar(0x40, 0x40)
	elseif ctx().threadIndex == 2 then
		moveToPolar(0x40, 0x80)
	elseif ctx().threadIndex == 3 then
		moveToPolar(0x40, 0xc0)
	end
	for i=1,65 do
		moveToPolar(0x00, 0xfc)
		updateRotatingSpriteLayerPriority()
		showFrame(0)
	end
	for i=1,8 do
		moveToPolar(0x00, 0xfd)
		updateRotatingSpriteLayerPriority()
		showFrame(0)
	end
	for i=1,8 do
		moveToPolar(0x00, 0xfe)
		updateRotatingSpriteLayerPriority()
		showFrame(0)
	end
	for i=1,8 do
		moveToPolar(0x00, 0xff)
		updateRotatingSpriteLayerPriority()
		showFrame(0)
	end
	playSound(0x17)
	showFrame(0)
	showFrame(0)
	move(ctx().ent, 6, 16)
	showFrame(1)
	showFrame(1)
	move(ctx().ent, 6, 16)
	showFrame(2)
	showFrame(2)
	move(ctx().ent, 6, 16)
	showFrame(3)
	showFrame(3)
	move(ctx().ent, 6, 16)
	for i=1,16 do
		showFrame(4)
		showFrame(4)
		move(ctx().ent, 6, 16)
	end
end
-- Back Blade 2
BattleAnimEffect[461]=||do
-- Back Blade 2
	setSpeedAndAlign(0, 0)
	playSound(0x5b)
	moveToAttacker_85()
	calcVecFromAttackerToTarget()
	setAttackerSprite(7, 7)
	repeat
		showFrame(9)
	until moveCharAlongVecUntil(8, 32)
	setFixedDrawOrder(1)
	playSoundDefault()
	setCharColorPalUpdates(true)
	showFrame(9)
	changeBackgroundPaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeMonsterPaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeCharPaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	for k=0,6+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for i=1,8 do
		changeBackgroundPaletteSub{func='sub', intensity=0x04, red=true, green=true, blue=true}
		showFrame(9)
		changeMonsterPaletteSub{func='sub', intensity=0x04, red=true, green=true, blue=true}
		changeCharPaletteSub{func='sub', intensity=0x04, red=true, green=true, blue=true}
		showFrame(9)
	end
	setCharColorPalUpdates(false)
	setFixedDrawOrder(0)
	setAttackerSprite(55, 55)
	showFrame(9)
	cmd_e6()
	showFrame(8)
	showFrame(3)
	use8x8BG1Tiles()
	setAttackerSprite(0, 0)
	endScript()
end
BattleAnimEffect[456]=||do
	setSpeedAndAlign(0, 128)
	playSound(0x5b)
	moveToAttacker_85()
	calcVecFromAttackerToTarget()
	setAttackerSprite(7, 7)
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(6, 32)
	setFixedDrawOrder(1)
	showThread(1)
	setAttackerSprite(18, 6)
	move(ctx().ent, 3, 10)
	if animationIsHflipped() then setDirAndMove(3, 0x02) end
	playSoundDefault()
	_107f31()
	_107f31()
	_107f31()
	playSound(0xff)
	setFixedDrawOrder(0)
	setAttackerSprite(55, 55)
	showFrame(31)
	cmd_e6()
	showFrame(6)
	showFrame(3)
	use8x8BG1Tiles()
	setAttackerSprite(0, 0)
	endScript()
end
-- X-Meteo 1
BattleAnimEffect[455]=||do
-- X-Meteo 1
	setSpeedAndAlign(0, 32)
	_107067()
	for i=1,8 do
		move(ctx().ent, 7, 32)
	end
	playSoundDefault()
	for i=1,32 do
		move(ctx().ent, 0, 8)
		showFrame(0)
	end
	for i=1,8 do
		move(ctx().target, 3, 0x03)
		move(ctx().ent, 0, 8)
		showFrame(0)
		move(ctx().target, 4, 0x03)
		move(ctx().ent, 0, 8)
		showFrame(0)
	end
	for i=1,24 do
		move(ctx().ent, 0, 8)
		showFrame(0)
	end
	_10708e()
	endScript()
end
-- RoyalShock 1
BattleAnimEffect[458]=||do
-- RoyalShock 1
	setSpeedAndAlign(0, 0)
	_107067()
	playSoundDefault()
	setAttackerSprite(20, 20)
	for i=1,8 do
		showFrame(15)
	end
	setAttackerSprite(7, 7)
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	for k=0,8+1 do ctx().frameIndexOffset=k
		changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		showFrame(0)
	end
	for i=1,11 do
		move(ctx().ent, 6, 16)
		changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		showFrame(9)
	end
	_10708e()
	setAttackerSprite(0, 0)
	endScript()
end
-- Riot Blade 0
BattleAnimEffect[457]=||do
-- Riot Blade 0
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	setThreadSpriteTilePriorityTo(0)
	moveToAttacker_85()
	move(ctx().ent, 3, 24)
	setVecFromAttackerToTarget()
	setAttackerSprite(7, 7)
	playSoundDefault()
	setVectorOffset(0)
	repeat
		waitAndIncFrame(2, 5)
		showFrame(0)
	until moveAlongVecInArcUntil(8)
	setAttackerSprite(0, 0)
	move(ctx().target, 3, 0x08)
	repeat
		waitAndIncFrame(2, 5)
		showFrame(0)
	until moveAlongVecInArcUntil(8)
	resetFrameOffset()
	for i=1,5 do
		move(ctx().target, 3, 0x01)
		move(ctx().ent, 3, 1)
		showFrame(31)
		move(ctx().target, 4, 0x01)
		move(ctx().ent, 4, 1)
		showFrame(31)
	end
	move(ctx().target, 4, 0x08)
	endScript()
end
BattleAnimEffect[98]=||do
	setSpeedAndAlign(0, 32)
	for i=1,7 do
		showFrame(31)
	end
	playSoundDefault()
	endScript()
end
-- ShadowFang 1
BattleAnimEffect[454]=||do
-- ShadowFang 1
	setSpeedAndAlign(0, 0)
	attackDirPush()
	playSound(0x5b)
	showThread(1)
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	setVectorOffset(0)
	if animationIsHflipped() then setDirAndMove(3, 0x02) end
	setAttackerSprite(7, 7)
	repeat
		showFrame(15)
	until jumpFwdAlongVecUntil(8)
	setAttackerSprite(20, 20)
	playSoundDefault()
	for i=1,16 do
		showFrame(15)
	end
	setFixedDrawOrder(1)
	setAttackerSprite(7, 7)
	for k=0,13+1 do ctx().frameIndexOffset=k
		move(ctx().attacker, 5, 0x08)
		showFrame(0)
	end
	for i=1,5 do
		move(ctx().attacker, 5, 0x08)
		showFrame(15)
	end
	for i=1,20 do
		move(ctx().attacker, 4, 0x08)
	end
	attackDirPop()
	clearPosOffset()
	attackerSetVisible(0)
	setFixedDrawOrder(0)
	showFrame(15)
	showFrame(15)
	setFixedDrawOrder(1)
	attackerSetVisible(1)
	for i=1,20 do
		move(ctx().attacker, 6, 0x08)
	end
	for i=1,20 do
		move(ctx().attacker, 1, 0x08)
		showFrame(15)
	end
	setAttackerSprite(20, 20)
	for i=1,9 do
		showFrame(15)
	end
	setAttackerSprite(18, 19)
	moveToAttacker_80_4f()
	setAttackerSprite(0, 0)
	endScript()
end
-- Meteo 0
BattleAnimEffect[453]=||do
-- Meteo 0
	setSpeedAndAlign(0, 0)
	setFixedDrawOrder(1)
	move(ctx().ent, 5, 16)
	if ctx().threadIndex == 3 then
		return
	elseif ctx().threadIndex == 1 then
		move(ctx().ent, 6, 32)
		setSpriteLayerPriority(1)
		_102a43()
		_102a43()
		_102a43()
		return endScript()
	end
	if ctx().threadIndex == 0 then
		playSoundDefault()
	end
	_102a43()
	_102a43()
	_102a43()
end
_102a43=||do
	moveRandomly(31, 31)
	for i=1,5 do
		move(ctx().ent, 7, 32)
	end
	for i=1,20 do
		move(ctx().ent, 0, 8)
		showFrame(0)
	end
	setTargetSprite(22, 70)
	for k=0,3+1 do ctx().frameIndexOffset=k
		showFrame(1)
		showFrame(1)
		showFrame(1)
	end
	setTargetSprite(0, 0)
end
-- Tentacle 0
BattleAnimEffect[452]=||do
-- Tentacle 0
	setSpeedAndAlign(0, 0)
	move(ctx().ent, 4, 32)
	setTargetSprite(22, 70)
	playSoundDefault()
	for i=1,4 do
		move(ctx().ent, 3, 8)
		showFrame(0)
	end
	for i=1,4 do
		move(ctx().ent, 4, 8)
		showFrame(0)
	end
	for i=1,8 do
		move(ctx().ent, 3, 1)
		showFrame(0)
		move(ctx().ent, 4, 1)
		showFrame(0)
	end
	setTargetSprite(0, 0)
	endScript()
end
-- Love Token 0
BattleAnimEffect[451]=||do
-- Love Token 0
	setSpeedAndAlign(48, 32)
	setFixedDrawOrder(1)
	playSoundDefault()
	move(ctx().ent, 5, 16)
	moveRandomly(31, 31)
	for k=0,8+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
BattleAnimEffect[449]=||do
	setSpeedAndAlign(0, 0)
	move(ctx().ent, 1, 16)
	setFixedDrawOrder(1)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	playSoundDefault()
	for i=1,32 do
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12567)
		showFrame(0)
		rotatePalette(12567)
		showFrame(0)
		rotatePalette(12567)
		showFrame(0)
		setThreadVisible(1, false) -- 160
	end
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	for i=1,16 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		rotatePalette(12567)
		showFrame(0)
	end
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12567)
		showFrame(0)
		rotatePalette(12567)
		showFrame(0)
		rotatePalette(12567)
		showFrame(0)
	end
	endScript()
end
-- Heart Burn 0
BattleAnimEffect[448]=||do
-- Heart Burn 0
	setSpeedAndAlign(64, 0)
	playSoundDefault()
	move(ctx().ent, 1, 1)
	showFrame(10)
	showFrame(9)
	showFrame(8)
	showFrame(7)
	showFrame(6)
	showFrame(5)
	move(ctx().ent, 3, 8)
	showFrame(4)
	showFrame(3)
	showFrame(2)
	showFrame(1)
	showFrame(0)
	showFrame(0)
	showFrame(0)
	showFrame(0)
	showFrame(0)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	move(ctx().ent, 4, 8)
	showFrame(5)
	showFrame(6)
	showFrame(7)
	showFrame(8)
	showFrame(9)
	showFrame(10)
	endScript()
end
-- 🔵Mute 0, Mute 0
BattleAnimEffect[446]=||do
-- 🔵Mute 0, Mute 0
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	setThreadSpriteTilePriorityTo(0)
	move(ctx().ent, 5, 16)
	if ctx().threadIndex == 1 then
		playSoundDefault()
		moveRandomly(31, 31)
		setAnimSpeed(4)
		for k=0,3+1 do ctx().frameIndexOffset=k
			showFrame(0)
		end
		playSoundDefault()
		moveRandomly(31, 31)
		setAnimSpeed(4)
		for k=0,3+1 do ctx().frameIndexOffset=k
			showFrame(0)
		end
	elseif ctx().threadIndex == 0 then
		playSoundDefault()
		moveRandomly(31, 31)
		setAnimSpeed(4)
		for k=0,3+1 do ctx().frameIndexOffset=k
			showFrame(0)
		end
		moveRandomly(31, 31)
		playSoundDefault()
		setAnimSpeed(4)
		for k=0,3+1 do ctx().frameIndexOffset=k
			showFrame(0)
		end
		for i=1,5 do
			showFrame(31)
		end
		playSound(0xcc)
		move(ctx().ent, 2, 16)
		moveRandomly(0, 0)
		setAnimSpeed(2)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		if isLeft() then
			for i=1,33 do
				showFrame(0)
			end
		else
			for i=1,33 do
				showFrame(1)
			end
		end
	end
end
-- BLIZZARD_FIST 1
BattleAnimEffect[444]=||do
-- BLIZZARD_FIST 1
	setSpeedAndAlign(0, 32)
	setAllObjsSpriteData(32)
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(1)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	playSoundDefault()
	for i=1,32 do
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette{numcolors=7, offset=1, speed=1, paletteIndex=1}
		showFrame(0)
		setThreadVisible(1, false) -- 160
	end
	for i=1,129 do
		rotatePalette{numcolors=7, offset=1, speed=1, paletteIndex=1}
		showFrame(0)
		rotatePalette{numcolors=7, offset=1, speed=1, paletteIndex=1}
		showFrame(0)
	end
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette{numcolors=7, offset=1, speed=1, paletteIndex=1}
		showFrame(0)
	end
	endScript()
end
-- BLIZZARD_FIST 2
BattleAnimEffect[445]=||do
-- BLIZZARD_FIST 2
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(3)
	waitForScanline(160)
	setScrollHDMA(2, 0x02)
	changeSprite3PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	for i=1,32 do
		changeSprite3PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		scrollBG3Random(1)
		showFrame(0)
		setThreadVisible(3, false) -- 80
	end
	for i=1,129 do
		scrollBG3Random(1)
		showFrame(0)
		scrollBG3Random(1)
		showFrame(0)
	end
	for i=1,32 do
		changeSprite3PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		scrollBG3Random(1)
		showFrame(0)
	end
	waitForScanline(160)
	clear_BG3_HDMA_scrolldata()
	setScrollHDMA(2, 0x05)
	endScript()
end
-- 50 Gs 0
BattleAnimEffect[441]=||do
-- 50 Gs 0
	setSpeedAndAlign(0, 32)
	for i=1,33 do
		showFrame(31)
	end
	for i=1,65 do
		rotatePalette(45847)
		showFrame(0)
	end
	endScript()
end
-- 50 Gs 1
BattleAnimEffect[442]=||do
-- 50 Gs 1
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(1)
	playSoundDefault()
	waitForScanline(160)
	setScrollHDMA(0, 0x06)
	setBG1TilemapLocation(0x6100)
	setBG1GfxAddr(17)
	initScrollWave(129, 132)
	initScrollWave(65, 68)
	for i=1,129 do
		updateScrollWave(66)
		updateScrollWave(132)
		showFrame(0)
	end
	waitForScanline(160)
	setBG1TilemapLocation(0x0c00)
	setBG1GfxAddr(16)
	setScrollHDMA(0, 0x03)
	moveThreadToThisThreadPos(1)
	initScrollWave(192, 192)
	updateScrollWave(198)
	clear_BG1_HDMA_scrolldata()
	endScript()
end
-- Absolute 0 1
BattleAnimEffect[440]=||do
-- Absolute 0 1
	setSpeedAndAlign(0, 160)
	playSoundDefault()
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(1)
	setAllObjsSpriteData(32)
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=false}
	for i=1,32 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=false}
		showFrame(15)
	end
	playSound(0x37)
	changeSprite2PaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	for i=1,32 do
		changeSprite2PaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	for i=1,65 do
		showFrame(0)
	end
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=false}
		showFrame(0)
	end
	endScript()
end
-- Overcast 0
BattleAnimEffect[438]=||do
-- Overcast 0
	setSpeedAndAlign(0, 32)
	for i=1,65 do
		showFrame(31)
	end
	setAnimSpeed(5)
	for k=0,3+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for i=1,3 do
		showFrame(5)
		showFrame(6)
		showFrame(7)
		showFrame(8)
	end
	showFrame(5)
	showFrame(9)
	showFrame(10)
	endScript()
end
-- Overcast 1
BattleAnimEffect[439]=||do
-- Overcast 1
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	setThreadVisible(1, false) -- 160
	moveThreadToThisThreadPos(1)
	setAllObjsSpriteData(48)
	playSoundDefault()
	waitForScanline(160)
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,5 do
		move(ctx().ent, 6, 8)
	end
	initBlueGradient(31)
	waitForScanline(160)
	setBlend(8736, 0)
	for i=1,31 do
		waitForScanline(160)
		incBlueBgGrad(-1)
		showFrame(15)
	end
	for i=1,32 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(15)
	end
	waitForScanline(160)
	set_MODE7_register(false, false)
	shrinkBG1AndMove(0,0, 64,64)
	shrinkBG1AndMove(0,0, 64,64)
	setMainScreenDesignation(16)
	setScreenMode(0x07)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	playSound(0xae)
	for i=1,32 do
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		overcast(0x5e)
		showFrame(15)
		setMainScreenDesignation(17)
	end
	for i=1,95 do
		overcast(0x5e)
		showFrame(15)
	end
	waitForScanline(160)
	setMainScreenDesignation(18)
	setScreenMode(0x01)
	changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
	for i=1,31 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		waitForScanline(160)
		incBlueBgGrad(1)
		showFrame(15)
	end
	_102ca0()
	clearFixedColorValueHDMAData()
	endScript()
end
_102ca0=||do
	overcast(0x6c)
	waitForScanline(160)
	setMainScreenDesignation(18)
	setThreadVisible(1, true) -- 128
	setBGScreenPos(129)
	showFrame(15)
	setBGScreenPos(130)
	showFrame(15)
	setBGScreenPos(131)
	showFrame(15)
	showFrame(15)
end
-- Disaster 0
BattleAnimEffect[436]=||do
-- Disaster 0
	setSpeedAndAlign(0, 32)
	moveToAttacker_85()
	for i=1,65 do
		showFrame(31)
	end
	setVecFromAttackerToTarget()
	repeat
		updateVecWave()
		showFrame(0)
	until moveAlongVecUntil(2)
	setTargetSprite(22, 70)
	updateVecWave()
	setAnimSpeed(4)
	for i=1,8 do
		move(ctx().ent, 3, 2)
		showFrame(0)
		move(ctx().ent, 4, 2)
		showFrame(0)
	end
	setTargetSprite(0, 0)
	endScript()
end
-- Disaster 1
BattleAnimEffect[437]=||do
-- Disaster 1
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	playSoundDefault()
	setAllObjsSpriteData(32)
	moveThreadToThisThreadPos(1)
	for i=1,8 do
		move(ctx().ent, 4, 32)
	end
	waitForScanline(160)
	setScrollHDMA(0, 0x06)
	initScrollWave(129, 68)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,8 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	for i=1,32 do
		updateScrollWave(68)
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		move(ctx().ent, 3, 2)
		showFrame(0)
		setThreadVisible(1, false) -- 160
	end
	for i=1,129 do
		updateScrollWave(68)
		move(ctx().ent, 3, 2)
		showFrame(0)
	end
	for i=1,32 do
		updateScrollWave(68)
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		move(ctx().ent, 3, 2)
		showFrame(0)
	end
	initScrollWave(128, 64)
	for i=1,8 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	waitForScanline(160)
	clear_BG1_HDMA_scrolldata()
	setScrollHDMA(0, 0x03)
	endScript()
end
-- ForceField 2
BattleAnimEffect[433]=||do
-- ForceField 2
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(3)
	circleSeProps(0, 200, 0, 65535, 255, 0)
	showFrame(0)
	setThreadVisible(3, false) -- 80
	playSoundDefault()
	setCharColorPalUpdates(true)
	changeBackgroundPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	changeMonsterPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	changeCharPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	changeSprite3PaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,32 do
		circleMoveAndResize(0, 0, 2)
		changeBackgroundPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		changeSprite3PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		circleUpdate()
		showFrame(0)
		changeMonsterPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		changeCharPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		circleMoveAndResize(0, 0, 2)
		circleUpdate()
		showFrame(0)
	end
	setThreadVisible(3, true) -- 64
	showFrame(9)
	setThreadVisible(3, false) -- 80
	for i=1,32 do
		changeMonsterPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		changeCharPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(9)
	end
	setCharColorPalUpdates(false)
	endScript()
end
-- TERRA_TRITOCH 0
BattleAnimEffect[430]=||do
-- TERRA_TRITOCH 0
	setSpeedAndAlign(0, 32)
	moveToAttacker_85()
	setThreadSpriteTilePriorityTo(3)
	for i=1,121 do
		showFrame(31)
		showFrame(31)
	end
	setAnimSpeed(4)
	move(ctx().ent, 5, 32)
	for i=1,5 do
		playSound(0x15)
		moveRandomly(63, 63)
		showFrame(0)
		showFrame(1)
		showFrame(2)
		showFrame(3)
		showFrame(4)
		showFrame(5)
		showFrame(6)
		showFrame(7)
	end
	endScript()
end
-- TERRA_TRITOCH_ALT 1
BattleAnimEffect[462]=||do
-- TERRA_TRITOCH_ALT 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(1)
	setAllObjsSpriteData(32)
	move(ctx().ent, 5, 8)
	waitForScanline(160)
	setBlend(1282, 18)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	showFrame(0)
	setThreadVisible(1, false) -- 160
	for i=1,32 do
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12821)
		showFrame(0)
		rotatePalette(12821)
		showFrame(0)
		rotatePalette(12821)
		showFrame(0)
		rotatePalette(12821)
		showFrame(0)
	end
	for i=1,193 do
		rotatePalette(12821)
		showFrame(0)
	end
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12821)
		showFrame(0)
		rotatePalette(12821)
		showFrame(0)
		rotatePalette(12821)
		showFrame(0)
		rotatePalette(12821)
		showFrame(0)
	end
	endScript()
end
-- TERRA_TRITOCH 1
BattleAnimEffect[431]=||do
-- TERRA_TRITOCH 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(1)
	setAllObjsSpriteData(32)
	move(ctx().ent, 5, 8)
	waitForScanline(160)
	setBlend(1282, 18)
	playSound(0x51)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	showFrame(0)
	setThreadVisible(1, false) -- 160
	for i=1,32 do
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12821)
		showFrame(0)
		rotatePalette(12821)
		showFrame(0)
		rotatePalette(12821)
		showFrame(0)
		rotatePalette(12821)
		showFrame(0)
	end
	for i=1,129 do
		rotatePalette(12821)
		showFrame(0)
	end
	changeBackgroundPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,32 do
		changeBackgroundPaletteAdd{func='add', intensity=0x01, red=true, green=false, blue=false}
		rotatePalette(12821)
		showFrame(0)
		rotatePalette(12821)
		showFrame(0)
	end
	changeSprite1PaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	changeMonsterPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	changeCharPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	changeSprite2PaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	setCharColorPalUpdates(true)
	for i=1,32 do
		rotatePalette(12821)
		changeBackgroundPaletteAdd{func='add', intensity=0x01, red=false, green=true, blue=true}
		changeMonsterPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
		rotatePalette(12821)
		changeSprite1PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		changeSprite2PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		changeCharPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	spc(0x80, 0x20, 0x00)
	disableBattleMenu()
	setAnimSpeed(3)
	for i=1,16 do
		decrScreenBrightness()
		showFrame(0)
	end
	endScript()
end
-- TERRA_TRITOCH 2, TERRA_TRITOCH_ALT 2
BattleAnimEffect[432]=||do
-- TERRA_TRITOCH 2, TERRA_TRITOCH_ALT 2
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(3)
	for i=1,129 do
		showFrame(9)
	end
	setAnimSpeed(5)
	move(ctx().ent, 5, 8)
	for k=0,7+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for k=0,7+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for k=0,7+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for k=0,7+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
BattleAnimEffect[428]=||do
	setSpeedAndAlign(0, 160)
	moveSpriteTo(128, 72)
	for i=1,3 do
		randomizeVectorAngle()
		if ctx().threadIndex == 0 then
			polarMove(255, 0)
			for i=1,8 do
				polarMove(248, 0)
				showFrame(4)
			end
			for i=1,8 do
				polarMove(248, 0)
				showFrame(3)
			end
			for i=1,8 do
				polarMove(250, 0)
				showFrame(2)
			end
			for i=1,8 do
				polarMove(252, 0)
				showFrame(1)
			end
			for i=1,8 do
				polarMove(254, 0)
				showFrame(0)
			end
		elseif ctx().threadIndex == 1 then
			polarMove(180, 0)
			for i=1,8 do
				polarMove(252, 0)
				showFrame(4)
			end
			for i=1,8 do
				polarMove(252, 0)
				showFrame(3)
			end
			for i=1,8 do
				polarMove(252, 0)
				showFrame(2)
			end
			for i=1,8 do
				polarMove(253, 0)
				showFrame(1)
			end
			for i=1,8 do
				polarMove(254, 0)
				showFrame(0)
			end
		end
	end
end
-- S. Cross 1
BattleAnimEffect[429]=||do
-- S. Cross 1
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	setThreadVisible(1, false) -- 160
	moveThreadToThisThreadPos(1)
	playSound(0x00) panCenter()
	waitForScanline(160)
	setBlend(8736, 0)
	initBlueGradient(15)
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,16 do
		changeBackgroundPaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		updateBlueGradient(255)
		rotatePalette(12567)
		waitForScanline(216)
		showFrame(15)
	end
	set_MODE7_register(false, false)
	shrinkBG1AndMove(0,0, -16,0)
	waitForScanline(160)
	setMainScreenDesignation(16)
	setScreenMode(0x07)
	setAllObjsSpriteData(0)
	for i=1,32 do
		shrinkBG1AndMove(-8,-8, 0,0)
		updateBlueGradient(0)
		rotatePalette(12567)
		waitForScanline(216)
		showFrame(0)
		setMainScreenDesignation(17)
	end
	setMainScreenDesignation(16)
	set_MODE7_register(false, true)
	shrinkBG1AndMove(64,64, 0,0)
	shrinkBG1AndMove(64,64, 0,0)
	shrinkBG1AndMove(64,64, 0,0)
	shrinkBG1AndMove(64,64, 0,0)
	for i=1,32 do
		shrinkBG1AndMove(-8,-8, 0,0)
		updateBlueGradient(0)
		rotatePalette(12567)
		waitForScanline(216)
		showFrame(0)
		setMainScreenDesignation(17)
	end
	setMainScreenDesignation(16)
	shrinkBG1AndMove(64,64, 0,0)
	shrinkBG1AndMove(64,64, 0,0)
	shrinkBG1AndMove(64,64, 0,0)
	shrinkBG1AndMove(64,64, 0,0)
	if isLeft() then
		set_MODE7_register(false, true)
		move(ctx().ent, 4, 32)
		move(ctx().ent, 4, 32)
		move(ctx().ent, 4, 32)
		move(ctx().ent, 4, 32)
		move(ctx().ent, 4, 32)
		move(ctx().ent, 4, 32)
	end
	move(ctx().ent, 3, 32)
	move(ctx().ent, 3, 32)
	move(ctx().ent, 3, 32)
	shrinkBG1AndMove(0,0, 16,8)
	shrinkBG1AndMove(0,0, 32,0)
	for i=1,32 do
		shrinkBG1AndMove(-8,-8, 0,0)
		updateBlueGradient(0)
		rotatePalette(12567)
		waitForScanline(216)
		showFrame(0)
		setMainScreenDesignation(17)
	end
	setAllObjsSpriteData(48)
	waitForScanline(160)
	setMainScreenDesignation(22)
	setScreenMode(0x01)
	for i=1,16 do
		changeBackgroundPaletteSub{func='sub', intensity=0x02, red=true, green=true, blue=true}
		rotatePalette(12567)
		waitForScanline(216)
		showFrame(15)
	end
	changeBackgroundPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	changeSprite1PaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	changeMonsterPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	changeCharPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	setCharColorPalUpdates(true)
	for i=1,16 do
		changeBackgroundPaletteAdd{func='add', intensity=0x02, red=true, green=true, blue=true}
		changeSprite1PaletteAdd{func='add', intensity=0x02, red=true, green=true, blue=true}
		rotatePalette(12567)
		updateBlueGradient(0)
		showFrame(15)
		changeMonsterPaletteAdd{func='add', intensity=0x02, red=true, green=true, blue=true}
		changeCharPaletteAdd{func='add', intensity=0x02, red=true, green=true, blue=true}
		rotatePalette(12567)
		updateBlueGradient(0)
		showFrame(15)
	end
	clearFixedColorValueHDMAData()
	for i=1,16 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		showFrame(15)
		changeMonsterPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		changeCharPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		showFrame(15)
	end
	_102ca0()
	setCharColorPalUpdates(false)
	endScript()
end
-- Mind Blast 2
BattleAnimEffect[427]=||do
-- Mind Blast 2
	setSpeedAndAlign(48, 160)
	setThreadVisible(3, false) -- 80
	changeBackgroundPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,16 do
		changeBackgroundPaletteAdd{func='add', intensity=0x01, red=true, green=false, blue=false}
		showFrame(9)
	end
	for i=1,16 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=true, green=false, blue=false}
		changeBackgroundPaletteAdd{func='add', intensity=0x01, red=false, green=false, blue=true}
		showFrame(9)
	end
	for i=1,16 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=false, green=false, blue=true}
		changeBackgroundPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=false}
		showFrame(9)
	end
	for i=1,16 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=true, green=false, blue=false}
		showFrame(9)
	end
	for i=1,16 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=false, green=true, blue=false}
		showFrame(9)
	end
	setAnimSpeed(2)
	for i=1,16 do
		changeBackgroundPaletteAdd{func='add', intensity=0x02, red=true, green=true, blue=true}
		showFrame(9)
	end
	for i=1,65 do
		showFrame(9)
	end
	for i=1,32 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(9)
	end
	endScript()
end
-- Mind Blast 1
BattleAnimEffect[426]=||do
-- Mind Blast 1
	setSpeedAndAlign(0, 160)
	moveThreadToThisThreadPos(1)
	setFixedDrawOrder(1)
	setThreadVisible(1, false) -- 160
	playSound(0x00) panCenter()
	waitForScanline(160)
	setScrollHDMA(0, 0x06)
	setBlend(4096, 0)
	updateRainbowGradient(12)
	initScrollWave(129, 66)
	_1030ae()
	updateRainbowGradient(7)
	initScrollWave(129, 68)
	_1030ae()
	updateRainbowGradient(5)
	initScrollWave(129, 72)
	_1030ae()
	updateRainbowGradient(3)
	initScrollWave(129, 76)
	_1030ae()
	updateRainbowGradient(1)
	initScrollWave(129, 79)
	changeSprite2PaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,32 do
		changeSprite2PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		updateScrollWave(68)
		updateRainbowGradient(0)
		showFrame(15)
	end
	mindBlast(0x5b)
	for i=1,256 do
		updateScrollWave(68)
		mindBlast(0x5a)
		updateRainbowGradient(0)
		showFrame(15)
	end
	setCharColorPalUpdates(true)
	changeMonsterPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	changeCharPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,32 do
		changeMonsterPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		changeCharPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		updateScrollWave(68)
		mindBlast(0x5a)
		updateRainbowGradient(0)
		showFrame(15)
	end
	updateRainbowGradient(15)
	waitForScanline(160)
	clear_BG3_HDMA_scrolldata()
	mindBlast(0x5c)
	for i=1,32 do
		changeSprite2PaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		changeMonsterPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		changeCharPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(15)
	end
	waitForScanline(160)
	setScrollHDMA(0, 0x03)
	setCharColorPalUpdates(false)
	clearFixedColorValueHDMAData()
	endScript()
end
_1030ae=||do
	for i=1,16 do
		updateScrollWave(68)
		waitForScanline(160)
		updateRainbowGradient(0)
		showFrame(15)
	end
end
BattleAnimEffect[425]=||do
	setSpeedAndAlign(0, 32)
	if not currentEntHasSteppedForwardToAttack() then
		_107019()
	end
	endScript()
end
BattleAnimEffect[424]=||do
	setSpeedAndAlign(0, 32)
	setThreadVisible(3, false) -- 80
	for i=1,16 do
		showFrame(9)
	end
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	for i=1,8 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
		showFrame(9)
	end
	endScript()
end
-- Flare Star 0
BattleAnimEffect[420]=||do
-- Flare Star 0
	setSpeedAndAlign(0, 32)
	for i=1,97 do
		showFrame(31)
	end
	setAnimSpeed(3)
	for k=0,19+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
-- Flare Star 1
BattleAnimEffect[421]=||do
-- Flare Star 1
	setSpeedAndAlign(0, 32)
	setAllObjsSpriteData(32)
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(1)
	initScrollWave(129, 196)
	setCharColorPalUpdates(true)
	playSound(0x00) panCenter()
	waitForScanline(160)
	setScrollHDMA(0, 0x06)
	changeBackgroundPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	changeSprite2PaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	changeSprite3PaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	changeMonsterPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	changeCharPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,32 do
		updateScrollWave(196)
		showFrame(0)
		setThreadVisible(1, false) -- 160
		changeBackgroundPaletteAdd{func='add', intensity=0x01, red=true, green=false, blue=false}
	end
	for i=1,16 do
		updateScrollWave(196)
		changeBackgroundPaletteAdd{func='add', intensity=0x02, red=true, green=true, blue=true}
		changeSprite2PaletteAdd{func='add', intensity=0x02, red=true, green=true, blue=true}
		showFrame(0)
		updateScrollWave(196)
		changeSprite3PaletteAdd{func='add', intensity=0x02, red=true, green=true, blue=true}
		changeMonsterPaletteAdd{func='add', intensity=0x02, red=true, green=true, blue=true}
		changeCharPaletteAdd{func='add', intensity=0x02, red=true, green=true, blue=true}
		showFrame(0)
	end
	setThreadVisible(1, true) -- 128
	showFrame(15)
	setThreadVisible(1, false) -- 160
	for i=1,32 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=false, green=true, blue=true}
		showFrame(15)
		changeMonsterPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		changeCharPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(15)
	end
	for i=1,32 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=true, green=false, blue=false}
		showFrame(15)
	end
	waitForScanline(160)
	clear_BG1_HDMA_scrolldata()
	setScrollHDMA(0, 0x03)
	setCharColorPalUpdates(false)
	endScript()
end
-- Flare Star 2
BattleAnimEffect[422]=||do
-- Flare Star 2
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(3)
	waitForScanline(160)
	setScrollHDMA(2, 0x02)
	setWindow2Size(72)
	scrollBG3Random(0)
	showFrame(0)
	setThreadVisible(3, false) -- 80
	setWindow2Size(64)
	scrollBG3Random(0)
	showFrame(0)
	setWindow2Size(56)
	scrollBG3Random(0)
	showFrame(0)
	setWindow2Size(48)
	scrollBG3Random(0)
	showFrame(0)
	setWindow2Size(40)
	scrollBG3Random(0)
	showFrame(0)
	setWindow2Size(32)
	scrollBG3Random(0)
	showFrame(0)
	setWindow2Size(24)
	scrollBG3Random(0)
	showFrame(0)
	setWindow2Size(16)
	scrollBG3Random(0)
	showFrame(0)
	setWindow2Size(8)
	scrollBG3Random(0)
	showFrame(0)
	setWindow2Size(0)
	scrollBG3Random(0)
	showFrame(0)
	for i=1,54 do
		scrollBG3Random(0)
		showFrame(0)
	end
	waitForScanline(160)
	setScrollHDMA(2, 0x05)
	clear_BG3_HDMA_scrolldata()
	endScript()
end
BattleAnimEffect[415]=||do
	setSpeedAndAlign(0, 32)
	moveSpriteTo(128, 76)
	for i=1,113 do
		showFrame(31)
	end
	setAnimSpeed(3)
	for k=0,27+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
-- Quasar 1
BattleAnimEffect[416]=||do
-- Quasar 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(1)
	move(ctx().ent, 6, 32)
	move(ctx().ent, 6, 32)
	playSound(0x00) panCenter()
	waitForScanline(160)
	setScrollHDMA(0, 0x00)
	quasar()
	showFrame(0)
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	changeSprite3PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,33 do
		quasar()
		showFrame(1)
		rotatePalette(17430)
		rotatePalette{numcolors=6, offset=1, speed=4, paletteIndex=1}
		showFrame(0)
		setThreadVisible(1, false) -- 160
	end
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,16 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(17430)
		rotatePalette{numcolors=6, offset=1, speed=4, paletteIndex=1}
		showFrame(0)
	end
	for i=1,129 do
		rotatePalette(17430)
		rotatePalette{numcolors=6, offset=1, speed=4, paletteIndex=1}
		showFrame(0)
	end
	for i=1,16 do
		changeSprite2PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		changeSprite3PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		rotatePalette(17430)
		rotatePalette{numcolors=6, offset=1, speed=4, paletteIndex=1}
		showFrame(0)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	waitForScanline(160)
	setScrollHDMA(0, 0x03)
	endScript()
end
-- Quasar 2
BattleAnimEffect[417]=||do
-- Quasar 2
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(3)
	waitForScanline(160)
	setScrollHDMA(2, 0x02)
	showFrame(0)
	setThreadVisible(3, false) -- 80
	for i=1,225 do
		scrollBG3Random(0)
		showFrame(0)
	end
	waitForScanline(160)
	setScrollHDMA(2, 0x05)
	clear_BG3_HDMA_scrolldata()
	endScript()
end
-- Net 0
BattleAnimEffect[413]=||do
-- Net 0
	setSpeedAndAlign(32, 32)
	playSoundDefault()
	move(ctx().ent, 5, 16)
	moveRandomly(31, 31)
	for k=0,2+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for i=1,8 do
		showFrame(3)
	end
	showFrame(2)
	showFrame(1)
	showFrame(0)
	endScript()
end
-- Pearl Wind 1
BattleAnimEffect[414]=||do
-- Pearl Wind 1
	setSpeedAndAlign(0, 32)
	setAllObjsSpriteData(32)
	setFixedDrawOrder(1)
	clear_BG1_HDMA_scrolldata()
	pearlWind(0x22)
	playSoundDefault()
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	moveThreadToThisThreadPos(1)
	pearlWind(0x23)
	waitForScanline(160)
	setScrollHDMA(0, 0x00)
	setBGScreenPos(130)
	showFrame(0)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	for i=1,32 do
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		pearlWind(0x23)
		showFrame(0)
	end
	for i=1,97 do
		pearlWind(0x23)
		showFrame(0)
	end
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		pearlWind(0x23)
		showFrame(0)
	end
	setThreadVisible(1, true) -- 128
	setBGScreenPos(130)
	showFrame(15)
	showFrame(15)
	setScrollHDMA(0, 0x03)
	clear_BG1_HDMA_scrolldata()
	endScript()
end
-- Pep Up 1
BattleAnimEffect[412]=||do
-- Pep Up 1
	setSpeedAndAlign(0, 32)
	playSoundDefault()
	_1060ea()
	endScript()
end
-- R.Polarity 0
BattleAnimEffect[411]=||do
-- R.Polarity 0
	setSpeedAndAlign(0, 32)
	for i=1,32 do
		showFrame(31)
	end
	for i=1,6 do
		rpolarity(0x53)
		showFrame(31)
	end
	rpolarity(0x54)
	endScript()
end
-- R.Polarity 1
BattleAnimEffect[410]=||do
-- R.Polarity 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	playSoundDefault()
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	initScrollWave(65, 132)
	for i=1,32 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		updateScrollWave(130)
		showFrame(15)
	end
	for i=1,32 do
		updateScrollWave(130)
		showFrame(15)
	end
	initScrollWave(64, 128)
	updateScrollWave(130)
	endScript()
end
BattleAnimEffect[409]=||do
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	initScrollWave(129, 129)
	waitForScanline(160)
	setScrollHDMA(0, 0x06)
	setBlend(256, 0)
	playSoundDefault()
	updateRainbowGradient(11)
	_103300()
	initScrollWave(129, 131)
	updateRainbowGradient(7)
	_103300()
	initScrollWave(129, 133)
	updateRainbowGradient(3)
	_103300()
	initScrollWave(129, 135)
	for i=1,65 do
		updateScrollWave(132)
		updateRainbowGradient(0)
		showFrame(31)
	end
	updateRainbowGradient(3)
	initScrollWave(129, 133)
	_103300()
	updateRainbowGradient(7)
	initScrollWave(129, 131)
	_103300()
	updateRainbowGradient(11)
	initScrollWave(129, 129)
	_103300()
	updateRainbowGradient(15)
	waitForScanline(160)
	clear_BG1_HDMA_scrolldata()
	setScrollHDMA(0, 0x03)
	clearFixedColorValueHDMAData()
	endScript()
end
_103300=||do
	for i=1,8 do
		updateScrollWave(132)
		updateRainbowGradient(0)
		showFrame(31)
	end
end
-- Cyclonic 1
BattleAnimEffect[408]=||do
-- Cyclonic 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	setAllObjsSpriteData(32)
	moveThreadToThisThreadPos(1)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	showFrame(0)
	setThreadVisible(1, false) -- 160
	playSoundDefault()
	for i=1,32 do
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette{numcolors=7, offset=1, speed=1, paletteIndex=1}
		showFrame(0)
	end
	for i=1,65 do
		rotatePalette{numcolors=7, offset=1, speed=1, paletteIndex=1}
		showFrame(0)
	end
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette{numcolors=7, offset=1, speed=1, paletteIndex=1}
		showFrame(0)
	end
	endScript()
end
-- Entwine 0
BattleAnimEffect[406]=||do
-- Entwine 0
	setSpeedAndAlign(16, 32)
	setFixedDrawOrder(1)
	playSoundDefault()
	setTargetSprite(22, 70)
	for k=0,17+1 do ctx().frameIndexOffset=k
		move(ctx().target, 3, 0x02)
		showFrame(0)
		move(ctx().target, 4, 0x02)
		showFrame(0)
	end
	setTargetSprite(0, 0)
	endScript()
end
-- Stone 0
BattleAnimEffect[404]=||do
-- Stone 0
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	playSoundDefault()
	setAttackerSprite(20, 20)
	for i=1,8 do
		showFrame(31)
	end
	setAttackerSprite(18, 18)
	showFrame(31)
	showFrame(31)
	showFrame(31)
	showFrame(31)
	setAttackerSprite(4, 4)
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	repeat
		stone()
		showFrame(0)
	until moveAlongVecUntil(4)
	setAttackerSprite(0, 0)
	setTargetSprite(22, 70)
	playSound(0x94)
	updateSpriteLayerPriorityBasedOnTarget()
	setThreadLayer(1)
	setAnimSpeed(5)
	for k=0,2+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	setTargetSprite(0, 0)
	endScript()
end
-- Rippler 0
BattleAnimEffect[402]=||do
-- Rippler 0
	setSpeedAndAlign(0, 0)
	for i=1,80 do
		showFrame(31)
	end
	for i=1,5 do
		move(ctx().ent, 6, 32)
	end
	circleReset()
	if ctx().threadIndex == 0 then
		moveToPolar(0x30, 0x00)
	elseif ctx().threadIndex == 1 then
		moveToPolar(0x30, 0x40)
	elseif ctx().threadIndex == 2 then
		moveToPolar(0x30, 0x80)
	elseif ctx().threadIndex == 3 then
		moveToPolar(0x30, 0xc0)
	else
		return
	end
	for i=1,40 do
		moveToPolar(0x00, 0x08)
		move(ctx().ent, 1, 4)
		updateRotatingSpriteLayerPriority()
		showFrame(0)
	end
	for i=1,65 do
		moveToPolar(0x00, 0x08)
		updateRotatingSpriteLayerPriority()
		showFrame(0)
	end
	if ctx().threadIndex == 0 then
		changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
		for i=1,32 do
			changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
			showFrame(31)
		end
	end
end
-- Rippler 1
BattleAnimEffect[403]=||do
-- Rippler 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(1)
	setAllObjsSpriteData(48)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	initScrollWave(129, 194)
	waitForScanline(160)
	setScrollHDMA(0, 0x06)
	playSoundDefault()
	for i=1,16 do
		changeSprite2PaletteSub{func='sub', intensity=0x02, red=true, green=true, blue=true}
		updateScrollWave(196)
		rotatePalette(13334)
		showFrame(0)
		setThreadVisible(1, false) -- 160
	end
	for i=1,33 do
		updateScrollWave(196)
		rippler()
		showFrame(1)
		rotatePalette(13334)
		showFrame(0)
		updateScrollWave(196)
		rippler()
		showFrame(0)
		rotatePalette(13334)
		showFrame(0)
	end
	for i=1,65 do
		updateScrollWave(196)
		rotatePalette(13334)
		showFrame(0)
	end
	for i=1,33 do
		updateScrollWave(196)
		rippler()
		showFrame(0)
		rotatePalette(13334)
		showFrame(0)
		updateScrollWave(196)
		rippler()
		showFrame(1)
		rotatePalette(13334)
		showFrame(0)
	end
	for i=1,16 do
		changeSprite2PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		updateScrollWave(196)
		rotatePalette(13334)
		showFrame(0)
		setThreadVisible(1, false) -- 160
	end
	clear_BG1_HDMA_scrolldata()
	waitForScanline(160)
	setScrollHDMA(0, 0x03)
	endScript()
end
-- TekMissile 0, Launcher 0
BattleAnimEffect[396]=||do
-- TekMissile 0, Launcher 0
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	move(ctx().ent, 6, 16)
	_105f25()
	moveToAttacker_85()
	for i=1,16 do
		move(ctx().ent, 1, 1)
		showFrame(0)
	end
	showFrame(1)
	showFrame(2)
	setVecFromAttackerToTarget()
	repeat
		waitAndIncFrame(1, 3)
		showFrame(2)
	until moveAlongVecUntil(8)
	resetFrameOffset()
	playSound(0x85)
	setTargetSprite(22, 70)
	for i=1,8 do
		move(ctx().target, 3, 0x03)
		showFrame(31)
		move(ctx().target, 4, 0x03)
		showFrame(31)
	end
	setTargetSprite(0, 0)
	endScript()
end
-- Step Mine 0
BattleAnimEffect[395]=||do
-- Step Mine 0
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	if ctx().threadIndex == 0 then
		playSoundDefault()
		move(ctx().ent, 6, 16)
		for i=1,48 do
			showFrame(31)
		end
	elseif ctx().threadIndex == 1 then
		move(ctx().ent, 6, 8)
		move(ctx().ent, 3, 16)
		for i=1,40 do
			showFrame(31)
		end
	elseif ctx().threadIndex == 2 then
		move(ctx().ent, 1, 8)
		move(ctx().ent, 3, 16)
		for i=1,32 do
			showFrame(31)
		end
	elseif ctx().threadIndex == 3 then
		move(ctx().ent, 1, 16)
		for i=1,24 do
			showFrame(31)
		end
	elseif ctx().threadIndex == 4 then
		move(ctx().ent, 1, 8)
		move(ctx().ent, 4, 16)
		for i=1,16 do
			showFrame(31)
		end
	elseif ctx().threadIndex == 5 then
		move(ctx().ent, 6, 8)
		move(ctx().ent, 4, 16)
		for i=1,8 do
			showFrame(31)
		end
	else
		return
	end
	for i=1,20 do
		move(ctx().ent, 6, 8)
		showFrame(31)
	end
	move(ctx().ent, 4, 20)
	move(ctx().ent, 4, 20)
	move(ctx().ent, 4, 20)
	move(ctx().ent, 4, 20)
	if ctx().threadIndex == 0 then
		move(ctx().ent, 4, 8)
		for i=1,20 do
			move(ctx().ent, 1, 8)
			move(ctx().ent, 3, 4)
			showFrame(0)
		end
		playSound(0x6b)
		changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
		setTargetSprite(22, 70)
		for i=1,8 do
			changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
			move(ctx().ent, 1, 8)
			move(ctx().ent, 3, 4)
			showFrame(0)
		end
		setTargetSprite(0, 0)
		for i=1,12 do
			move(ctx().ent, 1, 8)
			move(ctx().ent, 3, 4)
			showFrame(0)
		end
	elseif ctx().threadIndex == 1 then
		move(ctx().ent, 4, 32)
		move(ctx().ent, 6, 24)
		for i=1,40 do
			move(ctx().ent, 1, 8)
			move(ctx().ent, 3, 4)
			showFrame(1)
		end
	elseif ctx().threadIndex == 2 then
		move(ctx().ent, 7, 32)
		move(ctx().ent, 7, 8)
		move(ctx().ent, 6, 16)
		for i=1,40 do
			move(ctx().ent, 1, 8)
			move(ctx().ent, 3, 4)
			showFrame(2)
		end
	elseif ctx().threadIndex == 3 then
		move(ctx().ent, 6, 16)
		move(ctx().ent, 6, 32)
		move(ctx().ent, 7, 32)
		for i=1,40 do
			move(ctx().ent, 1, 8)
			move(ctx().ent, 3, 4)
			showFrame(3)
		end
	elseif ctx().threadIndex == 4 then
		move(ctx().ent, 7, 24)
		move(ctx().ent, 6, 32)
		move(ctx().ent, 6, 32)
		for i=1,40 do
			move(ctx().ent, 1, 8)
			move(ctx().ent, 3, 4)
			showFrame(4)
		end
	end
end
-- Blow Fish 0
BattleAnimEffect[392]=||do
-- Blow Fish 0
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	move(ctx().ent, 4, 32)
	move(ctx().ent, 4, 32)
	move(ctx().ent, 4, 32)
	move(ctx().ent, 4, 32)
	move(ctx().ent, 6, 16)
	if ctx().threadIndex == 0
	or ctx().threadIndex == 2
	then
		playSoundDefault()
		moveRandomly(0, 31)
		for i=1,16 do
			move(ctx().ent, 3, 8)
			showFrame(0)
		end
		setTargetSprite(22, 70)
		for i=1,2 do
			move(ctx().target, 4, 0x02)
			setTargetColorPalToAnimPal()
			showFrame(0)
			move(ctx().target, 3, 0x02)
			setTargetColorPaletteToNormal()
			showFrame(0)
		end
		setTargetSprite(0, 0)
	elseif ctx().threadIndex == 1
	or ctx().threadIndex == 3
	then
		setTargetSprite(22, 70)
		moveRandomly(0, 31)
		for i=1,16 do
			move(ctx().ent, 3, 8)
			showFrame(1)
		end
		for i=1,2 do
			move(ctx().target, 4, 0x02)
			setTargetColorPalToAnimPal()
			showFrame(1)
			move(ctx().target, 3, 0x02)
			setTargetColorPaletteToNormal()
			showFrame(1)
		end
		setTargetSprite(0, 0)
	end
end
BattleAnimEffect[400]=||do
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	changeBackgroundPaletteSubAbs{intensity=0x00, red=false, green=true, blue=true}
	initScrollWave(68, 68)
	for i=1,32 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=false, green=true, blue=true}
		updateScrollWave(66)
		showFrame(31)
	end
	for i=1,129 do
		updateScrollWave(66)
		showFrame(31)
	end
	for i=1,32 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=false, green=true, blue=true}
		updateScrollWave(66)
		showFrame(31)
	end
	initScrollWave(64, 64)
	updateScrollWave(66)
	endScript()
end
-- L.4 Flare 0
BattleAnimEffect[390]=||do
-- L.4 Flare 0
	setSpeedAndAlign(32, 32)
	setFixedDrawOrder(1)
	for i=1,11 do
		showFrame(31)
	end
	playSoundDefault()
	for k=0,25+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	if ctx().threadIndex == 0 then
		playSound(0x85)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		for k=0,14+1 do ctx().frameIndexOffset=k
			showFrame(0)
		end
	elseif ctx().threadIndex == 1 then
		setAnimSpeed(2)
		setTargetSprite(22, 70)
		for i=1,16 do
			setTargetColorPalToAnimPal()
			showFrame(1)
			move(ctx().target, 3, 0x02)
			setTargetColorPaletteToNormal()
			showFrame(1)
			move(ctx().target, 4, 0x02)
		end
		setTargetSprite(0, 0)
	end
end
-- L.5 Doom 0
BattleAnimEffect[389]=||do
-- L.5 Doom 0
	setSpeedAndAlign(128, 32)
	setFixedDrawOrder(1)
	playSoundDefault()
	for k=0,6+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	showFrame(0)
	endScript()
end
-- Condemned 1
BattleAnimEffect[382]=||do
-- Condemned 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	waitForScanline(160)
	setScrollHDMA(0, 0x06)
	changeSprite2PaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	initScrollWave(130, 132)
	playSoundDefault()
	for i=1,65 do
		updateScrollWave(132)
		showFrame(0)
		setThreadVisible(1, false) -- 160
	end
	for i=1,32 do
		updateScrollWave(132)
		changeSprite2PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
		setThreadVisible(1, false) -- 160
	end
	waitForScanline(160)
	clear_BG1_HDMA_scrolldata()
	setScrollHDMA(0, 0x03)
	endScript()
end
-- Condemned 2
BattleAnimEffect[383]=||do
-- Condemned 2
	setSpeedAndAlign(0, 32)
	showFrame(0)
	setThreadVisible(3, false) -- 80
	for i=1,97 do
		showFrame(0)
	end
	endScript()
end
-- Blaster 0
BattleAnimEffect[381]=||do
-- Blaster 0
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	if ctx().threadIndex == 0 then
		playSoundDefault()
		repeat
			showFrame(3)
		until moveAlongVecInArcUntil(8)
		setTargetSprite(22, 70)
		repeat
			showFrame(3)
		until moveAlongVecInArcUntil(8)
		setTargetSprite(0, 0)
	elseif ctx().threadIndex == 1 then
		repeat
			showFrame(2)
		until moveAlongVecInArcUntil(8)
		repeat
			showFrame(2)
		until moveAlongVecInArcUntil(8)
	elseif ctx().threadIndex == 2 then
		repeat
			showFrame(1)
		until moveAlongVecInArcUntil(8)
		repeat
			showFrame(1)
		until moveAlongVecInArcUntil(8)
	elseif ctx().threadIndex == 3 then
		repeat
			showFrame(0)
		until moveAlongVecInArcUntil(8)
		repeat
			showFrame(0)
		until moveAlongVecInArcUntil(8)
	end
end
BattleAnimEffect[378]=||do
	setSpeedAndAlign(0, 32)
	moveSpriteTo(80, 96)
	polarInit()
	if ctx().threadIndex == 0 then
		playSoundDefault()
		polarMove(112, -128)
	elseif ctx().threadIndex == 1 then
		polarMove(112, -43)
	elseif ctx().threadIndex == 2 then
		polarMove(112, 42)
	else
		return
	end
	setAnimSpeed(5)
	for k=0,2+1 do ctx().frameIndexOffset=k
		polarMove(0, 0)
		showFrame(0)
	end
	setAnimSpeed(2)
	for i=1,81 do
		polarMove(0, 0)
		showFrame(4)
	end
	setAnimSpeed(5)
	polarMove(0, 0)
	showFrame(3)
	polarMove(0, 0)
	showFrame(2)
	polarMove(0, 0)
	showFrame(1)
	polarMove(0, 0)
	showFrame(0)
	endScript()
end
-- Delta Hit 1
BattleAnimEffect[379]=||do
-- Delta Hit 1
	setSpeedAndAlign(0, 32)
	setAllObjsSpriteData(32)
	setFixedDrawOrder(1)
	initTriangle(0, 0, 112, 128)
	moveSpriteTo(80, 96)
	moveTriangleToThreadPosition()
	setVectorFromTriangleToTarget()
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	showFrame(0)
	setThreadVisible(1, false) -- 160
	for i=1,16 do
		showFrame(0)
	end
	for i=1,32 do
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12567)
		rotateTriangle2D()
		showFrame(0)
	end
	repeat
		moveTriangleToThreadPosition()
		modifyTriangle(0, 0, 0, 6)
		rotatePalette(12567)
		rotateTriangle2D()
		showFrame(0)
	until moveAlongVecUntil(2)
	for i=1,27 do
		modifyTriangle(0, 0, 252, 6)
		rotatePalette(12567)
		rotateTriangle2D()
		showFrame(0)
	end
	endScript()
end
-- Slimer 1
BattleAnimEffect[377]=||do
-- Slimer 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	circleSeProps(128, 128, 16, 8447, 255, 0)
	moveCircleToTarget()
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	playSoundDefault()
	for i=1,32 do
		rotatePalette(12567)
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		waitForScanline(216)
		circleUpdate()
		showFrame(0)
	end
	for i=1,16 do
		rotatePalette(12567)
		waitForScanline(216)
		circleUpdate()
		showFrame(0)
	end
	for i=1,32 do
		rotatePalette(12567)
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		waitForScanline(216)
		circleUpdate()
		showFrame(0)
	end
	endScript()
end
-- RUN_AWAY 0
BattleAnimEffect[380]=||do
-- RUN_AWAY 0
	setSpeedAndAlign(0, 32)
	playSoundDefault()
	if magitekMode() then
		magitekAction(1, 0, 0)
		attackerAction(3)
		for i=1,139 do
			move(ctx().ent, 4, 1)
			move(ctx().attacker, 4, 0x01)
			showFrame(31)
		end
		attackerAction(0)
		magitekAction(0, 0, 0)
	else
		attackerAction(3)
		for i=1,43 do
			move(ctx().ent, 4, 3)
			move(ctx().attacker, 4, 0x03)
			showFrame(31)
		end
		attackerAction(0)
	end
end
-- Megazerk 1
BattleAnimEffect[376]=||do
-- Megazerk 1
	setSpeedAndAlign(0, 32)
	setThreadVisible(1, false) -- 160
	setFixedDrawOrder(1)
	playSoundDefault()
	changeBackgroundPaletteAddAbs{intensity=0x00, red=true, green=false, blue=false}
	waitForScanline(160)
	setBlend(4098, 0)
	for i=1,9 do
		changeBackgroundPaletteAdd{func='add', intensity=0x02, red=true, green=false, blue=false}
		showFrame(15)
	end
	updateRedYellowGradient()
	showFrame(15)
	showFrame(15)
	updateRedYellowGradient()
	showFrame(13)
	showFrame(15)
	updateRedYellowGradient()
	showFrame(11)
	showFrame(15)
	updateRedYellowGradient()
	showFrame(9)
	showFrame(15)
	updateRedYellowGradient()
	showFrame(7)
	showFrame(15)
	updateRedYellowGradient()
	showFrame(5)
	showFrame(15)
	updateRedYellowGradient()
	showFrame(3)
	showFrame(15)
	updateRedYellowGradient()
	showFrame(1)
	showFrame(15)
	for i=1,97 do
		updateRedYellowGradient()
		showFrame(0)
		showFrame(15)
	end
	updateRedYellowGradient()
	showFrame(1)
	changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=false, blue=false}
	showFrame(15)
	updateRedYellowGradient()
	showFrame(3)
	changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=false, blue=false}
	showFrame(15)
	updateRedYellowGradient()
	showFrame(5)
	changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=false, blue=false}
	showFrame(15)
	updateRedYellowGradient()
	showFrame(7)
	changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=false, blue=false}
	showFrame(15)
	updateRedYellowGradient()
	showFrame(9)
	changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=false, blue=false}
	showFrame(15)
	updateRedYellowGradient()
	showFrame(11)
	changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=false, blue=false}
	showFrame(15)
	updateRedYellowGradient()
	showFrame(13)
	changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=false, blue=false}
	showFrame(15)
	updateRedYellowGradient()
	showFrame(15)
	changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=false, blue=false}
	showFrame(15)
	clearFixedColorValueHDMAData()
	for i=1,9 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=false, blue=false}
		showFrame(15)
	end
	endScript()
end
-- Lullaby 0
BattleAnimEffect[375]=||do
-- Lullaby 0
	setSpeedAndAlign(16, 32)
	for i=1,2 do
		move(ctx().target, 4, 0x02)
		showFrame(31)
		move(ctx().target, 4, 0x02)
		showFrame(31)
		move(ctx().target, 4, 0x01)
		showFrame(31)
		move(ctx().target, 4, 0x01)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		move(ctx().target, 3, 0x01)
		showFrame(31)
		move(ctx().target, 3, 0x01)
		showFrame(31)
		move(ctx().target, 3, 0x02)
		showFrame(31)
		move(ctx().target, 3, 0x02)
		showFrame(31)
		move(ctx().target, 3, 0x02)
		showFrame(31)
		move(ctx().target, 3, 0x02)
		showFrame(31)
		move(ctx().target, 3, 0x01)
		showFrame(31)
		move(ctx().target, 3, 0x01)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		move(ctx().target, 4, 0x01)
		showFrame(31)
		move(ctx().target, 4, 0x01)
		showFrame(31)
		move(ctx().target, 4, 0x02)
		showFrame(31)
		move(ctx().target, 4, 0x02)
		showFrame(31)
	end
	endScript()
end
BattleAnimEffect[374]=||do
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	playSoundDefault()
	_103819()
	_103819()
	_103819()
	_103819()
	_103819()
	endScript()
end
_103819=||do
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	for i=1,8 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
		showFrame(31)
	end
end
-- Virite 0
BattleAnimEffect[372]=||do
-- Virite 0
	setSpeedAndAlign(32, 32)
	inkHitVirite()
	move(ctx().ent, 6, 16)
	move(ctx().ent, 4, 16)
	moveRandomly(7, 31)
	playSoundDefault()
	for k=0,4+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
-- Clear 2
BattleAnimEffect[371]=||do
-- Clear 2
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(3)
	changeSprite3PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	setBGScreenPos(65)
	waitForScanline(160)
	setScrollHDMA(2, 0x07)
	showFrame(0)
	showFrame(0)
	setThreadVisible(3, false) -- 80
	initScrollWave(33, 68)
	initScrollWave(34, 130)
	playSoundDefault()
	for i=1,32 do
		changeSprite3PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		updateScrollWave(193)
		move(ctx().ent, 3, 1)
		showFrame(0)
	end
	changeSprite2PaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,32 do
		changeSprite2PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		updateScrollWave(193)
		move(ctx().ent, 3, 1)
		showFrame(0)
	end
	waitForScanline(160)
	setBlend(1282, 18)
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		updateScrollWave(193)
		move(ctx().ent, 3, 1)
		showFrame(0)
	end
	setMainScreenDesignation(30)
	for i=1,32 do
		changeSprite3PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		updateScrollWave(193)
		move(ctx().ent, 3, 1)
		showFrame(0)
	end
	clear_BG3_HDMA_scrolldata()
	setThreadVisible(3, true) -- 64
	setBGScreenPos(65)
	showFrame(9)
	waitForScanline(160)
	setScrollHDMA(2, 0x05)
	clear()
	endScript()
end
-- Imp Song 0
BattleAnimEffect[369]=||do
-- Imp Song 0
	setSpeedAndAlign(48, 0)
	setThreadSpriteTilePriorityTo(3)
	for i=1,8 do
		showFrame(31)
	end
	move(ctx().ent, 3, 16)
	moveRandomly(31, 0)
	for k=0,12+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
-- Imp Song 1, Lullaby 1
BattleAnimEffect[370]=||do
-- Imp Song 1, Lullaby 1
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	setAllObjsSpriteData(32)
	moveThreadToThisThreadPos(1)
	setBGScreenPos(129)
	playSoundDefault()
	waitForScanline(160)
	setScrollHDMA(0, 0x06)
	setBlend(256, 0)
	showFrame(0)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	initScrollWave(129, 68)
	initScrollWave(130, 130)
	for i=1,32 do
		updateScrollWave(196)
		move(ctx().ent, 3, 1)
		updateRainbowGradient(0)
		showFrame(0)
	end
	for i=1,65 do
		updateScrollWave(196)
		move(ctx().ent, 3, 1)
		updateRainbowGradient(0)
		showFrame(0)
	end
	for i=1,32 do
		updateScrollWave(196)
		move(ctx().ent, 3, 1)
		updateRainbowGradient(0)
		showFrame(0)
	end
	clear_BG1_HDMA_scrolldata()
	setThreadVisible(1, true) -- 128
	setBGScreenPos(129)
	showFrame(15)
	waitForScanline(160)
	setScrollHDMA(0, 0x03)
	clearFixedColorValueHDMAData()
	endScript()
end
-- Dread 0
BattleAnimEffect[368]=||do
-- Dread 0
	setSpeedAndAlign(64, 32)
	setFixedDrawOrder(1)
	move(ctx().ent, 5, 16)
	playSoundDefault()
	moveRandomly(31, 31)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	for i=1,17 do
		showFrame(5)
	end
	move(ctx().ent, 2, 16)
	moveRandomly(0, 0)
	setAnimSpeed(2)
	playSound(0x0b)
	if ctx().threadIndex == 0 then
		for k=0,3+1 do ctx().frameIndexOffset=k
			move(ctx().ent, 0, 4)
			showFrame(6)
			move(ctx().ent, 0, 4)
			showFrame(6)
			move(ctx().ent, 0, 4)
			showFrame(6)
		end
	elseif ctx().threadIndex == 1 then
		for k=0,3+1 do ctx().frameIndexOffset=k
			move(ctx().ent, 2, 4)
			showFrame(6)
			move(ctx().ent, 2, 4)
			showFrame(6)
			move(ctx().ent, 2, 4)
			showFrame(6)
		end
	elseif ctx().threadIndex == 2 then
		for k=0,3+1 do ctx().frameIndexOffset=k
			move(ctx().ent, 5, 4)
			showFrame(6)
			move(ctx().ent, 5, 4)
			showFrame(6)
			move(ctx().ent, 5, 4)
			showFrame(6)
		end
	elseif ctx().threadIndex == 3 then
		for k=0,3+1 do ctx().frameIndexOffset=k
			move(ctx().ent, 7, 4)
			showFrame(6)
			move(ctx().ent, 7, 4)
			showFrame(6)
			move(ctx().ent, 7, 4)
			showFrame(6)
		end
		playSound(0xff)
	end
end
BattleAnimEffect[367]=||do
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	playSoundDefault()
	waitForScanline(160)
	setBlend(258, 18)
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(31)
	end
	setMainScreenDesignation(22)
	targetSetVisible(true)
	endScript()
end
BattleAnimEffect[366]=||do
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	playSoundDefault()
	waitForScanline(160)
	setBlend(258, 0)
	updateRainbowGradient(15)
	showFrame(31)
	updateRainbowGradient(13)
	showFrame(31)
	updateRainbowGradient(11)
	showFrame(31)
	updateRainbowGradient(9)
	showFrame(31)
	updateRainbowGradient(7)
	showFrame(31)
	updateRainbowGradient(5)
	showFrame(31)
	updateRainbowGradient(3)
	showFrame(31)
	updateRainbowGradient(1)
	showFrame(31)
	for i=1,97 do
		updateRainbowGradient(0)
		showFrame(31)
	end
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	updateRainbowGradient(1)
	changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
	showFrame(31)
	updateRainbowGradient(3)
	changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
	showFrame(31)
	updateRainbowGradient(5)
	changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
	showFrame(31)
	updateRainbowGradient(7)
	changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
	showFrame(31)
	updateRainbowGradient(9)
	changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
	showFrame(31)
	updateRainbowGradient(11)
	changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
	showFrame(31)
	updateRainbowGradient(13)
	changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
	showFrame(31)
	updateRainbowGradient(15)
	changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
	showFrame(31)
	playSound(0x9f)
	for i=1,8 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		showFrame(31)
	end
	clearFixedColorValueHDMAData()
	endScript()
end
-- Acid Rain 1, Flash Rain 1
BattleAnimEffect[364]=||do
-- Acid Rain 1, Flash Rain 1
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	setAllObjsSpriteData(32)
	moveThreadToThisThreadPos(1)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeSprite3PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	showFrame(0)
	playSound(0x00) panCenter()
	setThreadVisible(1, false) -- 160
	for i=1,32 do
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		changeSprite3PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette{numcolors=6, offset=1, speed=2, paletteIndex=1}
		showFrame(0)
	end
	for i=1,65 do
		rotatePalette{numcolors=6, offset=1, speed=2, paletteIndex=1}
		showFrame(0)
	end
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		changeSprite3PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette{numcolors=6, offset=1, speed=2, paletteIndex=1}
		showFrame(0)
	end
	endScript()
end
-- Flash Rain 2
BattleAnimEffect[365]=||do
-- Flash Rain 2
	setSpeedAndAlign(48, 32)
	moveThreadToThisThreadPos(3)
	for i=1,9 do
		showFrame(0)
		showFrame(1)
		showFrame(2)
		showFrame(3)
	end
	endScript()
end
-- Blizzard 0
BattleAnimEffect[362]=||do
-- Blizzard 0
	setSpeedAndAlign(16, 32)
	playSound(0x58)
	for k=0,5+1 do ctx().frameIndexOffset=k
		setTargetColorPalToAnimPal()
		showFrame(0)
		setTargetColorPaletteToNormal()
		showFrame(0)
	end
	for k=0,13+1 do ctx().frameIndexOffset=k
		showFrame(0)
		showFrame(0)
	end
	endScript()
end
-- Blizzard 1
BattleAnimEffect[363]=||do
-- Blizzard 1
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	setAllObjsSpriteData(32)
	moveThreadToThisThreadPos(1)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	showFrame(0)
	setThreadVisible(1, false) -- 160
	playSoundDefault()
	for i=1,32 do
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12567)
		showFrame(0)
	end
	for i=1,65 do
		rotatePalette(12567)
		showFrame(0)
	end
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12567)
		showFrame(0)
	end
	endScript()
end
BattleAnimEffect[359]=||do
	setSpeedAndAlign(48, 160)
	setFixedDrawOrder(1)
	if ctx().threadIndex == 0 then
		moveSpriteTo(192, 80)
	elseif ctx().threadIndex == 1 then
		moveSpriteTo(64, 80)
	elseif ctx().threadIndex == 2 then
	else
		return
	end
	move(ctx().ent, 2, 8)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	for i=1,31 do
		showFrame(3)
	end
	showFrame(3)
	showFrame(2)
	showFrame(1)
	showFrame(0)
	endScript()
end
-- Diffuser 1
BattleAnimEffect[360]=||do
-- Diffuser 1
	setSpeedAndAlign(0, 160)
	moveThreadToThisThreadPos(1)
	playSoundDefault()
	if ctx().threadIndex == 0 then
		moveSpriteTo(192, 80)
	elseif ctx().threadIndex == 1 then
		moveSpriteTo(64, 80)
	elseif ctx().threadIndex == 2 then
	else
		return
	end
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeSprite3PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	for i=1,16 do
		changeSprite2PaletteSub{func='sub', intensity=0x02, red=true, green=true, blue=true}
		changeSprite3PaletteSub{func='sub', intensity=0x02, red=true, green=true, blue=true}
		showFrame(0)
		setThreadVisible(1, false) -- 160
	end
	setThreadVisible(1, true) -- 128
	setAnimSpeed(5)
	for k=0,10+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for k=0,10+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	setAnimSpeed(2)
	for i=1,16 do
		changeSprite2PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		changeSprite3PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		showFrame(11)
		setThreadVisible(1, false) -- 160
	end
	endScript()
end
-- Diffuser 2
BattleAnimEffect[361]=||do
-- Diffuser 2
	setSpeedAndAlign(0, 160)
	moveThreadToThisThreadPos(3)
	if ctx().threadIndex == 0 then
		moveSpriteTo(192, 80)
	elseif ctx().threadIndex == 1 then
		moveSpriteTo(64, 80)
	elseif ctx().threadIndex == 2 then
	else
		return
	end
	for i=1,16 do
		showFrame(0)
		setThreadVisible(3, false) -- 80
	end
	setThreadVisible(3, true) -- 64
	for j=1,2 do
		for i=1,4 do
			changeBackgroundPaletteAddAbs{intensity=0x0f, red=true, green=true, blue=true}
			showFrame(0)
			changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
			showFrame(0)
			changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
			showFrame(1)
			changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
			showFrame(1)
			changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
			showFrame(2)
			changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
			showFrame(2)
			changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
			showFrame(0)
			changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
			showFrame(0)
			changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
			showFrame(1)
			showFrame(1)
			showFrame(2)
			showFrame(2)
		end
	end
	for i=1,6 do
		showFrame(0)
		showFrame(0)
		showFrame(1)
		showFrame(1)
		showFrame(2)
		showFrame(2)
	end
	endScript()
end
-- Atomic Ray 0
BattleAnimEffect[355]=||do
-- Atomic Ray 0
	setSpeedAndAlign(16, 0)
	setThreadSpriteTilePriorityTo(0)
	setFixedDrawOrder(1)
	if ctx().threadIndex == 0 then
		playSoundDefault()
		_103b53()
		_103b53()
		setTargetSprite(22, 70)
		_103b53()
		move(ctx().ent, 1, 32)
		move(ctx().ent, 1, 32)
		playSound(0x85)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		setAnimSpeed(2)
		for k=0,13+1 do ctx().frameIndexOffset=k
			setTargetColorPalToAnimPal()
			showFrame(0)
			setTargetColorPaletteToNormal()
			showFrame(0)
			showFrame(0)
		end
		setTargetSprite(0, 0)
	elseif ctx().threadIndex == 1
	or ctx().threadIndex == 2
	then
		move(ctx().ent, 4, 16)
		_103b53()
		move(ctx().ent, 3, 16)
		_103b53()
		move(ctx().ent, 4, 31)
		_103b53()
		move(ctx().ent, 3, 31)
	end
end
_103b53=||do
	moveRandomly(15, 0)
	for k=0,7+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
end
-- Fire Ball 0
BattleAnimEffect[354]=||do
-- Fire Ball 0
	setSpeedAndAlign(0, 0)
	setFixedDrawOrder(1)
	move(ctx().ent, 5, 16)
	setThreadSpriteTilePriorityTo(0)
	if ctx().threadIndex == 1 then
		move(ctx().ent, 6, 32)
		setSpriteLayerPriority(1)
	elseif ctx().threadIndex == 0 then
		playSoundDefault()
	elseif ctx().threadIndex == 2 then
	else
		return
	end
	for i=1,3 do
		moveRandomly(31, 31)
		for i=1,5 do
			move(ctx().ent, 7, 32)
		end
		for i=1,20 do
			move(ctx().ent, 0, 8)
			showFrame(0)
		end
		setTargetSprite(22, 70)
		setTargetColorPalToAnimPal()
		showFrame(1)
		setTargetColorPaletteToNormal()
		showFrame(1)
		setTargetColorPalToAnimPal()
		showFrame(1)
		setTargetColorPaletteToNormal()
		for k=0,4+1 do ctx().frameIndexOffset=k
			showFrame(2)
			showFrame(2)
			showFrame(2)
		end
		setTargetSprite(0, 0)
	end
end
-- Exploder 0
BattleAnimEffect[352]=||do
-- Exploder 0
	setSpeedAndAlign(32, 32)
	playSoundDefault()
	move(ctx().ent, 5, 32)
	for i=1,2 do
		moveRandomly(63, 63)
		showFrame(0)
		showFrame(1)
		showFrame(2)
		showFrame(3)
		showFrame(4)
		showFrame(5)
		showFrame(6)
		showFrame(7)
	end
	endScript()
end
-- Exploder 1
BattleAnimEffect[353]=||do
-- Exploder 1
	setSpeedAndAlign(0, 32)
	changeBackgroundPaletteSubAbs{intensity=0x00, red=false, green=true, blue=true}
	playSoundDefault()
	for k=0,4+1 do ctx().frameIndexOffset=k
		changeBackgroundPaletteSub{func='add', intensity=0x02, red=false, green=true, blue=true}
		showFrame(0)
		changeBackgroundPaletteSub{func='add', intensity=0x02, red=false, green=true, blue=true}
		showFrame(0)
	end
	for i=1,17 do
		setTargetColorPalToAnimPal()
		showFrame(15)
		setTargetColorPaletteToNormal()
		showFrame(15)
		setThreadVisible(1, false) -- 160
	end
	for i=1,12 do
		changeBackgroundPaletteSub{func='sub', intensity=0x02, red=false, green=true, blue=true}
		showFrame(15)
	end
	endScript()
end
-- X-fer 0
BattleAnimEffect[350]=||do
-- X-fer 0
	setSpeedAndAlign(0, 32)
	for i=1,49 do
		showFrame(31)
	end
	setThreadSpriteTilePriorityTo(3)
	move(ctx().ent, 3, 32)
	for j=1,5 do
		if ctx().threadIndex == 0
		or ctx().threadIndex == 3
		then
			moveRandomly(63, 0)
			for i=1,10 do
				move(ctx().ent, 6, 16)
				showFrame(0)
			end
			for i=1,10 do
				move(ctx().ent, 1, 16)
			end
		elseif ctx().threadIndex == 1
		or ctx().threadIndex == 4
		then
			moveRandomly(63, 0)
			for i=1,10 do
				move(ctx().ent, 6, 16)
				showFrame(1)
			end
			for i=1,10 do
				move(ctx().ent, 1, 16)
			end
		elseif ctx().threadIndex == 2
		or ctx().threadIndex == 5
		then
			moveRandomly(63, 0)
			for i=1,10 do
				move(ctx().ent, 6, 16)
				showFrame(2)
			end
			for i=1,10 do
				move(ctx().ent, 1, 16)
			end
		end
	end
	endScript()
end
-- X-fer 2
BattleAnimEffect[351]=||do
-- X-fer 2
	setSpeedAndAlign(0, 0)
	playSoundDefault()
	setFixedDrawOrder(1)
	circleSeProps(128, 128, 0, 16639, 255, 0)
	moveCircleToTarget()
	move(ctx().ent, 1, 32)
	move(ctx().ent, 1, 32)
	move(ctx().ent, 1, 16)
	circleMoveAndResize(0, 112, 0)
	for i=1,65 do
		circleMoveAndResize(0, 0, 1)
		waitAndIncFrame(4, 3)
		waitForScanline(216)
		circleUpdate()
		showFrame(0)
	end
	for i=1,33 do
		waitAndIncFrame(4, 3)
		waitForScanline(216)
		circleUpdate()
		showFrame(0)
	end
	if not attackHit() then
		for i=1,57 do
			waitAndIncFrame(4, 3)
			move(ctx().ent, 6, 4)
			waitForScanline(216)
			circleUpdate()
			showFrame(0)
		end
	else
		setMainScreenDesignation(30)
		for i=1,57 do
			waitAndIncFrame(4, 3)
			move(ctx().ent, 6, 4)
			waitForScanline(216)
			circleUpdate()
			showFrame(0)
		end
		targetSetVisible(true)
	end
end
-- Confuser 2
BattleAnimEffect[348]=||do
-- Confuser 2
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	circleSeProps(128, 128, 0, 32767, 255, 0)
	moveToAttacker_85()
	circleMoveToAttacker()
	showFrame(0)
	setThreadVisible(3, false) -- 80
	for i=1,41 do
		circleMoveAndResize(0, 0, 1)
		rotatePalette(5139)
		waitForScanline(216)
		circleUpdate()
		showFrame(0)
	end
	for i=1,65 do
		rotatePalette(5139)
		waitForScanline(216)
		circleUpdate()
		showFrame(0)
	end
	for i=1,40 do
		circleMoveAndResize(0, 0, -1)
		rotatePalette(5139)
		waitForScanline(216)
		circleUpdate()
		showFrame(0)
	end
	endScript()
end
-- Confuser 1, Revenger 1, THROW_SHADOW_EDGE 1
BattleAnimEffect[349]=||do
-- Confuser 1, Revenger 1, THROW_SHADOW_EDGE 1
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(1)
	playSoundDefault()
	waitForScanline(160)
	setScrollHDMA(0, 0x06)
	setBG1TilemapLocation(0x6100)
	setBG1GfxAddr(17)
	initScrollWave(129, 193)
	_103d2a()
	setThreadVisible(1, false) -- 160
	initScrollWave(129, 195)
	_103d2a()
	initScrollWave(129, 197)
	_103d2a()
	initScrollWave(129, 71)
	_103d2a()
	initScrollWave(129, 73)
	_103d2a()
	for i=1,97 do
		updateScrollWave(196)
		showFrame(0)
	end
	initScrollWave(129, 71)
	_103d2a()
	initScrollWave(129, 197)
	_103d2a()
	initScrollWave(129, 196)
	_103d2a()
	initScrollWave(129, 195)
	_103d2a()
	initScrollWave(129, 194)
	_103d2a()
	initScrollWave(129, 193)
	_103d2a()
	waitForScanline(160)
	setBG1TilemapLocation(0x0c00)
	setBG1GfxAddr(16)
	setScrollHDMA(0, 0x03)
	moveThreadToThisThreadPos(1)
	clear_BG1_HDMA_scrolldata()
	endScript()
end
_103d2a=||do
	for i=1,4 do
		updateScrollWave(196)
		showFrame(0)
	end
end
-- Grav Bomb 1
BattleAnimEffect[347]=||do
-- Grav Bomb 1
	setSpeedAndAlign(80, 0)
	setFixedDrawOrder(1)
	move(ctx().ent, 1, 8)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	showFrame(5)
	showFrame(6)
	showFrame(7)
	move(ctx().ent, 6, 5)
	showFrame(8)
	showFrame(9)
	showFrame(10)
	showFrame(11)
	for i=1,8 do
		showFrame(11)
	end
	setAnimSpeed(4)
	showFrame(10)
	showFrame(9)
	showFrame(8)
	move(ctx().ent, 1, 5)
	showFrame(7)
	showFrame(6)
	showFrame(5)
	showFrame(4)
	showFrame(3)
	showFrame(2)
	showFrame(1)
	showFrame(0)
	endScript()
end
-- Grav Bomb 0
BattleAnimEffect[346]=||do
-- Grav Bomb 0
	setSpeedAndAlign(0, 32)
	playSound(0xa2)
	setThreadSpriteTilePriorityTo(2)
	if ctx().threadIndex == 0 then
		playSoundDefault()
		moveToAttacker_85()
		setFixedDrawOrder(1)
		gravBombCalcVec()
		showFrame(4)
		moveVecGravBomb(8, 3)
		unpauseLayer(128)
		for i=1,129 do
			showFrame(31)
		end
	elseif ctx().threadIndex < 6 then
		setAnimSpeed(3)
		for i=1,2 do
			moveToFirstThread()
			showFrame(4)
			showFrame(3)
			showFrame(2)
			showFrame(1)
			showFrame(0)
		end
		moveToTargetPos()
		move(ctx().ent, 5, 16)
		for i=1,32 do
			showFrame(31)
		end
		setThreadSpriteTilePriorityTo(3)
		setAnimSpeed(4)
		for i=1,5 do
			moveRandomly(31, 31)
			showFrame(5)
			showFrame(6)
			showFrame(7)
			showFrame(8)
			showFrame(9)
			showFrame(10)
			showFrame(11)
			showFrame(12)
		end
	end
end
BattleAnimEffect[345]=||do
	setSpeedAndAlign(32, 32)
	setThreadSpriteTilePriorityTo(2)
	for i=1,8 do
		showFrame(31)
	end
	for k=0,5+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
-- Bio Blast 1
BattleAnimEffect[344]=||do
-- Bio Blast 1
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(1)
	playSoundDefault()
	setAllObjsSpriteData(32)
	magitekAction(2, 0, 0)
	setFixedDrawOrder(1)
	circleSeProps(0, 203, 4, 32767, 222, 32)
	circleMoveToAttacker()
	circleMove(-32, 16)
	setScrollHDMA(0, 0x06)
	initScrollWave(129, 72)
	initScrollWave(130, 130)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	for i=1,56 do
		circleMove(-2, 0)
		circleMoveAndResize(0, 0, 2)
		circleUpdate()
		updateScrollWave(196)
		showFrame(0)
	end
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,33 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		circleMoveAndResize(0, 0, 1)
		circleUpdate()
		updateScrollWave(196)
		showFrame(0)
	end
	clear_BG1_HDMA_scrolldata()
	setScrollHDMA(0, 0x03)
	setFixedDrawOrder(0)
	magitekAction(0, 0, 0)
	endScript()
end
-- Bolt Beam 1
BattleAnimEffect[340]=||do
-- Bolt Beam 1
	setSpeedAndAlign(0, 192)
	moveToAttacker_85()
	magitekAction(1, 0, 0)
	attackerAction(4)
	calcVecFromAttackerToTarget()
	repeat
		showFrame(15)
	until moveCharAlongVecUntil(2, 0)
	setFixedDrawOrder(1)
	playSoundDefault()
	attackerAction(0)
	magitekAction(2, 0, 0)
	for i=1,4 do
		move(ctx().ent, 3, 32)
	end
	move(ctx().ent, 0, 8)
	unpauseLayer(64)
	for i=1,7 do
		showFrame(0)
		showFrame(1)
		showFrame(2)
		showFrame(3)
		showFrame(4)
		showFrame(5)
	end
	unpauseLayer(32)
	for i=1,16 do
		showFrame(15)
	end
	setFixedDrawOrder(0)
	setAnimSpeed(2)
	magitekAction(1, 0, 0)
	attackerAction(3)
	showFrame(15)
	cmd_e6()
	showFrame(2)
	showFrame(3)
	showFrame(0)
	attackerAction(0)
	magitekAction(0, 0, 0)
	endScript()
end
-- Bolt Beam 2
BattleAnimEffect[341]=||do
-- Bolt Beam 2
	setSpeedAndAlign(0, 32)
	fireBoltIceBeam()
	for i=1,42 do
		showFrame(0)
		setThreadVisible(3, false) -- 80
	end
	endScript()
end
-- Fire Beam 0, Bolt Beam 0, Ice Beam 0
BattleAnimEffect[333]=BattleAnimEffect[342]:=||do
-- Fire Beam 0, Bolt Beam 0, Ice Beam 0
	setSpeedAndAlign(0, 32)
	if ctx().threadIndex == 0 then
		playSound(0x85)
		move(ctx().ent, 3, 1)
	elseif ctx().threadIndex == 1 then
		move(ctx().ent, 3, 9)
	elseif ctx().threadIndex == 2 then
		move(ctx().ent, 3, 17)
	else
		return
	end
	setAnimSpeed(3)
	for k=0,4+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
end
-- Fire Beam 2, Ice Beam 2
BattleAnimEffect[332]=||do
-- Fire Beam 2, Ice Beam 2
	setSpeedAndAlign(0, 32)
	waitForScanline(160)
	setBlend(1026, 18)
	fireBoltIceBeam()
	setAnimSpeed(5)
	for k=0,7+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
-- Ice Beam 1
BattleAnimEffect[343]=||do
-- Ice Beam 1
	setSpeedAndAlign(0, 192)
	waitForScanline(160)
	setBlend(1282, 18)
	moveToAttacker_85()
	magitekAction(1, 0, 0)
	attackerAction(4)
	calcVecFromAttackerToTarget()
	repeat
		showFrame(15)
	until moveCharAlongVecUntil(2, 0)
	setFixedDrawOrder(1)
	playSoundDefault()
	attackerAction(0)
	magitekAction(2, 0, 0)
	for i=1,4 do
		move(ctx().ent, 3, 32)
	end
	move(ctx().ent, 0, 8)
	unpauseLayer(64)
	for i=1,8 do
		rotatePalette(12567)
		showFrame(0)
		rotatePalette(12567)
		showFrame(0)
		rotatePalette(12567)
		showFrame(0)
		rotatePalette(12567)
		showFrame(0)
	end
	unpauseLayer(32)
	for i=1,16 do
		showFrame(15)
	end
	setFixedDrawOrder(0)
	setAnimSpeed(2)
	magitekAction(1, 0, 0)
	attackerAction(3)
	showFrame(15)
	cmd_e6()
	showFrame(2)
	showFrame(3)
	showFrame(0)
	attackerAction(0)
	magitekAction(0, 0, 0)
end
-- Fire Beam 1
BattleAnimEffect[331]=||do
-- Fire Beam 1
	setSpeedAndAlign(0, 192)
end
-- Snare 1
BattleAnimEffect[338]=||do
-- Snare 1
	setSpeedAndAlign(0, 0)
	setTargetSpriteTilePriority()
	setFixedDrawOrder(1)
	for i=1,8 do
		move(ctx().ent, 1, 16)
	end
	move(ctx().ent, 6, 8)
	playSoundDefault()
	circleSeProps(128, 128, 0, 16639, 255, 0)
	moveCircleToTarget()
	circleMoveAndResize(0, 72, 0)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	for i=1,32 do
		circleMoveAndResize(0, 0, 2)
		circleUpdate()
		showFrame(0)
	end
	set_BG12_mask_register(51)
	if not attackHit() then
		for i=1,128 do
			showFrame(0)
		end
		set_BG12_mask_register(60)
		for i=1,31 do
			circleMoveAndResize(0, 0, -2)
			circleUpdate()
			showFrame(0)
		end
		return endScript()
	else
		for i=1,128 do
			move(ctx().target, 1, 0x01)
			showFrame(0)
		end
		targetSetVisible(true)
		set_BG12_mask_register(60)
		for i=1,31 do
			circleMoveAndResize(0, 0, -2)
			circleUpdate()
			showFrame(0)
		end
		for i=1,4 do
			move(ctx().target, 6, 0x20)
		end
	end
end
-- ⚪Cure 2 0, Pearl Wind 0, HEALTH 0, DRIED_MEAT 0, RENAME_CARD 0
BattleAnimEffect[339]=||do
-- ⚪Cure 2 0, Pearl Wind 0, HEALTH 0, DRIED_MEAT 0, RENAME_CARD 0
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	return _103f39()
end
_103f39=||do
	if ctx().threadIndex == 0 then
		playSoundDefault()
		move(ctx().ent, 3, 12)
	elseif ctx().threadIndex == 1 then
		for i=1,4 do
			showFrame(31)
		end
		move(ctx().ent, 6, 12)
	elseif ctx().threadIndex == 2 then
		for i=1,8 do
			showFrame(31)
		end
		move(ctx().ent, 4, 12)
	else
		return
	end
	setAnimSpeed(4)
	for k=0,12+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
end
-- Kitty 0
BattleAnimEffect[336]=||do
-- Kitty 0
	setSpeedAndAlign(48, 32)
	setThreadSpriteTilePriorityTo(0)
	for i=1,7 do
		showFrame(31)
	end
	playSound(0x0b)
	for k=0,7+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	playSound(0xff)
	endScript()
end
-- Kitty 1
BattleAnimEffect[337]=||do
-- Kitty 1
	setSpeedAndAlign(16, 32)
	setFixedDrawOrder(1)
	setThreadSpriteTilePriorityTo(2)
	moveToAttacker_85()
	playSoundDefault()
	move(ctx().ent, 3, 32)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	for i=1,65 do
		showFrame(4)
	end
	endScript()
end
BattleAnimEffect[334]=||do
	setSpeedAndAlign(48, 32)
	setFixedDrawOrder(1)
	setThreadSpriteTilePriorityTo(2)
	moveToAttacker_85()
	move(ctx().ent, 3, 32)
	playSoundDefault()
	for i=1,4 do
		showFrame(0)
		showFrame(1)
	end
	for i=1,33 do
		showFrame(2)
	end
	endScript()
end
-- Wild Bear 1
BattleAnimEffect[335]=||do
-- Wild Bear 1
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(1)
	if not isLeft() then
		circleSeProps(160, 240, 0, 8447, 255, 0)
		showFrame(0)
		setThreadVisible(1, false) -- 160
		for i=1,32 do
			showFrame(0)
		end
		playSound(0x51)
		for i=1,16 do
			rotatePalette(12566)
			circleMoveAndResize(0, 0, 2)
			waitForScanline(216)
			circleUpdate()
			showFrame(0)
		end
		for i=1,97 do
			rotatePalette(12566)
			circleMoveAndResize(2, 0, 0)
			waitForScanline(216)
			circleUpdate()
			showFrame(0)
		end
		for i=1,16 do
			rotatePalette(12566)
			circleMoveAndResize(0, 0, -2)
			waitForScanline(216)
			circleUpdate()
			showFrame(0)
		end
	else
		circleSeProps(96, 240, 0, 8447, 255, 0)
		showFrame(0)
		setThreadVisible(1, false) -- 160
		for i=1,32 do
			showFrame(0)
		end
		playSound(0x51)
		for i=1,16 do
			rotatePalette(12566)
			circleMoveAndResize(0, 0, 2)
			waitForScanline(216)
			circleUpdate()
			showFrame(0)
		end
		for i=1,97 do
			rotatePalette(12566)
			circleMoveAndResize(-2, 0, 0)
			waitForScanline(216)
			circleUpdate()
			showFrame(0)
		end
		for i=1,16 do
			rotatePalette(12566)
			circleMoveAndResize(0, 0, -2)
			waitForScanline(216)
			circleUpdate()
			showFrame(0)
		end
	end
end
-- Lagomorph 1
BattleAnimEffect[330]=||do
-- Lagomorph 1
	setSpeedAndAlign(96, 32)
	setFixedDrawOrder(1)
	moveToAttacker_85()
	move(ctx().ent, 3, 32)
	for i=1,2 do
		playSoundDefault()
		showFrame(0)
		showFrame(0)
		showFrame(0)
		showFrame(0)
		showFrame(1)
		showFrame(0)
		showFrame(1)
		showFrame(0)
	end
	endScript()
end
-- Ice Rabbit 1
BattleAnimEffect[328]=||do
-- Ice Rabbit 1
	setSpeedAndAlign(32, 32)
	setFixedDrawOrder(1)
	playSoundDefault()
	waitForScanline(160)
	setBlend(0, 0)
	moveToAttacker_85()
	move(ctx().ent, 3, 32)
	for i=1,4 do
		showFrame(0)
		showFrame(0)
		showFrame(0)
		showFrame(0)
		showFrame(1)
		showFrame(0)
		showFrame(1)
		showFrame(0)
	end
	endScript()
end
-- Ice Rabbit 0
BattleAnimEffect[329]=||do
-- Ice Rabbit 0
	setSpeedAndAlign(32, 32)
	if ctx().threadIndex == 0 then
		playSound(0x2a)
		move(ctx().ent, 4, 4)
		move(ctx().ent, 6, 12)
	elseif ctx().threadIndex == 1 then
		move(ctx().ent, 1, 4)
		move(ctx().ent, 4, 12)
	elseif ctx().threadIndex == 2 then
		move(ctx().ent, 3, 4)
		move(ctx().ent, 1, 12)
	elseif ctx().threadIndex == 3 then
		move(ctx().ent, 6, 4)
		move(ctx().ent, 3, 12)
	else
		return
	end
	for k=0,5+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
end
-- Pois. Frog 1
BattleAnimEffect[326]=||do
-- Pois. Frog 1
	setSpeedAndAlign(48, 0)
	setFixedDrawOrder(1)
	waitForScanline(160)
	setBlend(514, 16)
	playSoundDefault()
	for i=1,4 do
		showFrame(0)
		showFrame(1)
		showFrame(2)
		showFrame(0)
		showFrame(0)
		showFrame(0)
		showFrame(0)
		showFrame(0)
		showFrame(0)
	end
	endScript()
end
-- Pois. Frog 0
BattleAnimEffect[327]=||do
-- Pois. Frog 0
	setSpeedAndAlign(48, 0)
	setThreadSpriteTilePriorityTo(0)
	for k=0,25+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
-- Tapir 1
BattleAnimEffect[324]=||do
-- Tapir 1
	setSpeedAndAlign(0, 0)
	moveToAttacker_85()
	setFixedDrawOrder(1)
	move(ctx().ent, 3, 32)
	changeSprite2PaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	initScrollWave(131, 132)
	waitForScanline(160)
	setBlend(0, 0)
	setScrollHDMA(0, 0x06)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	move(ctx().ent, 1, 8)
	playSoundDefault()
	for i=1,16 do
		changeSprite2PaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		updateScrollWave(132)
		showFrame(0)
	end
	initScrollWave(131, 131)
	_1040d9()
	initScrollWave(131, 129)
	_1040d9()
	initScrollWave(131, 128)
	_1040d9()
	for i=1,65 do
		showFrame(0)
	end
	clear_BG1_HDMA_scrolldata()
	waitForScanline(160)
	setScrollHDMA(0, 0x03)
	endScript()
end
_1040d9=||do
	for i=1,16 do
		updateScrollWave(132)
		showFrame(0)
	end
end
-- Tapir 0
BattleAnimEffect[325]=||do
-- Tapir 0
	setSpeedAndAlign(0, 0)
	for i=1,96 do
		showFrame(31)
	end
	if ctx().threadIndex == 0 then
		playSound(0x7d)
		move(ctx().ent, 3, 8)
	elseif ctx().threadIndex == 1 then
		for i=1,4 do
			showFrame(31)
		end
		move(ctx().ent, 4, 8)
	elseif ctx().threadIndex == 2 then
		for i=1,8 do
			showFrame(31)
		end
		move(ctx().ent, 1, 8)
	else
		return
	end
	setAnimSpeed(4)
	for k=0,6+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for k=0,6+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
end
-- Whump 0
BattleAnimEffect[321]=||do
-- Whump 0
	setSpeedAndAlign(0, 0)
	move(ctx().ent, 6, 16)
	move(ctx().ent, 3, 16)
	moveRandomly(15, 15)
	return _10411e()
end
-- Wombat 0
BattleAnimEffect[319]=||do
-- Wombat 0
	setSpeedAndAlign(0, 0)
	showFrame(0)
	return _10411e()
end
_10411e=||do
	_105f25()
	setFixedDrawOrder(1)
	for i=1,8 do
		move(ctx().ent, 4, 32)
	end
	for i=1,59 do
		move(ctx().ent, 3, 4)
		waitAndIncFrame(4, 2)
		showFrame(0)
	end
	move(ctx().ent, 3, 4)
	move(ctx().ent, 6, 5)
	waitAndIncFrame(4, 2)
	showFrame(0)
	move(ctx().ent, 3, 4)
	move(ctx().ent, 6, 4)
	waitAndIncFrame(4, 2)
	showFrame(0)
	move(ctx().ent, 3, 4)
	move(ctx().ent, 6, 3)
	waitAndIncFrame(4, 2)
	showFrame(0)
	move(ctx().ent, 3, 4)
	move(ctx().ent, 6, 2)
	waitAndIncFrame(4, 2)
	showFrame(0)
	move(ctx().ent, 3, 4)
	move(ctx().ent, 1, 2)
	waitAndIncFrame(4, 2)
	showFrame(0)
	move(ctx().ent, 3, 4)
	move(ctx().ent, 1, 2)
	waitAndIncFrame(4, 2)
	showFrame(0)
	move(ctx().ent, 3, 4)
	move(ctx().ent, 1, 2)
	waitAndIncFrame(4, 2)
	showFrame(0)
	move(ctx().ent, 3, 4)
	move(ctx().ent, 1, 3)
	waitAndIncFrame(4, 2)
	showFrame(0)
	move(ctx().ent, 3, 4)
	move(ctx().ent, 1, 4)
	waitAndIncFrame(4, 2)
	showFrame(0)
	move(ctx().ent, 3, 4)
	move(ctx().ent, 1, 5)
	waitAndIncFrame(4, 2)
	showFrame(0)
	for i=1,59 do
		move(ctx().ent, 3, 4)
		waitAndIncFrame(4, 2)
		showFrame(0)
	end
	endScript()
end
-- Wombat 1, Whump 1
BattleAnimEffect[320]=BattleAnimEffect[322]:=||do
-- Wombat 1, Whump 1
	setSpeedAndAlign(0, 0)
	for i=1,65 do
		showFrame(15)
	end
	setAnimSpeed(5)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	endScript()
end
-- Cokatrice 0
BattleAnimEffect[317]=||do
-- Cokatrice 0
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	for i=1,5 do
		move(ctx().ent, 7, 32)
	end
	playSound(0x5b)
	for i=1,40 do
		move(ctx().ent, 0, 4)
		showFrame(0)
	end
	for i=1,40 do
		move(ctx().ent, 5, 4)
		showFrame(0)
	end
	endScript()
end
-- Cokatrice 1
BattleAnimEffect[318]=||do
-- Cokatrice 1
	setSpeedAndAlign(0, 32)
	for i=1,40 do
		showFrame(15)
	end
	playSoundDefault()
	setAnimSpeed(4)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	endScript()
end
-- Surge 0, Slide 0
BattleAnimEffect[316]=||do
-- Surge 0, Slide 0
	setSpeedAndAlign(0, 32)
	for i=1,8 do
		showFrame(31)
	end
	setTargetSpriteTilePriority()
	for i=1,65 do
		showFrame(31)
	end
	for i=1,16 do
		move(ctx().target, 3, 0x02)
		showFrame(31)
		move(ctx().target, 4, 0x02)
		showFrame(31)
	end
	endScript()
end
-- Surge 1, Slide 1
BattleAnimEffect[314]=||do
-- Surge 1, Slide 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	setAllObjsSpriteData(48)
	moveThreadToThisThreadPos(1)
	playSoundDefault()
	for i=1,8 do
		move(ctx().ent, 4, 32)
	end
	showFrame(0)
	setThreadVisible(1, false) -- 160
	for i=1,129 do
		move(ctx().ent, 3, 2)
		rotatePalette{numcolors=7, offset=1, speed=3, paletteIndex=1}
		scrollBG(2, 0)
		showFrame(0)
		move(ctx().ent, 3, 2)
		rotatePalette{numcolors=7, offset=1, speed=3, paletteIndex=1}
		scrollBG(-2, 0)
		showFrame(0)
	end
	scrollBG(0, 0)
	endScript()
end
-- Surge 2, Slide 2
BattleAnimEffect[315]=||do
-- Surge 2, Slide 2
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(3)
	initScrollWave(33, 72)
	for i=1,8 do
		move(ctx().ent, 4, 32)
	end
	waitForScanline(160)
	setScrollHDMA(2, 0x07)
	updateScrollWave(65)
	showFrame(9)
	showFrame(0)
	setThreadVisible(3, false) -- 80
	for i=1,256 do
		move(ctx().ent, 3, 2)
		updateScrollWave(65)
		showFrame(0)
	end
	waitForScanline(160)
	setScrollHDMA(2, 0x05)
	clear_BG3_HDMA_scrolldata()
	endScript()
end
-- Snowball 0
BattleAnimEffect[313]=||do
-- Snowball 0
	setSpeedAndAlign(0, 0)
	setFixedDrawOrder(1)
	move(ctx().ent, 5, 16)
	setThreadSpriteTilePriorityTo(2)
	if ctx().threadIndex == 1 then
		move(ctx().ent, 6, 32)
		setSpriteLayerPriority(1)
	elseif ctx().threadIndex >= 3 then
		return
	end
	playSoundDefault()
	for i=1,3 do
		moveRandomly(31, 31)
		for i=1,5 do
			move(ctx().ent, 7, 32)
		end
		for i=1,20 do
			move(ctx().ent, 0, 8)
			showFrame(0)
		end
		setTargetColorPalToAnimPal()
		showFrame(1)
		setTargetColorPaletteToNormal()
		showFrame(1)
		setTargetColorPalToAnimPal()
		showFrame(1)
		setTargetColorPaletteToNormal()
		for k=0,3+1 do ctx().frameIndexOffset=k
			showFrame(2)
			showFrame(2)
			showFrame(2)
		end
	end
end
-- Cave In 0, Lode Stone 0
BattleAnimEffect[312]=||do
-- Cave In 0, Lode Stone 0
	setSpeedAndAlign(0, 0)
	setFixedDrawOrder(1)
	setThreadSpriteTilePriorityTo(2)
	move(ctx().ent, 3, 32)
	if ctx().threadIndex == 0 then
		_1043a0()
		_1043a0()
		_1042de()
	elseif ctx().threadIndex == 1 then
		_1042de()
		_104291()
		_1043a0()
	elseif ctx().threadIndex == 2 then
		_1043a0()
		_1042de()
		_1042de()
	end
end
_104291=||do
	playSoundDefault()
	moveRandomly(63, 0)
	for i=1,5 do
		move(ctx().ent, 6, 32)
	end
	for i=1,40 do
		move(ctx().ent, 1, 4)
		showFrame(0)
	end
	move(ctx().ent, 6, 5)
	showFrame(0)
	move(ctx().ent, 6, 4)
	showFrame(0)
	move(ctx().ent, 6, 3)
	showFrame(0)
	move(ctx().ent, 6, 3)
	showFrame(0)
	move(ctx().ent, 6, 2)
	showFrame(0)
	move(ctx().ent, 6, 2)
	showFrame(0)
	move(ctx().ent, 6, 2)
	showFrame(0)
	move(ctx().ent, 6, 1)
	showFrame(0)
	move(ctx().ent, 6, 1)
	showFrame(0)
	move(ctx().ent, 6, 1)
	showFrame(0)
	move(ctx().ent, 1, 1)
	showFrame(0)
	move(ctx().ent, 1, 1)
	showFrame(0)
	move(ctx().ent, 1, 1)
	showFrame(0)
	move(ctx().ent, 1, 2)
	showFrame(0)
	move(ctx().ent, 1, 2)
	showFrame(0)
	move(ctx().ent, 1, 2)
	showFrame(0)
	move(ctx().ent, 1, 3)
	showFrame(0)
	move(ctx().ent, 1, 3)
	showFrame(0)
	move(ctx().ent, 1, 4)
	showFrame(0)
	move(ctx().ent, 1, 5)
	showFrame(0)
end
_1042de=||do
	playSoundDefault()
	moveRandomly(63, 0)
	for i=1,5 do
		move(ctx().ent, 6, 32)
	end
	for i=1,40 do
		move(ctx().ent, 1, 4)
		showFrame(0)
	end
	move(ctx().ent, 6, 5)
	move(ctx().ent, 3, 2)
	setTargetColorPalToAnimPal()
	scrollBG(2, 0)
	showFrame(0)
	move(ctx().ent, 6, 4)
	move(ctx().ent, 3, 2)
	setTargetColorPaletteToNormal()
	scrollBG(-2, 0)
	showFrame(0)
	move(ctx().ent, 6, 3)
	move(ctx().ent, 3, 2)
	setTargetColorPalToAnimPal()
	scrollBG(2, 0)
	showFrame(0)
	move(ctx().ent, 6, 3)
	move(ctx().ent, 3, 2)
	setTargetColorPaletteToNormal()
	scrollBG(-2, 0)
	showFrame(0)
	move(ctx().ent, 6, 2)
	move(ctx().ent, 3, 2)
	setTargetColorPalToAnimPal()
	scrollBG(2, 0)
	showFrame(0)
	move(ctx().ent, 6, 2)
	move(ctx().ent, 3, 2)
	setTargetColorPaletteToNormal()
	scrollBG(-2, 0)
	showFrame(0)
	move(ctx().ent, 6, 2)
	move(ctx().ent, 3, 2)
	setTargetColorPalToAnimPal()
	scrollBG(2, 0)
	showFrame(0)
	move(ctx().ent, 6, 1)
	move(ctx().ent, 3, 2)
	setTargetColorPaletteToNormal()
	scrollBG(-2, 0)
	showFrame(0)
	move(ctx().ent, 6, 1)
	move(ctx().ent, 3, 2)
	setTargetColorPalToAnimPal()
	scrollBG(2, 0)
	showFrame(0)
	move(ctx().ent, 6, 1)
	move(ctx().ent, 3, 2)
	setTargetColorPaletteToNormal()
	scrollBG(-2, 0)
	showFrame(0)
	move(ctx().ent, 1, 1)
	move(ctx().ent, 3, 2)
	setTargetColorPalToAnimPal()
	scrollBG(2, 0)
	showFrame(0)
	move(ctx().ent, 1, 1)
	move(ctx().ent, 3, 2)
	setTargetColorPaletteToNormal()
	scrollBG(-2, 0)
	showFrame(0)
	move(ctx().ent, 1, 1)
	move(ctx().ent, 3, 2)
	setTargetColorPalToAnimPal()
	scrollBG(2, 0)
	showFrame(0)
	move(ctx().ent, 1, 2)
	move(ctx().ent, 3, 2)
	setTargetColorPaletteToNormal()
	scrollBG(-2, 0)
	showFrame(0)
	move(ctx().ent, 1, 2)
	move(ctx().ent, 3, 2)
	scrollBG(0, 0)
	showFrame(0)
	move(ctx().ent, 1, 2)
	move(ctx().ent, 3, 2)
	showFrame(0)
	move(ctx().ent, 1, 3)
	move(ctx().ent, 3, 2)
	showFrame(0)
	move(ctx().ent, 1, 3)
	move(ctx().ent, 3, 2)
	showFrame(0)
	move(ctx().ent, 1, 4)
	move(ctx().ent, 3, 2)
	showFrame(0)
	move(ctx().ent, 1, 5)
	move(ctx().ent, 3, 2)
	showFrame(0)
	move(ctx().ent, 4, 20)
	move(ctx().ent, 4, 20)
end
_1043a0=||do
	playSoundDefault()
	moveRandomly(63, 0)
	for i=1,5 do
		move(ctx().ent, 6, 32)
	end
	for i=1,40 do
		move(ctx().ent, 1, 4)
		showFrame(0)
	end
	move(ctx().ent, 6, 5)
	move(ctx().ent, 4, 2)
	showFrame(0)
	move(ctx().ent, 6, 4)
	move(ctx().ent, 4, 2)
	showFrame(0)
	move(ctx().ent, 6, 3)
	move(ctx().ent, 4, 2)
	showFrame(0)
	move(ctx().ent, 6, 3)
	move(ctx().ent, 4, 2)
	showFrame(0)
	move(ctx().ent, 6, 2)
	move(ctx().ent, 4, 2)
	showFrame(0)
	move(ctx().ent, 6, 2)
	move(ctx().ent, 4, 2)
	showFrame(0)
	move(ctx().ent, 6, 2)
	move(ctx().ent, 4, 2)
	showFrame(0)
	move(ctx().ent, 6, 1)
	move(ctx().ent, 4, 2)
	showFrame(0)
	move(ctx().ent, 6, 1)
	move(ctx().ent, 4, 2)
	showFrame(0)
	move(ctx().ent, 6, 1)
	move(ctx().ent, 4, 2)
	showFrame(0)
	move(ctx().ent, 1, 1)
	move(ctx().ent, 4, 2)
	showFrame(0)
	move(ctx().ent, 1, 1)
	move(ctx().ent, 4, 2)
	showFrame(0)
	move(ctx().ent, 1, 1)
	move(ctx().ent, 4, 2)
	showFrame(0)
	move(ctx().ent, 1, 2)
	move(ctx().ent, 4, 2)
	showFrame(0)
	move(ctx().ent, 1, 2)
	move(ctx().ent, 4, 2)
	showFrame(0)
	move(ctx().ent, 1, 2)
	move(ctx().ent, 4, 2)
	showFrame(0)
	move(ctx().ent, 1, 3)
	move(ctx().ent, 4, 2)
	showFrame(0)
	move(ctx().ent, 1, 3)
	move(ctx().ent, 4, 2)
	showFrame(0)
	move(ctx().ent, 1, 4)
	move(ctx().ent, 4, 2)
	showFrame(0)
	move(ctx().ent, 1, 5)
	move(ctx().ent, 4, 2)
	showFrame(0)
	move(ctx().ent, 3, 20)
	move(ctx().ent, 3, 20)
end
-- Plasma 0
BattleAnimEffect[311]=||do
-- Plasma 0
	setSpeedAndAlign(0, 0)
	setFixedDrawOrder(1)
	circleReset()
	if ctx().threadIndex == 2 then
		changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=false}
		for i=1,16 do
			changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=false}
			rotatePalette{numcolors=7, offset=1, speed=1, paletteIndex=1}
			showFrame(31)
		end
		for i=1,161 do
			rotatePalette{numcolors=7, offset=1, speed=1, paletteIndex=1}
			showFrame(31)
		end
		for i=1,16 do
			changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=false}
			rotatePalette{numcolors=7, offset=1, speed=1, paletteIndex=1}
			showFrame(31)
		end
		return endScript()
	elseif ctx().threadIndex == 1 then
		playSoundDefault()
		moveToPolar(0x60, 0x40)
	elseif ctx().threadIndex == 0 then
		for i=1,8 do
			showFrame(31)
		end
		moveToPolar(0x60, 0xc0)
	else
		return
	end
	updateRotatingSpriteLayerPriority()
	moveToPolar(0x00, 0x00)
	showFrame(0)
	showFrame(0)
	showFrame(0)
	showFrame(0)
	showFrame(1)
	showFrame(1)
	showFrame(1)
	showFrame(1)
	showFrame(2)
	showFrame(2)
	showFrame(2)
	showFrame(2)
	for j=1,2 do
		for i=1,32 do
			updateRotatingSpriteLayerPriority()
			moveToPolar(0x00, 0x04)
			showFrame(3)
		end
		moveToPolar(0x00, 0x80)
	end
	for j=1,2 do
		for i=1,32 do
			updateRotatingSpriteLayerPriority()
			moveToPolar(0x00, 0x04)
			move(ctx().ent, 6, 3)
			showFrame(3)
		end
		moveToPolar(0x00, 0x80)
	end
end
-- El Nino 0
BattleAnimEffect[309]=||do
-- El Nino 0
	setSpeedAndAlign(32, 32)
	setThreadSpriteTilePriorityTo(2)
	setFixedDrawOrder(1)
	for i=1,16 do
		showFrame(31)
	end
	if ctx().threadIndex == 0 then
		move(ctx().ent, 4, 4)
		move(ctx().ent, 6, 12)
	elseif ctx().threadIndex == 1 then
		move(ctx().ent, 1, 4)
		move(ctx().ent, 4, 12)
	elseif ctx().threadIndex == 2 then
		move(ctx().ent, 3, 4)
		move(ctx().ent, 1, 12)
	else
		return
	end
	for k=0,3+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for k=0,3+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
end
-- El Nino 1
BattleAnimEffect[310]=||do
-- El Nino 1
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(1)
	setAllObjsSpriteData(32)
	waitForScanline(160)
	setBlend(258, 18)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	setBGScreenPos(129)
	showFrame(0)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	playSoundDefault()
	for i=1,16 do
		changeSprite2PaletteSub{func='sub', intensity=0x02, red=true, green=true, blue=true}
		move(ctx().ent, 3, 1)
		waitForScanline(200)
		updateRainbowGradient(0)
		showFrame(0)
	end
	changeSprite2PaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,16 do
		changeSprite2PaletteAdd{func='add', intensity=0x02, red=true, green=true, blue=true}
		move(ctx().ent, 3, 1)
		waitForScanline(200)
		updateRainbowGradient(0)
		showFrame(0)
	end
	waitForScanline(160)
	setBlend(256, 18)
	for i=1,16 do
		changeSprite2PaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		move(ctx().ent, 3, 1)
		waitForScanline(200)
		updateRainbowGradient(0)
		showFrame(0)
	end
	for i=1,33 do
		move(ctx().ent, 3, 1)
		waitForScanline(200)
		updateRainbowGradient(0)
		showFrame(0)
	end
	for i=1,16 do
		changeSprite2PaletteAdd{func='add', intensity=0x02, red=true, green=true, blue=true}
		move(ctx().ent, 3, 1)
		waitForScanline(200)
		updateRainbowGradient(0)
		showFrame(0)
	end
	waitForScanline(160)
	setBlend(258, 18)
	for i=1,16 do
		changeSprite2PaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		move(ctx().ent, 3, 1)
		waitForScanline(200)
		updateRainbowGradient(0)
		showFrame(0)
	end
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,16 do
		changeSprite2PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		move(ctx().ent, 3, 1)
		waitForScanline(200)
		updateRainbowGradient(0)
		showFrame(0)
	end
	setMainScreenDesignation(18)
	clearFixedColorValueHDMAData()
	setThreadVisible(1, true) -- 128
	setBGScreenPos(129)
	showFrame(0)
end
-- Sonic Boom 0, Shimsham 0
BattleAnimEffect[308]=||do
-- Sonic Boom 0, Shimsham 0
	setSpeedAndAlign(0, 32)
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	setVectorOffset(8)
	if ctx().threadIndex == 0 then
		playSound(0x62)
		repeat
			waitAndIncFrame(1, 7)
			showFrame(0)
		until moveAlongVecUntil(8)
		resetFrameOffset()
		playSoundDefault()
		setAnimSpeed(4)
		for k=0,22+1 do ctx().frameIndexOffset=k
			showFrame(0)
		end
		return endScript()
	elseif ctx().threadIndex == 1 then
		repeat
			waitAndIncFrame(1, 7)
			showFrame(0)
		until moveAlongVecUntil(8)
		resetFrameOffset()
		for i=1,8 do
			setTargetColorPalToAnimPal()
			showFrame(31)
			setTargetColorPaletteToNormal()
			showFrame(31)
		end
	elseif ctx().threadIndex == 2 then
	else
		return
	end
	repeat
		waitAndIncFrame(1, 7)
		showFrame(0)
	until moveAlongVecUntil(8)
end -- return
-- Land Slide 0
BattleAnimEffect[306]=||do
-- Land Slide 0
	setSpeedAndAlign(0, 0)
	setThreadVisible(1, false) -- 160
	setThreadSpriteTilePriorityTo(2)
	move(ctx().ent, 3, 32)
	if ctx().threadIndex == 0 then
		playSoundDefault()
	end
	if ctx().threadIndex == 0
	or ctx().threadIndex == 7
	then
		_1045a6()
		_10467a()
		_104600()
	elseif ctx().threadIndex == 2
	or ctx().threadIndex == 5
	then
		_10462d()
		_1045d3()
		_10467a()
	elseif ctx().threadIndex == 3
	or ctx().threadIndex == 4
	then
		_1045d3()
		_104600()
		_1046b7()
	elseif ctx().threadIndex == 1
	or ctx().threadIndex == 6
	then
		_1046b7()
		_10462d()
		_104600()
	end
end
_1045a6=||do
	moveRandomly(63, 0)
	for i=1,5 do
		move(ctx().ent, 6, 32)
	end
	for i=1,40 do
		move(ctx().ent, 1, 4)
		showFrame(0)
	end
	move(ctx().ent, 6, 4)
	showFrame(0)
	move(ctx().ent, 6, 3)
	showFrame(0)
	move(ctx().ent, 6, 2)
	showFrame(0)
	move(ctx().ent, 6, 1)
	showFrame(0)
	move(ctx().ent, 6, 1)
	showFrame(0)
	move(ctx().ent, 1, 1)
	showFrame(0)
	move(ctx().ent, 1, 1)
	showFrame(0)
	move(ctx().ent, 1, 2)
	showFrame(0)
	move(ctx().ent, 1, 3)
	showFrame(0)
	move(ctx().ent, 1, 4)
	showFrame(0)
end
_1045d3=||do
	moveRandomly(63, 0)
	for i=1,5 do
		move(ctx().ent, 6, 32)
	end
	for i=1,40 do
		move(ctx().ent, 1, 4)
		showFrame(1)
	end
	move(ctx().ent, 6, 4)
	showFrame(1)
	move(ctx().ent, 6, 3)
	showFrame(1)
	move(ctx().ent, 6, 2)
	showFrame(1)
	move(ctx().ent, 6, 1)
	showFrame(1)
	move(ctx().ent, 6, 1)
	showFrame(1)
	move(ctx().ent, 1, 1)
	showFrame(1)
	move(ctx().ent, 1, 1)
	showFrame(1)
	move(ctx().ent, 1, 2)
	showFrame(1)
	move(ctx().ent, 1, 3)
	showFrame(1)
	move(ctx().ent, 1, 4)
	showFrame(1)
end
_104600=||do
	moveRandomly(63, 0)
	for i=1,5 do
		move(ctx().ent, 6, 32)
	end
	for i=1,40 do
		move(ctx().ent, 1, 4)
		showFrame(2)
	end
	move(ctx().ent, 6, 4)
	showFrame(2)
	move(ctx().ent, 6, 3)
	showFrame(2)
	move(ctx().ent, 6, 2)
	showFrame(2)
	move(ctx().ent, 6, 1)
	showFrame(2)
	move(ctx().ent, 6, 1)
	showFrame(2)
	move(ctx().ent, 1, 1)
	showFrame(2)
	move(ctx().ent, 1, 1)
	showFrame(2)
	move(ctx().ent, 1, 2)
	showFrame(2)
	move(ctx().ent, 1, 3)
	showFrame(2)
	move(ctx().ent, 1, 4)
	showFrame(2)
end
_10462d=||do
	moveRandomly(63, 0)
	for i=1,5 do
		move(ctx().ent, 6, 32)
	end
	for i=1,40 do
		move(ctx().ent, 1, 4)
		showFrame(3)
	end
	move(ctx().ent, 6, 4)
	move(ctx().ent, 3, 1)
	setTargetColorPalToAnimPal()
	showFrame(3)
	move(ctx().ent, 6, 3)
	move(ctx().ent, 3, 1)
	setTargetColorPaletteToNormal()
	showFrame(3)
	move(ctx().ent, 6, 2)
	move(ctx().ent, 3, 1)
	setTargetColorPalToAnimPal()
	showFrame(3)
	move(ctx().ent, 6, 1)
	move(ctx().ent, 3, 1)
	setTargetColorPaletteToNormal()
	showFrame(3)
	move(ctx().ent, 6, 1)
	move(ctx().ent, 3, 1)
	setTargetColorPalToAnimPal()
	showFrame(3)
	move(ctx().ent, 1, 1)
	move(ctx().ent, 3, 1)
	setTargetColorPaletteToNormal()
	showFrame(3)
	move(ctx().ent, 1, 1)
	move(ctx().ent, 3, 1)
	setTargetColorPalToAnimPal()
	showFrame(3)
	move(ctx().ent, 1, 2)
	move(ctx().ent, 3, 1)
	setTargetColorPaletteToNormal()
	showFrame(3)
	move(ctx().ent, 1, 3)
	showFrame(3)
	move(ctx().ent, 1, 4)
	showFrame(3)
end
_10467a=||do
	moveRandomly(63, 0)
	for i=1,5 do
		move(ctx().ent, 6, 32)
	end
	for i=1,40 do
		move(ctx().ent, 1, 4)
		showFrame(3)
	end
	move(ctx().ent, 6, 4)
	move(ctx().ent, 3, 1)
	showFrame(3)
	move(ctx().ent, 6, 3)
	move(ctx().ent, 3, 1)
	showFrame(3)
	move(ctx().ent, 6, 2)
	move(ctx().ent, 3, 1)
	showFrame(3)
	move(ctx().ent, 6, 1)
	move(ctx().ent, 3, 1)
	showFrame(3)
	move(ctx().ent, 6, 1)
	move(ctx().ent, 3, 1)
	showFrame(3)
	move(ctx().ent, 1, 1)
	move(ctx().ent, 3, 1)
	showFrame(3)
	move(ctx().ent, 1, 1)
	move(ctx().ent, 3, 1)
	showFrame(3)
	move(ctx().ent, 1, 2)
	move(ctx().ent, 3, 1)
	showFrame(3)
	move(ctx().ent, 1, 3)
	showFrame(3)
	move(ctx().ent, 1, 4)
	showFrame(3)
end
_1046b7=||do
	moveRandomly(63, 0)
	for i=1,5 do
		move(ctx().ent, 6, 32)
	end
	for i=1,40 do
		move(ctx().ent, 1, 4)
		showFrame(3)
	end
	move(ctx().ent, 6, 4)
	move(ctx().ent, 4, 1)
	showFrame(3)
	move(ctx().ent, 6, 3)
	move(ctx().ent, 4, 1)
	showFrame(3)
	move(ctx().ent, 6, 2)
	move(ctx().ent, 4, 1)
	showFrame(3)
	move(ctx().ent, 6, 1)
	move(ctx().ent, 4, 1)
	showFrame(3)
	move(ctx().ent, 6, 1)
	move(ctx().ent, 4, 1)
	showFrame(3)
	move(ctx().ent, 1, 1)
	move(ctx().ent, 4, 1)
	showFrame(3)
	move(ctx().ent, 1, 1)
	move(ctx().ent, 4, 1)
	showFrame(3)
	move(ctx().ent, 1, 2)
	move(ctx().ent, 4, 1)
	showFrame(3)
	move(ctx().ent, 1, 3)
	showFrame(3)
	move(ctx().ent, 1, 4)
	showFrame(3)
end
-- Specter 0
BattleAnimEffect[305]=||do
-- Specter 0
	setSpeedAndAlign(32, 32)
	return _104763()
end
-- Specter 1
BattleAnimEffect[304]=||do
-- Specter 1
	use8x8BG1Tiles()
	use8x8BG1Tiles()
	circleReset()
	moveToPolar(0x20, 0x60)
	for i=1,11 do
		moveToPolar(0x01, 0x01)
		move(ctx().ent, 6, 1)
		showFrame(0)
	end
	for i=1,11 do
		moveToPolar(0xff, 0x01)
		move(ctx().ent, 6, 1)
		showFrame(1)
	end
	for i=1,11 do
		moveToPolar(0x01, 0x01)
		move(ctx().ent, 1, 1)
		showFrame(0)
	end
	for i=1,11 do
		moveToPolar(0x01, 0x01)
		move(ctx().ent, 1, 1)
		showFrame(1)
	end
	endScript()
end
-- Wind Slash 0, Gale Cut 0
BattleAnimEffect[302]=||do
-- Wind Slash 0, Gale Cut 0
	setSpeedAndAlign(48, 32)
	for i=1,8 do
		showFrame(31)
	end
	for k=0,21+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
-- Wind Slash 1, Gale Cut 1
BattleAnimEffect[303]=||do
-- Wind Slash 1, Gale Cut 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(1)
	setAllObjsSpriteData(32)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	waitForScanline(160)
	setBlend(258, 18)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	playSoundDefault()
	for i=1,32 do
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12567)
		showFrame(0)
	end
	for i=1,129 do
		rotatePalette(12567)
		showFrame(0)
	end
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12567)
		showFrame(0)
	end
	endScript()
end
-- Elf Fire 0, Fire Wall 0
BattleAnimEffect[300]=||do
-- Elf Fire 0, Fire Wall 0
	setSpeedAndAlign(32, 32)
	setThreadSpriteTilePriorityTo(0)
	return _104763()
end
_104763=||do
	setFixedDrawOrder(1)
	circleReset()
	if ctx().threadIndex == 0 then
		playSoundDefault()
		moveToPolar(0x40, 0x00)
		_1047df()
		_1047ec()
		_104808()
		return endScript()
	elseif ctx().threadIndex == 1 then
		moveToPolar(0x40, 0x2f)
		_104808()
		_104808()
		_1047f9()
		return
	elseif ctx().threadIndex == 2 then
		moveToPolar(0x40, 0x3d)
		_1047ec()
		_1047f9()
		_104808()
		return endScript()
	elseif ctx().threadIndex == 3 then
		moveToPolar(0x40, 0x68)
		_1047ec()
		_1047df()
		_1047f9()
		return endScript()
	elseif ctx().threadIndex == 4 then
		moveToPolar(0x40, 0x82)
		_1047ec()
		_1047df()
		_1047f9()
		return endScript()
	elseif ctx().threadIndex == 5 then
		moveToPolar(0x40, 0xa0)
		_104808()
		_1047df()
		_1047f9()
		return endScript()
	elseif ctx().threadIndex == 6 then
		moveToPolar(0x40, 0xc6)
		_1047ec()
		_1047df()
		_104808()
		return endScript()
	elseif ctx().threadIndex == 7 then
		_1047df()
		_1047ec()
		_104808()
	end
end
_1047df=||do
	for i=1,16 do
		moveToPolar(0x01, 0x01)
		waitAndIncFrame(3, 4)
		updateRotatingSpriteLayerPriority()
		showFrame(0)
	end
end
_1047ec=||do
	for i=1,16 do
		moveToPolar(0xff, 0x01)
		waitAndIncFrame(3, 4)
		updateRotatingSpriteLayerPriority()
		showFrame(0)
	end
end
_1047f9=||do
	for i=1,16 do
		moveToPolar(0x00, 0x01)
		waitAndIncFrame(3, 4)
		move(ctx().ent, 1, 1)
		updateRotatingSpriteLayerPriority()
		showFrame(0)
	end
end
_104808=||do
	for i=1,16 do
		moveToPolar(0x00, 0x01)
		waitAndIncFrame(3, 4)
		updateRotatingSpriteLayerPriority()
		move(ctx().ent, 6, 1)
		showFrame(0)
	end
end
-- Antlion 1
BattleAnimEffect[299]=||do
-- Antlion 1
	setSpeedAndAlign(0, 0)
	setTargetSpriteTilePriority()
	setFixedDrawOrder(1)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	for i=1,9 do
		move(ctx().ent, 1, 16)
	end
	showFrame(0)
	setThreadVisible(1, false) -- 160
	playSoundDefault()
	for i=1,32 do
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12822)
		showFrame(0)
	end
	if not attackHit() then
		for i=1,128 do
			rotatePalette(12822)
			showFrame(0)
		end
		return endScript()
	end
	for i=1,128 do
		rotatePalette(12822)
		move(ctx().target, 1, 0x01)
		showFrame(0)
		setThreadVisible(1, false) -- 160
	end
	targetSetVisible(true)
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12822)
		showFrame(0)
	end
	for i=1,4 do
		move(ctx().target, 6, 0x20)
	end
end -- return
-- Sand Storm 1, BabaBreath 1
BattleAnimEffect[298]=||do
-- Sand Storm 1, BabaBreath 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(1)
	setAllObjsSpriteData(32)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	showFrame(0)
	setThreadVisible(1, false) -- 160
	playSoundDefault()
	for i=1,32 do
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12567)
		showFrame(0)
	end
	for i=1,65 do
		rotatePalette(12567)
		showFrame(0)
	end
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12567)
		showFrame(0)
	end
	endScript()
end
-- Harvester 0
BattleAnimEffect[296]=||do
-- Harvester 0
	setSpeedAndAlign(48, 32)
	for i=1,8 do
		showFrame(31)
	end
	move(ctx().ent, 5, 32)
	moveRandomly(31, 31)
	for k=0,6+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for i=1,5 do
		showFrame(8)
		showFrame(9)
	end
	endScript()
end
-- Harvester 2, Scar Beam 2
BattleAnimEffect[301]=||do
-- Harvester 2, Scar Beam 2
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(3)
	changeSprite3PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	waitForScanline(160)
	setBGScreenPos(65)
	showFrame(0)
	showFrame(0)
	setThreadVisible(3, false) -- 80
	for i=1,32 do
		changeSprite3PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		move(ctx().ent, 3, 2)
		showFrame(0)
	end
	for i=1,129 do
		move(ctx().ent, 3, 2)
		showFrame(0)
	end
	for i=1,32 do
		changeSprite3PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		move(ctx().ent, 3, 2)
		showFrame(0)
	end
	setThreadVisible(3, true) -- 64
	setBGScreenPos(65)
	showFrame(9)
	endScript()
end
-- Harvester 1, Scar Beam 1
BattleAnimEffect[297]=||do
-- Harvester 1, Scar Beam 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(1)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	waitForScanline(160)
	setBlend(1282, 18)
	setBGScreenPos(129)
	showFrame(0)
	showFrame(0)
	playSoundDefault()
	setThreadVisible(1, false) -- 160
	for i=1,32 do
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		move(ctx().ent, 3, 1)
		showFrame(0)
	end
	for i=1,129 do
		move(ctx().ent, 3, 1)
		showFrame(0)
	end
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		move(ctx().ent, 3, 1)
		showFrame(0)
	end
	setThreadVisible(1, true) -- 128
	setBGScreenPos(129)
	showFrame(15)
	endScript()
end
-- Rage 1
BattleAnimEffect[294]=||do
-- Rage 1
	setSpeedAndAlign(0, 32)
	return _1048f5()
end
_1048f5=||do
	setFixedDrawOrder(1)
	setAllObjsSpriteData(32)
	waitForScanline(160)
	setMainScreenDesignation(18)
	setScrollHDMA(0, 0x06)
	showFrame(15)
	waitForScanline(160)
	setScrollHDMA(2, 0x07)
	showFrame(15)
	initScrollWave(191, 71)
	moveThreadToThisThreadPos(1)
	playSoundDefault()
	for i=1,8 do
		move(ctx().ent, 4, 32)
	end
	waitForScanline(160)
	setMainScreenDesignation(23)
	for i=1,225 do
		waitAndIncFrame(3, 3)
		move(ctx().ent, 3, 2)
		updateScrollWave(69)
		showFrame(0)
	end
	resetFrameOffset()
	waitForScanline(160)
	setMainScreenDesignation(18)
	setScrollHDMA(0, 0x03)
	showFrame(15)
	waitForScanline(160)
	setScrollHDMA(2, 0x05)
	clear_BG1_HDMA_scrolldata()
	clear_BG3_HDMA_scrolldata()
	endScript()
end
-- Rage 2, THROW_INVIZ_EDGE 2
BattleAnimEffect[295]=||do
-- Rage 2, THROW_INVIZ_EDGE 2
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(3)
	for i=1,8 do
		move(ctx().ent, 4, 32)
	end
	for i=1,225 do
		waitAndIncFrame(3, 3)
		move(ctx().ent, 3, 2)
		showFrame(0)
	end
	endScript()
end
BattleAnimEffect[293]=||do
	setSpeedAndAlign(0, 32)
	playSoundDefault()
	changeBackgroundPaletteAddAbs{intensity=0x00, red=true, green=true, blue=false}
	for i=1,16 do
		changeBackgroundPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=false}
		showFrame(31)
	end
	for i=1,65 do
		showFrame(31)
	end
	for i=1,16 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=false}
		showFrame(31)
	end
	endScript()
end
-- Sun Bath 0
BattleAnimEffect[292]=||do
-- Sun Bath 0
	setSpeedAndAlign(32, 32)
	setFixedDrawOrder(1)
	if ctx().threadIndex == 0 then
		move(ctx().ent, 4, 4)
		move(ctx().ent, 6, 12)
	elseif ctx().threadIndex == 1 then
		move(ctx().ent, 1, 4)
		move(ctx().ent, 4, 12)
	elseif ctx().threadIndex == 2 then
		move(ctx().ent, 3, 4)
		move(ctx().ent, 1, 12)
	elseif ctx().threadIndex == 3 then
		move(ctx().ent, 6, 4)
		move(ctx().ent, 3, 12)
	else
		return
	end
	for k=0,3+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for k=0,3+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
end
BattleAnimEffect[291]=||do
	setSpeedAndAlign(0, 32)
	endScript()
end
BattleAnimEffect[290]=||do
	setSpeedAndAlign(0, 32)
	if battleType == 0 then
		moveSpriteTo(208, 96)
	elseif battleType == 1 then
		moveSpriteTo(48, 96)
	elseif battleType == 2 then
		moveSpriteTo(128, 96)
	end
	setThreadSpriteTilePriorityTo(0)
	changeSprite1PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=false}
	for i=1,32 do
		showFrame(31)
	end
	for i=1,32 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=false}
		showFrame(31)
	end
	for i=1,129 do
		showFrame(31)
	end
	waitForScanline(160)
	setBlend(514, 16)
	for i=1,32 do
		changeSprite1PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	for i=1,97 do
		showFrame(0)
	end
	for i=1,32 do
		changeSprite1PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=false}
		showFrame(0)
	end
	setBlend(2, 0)
	endScript()
end
-- Moon Song 1
BattleAnimEffect[289]=||do
-- Moon Song 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	_105516()
	playSoundDefault()
	if battleType == 0 then
		moveSpriteTo(208, 96)
	elseif battleType == 1 then
		moveSpriteTo(48, 96)
	elseif battleType == 2 then
		moveSpriteTo(128, 96)
	end
	setFixedDrawOrder(0)
	showFrame(15)
	moonSongCharm()
	showFrame(0)
	setScrollHDMA(0, 0x00)
	moonSongCharm()
	showFrame(1)
	showFrame(15)
	showFrame(0)
	setFixedDrawOrder(1)
	for i=1,127 do
		moonSongCharm()
		showFrame(1)
		showFrame(0)
	end
	for i=1,96 do
		showFrame(0)
	end
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	setFixedDrawOrder(0)
	for i=1,9 do
		showFrame(0)
		showFrame(15)
	end
	setFixedDrawOrder(1)
	for i=1,65 do
		showFrame(15)
	end
	waitForScanline(160)
	clear_BG1_HDMA_scrolldata()
	setScrollHDMA(0, 0x03)
	return _105549()
end
BattleAnimEffect[288]=||do
	setSpeedAndAlign(0, 32)
	for i=1,48 do
		showFrame(31)
	end
	if isLeft() then
		moveSpriteTo(192, 43)
	else
		moveSpriteTo(64, 43)
	end
	_104ccb()
	for i=1,17 do
		showFrame(0)
	end
	endScript()
end
-- Sonic Dive 0
BattleAnimEffect[285]=||do
-- Sonic Dive 0
	setSpeedAndAlign(0, 32)
	saveAttackingCharacterPosition()
	resetPositionOffsetsForAttackingCharacter()
	for i=1,9 do
		showFrame(31)
	end
	showFrame(31)
	sonicDive()
	if battleType == 2 then
		if isLeft() then
			setTargetPos(120, 76)
		else
			setTargetPos(136, 76)
		end
	elseif battleType == 1
	or battleType == 2
	then
		setTargetPos(128, 76)
	end
	setVecFromAttackerToTarget()
	repeat
		showFrame(31)
	until jumpFwdAlongVecUntil(5)
	setAllObjsSpriteData(32)
	for i=1,64 do
		move(ctx().attacker, 3, 0x04)
		move(ctx().attacker, 6, 0x01)
		showFrame(31)
	end
	attackerSetVisible(0)
	restoreAttackerPosAndResetOffsets()
	disableStepBack()
	endScript()
end
-- Sonic Dive 1
BattleAnimEffect[286]=||do
-- Sonic Dive 1
	setSpeedAndAlign(0, 32)
	moveSpriteTo(128, 92)
	playSoundDefault()
	for i=1,8 do
		move(ctx().ent, 4, 32)
	end
	showFrame(0)
	setThreadVisible(1, false) -- 160
	for i=1,64 do
		move(ctx().ent, 3, 4)
		showFrame(0)
	end
	for i=1,64 do
		move(ctx().ent, 3, 4)
		move(ctx().ent, 6, 1)
		showFrame(0)
	end
	endScript()
end
-- Chaos Wing 1
BattleAnimEffect[282]=||do
-- Chaos Wing 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	setAllObjsSpriteData(32)
	moveThreadToThisThreadPos(1)
	_105516()
	waitForScanline(160)
	setBlend(258, 18)
	playSound(0x00) panCenter()
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	showFrame(0)
	setThreadVisible(1, false) -- 160
	for i=1,16 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	for i=1,32 do
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12823)
		showFrame(0)
	end
	for i=1,129 do
		rotatePalette(12823)
		showFrame(0)
	end
	waitForScanline(160)
	setBlend(258, 18)
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12823)
		showFrame(0)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	setThreadVisible(1, true) -- 128
	showFrame(15)
	waitForScanline(160)
	setBlend(0, 0)
	return _105549()
end
-- Chaos Wing 2
BattleAnimEffect[283]=||do
-- Chaos Wing 2
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(3)
	for i=1,48 do
		showFrame(9)
	end
	circleSeProps(0, 204, 0, 33023, 222, 0)
	circleUpdate()
	showFrame(0)
	for i=1,32 do
		waitAndIncFrame(2, 8)
		waitForScanline(216)
		circleMoveAndResize(0, 0, 0)
		circleUpdate()
		showFrame(0)
	end
	waitForScanline(160)
	setBlend(1282, 18)
	for i=1,42 do
		waitAndIncFrame(2, 8)
		waitForScanline(216)
		circleMoveAndResize(0, 0, 2)
		circleUpdate()
		showFrame(0)
	end
	for i=1,44 do
		waitAndIncFrame(2, 8)
		waitForScanline(216)
		circleMoveAndResize(0, 0, 0)
		circleUpdate()
		showFrame(0)
	end
	for i=1,43 do
		waitAndIncFrame(2, 8)
		waitForScanline(216)
		circleMoveAndResize(0, 0, -2)
		circleUpdate()
		showFrame(0)
	end
	setMainScreenDesignation(19)
	resetFrameOffset()
	for i=1,32 do
		waitForScanline(216)
		circleUpdate()
		showFrame(9)
	end
	endScript()
end
BattleAnimEffect[284]=||do
	setSpeedAndAlign(0, 32)
	moveSpriteTo(136, 84)
	for i=1,48 do
		showFrame(31)
	end
	_104ccb()
	for i=1,129 do
		showFrame(0)
	end
	_104cc2()
	endScript()
end
-- Sun Flare 0
BattleAnimEffect[279]=||do
-- Sun Flare 0
	setSpeedAndAlign(16, 32)
	setThreadSpriteTilePriorityTo(3)
	for i=1,47 do
		showFrame(31)
	end
	if isLeft() then
		moveSpriteTo(48, 64)
	else
		moveSpriteTo(208, 64)
	end
	for i=1,5 do
		moveRandomly(127, 63)
		showFrame(0)
		showFrame(1)
		showFrame(2)
		showFrame(3)
		move(ctx().ent, 0, 8)
		showFrame(4)
		move(ctx().ent, 0, 8)
		showFrame(5)
		move(ctx().ent, 0, 8)
		showFrame(6)
		move(ctx().ent, 0, 8)
		showFrame(7)
		move(ctx().ent, 7, 32)
	end
	endScript()
end
-- Sun Flare 2
BattleAnimEffect[280]=||do
-- Sun Flare 2
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(3)
	setBGScreenPos(65)
	showFrame(0)
	setBGScreenPos(66)
	showFrame(0)
	setBGScreenPos(67)
	showFrame(0)
	showFrame(0)
	if not isLeft() then
		circleSeProps(179, 202, 0, 33023, 222, 0)
		setThreadVisible(3, false) -- 80
		for i=1,68 do
			showFrame(0)
		end
		waitForScanline(160)
		setBlend(1026, 19)
		for i=1,128 do
			circleMoveAndResize(3, 1, 3)
			move(ctx().ent, 0, 12)
			waitForScanline(216)
			circleUpdate()
			showFrame(0)
		end
		changeSprite3PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
		for i=1,32 do
			circleMoveAndResize(1, 1, 0)
			move(ctx().ent, 0, 12)
			changeSprite3PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
			waitForScanline(216)
			circleUpdate()
			showFrame(0)
		end
		setThreadVisible(3, true) -- 64
		setBGScreenPos(65)
		showFrame(9)
		setBGScreenPos(66)
		showFrame(9)
		setBGScreenPos(67)
		showFrame(9)
	else
		circleSeProps(77, 202, 0, 33023, 222, 0)
		setThreadVisible(3, false) -- 80
		for i=1,68 do
			showFrame(0)
		end
		waitForScanline(160)
		setBlend(1026, 19)
		for i=1,128 do
			circleMoveAndResize(-3, 1, 3)
			move(ctx().ent, 0, 12)
			waitForScanline(216)
			circleUpdate()
			showFrame(0)
		end
		changeSprite3PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
		for i=1,32 do
			circleMoveAndResize(-1, 1, 0)
			move(ctx().ent, 0, 12)
			changeSprite3PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
			waitForScanline(216)
			circleUpdate()
			showFrame(0)
		end
		setThreadVisible(3, true) -- 64
		setBGScreenPos(65)
		showFrame(9)
		setBGScreenPos(66)
		showFrame(9)
		setBGScreenPos(67)
		showFrame(9)
	end
end
-- Sun Flare 1
BattleAnimEffect[281]=||do
-- Sun Flare 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	_105516()
	playSoundDefault()
	if isLeft() then
		moveSpriteTo(192, 64)
	else
		moveSpriteTo(64, 64)
	end
	for i=1,8 do
		move(ctx().ent, 0, 32)
	end
	changeSprite2PaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=false}
	showFrame(0)
	setThreadVisible(1, false) -- 160
	for i=1,32 do
		move(ctx().ent, 7, 8)
		changeSprite2PaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=false}
		showFrame(0)
	end
	for i=1,129 do
		showFrame(0)
	end
	for i=1,16 do
		changeSprite2PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=false}
		showFrame(0)
		changeSprite2PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=false}
		showFrame(31)
	end
	setThreadVisible(1, true) -- 128
	return _105549()
end
-- Group Hug 1
BattleAnimEffect[277]=||do
-- Group Hug 1
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(1)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	showFrame(0)
	playSoundDefault()
	setThreadVisible(1, false) -- 160
	for i=1,32 do
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12823)
		showFrame(0)
	end
	for i=1,96 do
		rotatePalette(12823)
		showFrame(0)
	end
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12823)
		showFrame(0)
	end
	endScript()
end
BattleAnimEffect[278]=||do
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveSpriteTo(128, 96)
	setThreadSpriteTilePriorityTo(3)
	setAllObjsSpriteData(32)
	_104ccb()
	for i=1,96 do
		showFrame(0)
	end
	_104cc2()
	endScript()
end
_104cc2=||do
	for i=1,16 do
		changeSprite1PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
		changeSprite1PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(31)
	end
end
_104ccb=||do
	changeSprite1PaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	for i=1,32 do
		changeSprite1PaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
end
-- Reviver 0
BattleAnimEffect[274]=||do
-- Reviver 0
	setSpeedAndAlign(0, 32)
	for i=1,193 do
		showFrame(31)
	end
	return _103f39()
end
-- Reviver 2
BattleAnimEffect[275]=||do
-- Reviver 2
	setSpeedAndAlign(0, 32)
	use8x8BG1Tiles()
	moveThreadToThisThreadPos(3)
	changeSprite3PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	showFrame(0)
	setThreadVisible(3, false) -- 80
	playSound(0x27) panCenter()
	for i=1,32 do
		changeSprite3PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	for i=1,161 do
		showFrame(0)
	end
	for i=1,32 do
		changeSprite3PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	endScript()
end
-- Reviver 1
BattleAnimEffect[276]=||do
-- Reviver 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveSpriteTo(128, 96)
	setAllObjsSpriteData(32)
	for i=1,6 do
		move(ctx().ent, 2, 32)
	end
	for i=1,32 do
		showFrame(15)
	end
	for i=1,161 do
		move(ctx().ent, 5, 2)
		showFrame(0)
	end
	endScript()
end
-- Rebirth 2
BattleAnimEffect[271]=||do
-- Rebirth 2
	setSpeedAndAlign(0, 32)
	if battleType == 0 then
		moveSpriteTo(208, 96)
	elseif battleType == 1 then
		moveSpriteTo(48, 96)
	else
		moveSpriteTo(128, 96)
	end
	for k=0,2+1 do ctx().frameIndexOffset=k
		showFrame(0)
		showFrame(0)
		showFrame(0)
		showFrame(0)
	end
	showFrame(9)
	endScript()
end
-- Rebirth 1
BattleAnimEffect[272]=||do
-- Rebirth 1
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(1)
	playSoundDefault()
	setThreadVisible(1, false) -- 160
	for i=1,16 do
		showFrame(15)
	end
	setThreadVisible(1, true) -- 128
	waitForScanline(160)
	setBlend(258, 18)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	showFrame(0)
	setThreadVisible(1, false) -- 160
	for i=1,32 do
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12823)
		showFrame(0)
	end
	for i=1,129 do
		rotatePalette(12823)
		showFrame(0)
	end
	for i=1,32 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12823)
		showFrame(0)
	end
	endScript()
end
BattleAnimEffect[273]=||do
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveSpriteTo(128, 96)
	setThreadSpriteTilePriorityTo(3)
	setAllObjsSpriteData(32)
	if battleType == 0 then
		moveSpriteTo(208, 96)
	elseif battleType == 1 then
		moveSpriteTo(48, 96)
	elseif battleType == 2 then
		moveSpriteTo(128, 96)
	end
	for i=1,14 do
		showFrame(31)
	end
	_104ccb()
	for i=1,65 do
		showFrame(0)
	end
	for i=1,32 do
		changeSprite1PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=false}
		showFrame(0)
	end
	for i=1,16 do
		showFrame(0)
		showFrame(31)
	end
	endScript()
end
-- Heal Horn 1
BattleAnimEffect[268]=||do
-- Heal Horn 1
	setSpeedAndAlign(0, 32)
	moveSpriteTo(128, 76)
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=false}
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	playSound(0x00) panCenter()
	circleSeProps(0, 204, 0, 33023, 222, 0)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	for i=1,39 do
		rotatePalette(12822)
		circleMoveAndResize(0, 0, 2)
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=false}
		waitForScanline(216)
		circleUpdate()
		showFrame(0)
	end
	waitForScanline(160)
	setBlend(258, 22)
	for i=1,32 do
		rotatePalette(12822)
		waitForScanline(216)
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=false}
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	endScript()
end
-- Heal Horn 2
BattleAnimEffect[269]=||do
-- Heal Horn 2
	setSpeedAndAlign(48, 32)
	moveSpriteTo(128, 76)
	for k=0,7+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for k=0,7+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for k=0,7+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
BattleAnimEffect[270]=||do
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	moveSpriteTo(128, 96)
	setThreadSpriteTilePriorityTo(3)
	setAllObjsSpriteData(32)
	_104ccb()
	for i=1,33 do
		showFrame(0)
	end
	for i=1,16 do
		changeSprite1PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
		changeSprite1PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(31)
	end
	endScript()
end
-- Life Guard 1
BattleAnimEffect[266]=||do
-- Life Guard 1
	setSpeedAndAlign(0, 160)
	moveThreadToThisThreadPos(1)
	playSound(0x00) panCenter()
	circleSeProps(0, 204, 0, 33023, 222, 0)
	initScrollWave(130, 68)
	changeBackgroundPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	changeSprite2PaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	changeMonsterPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	changeCharPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	setAllObjsSpriteData(32)
	waitForScanline(160)
	setScrollHDMA(0, 0x06)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	for i=1,32 do
		circleMoveAndResize(0, 0, 1)
		circleUpdate()
		updateScrollWave(68)
		showFrame(0)
	end
	setCharColorPalUpdates(true)
	for i=1,32 do
		changeSprite2PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		changeBackgroundPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		changeMonsterPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		changeCharPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		circleMoveAndResize(0, 0, 1)
		circleUpdate()
		updateScrollWave(68)
		showFrame(0)
	end
	setThreadVisible(1, true) -- 128
	showFrame(15)
	setThreadVisible(1, false) -- 160
	for i=1,32 do
		showFrame(15)
	end
	for i=1,32 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		changeMonsterPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		changeCharPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(15)
	end
	setCharColorPalUpdates(false)
	waitForScanline(160)
	setScrollHDMA(0, 0x03)
	clear_BG1_HDMA_scrolldata()
	endScript()
end
BattleAnimEffect[267]=||do
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	moveSpriteTo(128, 96)
	setThreadSpriteTilePriorityTo(3)
	playSoundDefault()
	_104ccb()
	for i=1,17 do
		showFrame(0)
	end
	for i=1,32 do
		changeSprite1PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	endScript()
end
-- Ruby Power 1
BattleAnimEffect[264]=||do
-- Ruby Power 1
	setSpeedAndAlign(32, 32)
	for i=1,25 do
		showFrame(15)
	end
	if battleType == 0 then
		moveSpriteTo(208, 96)
	elseif battleType == 1 then
		moveSpriteTo(48, 96)
	elseif battleType == 2 then
		moveSpriteTo(128, 96)
	end
	move(ctx().ent, 6, 9)
	move(ctx().ent, 3, 3)
	for i=1,4 do
		showFrame(0)
		showFrame(1)
		showFrame(2)
		showFrame(3)
	end
	showFrame(0)
	showFrame(1)
	showFrame(4)
	showFrame(5)
	endScript()
end
BattleAnimEffect[265]=||do
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	setAllObjsSpriteData(32)
	setThreadSpriteTilePriorityTo(2)
	playSoundDefault()
	if battleType == 0 then
		moveSpriteTo(208, 96)
	elseif battleType == 1 then
		moveSpriteTo(48, 96)
	elseif battleType == 2 then
		moveSpriteTo(128, 96)
	end
	waitForScanline(160)
	setBlend(512, 0)
	changeSprite1PaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	initBlueGradient(15)
	for i=1,15 do
		updateBlueGradient(255)
		changeSprite1PaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	for i=1,17 do
		changeSprite1PaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		updateBlueGradient(0)
		showFrame(0)
	end
	for i=1,81 do
		updateBlueGradient(0)
		showFrame(0)
	end
	for i=1,15 do
		updateBlueGradient(1)
		changeSprite1PaletteAdd{func='add', intensity=0x02, red=true, green=true, blue=true}
		showFrame(0)
	end
	for i=1,9 do
		changeSprite1PaletteAdd{func='add', intensity=0x02, red=true, green=true, blue=true}
		showFrame(0)
		showFrame(31)
	end
	clearFixedColorValueHDMAData()
	endScript()
end
-- Justice 0
BattleAnimEffect[260]=||do
-- Justice 0
	setSpeedAndAlign(0, 160)
	for i=1,207 do
		showFrame(31)
	end
	for i=1,33 do
		setTargetColorPalToAnimPal()
		showFrame(31)
		setTargetColorPaletteToNormal()
		showFrame(31)
	end
	endScript()
end
-- Justice 2
BattleAnimEffect[261]=||do
-- Justice 2
	setSpeedAndAlign(48, 160)
	moveThreadToThisThreadPos(3)
	move(ctx().ent, 1, 32)
	move(ctx().ent, 1, 32)
	for i=1,16 do
		move(ctx().ent, 6, 2)
		showFrame(0)
	end
	for i=1,16 do
		move(ctx().ent, 1, 2)
		showFrame(0)
	end
	for i=1,17 do
		showFrame(9)
	end
	loadBG3AnimPal(0x76)
	waitForScanline(160)
	setBlend(1026, 19)
	enableHighPriorityBG3()
	moveThreadToThisThreadPos(3)
	playSound(0x12)
	showFrame(3)
	showFrame(4)
	for i=1,5 do
		showFrame(5)
	end
	move(ctx().ent, 4, 8)
	for i=1,9 do
		showFrame(6)
		showFrame(7)
		showFrame(8)
	end
	changeSprite3PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	setAnimSpeed(2)
	for i=1,5 do
		showFrame(6)
		showFrame(6)
		changeSprite3PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(6)
		showFrame(6)
		changeSprite3PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(6)
		showFrame(6)
		changeSprite3PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(7)
		showFrame(7)
		changeSprite3PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(7)
		showFrame(7)
		changeSprite3PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(7)
		showFrame(7)
		changeSprite3PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(8)
		showFrame(8)
		changeSprite3PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(8)
		showFrame(8)
		changeSprite3PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(8)
		showFrame(8)
		changeSprite3PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
	end
	endScript()
end
-- Justice 1
BattleAnimEffect[262]=||do
-- Justice 1
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(1)
	for i=1,5 do
		move(ctx().ent, 4, 32)
	end
	playSoundDefault()
	move(ctx().ent, 1, 32)
	move(ctx().ent, 1, 32)
	move(ctx().ent, 1, 32)
	move(ctx().ent, 1, 32)
	move(ctx().ent, 1, 32)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	for i=1,40 do
		move(ctx().ent, 6, 2)
		move(ctx().ent, 3, 1)
		showFrame(0)
		move(ctx().ent, 6, 2)
		move(ctx().ent, 4, 1)
		showFrame(0)
	end
	for i=1,104 do
		showFrame(0)
	end
	for i=1,65 do
		showFrame(0)
	end
	for i=1,32 do
		showFrame(0)
	end
	endScript()
end
BattleAnimEffect[263]=||do
	setSpeedAndAlign(0, 160)
	changeSprite2PaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeSprite1PaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	if ctx().threadIndex == 0 then
		move(ctx().ent, 1, 2)
		move(ctx().ent, 2, 2)
		for i=1,127 do
			showFrame(31)
		end
		setAnimSpeed(2)
		for k=0,8+1 do ctx().frameIndexOffset=k
			showFrame(1)
		end
	elseif ctx().threadIndex == 1 then
		for i=1,5 do
			move(ctx().ent, 1, 32)
		end
		move(ctx().ent, 1, 16)
		move(ctx().ent, 4, 1)
		setThreadSpriteTilePriorityTo(0)
		for i=1,40 do
			move(ctx().ent, 6, 2)
			move(ctx().ent, 3, 1)
			showFrame(11)
			move(ctx().ent, 6, 2)
			move(ctx().ent, 4, 1)
			showFrame(11)
		end
		for i=1,39 do
			showFrame(11)
		end
		for i=1,129 do
			showFrame(11)
		end
		for i=1,32 do
			showFrame(11)
		end
	elseif ctx().threadIndex == 2 then
		for i=1,5 do
			move(ctx().ent, 1, 32)
		end
		move(ctx().ent, 1, 16)
		move(ctx().ent, 4, 1)
		move(ctx().ent, 7, 8)
		for i=1,20 do
			move(ctx().ent, 6, 2)
			move(ctx().ent, 3, 1)
			showFrame(31)
			move(ctx().ent, 6, 2)
			move(ctx().ent, 4, 1)
			showFrame(31)
		end
		for i=1,20 do
			move(ctx().ent, 6, 2)
			move(ctx().ent, 3, 1)
			changeSprite2PaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
			changeSprite1PaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
			showFrame(0)
			move(ctx().ent, 6, 2)
			move(ctx().ent, 4, 1)
			changeSprite2PaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
			changeSprite1PaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
			showFrame(0)
		end
		for i=1,32 do
			showFrame(0)
		end
		for i=1,6 do
			move(ctx().ent, 1, 1)
			showFrame(0)
		end
		for i=1,129 do
			showFrame(0)
		end
		for i=1,32 do
			changeSprite2PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
			changeSprite1PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
			showFrame(0)
		end
	end
end
-- Hope Song 2
BattleAnimEffect[258]=||do
-- Hope Song 2
	setSpeedAndAlign(0, 160)
	moveThreadToThisThreadPos(3)
	changeSprite3PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=false, blue=true}
	waitForScanline(160)
	setScrollHDMA(2, 0x07)
	setThreadVisible(3, false) -- 80
	for i=1,33 do
		showFrame(9)
	end
	setThreadVisible(3, true) -- 64
	waitForScanline(160)
	setBlend(1026, 19)
	setBGScreenPos(65)
	showFrame(0)
	showFrame(0)
	setThreadVisible(3, false) -- 80
	initScrollWave(68, 68)
	initScrollWave(66, 130)
	initScrollWave(33, 68)
	initScrollWave(34, 130)
	for i=1,16 do
		changeSprite3PaletteSub{func='sub', intensity=0x02, red=true, green=true, blue=true}
		updateScrollWave(195)
		move(ctx().ent, 3, 1)
		waitForScanline(216)
		changeBackgroundPaletteSub{func='add', intensity=0x02, red=true, green=false, blue=true}
		showFrame(0)
	end
	copyMonsterToCharPalettes()
	waitForScanline(208)
	showFrame(0)
	useCharPalsForMonsterSpriteData()
	waitForScanline(160)
	setBlend(5120, 0)
	_10511a()
	updateRainbowGradient(14)
	_10511a()
	updateRainbowGradient(12)
	_10511a()
	updateRainbowGradient(10)
	_10511a()
	updateRainbowGradient(8)
	_10511a()
	updateRainbowGradient(6)
	_10511a()
	updateRainbowGradient(4)
	_10511a()
	updateRainbowGradient(2)
	for i=1,129 do
		updateScrollWave(195)
		move(ctx().ent, 3, 1)
		updateRainbowGradient(0)
		waitForScanline(208)
		showFrame(0)
	end
	restoreMonsterSpritePals()
	_10511a()
	updateRainbowGradient(2)
	_10511a()
	updateRainbowGradient(4)
	_10511a()
	updateRainbowGradient(6)
	_10511a()
	updateRainbowGradient(8)
	_10511a()
	updateRainbowGradient(10)
	_10511a()
	updateRainbowGradient(12)
	_10511a()
	updateRainbowGradient(14)
	clearFixedColorValueHDMAData()
	waitForScanline(160)
	setBlend(1026, 19)
	for i=1,16 do
		changeSprite3PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		changeBackgroundPaletteSub{func='sub', intensity=0x02, red=true, green=false, blue=true}
		updateScrollWave(195)
		move(ctx().ent, 3, 1)
		waitForScanline(208)
		showFrame(0)
	end
	waitForScanline(160)
	setScrollHDMA(2, 0x05)
	initScrollWave(64, 64)
	updateScrollWave(194)
	clear_BG3_HDMA_scrolldata()
	setThreadVisible(3, true) -- 64
	setBGScreenPos(65)
	showFrame(9)
	clearFixedColorValueHDMAData()
	restoreCharPals()
	endScript()
end
_10511a=||do
	updateScrollWave(195)
	move(ctx().ent, 3, 1)
	waitForScanline(208)
	showFrame(0)
end
-- Hope Song 0
BattleAnimEffect[257]=||do
-- Hope Song 0
	setSpeedAndAlign(0, 32)
	for i=1,33 do
		showFrame(31)
	end
	if isLeft() then
		moveSpriteTo(255, 96)
		move(ctx().ent, 4, 32)
		move(ctx().ent, 4, 32)
	else
		moveSpriteTo(0, 96)
		move(ctx().ent, 4, 32)
		move(ctx().ent, 4, 32)
	end
	if ctx().threadIndex == 0 then
		for i=1,129 do
			moveInWideSineWave(0x04)
			move(ctx().ent, 3, 3)
			showFrame(0)
		end
	elseif ctx().threadIndex == 1
	or ctx().threadIndex == 5
	then
		for i=1,129 do
			moveInWideSineWave(0x04)
			move(ctx().ent, 3, 3)
			showFrame(1)
		end
	elseif ctx().threadIndex == 2
	or ctx().threadIndex == 4
	then
		for i=1,129 do
			moveInWideSineWave(0x04)
			move(ctx().ent, 3, 3)
			showFrame(2)
		end
	elseif ctx().threadIndex == 3 then
		for i=1,129 do
			moveInWideSineWave(0x04)
			move(ctx().ent, 3, 3)
			showFrame(3)
		end
	end
end
-- Hope Song 1
BattleAnimEffect[259]=||do
-- Hope Song 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	setAllObjsSpriteData(32)
	_105516()
	playSoundDefault()
	if battleType == 0 then
		moveSpriteTo(208, 96)
	elseif battleType == 1 then
		moveSpriteTo(48, 96)
	elseif battleType == 2 then
		moveSpriteTo(128, 96)
	end
	changeSprite2PaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	for i=1,16 do
		changeSprite2PaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		showFrame(0)
	end
	for i=1,161 do
		showFrame(0)
	end
	return _105549()
end
-- Gem Dust 1
BattleAnimEffect[254]=||do
-- Gem Dust 1
	setSpeedAndAlign(0, 32)
	setThreadVisible(1, false) -- 160
	for i=1,16 do
		showFrame(15)
	end
	setThreadVisible(1, true) -- 128
	if isLeft() then
		moveSpriteTo(188, 69)
	else
		moveSpriteTo(68, 69)
	end
	for k=0,2+1 do ctx().frameIndexOffset=k
		showFrame(1)
		showFrame(1)
		showFrame(1)
		showFrame(1)
	end
	moveThreadToThisThreadPos(1)
	for i=1,103 do
		rotatePalette(12822)
		showFrame(0)
		setThreadVisible(1, false) -- 160
	end
	endScript()
end
-- Gem Dust 2
BattleAnimEffect[255]=||do
-- Gem Dust 2
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(3)
	setBGScreenPos(65)
	showFrame(6)
	setThreadVisible(3, false) -- 80
	for i=1,31 do
		showFrame(9)
	end
	setThreadVisible(3, true) -- 64
	move(ctx().ent, 3, 32)
	move(ctx().ent, 3, 32)
	for k=0,4+1 do ctx().frameIndexOffset=k
		showFrame(0)
		showFrame(0)
		showFrame(0)
		showFrame(0)
	end
	move(ctx().ent, 6, 1)
	waitForScanline(160)
	setScrollHDMA(2, 0x07)
	initScrollWave(33, 66)
	setThreadVisible(3, false) -- 80
	for i=1,66 do
		updateScrollWave(65)
		showFrame(5)
	end
	setThreadVisible(3, true) -- 64
	setAnimSpeed(4)
	showFrame(4)
	showFrame(3)
	showFrame(2)
	showFrame(1)
	showFrame(0)
	waitForScanline(160)
	setScrollHDMA(2, 0x05)
	clear_BG3_HDMA_scrolldata()
	setThreadVisible(3, true) -- 64
	setBGScreenPos(65)
	showFrame(9)
	endScript()
end
BattleAnimEffect[256]=||do
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	playSoundDefault()
	setAllObjsSpriteData(32)
	setThreadSpriteTilePriorityTo(2)
	changeBackgroundPaletteAddAbs{intensity=0x00, red=false, green=false, blue=true}
	if isLeft() then
		moveSpriteTo(208, 96)
	else
		moveSpriteTo(48, 96)
	end
	changeSprite1PaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	for i=1,16 do
		changeSprite1PaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		changeBackgroundPaletteAdd{func='add', intensity=0x02, red=false, green=false, blue=true}
		showFrame(0)
	end
	for i=1,129 do
		showFrame(0)
	end
	changeSprite1PaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,16 do
		changeSprite1PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=false, green=false, blue=true}
		showFrame(0)
		changeSprite1PaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=false, green=false, blue=true}
		showFrame(31)
	end
	endScript()
end
-- Bolt Fist 2
BattleAnimEffect[251]=||do
-- Bolt Fist 2
	setSpeedAndAlign(0, 160)
	moveThreadToThisThreadPos(3)
	setThreadVisible(3, false) -- 80
	for i=1,101 do
		showFrame(9)
	end
	setThreadVisible(3, true) -- 64
	setAnimSpeed(4)
	for i=1,3 do
		showFrame(0)
		showFrame(1)
		showFrame(2)
		showFrame(3)
		showFrame(4)
		showFrame(5)
	end
	showFrame(0)
	showFrame(1)
	showFrame(9)
	endScript()
end
-- Bolt Fist 1
BattleAnimEffect[252]=||do
-- Bolt Fist 1
	setSpeedAndAlign(0, 32)
	setThreadVisible(1, false) -- 160
	for i=1,49 do
		showFrame(15)
	end
	if battleType == 0 then
		moveSpriteTo(208, 96)
	elseif battleType == 1 then
		moveSpriteTo(48, 96)
	elseif battleType == 2 then
		moveSpriteTo(128, 96)
	end
	setThreadVisible(1, true) -- 128
	move(ctx().ent, 6, 16)
	showFrame(0)
	showFrame(0)
	showFrame(0)
	showFrame(0)
	move(ctx().ent, 1, 16)
	for k=0,2+1 do ctx().frameIndexOffset=k
		showFrame(1)
		showFrame(1)
		showFrame(1)
		showFrame(1)
	end
	moveThreadToThisThreadPos(1)
	for i=1,32 do
		showFrame(15)
	end
	setAnimSpeed(4)
	for i=1,5 do
		changeMonsterPaletteAddAbs{intensity=0x0f, red=true, green=true, blue=false}
		showFrame(5)
		changeMonsterPaletteAddAbs{intensity=0x00, red=true, green=true, blue=false}
		showFrame(6)
		changeMonsterPaletteAddAbs{intensity=0x0f, red=true, green=true, blue=false}
		showFrame(7)
		changeMonsterPaletteAddAbs{intensity=0x00, red=true, green=true, blue=false}
		showFrame(8)
	end
	showFrame(15)
	endScript()
end
BattleAnimEffect[253]=||do
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	setAllObjsSpriteData(32)
	setThreadSpriteTilePriorityTo(2)
	_1054b8()
	waitForScanline(160)
	setBlend(1282, 18)
	playSoundDefault()
	changeBackgroundPaletteAddAbs{intensity=0x00, red=false, green=false, blue=true}
	if battleType == 0 then
		moveSpriteTo(208, 96)
	elseif battleType == 1 then
		moveSpriteTo(48, 96)
	elseif battleType == 2 then
		moveSpriteTo(128, 96)
	end
	for i=1,16 do
		changeBackgroundPaletteAdd{func='add', intensity=0x02, red=false, green=false, blue=true}
		showFrame(31)
	end
	for i=1,12 do
		showFrame(31)
	end
	changeSprite1PaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	for i=1,16 do
		changeSprite1PaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		showFrame(0)
	end
	for i=1,81 do
		showFrame(0)
	end
	for i=1,16 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=false, green=false, blue=true}
		showFrame(31)
	end
	_1054e7()
	endScript()
end
-- Sea Song 1
BattleAnimEffect[246]=||do
-- Sea Song 1
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(1)
	setAllObjsSpriteData(32)
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=false}
	initScrollWave(65, 68)
	initScrollWave(65, 131)
	playSoundDefault()
	for i=1,16 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=false}
		updateScrollWave(194)
		showFrame(15)
	end
	for i=1,27 do
		updateScrollWave(194)
		showFrame(15)
	end
	for i=1,8 do
		move(ctx().ent, 4, 32)
	end
	for k=0,13+1 do ctx().frameIndexOffset=k
		move(ctx().ent, 3, 6)
		updateScrollWave(194)
		showFrame(0)
		move(ctx().ent, 3, 6)
		updateScrollWave(194)
		showFrame(0)
		move(ctx().ent, 3, 6)
		updateScrollWave(194)
		showFrame(0)
		move(ctx().ent, 3, 6)
		updateScrollWave(194)
		showFrame(0)
	end
	_10535d()
	_10535d()
	setBGScreenPos(129)
	showFrame(15)
	for i=1,16 do
		updateScrollWave(194)
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=false}
		showFrame(15)
	end
	initScrollWave(64, 192)
	updateScrollWave(194)
	endScript()
end
_10535d=||do
	for k=0,13+1 do ctx().frameIndexOffset=k
		move(ctx().ent, 3, 6)
		updateScrollWave(194)
		showFrame(0)
		move(ctx().ent, 3, 6)
		updateScrollWave(194)
		showFrame(0)
		setBGScreenPos(129)
		move(ctx().ent, 3, 6)
		updateScrollWave(194)
		showFrame(0)
		move(ctx().ent, 3, 6)
		updateScrollWave(194)
		showFrame(0)
	end
end
BattleAnimEffect[247]=||do
	setSpeedAndAlign(0, 160)
	moveSpriteTo(128, 80)
	for i=1,8 do
		move(ctx().ent, 4, 32)
	end
	for i=1,85 do
		move(ctx().ent, 3, 6)
		moveInWideSineWave(0x02)
		showFrame(0)
	end
	endScript()
end
-- Sea Song 0
BattleAnimEffect[248]=||do
-- Sea Song 0
	setSpeedAndAlign(0, 160)
	endScript()
end
-- Earth Aura 1
BattleAnimEffect[243]=||do
-- Earth Aura 1
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(1)
	setAllObjsSpriteData(48)
	circleSeProps(0, 16, 108, 27903, 222, 0)
	circleUpdate()
	for i=1,35 do
		showFrame(15)
	end
	move(ctx().ent, 1, 16)
	for i=1,10 do
		showFrame(0)
		setThreadVisible(1, false) -- 160
	end
	for i=1,16 do
		move(ctx().ent, 3, 2)
		circleMoveAndResize(2, 0, 0)
		scrollBG(2, 0)
		showFrame(0)
		move(ctx().ent, 4, 2)
		circleMoveAndResize(-2, 0, 0)
		scrollBG(-2, 0)
		showFrame(0)
	end
	scrollBG(0, 0)
	for i=1,65 do
		showFrame(0)
	end
	endScript()
end
-- Earth Aura 2
BattleAnimEffect[244]=||do
-- Earth Aura 2
	setSpeedAndAlign(0, 160)
	for i=1,35 do
		showFrame(9)
	end
	playSound(0x00) panCenter()
	moveThreadToThisThreadPos(3)
	showFrame(4)
	showFrame(4)
	showFrame(3)
	showFrame(3)
	showFrame(2)
	showFrame(2)
	showFrame(1)
	showFrame(1)
	showFrame(0)
	showFrame(0)
	for i=1,65 do
		showFrame(9)
	end
	waitForScanline(160)
	setBlend(1026, 18)
	loadBG3AnimPal(0x72)
	for i=1,6 do
		move(ctx().ent, 1, 32)
	end
	initScrollWave(65, 68)
	for i=1,26 do
		waitAndIncFrame(2, 2)
		move(ctx().ent, 6, 8)
		updateScrollWave(66)
		showFrame(5)
	end
	for i=1,65 do
		waitAndIncFrame(2, 2)
		updateScrollWave(66)
		showFrame(5)
	end
	for i=1,26 do
		move(ctx().ent, 6, 8)
		waitAndIncFrame(2, 2)
		updateScrollWave(66)
		showFrame(5)
	end
	initScrollWave(64, 64)
	updateScrollWave(66)
	endScript()
end
BattleAnimEffect[245]=||do
	setSpeedAndAlign(0, 32)
	moveSpriteTo(128, 112)
	_1054b8()
	waitForScanline(160)
	setBlend(1026, 18)
	for i=1,10 do
		showFrame(31)
	end
	for i=1,6 do
		move(ctx().ent, 1, 32)
	end
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=false}
	for i=1,26 do
		move(ctx().ent, 6, 8)
		changeBackgroundPaletteSub{func='add', intensity=0x02, red=true, green=true, blue=false}
		showFrame(0)
	end
	for i=1,129 do
		showFrame(0)
	end
	for i=1,23 do
		move(ctx().ent, 6, 8)
		changeBackgroundPaletteSub{func='sub', intensity=0x02, red=true, green=true, blue=false}
		showFrame(0)
	end
	_1054e7()
	endScript()
end
BattleAnimEffect[594]=||do
	setSpeedAndAlign(0, 32)
	_1054b8()
	playSoundDefault()
	setThreadSpriteTilePriorityTo(2)
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=false}
	if battleType == 0 then
		moveSpriteTo(208, 112)
	elseif battleType == 1 then
		moveSpriteTo(48, 112)
	elseif battleType == 2 then
		moveSpriteTo(128, 112)
	end
	changeSprite1PaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	for i=1,16 do
		changeSprite1PaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		changeBackgroundPaletteSub{func='add', intensity=0x02, red=true, green=true, blue=false}
		showFrame(0)
	end
	for i=1,96 do
		showFrame(0)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='sub', intensity=0x02, red=true, green=true, blue=false}
		showFrame(0)
	end
	_1054e7()
	endScript()
end
-- Demon Eye 1
BattleAnimEffect[593]=||do
-- Demon Eye 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	setAllObjsSpriteData(32)
	if battleType == 0 then
		moveSpriteTo(208, 112)
	elseif battleType == 1 then
		moveSpriteTo(48, 112)
	elseif battleType == 2 then
		moveSpriteTo(128, 112)
	end
	move(ctx().ent, 3, 17)
	move(ctx().ent, 0, 3)
	for i=1,65 do
		showFrame(15)
	end
	setAnimSpeed(4)
	for k=0,7+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
_1054b8=||do
	playSound(0x46)
	setCharColorPalUpdates(true)
	showFrame(31)
	waitForScanline(160)
	setBlend(514, 16)
	setAllCharsSpritePriority(0)
	showEsperAttackCursorSprite(true)
	changeCharPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,16 do
		changeCharPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showCharsForEsperAttack(true)
		showFrame(31)
		changeCharPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showCharsForEsperAttack(false)
		showFrame(31)
	end
	waitForScanline(160)
	setBlend(2, 0)
	showCharsForEsperAttack(true)
	changeCharPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
end
_1054e7=||do
	setAllCharsSpritePriority(0)
	showCharsForEsperAttack(false)
	for i=1,16 do
		showFrame(31)
	end
	setCharColorPalUpdates(true)
	changeCharPaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	showFrame(31)
	waitForScanline(160)
	setBlend(514, 16)
	for i=1,16 do
		changeCharPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showCharsForEsperAttack(true)
		showFrame(31)
		showCharsForEsperAttack(false)
		changeCharPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(31)
	end
	setAllCharsSpritePriority(3)
	setCharColorPalUpdates(false)
	showEsperAttackCursorSprite(false)
end
_105516=||do
	playSound(0x46)
	setThreadVisible(1, false) -- 160
	setCharColorPalUpdates(true)
	showFrame(15)
	waitForScanline(160)
	setBlend(514, 16)
	setAllCharsSpritePriority(0)
	showEsperAttackCursorSprite(true)
	changeCharPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,16 do
		changeCharPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showCharsForEsperAttack(true)
		showFrame(15)
		changeCharPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showCharsForEsperAttack(false)
		showFrame(15)
	end
	waitForScanline(160)
	setBlend(2, 0)
	showCharsForEsperAttack(true)
	changeCharPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	setThreadVisible(1, true) -- 128
end
_105549=||do
	setAllCharsSpritePriority(0)
	showCharsForEsperAttack(false)
	for i=1,16 do
		showFrame(15)
		setThreadVisible(1, false) -- 160
	end
	setCharColorPalUpdates(true)
	changeCharPaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	showFrame(15)
	waitForScanline(160)
	setBlend(514, 16)
	for i=1,16 do
		changeCharPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showCharsForEsperAttack(true)
		showFrame(15)
		showCharsForEsperAttack(false)
		changeCharPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(15)
	end
	setAllCharsSpritePriority(3)
	setCharColorPalUpdates(false)
	showEsperAttackCursorSprite(false)
	setThreadVisible(1, true) -- 128
end
BattleAnimEffect[238]=||do
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	setAllObjsSpriteData(32)
	setThreadSpriteTilePriorityTo(1)
	for i=1,77 do
		showFrame(31)
	end
	for i=1,2 do
		move(ctx().ent, 4, 8)
		showFrame(0)
		showFrame(0)
		showFrame(0)
		showFrame(0)
		move(ctx().ent, 3, 8)
		showFrame(1)
		showFrame(1)
		showFrame(1)
		showFrame(1)
		showFrame(1)
		showFrame(1)
		showFrame(2)
		showFrame(2)
		showFrame(2)
		showFrame(2)
		showFrame(2)
		showFrame(2)
		move(ctx().ent, 4, 8)
		showFrame(3)
		showFrame(3)
		showFrame(3)
		showFrame(3)
		move(ctx().ent, 3, 8)
		showFrame(4)
		showFrame(4)
		showFrame(4)
		showFrame(4)
		showFrame(4)
		showFrame(4)
		showFrame(5)
		showFrame(5)
		showFrame(5)
		showFrame(5)
		showFrame(5)
		showFrame(5)
	end
	move(ctx().ent, 4, 8)
	for i=1,4 do
		move(ctx().ent, 6, 4)
		showFrame(0)
	end
	move(ctx().ent, 3, 8)
	for i=1,6 do
		move(ctx().ent, 6, 4)
		showFrame(1)
	end
	for i=1,6 do
		move(ctx().ent, 6, 4)
		showFrame(2)
	end
	move(ctx().ent, 4, 8)
	for i=1,4 do
		move(ctx().ent, 6, 4)
		showFrame(3)
	end
	move(ctx().ent, 3, 8)
	for i=1,6 do
		move(ctx().ent, 6, 4)
		showFrame(4)
	end
	for i=1,6 do
		move(ctx().ent, 6, 4)
		showFrame(5)
	end
	endScript()
end
-- Inferno 1
BattleAnimEffect[239]=||do
-- Inferno 1
	setSpeedAndAlign(0, 160)
	moveThreadToThisThreadPos(1)
	_105516()
	waitForScanline(160)
	setBlend(258, 16)
	playSound(0x00) panCenter()
	changeBackgroundPaletteSubAbs{intensity=0x00, red=false, green=true, blue=true}
	initScrollWave(65, 68)
	initScrollWave(65, 131)
	move(ctx().ent, 4, 8)
	for k=0,9+1 do ctx().frameIndexOffset=k
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=false, green=true, blue=true}
		updateScrollWave(194)
		showFrame(0)
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=false, green=true, blue=true}
		updateScrollWave(194)
		showFrame(0)
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=false, green=true, blue=true}
		updateScrollWave(194)
		showFrame(0)
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=false, green=true, blue=true}
		updateScrollWave(194)
		showFrame(0)
	end
	loadBG1AnimPal(0x6c)
	changeSprite2PaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	setThreadVisible(1, true) -- 128
	for i=1,8 do
		showFrame(11)
		rotatePalette(12823)
		updateScrollWave(194)
		changeSprite2PaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
	end
	setThreadVisible(1, false) -- 160
	for i=1,13 do
		changeMonsterPaletteAddAbs{intensity=0x1f, red=true, green=false, blue=false}
		rotatePalette(12823)
		updateScrollWave(194)
		changeSprite2PaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(11)
		changeMonsterPaletteAddAbs{intensity=0x00, red=true, green=false, blue=false}
		rotatePalette(12823)
		updateScrollWave(194)
		changeSprite2PaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(11)
	end
	for i=1,16 do
		changeMonsterPaletteAddAbs{intensity=0x1f, red=true, green=false, blue=false}
		rotatePalette(12823)
		updateScrollWave(194)
		showFrame(11)
		changeMonsterPaletteAddAbs{intensity=0x00, red=true, green=false, blue=false}
		rotatePalette(12823)
		updateScrollWave(194)
		showFrame(11)
	end
	for i=1,33 do
		move(ctx().ent, 6, 4)
		rotatePalette(12567)
		updateScrollWave(194)
		showFrame(11)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='sub', intensity=0x02, red=false, green=true, blue=true}
		updateScrollWave(194)
		showFrame(11)
	end
	initScrollWave(65, 195)
	_105677()
	initScrollWave(65, 193)
	_105677()
	initScrollWave(65, 192)
	updateScrollWave(194)
	return _105549()
end
_105677=||do
	for i=1,8 do
		updateScrollWave(194)
		showFrame(15)
	end
end
-- Inferno 2
BattleAnimEffect[240]=||do
-- Inferno 2
	setSpeedAndAlign(0, 160)
	moveThreadToThisThreadPos(3)
	for i=1,77 do
		showFrame(9)
	end
	for k=0,7+1 do ctx().frameIndexOffset=k
		showFrame(0)
		showFrame(0)
	end
	for k=0,7+1 do ctx().frameIndexOffset=k
		showFrame(0)
		showFrame(0)
	end
	endScript()
end
-- ⚪Cure 0
BattleAnimEffect[236]=||do
-- ⚪Cure 0
	setSpeedAndAlign(32, 32)
	setFixedDrawOrder(1)
	playSoundDefault()
	for k=0,15+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	playSound(0x29)
	showFrame(17)
	showFrame(18)
	showFrame(19)
	showFrame(20)
	showFrame(21)
	showFrame(22)
	showFrame(23)
	showFrame(24)
	showFrame(25)
	endScript()
end
-- 🔴Ultima 1
BattleAnimEffect[231]=||do
-- 🔴Ultima 1
	setSpeedAndAlign(0, 32)
	playSound(0x00) panCenter()
	moveThreadToThisThreadPos(1)
	setFixedDrawOrder(1)
	setAllObjsSpriteData(32)
	circleSeProps(0, 224, 0, 32767, 222, 0)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	initScrollWave(66, 68)
	changeBackgroundPaletteSubAbs{intensity=0x00, red=false, green=true, blue=true}
	for i=1,16 do
		changeBackgroundPaletteSub{func='add', intensity=0x02, red=true, green=true, blue=false}
		updateScrollWave(66)
		showFrame(0)
	end
	for i=1,127 do
		rotatePalette(12566)
		updateScrollWave(66)
		circleMoveAndResize(0, 0, 1)
		waitForScanline(192)
		circleUpdate()
		showFrame(0)
	end
	initScrollWave(64, 64)
	updateScrollWave(66)
	playSound(0xbe) panCenter()
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeSprite2PaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	setThreadVisible(1, true) -- 128
	for i=1,32 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(15)
	end
	endScript()
end
-- 🔴Ultima 2
BattleAnimEffect[232]=||do
-- 🔴Ultima 2
	setSpeedAndAlign(0, 32)
	moveThreadToThisThreadPos(3)
	for i=1,25 do
		showFrame(9)
	end
	setBGScreenPos(66)
	showFrame(0)
	for i=1,43 do
		move(ctx().ent, 6, 6)
		showFrame(9)
	end
	showFrame(0)
	setThreadVisible(3, false) -- 80
	for i=1,75 do
		move(ctx().ent, 6, 6)
		showFrame(0)
	end
	setThreadVisible(3, true) -- 64
	setBGScreenPos(66)
	showFrame(9)
	endScript()
end
-- 🔴Flare 0
BattleAnimEffect[215]=||do
-- 🔴Flare 0
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	if ctx().threadIndex == 1
	or ctx().threadIndex == 3
	then
		for i=1,32 do
			showFrame(31)
		end
		_1057e2()
		_1057e2()
		_1057e2()
		_1057e2()
		_1057e2()
		move(ctx().ent, 5, 32)
		for i=1,8 do
			moveRandomly(63, 63)
			showFrame(6)
			showFrame(7)
			showFrame(8)
			showFrame(9)
			showFrame(10)
			showFrame(11)
			showFrame(12)
			showFrame(13)
			showFrame(14)
		end
		move(ctx().ent, 2, 32)
		moveRandomly(0, 0)
		for i=1,65 do
			showFrame(31)
		end
		playSound(0x13)
		_105842()
		_105842()
		_105842()
		_105842()
		_105842()
	elseif ctx().threadIndex == 2
	or ctx().threadIndex == 4
	then
		for i=1,32 do
			showFrame(31)
		end
		_1057e2()
		_1057e2()
		_1057e2()
		_1057e2()
		_1057e2()
		move(ctx().ent, 5, 16)
		for i=1,8 do
			moveRandomly(31, 31)
			showFrame(6)
			showFrame(7)
			showFrame(8)
			showFrame(9)
			showFrame(10)
			showFrame(11)
			showFrame(12)
			showFrame(13)
			showFrame(14)
		end
		move(ctx().ent, 2, 16)
		moveRandomly(0, 0)
		for i=1,65 do
			showFrame(31)
		end
		_105842()
		_105842()
		_105842()
		_105842()
		_105842()
	elseif ctx().threadIndex == 0 then
		playSound(0x31)
		changeBackgroundPaletteSubAbs{intensity=0x00, red=false, green=true, blue=true}
		for i=1,32 do
			changeBackgroundPaletteSub{func='add', intensity=0x01, red=false, green=true, blue=true}
			showFrame(31)
		end
		_105812()
		_105812()
		_105812()
		_105812()
		_105812()
		playSound(0x89)
		setAnimSpeed(3)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		for k=0,12+1 do ctx().frameIndexOffset=k
			setTargetColorPalToAnimPal()
			showFrame(0)
			setTargetColorPaletteToNormal()
			showFrame(0)
		end
		setAnimSpeed(2)
		for i=1,193 do
			showFrame(15)
		end
		for i=1,32 do
			changeBackgroundPaletteSub{func='sub', intensity=0x01, red=false, green=true, blue=true}
			showFrame(15)
		end
	end
end
_1057e2=||do
	randomizeVectorAngle()
	polarMove(176, 0)
	for i=1,3 do
		polarMove(248, 0)
		showFrame(5)
	end
	for i=1,3 do
		polarMove(248, 0)
		showFrame(4)
	end
	for i=1,3 do
		polarMove(248, 0)
		showFrame(3)
	end
	for i=1,4 do
		polarMove(248, 0)
		showFrame(2)
	end
	for i=1,4 do
		polarMove(248, 0)
		showFrame(1)
	end
	for i=1,5 do
		polarMove(248, 0)
		showFrame(0)
	end
end
_105812=||do
	randomizeVectorAngle()
	polarMove(176, 0)
	for i=1,3 do
		polarMove(248, 0)
		showFrame(5)
	end
	for i=1,3 do
		polarMove(248, 0)
		showFrame(4)
	end
	for i=1,3 do
		polarMove(248, 0)
		showFrame(3)
	end
	for i=1,4 do
		polarMove(248, 0)
		showFrame(2)
	end
	for i=1,4 do
		polarMove(248, 0)
		showFrame(1)
	end
	for i=1,5 do
		polarMove(248, 0)
		showFrame(0)
	end
end
_105842=||do
	randomizeVectorAngle()
	for i=1,3 do
		polarMove(12, 0)
		showFrame(0)
	end
	for i=1,3 do
		polarMove(12, 0)
		showFrame(1)
	end
	for i=1,3 do
		polarMove(12, 0)
		showFrame(2)
	end
	for i=1,3 do
		polarMove(12, 0)
		showFrame(3)
	end
	for i=1,3 do
		polarMove(12, 0)
		showFrame(4)
	end
	for i=1,3 do
		polarMove(12, 0)
		showFrame(5)
	end
end
-- 🔴Bolt 3 0, Giga Volt 0
BattleAnimEffect[234]=||do
-- 🔴Bolt 3 0, Giga Volt 0
	setSpeedAndAlign(16, 0)
	setFixedDrawOrder(1)
	if ctx().threadIndex == 1 then
		showFrame(31)
		move(ctx().ent, 4, 13)
		for k=0,8+1 do ctx().frameIndexOffset=k
			showFrame(0)
		end
	elseif ctx().threadIndex == 2 then
		showFrame(31)
		showFrame(31)
		showFrame(31)
		move(ctx().ent, 3, 13)
		for k=0,8+1 do ctx().frameIndexOffset=k
			showFrame(0)
		end
	elseif ctx().threadIndex == 0 then
		playSoundDefault()
		changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
		setAnimSpeed(2)
		showFrame(0)
		changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
		showFrame(1)
		changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
		showFrame(2)
		changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
		showFrame(3)
		changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
		setTargetColorPalToAnimPal()
		showFrame(4)
		changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
		setTargetColorPaletteToNormal()
		showFrame(5)
		changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
		setTargetColorPalToAnimPal()
		showFrame(6)
		changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
		setTargetColorPaletteToNormal()
		showFrame(7)
		changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=true, blue=true}
		setTargetColorPalToAnimPal()
		showFrame(8)
		setTargetColorPaletteToNormal()
		showFrame(9)
		setAnimSpeed(3)
		updateSpriteLayerPriorityBasedOnTarget()
		showFrame(10)
		setThreadLayer(1)
		for k=0,12+1 do ctx().frameIndexOffset=k
			showFrame(0)
		end
	end
end
-- 🔴Break 1
BattleAnimEffect[227]=||do
-- 🔴Break 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	playSoundDefault()
	initTriangle(0, 0, 80, 0)
	moveTriangleToTargetPosition()
	rotateTriangle2D()
	showFrame(0)
	setThreadVisible(1, false) -- 160
	for i=1,7 do
		modifyTriangle(0, 0, 0, 8)
		rotateTriangle2D()
		showFrame(0)
	end
	for i=1,20 do
		modifyTriangle(0, 0, 252, 8)
		rotateTriangle2D()
		showFrame(0)
	end
	initTriangle(0, 0, 0, 0)
	rotateTriangle2D()
	playSound(0x47)
	_1060ea()
	endScript()
end
-- 🔴Break 0
BattleAnimEffect[226]=||do
-- 🔴Break 0
	setSpeedAndAlign(0, 32)
	circleReset()
	if ctx().threadIndex == 0 then
		polarMove(80, 0)
	elseif ctx().threadIndex == 1 then
		polarMove(80, 32)
	elseif ctx().threadIndex == 2 then
		polarMove(80, 64)
	elseif ctx().threadIndex == 3 then
		polarMove(80, 96)
	elseif ctx().threadIndex == 4 then
		polarMove(80, -128)
	elseif ctx().threadIndex == 5 then
		polarMove(80, -96)
	elseif ctx().threadIndex == 6 then
		polarMove(80, -64)
	elseif ctx().threadIndex == 7 then
		polarMove(80, -32)
	else
		return
	end
	for i=1,7 do
		polarMove(0, 8)
		showFrame(3)
	end
	for i=1,7 do
		polarMove(252, 8)
		showFrame(2)
	end
	for i=1,7 do
		polarMove(252, 8)
		showFrame(1)
	end
	for i=1,7 do
		polarMove(252, 8)
		showFrame(0)
	end
end
-- 🔴Ice 2 0, N. Cross 0
BattleAnimEffect[222]=||do
-- 🔴Ice 2 0, N. Cross 0
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	playSoundDefault()
	for k=0,15+1 do ctx().frameIndexOffset=k
		showFrame(0)
		showFrame(0)
		showFrame(0)
	end
	showFrame(17)
	showFrame(17)
	showFrame(17)
	setTargetColorPalToAnimPal()
	showFrame(18)
	showFrame(18)
	showFrame(18)
	setTargetColorPaletteToNormal()
	showFrame(19)
	showFrame(19)
	showFrame(19)
	setTargetColorPalToAnimPal()
	showFrame(20)
	showFrame(20)
	showFrame(20)
	setTargetColorPaletteToNormal()
	showFrame(21)
	showFrame(21)
	showFrame(21)
	setTargetColorPalToAnimPal()
	showFrame(22)
	showFrame(22)
	showFrame(22)
	setTargetColorPaletteToNormal()
	showFrame(23)
	showFrame(23)
	updateSpriteLayerPriorityBasedOnTarget()
	showFrame(23)
	setThreadLayer(1)
	waitForScanline(160)
	playSound(0x37)
	setBlend(258, 16)
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,16 do
		showFrame(0)
	end
	waitForScanline(160)
	setBlend(258, 18)
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,8 do
		changeSprite2PaletteSub{func='add', intensity=0x04, red=true, green=true, blue=true}
		showFrame(0)
	end
end
-- 🔴Ice 0
BattleAnimEffect[220]=||do
-- 🔴Ice 0
	setSpeedAndAlign(0, 0)
	setFixedDrawOrder(1)
	playSoundDefault()
	for k=0,14+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	setTargetColorPalToAnimPal()
	showFrame(16)
	showFrame(17)
	setTargetColorPaletteToNormal()
	showFrame(18)
	showFrame(19)
	setTargetColorPalToAnimPal()
	playSound(0x18)
	updateSpriteLayerPriorityBasedOnTarget()
	setThreadLayer(1)
	showFrame(0)
	showFrame(0)
	showFrame(1)
	showFrame(1)
	setTargetColorPaletteToNormal()
	showFrame(2)
	showFrame(2)
	showFrame(3)
	showFrame(3)
	showFrame(4)
	showFrame(4)
	showFrame(5)
	showFrame(5)
	endScript()
end
-- 🔴Flare 1, 🔵Mute 1, L.4 Flare 1, Stone 1, Mute 1, Atomic Ray 1, HyperDrive 1, Shrapnel 1, Shock Wave 1, Battle 0
BattleAnimEffect[153]=BattleAnimEffect[195]:=BattleAnimEffect[197]:=BattleAnimEffect[200]:=BattleAnimEffect[202]:=BattleAnimEffect[221]:=BattleAnimEffect[223]:=BattleAnimEffect[225]:=BattleAnimEffect[235]:=BattleAnimEffect[242]:=BattleAnimEffect[356]:=BattleAnimEffect[391]:=BattleAnimEffect[394]:=BattleAnimEffect[405]:=BattleAnimEffect[435]:=BattleAnimEffect[447]:=BattleAnimEffect[483]:=BattleAnimEffect[525]:=BattleAnimEffect[530]:=||do
-- 🔴Flare 1, 🔵Mute 1, L.4 Flare 1, Stone 1, Mute 1, Atomic Ray 1, HyperDrive 1, Shrapnel 1, Shock Wave 1, Battle 0
	setSpeedAndAlign(0, 0)
	endScript()
end
-- 🔴Merton 0
BattleAnimEffect[218]=||do
-- 🔴Merton 0
	setSpeedAndAlign(0, 32)
	for i=1,65 do
		move(ctx().target, 3, 0x02)
		showFrame(31)
		move(ctx().target, 4, 0x02)
		showFrame(31)
	end
	endScript()
end
-- 🔴Merton 2
BattleAnimEffect[217]=||do
-- 🔴Merton 2
	setSpeedAndAlign(0, 160)
	playSound(0x00) panCenter()
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(3)
	changeSprite3PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	showFrame(0)
	setBGScreenPos(65)
	showFrame(0)
	setThreadVisible(3, false) -- 80
	initScrollWave(66, 68)
	for i=1,16 do
		changeSprite3PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		move(ctx().ent, 3, 8)
		updateScrollWave(66)
		showFrame(0)
	end
	for i=1,16 do
		changeSprite3PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		move(ctx().ent, 3, 8)
		updateScrollWave(66)
		showFrame(0)
	end
	for i=1,97 do
		move(ctx().ent, 3, 8)
		updateScrollWave(66)
		showFrame(0)
	end
	for i=1,33 do
		changeSprite3PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		move(ctx().ent, 3, 8)
		updateScrollWave(66)
		showFrame(0)
	end
	initScrollWave(64, 64)
	updateScrollWave(66)
	playSound(0xff)
	setThreadVisible(3, true) -- 64
	setBGScreenPos(65)
	showFrame(9)
	endScript()
end
-- 🔴X-Zone 0
BattleAnimEffect[216]=||do
-- 🔴X-Zone 0
	setSpeedAndAlign(0, 160)
	if not attackHit() then return endScript() end
	clearTargetMonsterSpritePriority()
	for i=1,38 do
		showFrame(31)
	end
	for i=1,19 do
		showFrame(31)
	end
	targetSetVisible(true)
end -- return
-- 🔴X-Zone 2
BattleAnimEffect[210]=||do
-- 🔴X-Zone 2
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	playSound(0x00) panCenter()
	moveThreadToThisThreadPos(3)
	showFrame(0)
	setThreadVisible(3, false) -- 80
	circleSeProps(0, 228, 80, 33023, 222, 0)
	setScrollHDMA(2, 0x07)
	initScrollWave(34, 68)
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeSprite3PaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	for i=1,38 do
		circleMoveAndResize(0, 0, -1)
		circleUpdate()
		updateScrollWave(65)
		changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		changeSprite3PaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		showFrame(0)
	end
	for i=1,19 do
		circleMoveAndResize(0, 0, -2)
		circleUpdate()
		updateScrollWave(65)
		changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		changeSprite3PaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		showFrame(0)
	end
	clear_BG3_HDMA_scrolldata()
	setScrollHDMA(2, 0x05)
	endScript()
end
-- 🔴Quake 1
BattleAnimEffect[209]=||do
-- 🔴Quake 1
	setSpeedAndAlign(0, 160)
	playSound(0x00) panCenter()
	setFixedDrawOrder(1)
	setAllObjsSpriteData(48)
	moveThreadToThisThreadPos(1)
	circleSeProps(0, 16, 2, 32767, 222, 0)
	showFrame(0)
	setThreadVisible(3, false) -- 80
	for i=1,16 do
		scrollBG(1, 0)
		circleMoveAndResize(0, 0, 4)
		circleUpdate()
		showFrame(0)
		scrollBG(-1, 0)
		circleMoveAndResize(0, 0, 4)
		circleUpdate()
		showFrame(0)
	end
	for i=1,33 do
		scrollBG(2, 0)
		move(ctx().ent, 3, 2)
		circleMoveAndResize(2, 0, 0)
		circleUpdate()
		showFrame(0)
		scrollBG(-2, 0)
		move(ctx().ent, 4, 2)
		circleMoveAndResize(-2, 0, 0)
		circleUpdate()
		showFrame(0)
	end
	for i=1,12 do
		scrollBG(1, 0)
		circleMoveAndResize(0, 0, -4)
		circleUpdate()
		showFrame(0)
		scrollBG(-1, 0)
		circleMoveAndResize(0, 0, -4)
		circleUpdate()
		showFrame(0)
	end
	scrollBG(0, 0)
	endScript()
end
-- 🔴Meteor 1
BattleAnimEffect[207]=||do
-- 🔴Meteor 1
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	playSound(0x00) panCenter()
	setAllObjsSpriteData(32)
	moveThreadToThisThreadPos(1)
	circleSeProps(0, 208, 2, 32767, 222, 0)
	showFrame(0)
	setThreadVisible(3, false) -- 80
	changeBackgroundPaletteSubAbs{intensity=0x00, red=false, green=true, blue=true}
	for i=1,16 do
		changeBackgroundPaletteSub{func='add', intensity=0x03, red=false, green=true, blue=true}
		rotatePalette(12567)
		circleMoveAndResize(0, 0, 8)
		circleUpdate()
		showFrame(0)
	end
	for i=1,197 do
		rotatePalette(13079)
		showFrame(0)
	end
	for i=1,33 do
		rotatePalette(13079)
		showFrame(0)
	end
	for i=1,15 do
		changeBackgroundPaletteSub{func='sub', intensity=0x03, red=false, green=true, blue=true}
		rotatePalette(12567)
		circleMoveAndResize(0, 0, -8)
		circleUpdate()
		showFrame(0)
	end
	endScript()
end
-- 🔴Meteor 2
BattleAnimEffect[208]=||do
-- 🔴Meteor 2
	setSpeedAndAlign(0, 160)
	setAllObjsSpriteData(48)
	moveThreadToThisThreadPos(3)
	showFrame(0)
	setThreadVisible(3, false) -- 80
	for i=1,8 do
		showFrame(0)
		showFrame(0)
		showFrame(0)
		showFrame(0)
	end
	for i=1,57 do
		showFrame(0)
		showFrame(0)
		showFrame(0)
		showFrame(0)
	end
	endScript()
end
-- 🔴Meteor 0
BattleAnimEffect[206]=||do
-- 🔴Meteor 0
	setSpeedAndAlign(0, 160)
	for i=1,17 do
		showFrame(31)
	end
	if ctx().threadIndex < 3 then
		for i=1,9 do
			randomizeVectorAngle()
			move(ctx().ent, 2, 8)
			for i=1,2 do
				polarMove(8, 0)
				showFrame(0)
			end
			for i=1,2 do
				polarMove(8, 0)
				showFrame(1)
			end
			for i=1,2 do
				polarMove(8, 0)
				showFrame(2)
			end
			for i=1,2 do
				polarMove(8, 0)
				showFrame(3)
			end
			for i=1,2 do
				polarMove(8, 0)
				showFrame(4)
			end
			for i=1,2 do
				polarMove(16, 0)
				showFrame(5)
			end
			move(ctx().ent, 5, 4)
			for i=1,2 do
				polarMove(16, 0)
				showFrame(6)
			end
			move(ctx().ent, 5, 4)
			for i=1,3 do
				polarMove(16, 0)
				showFrame(7)
			end
			for i=1,3 do
				polarMove(16, 0)
				showFrame(8)
			end
		end
	elseif ctx().threadIndex < 6 then
		for i=1,5 do
			randomizeVectorAngle()
			move(ctx().ent, 2, 8)
			for i=1,2 do
				polarMove(4, 0)
				showFrame(0)
			end
			for i=1,2 do
				polarMove(4, 0)
				showFrame(1)
			end
			for i=1,2 do
				polarMove(6, 0)
				showFrame(2)
			end
			for i=1,3 do
				polarMove(6, 0)
				showFrame(3)
			end
			for i=1,3 do
				polarMove(8, 0)
				showFrame(4)
			end
			for i=1,3 do
				polarMove(8, 0)
				showFrame(5)
			end
			move(ctx().ent, 5, 4)
			for i=1,4 do
				polarMove(12, 0)
				showFrame(6)
			end
			move(ctx().ent, 5, 4)
			for i=1,4 do
				polarMove(12, 0)
				showFrame(7)
			end
			for i=1,4 do
				polarMove(12, 0)
				showFrame(8)
			end
		end
	end
end
-- 🔴Poison 0
BattleAnimEffect[204]=||do
-- 🔴Poison 0
	setSpeedAndAlign(32, 0)
	playSoundDefault()
	for k=0,25+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	endScript()
end
-- 🔴Doom 0, Roulette 0
BattleAnimEffect[205]=||do
-- 🔴Doom 0, Roulette 0
	setSpeedAndAlign(0, 64)
	if not attackHit() then return endScript() end
	playSoundDefault()
	setFixedDrawOrder(1)
	setThreadSpriteTilePriorityTo(2)
	if ctx().threadIndex < 4 then
		move(ctx().ent, 6, 16)
		move(ctx().ent, 4, 4)
	elseif ctx().threadIndex == 4 then
	else
		return
	end
	for i=1,161 do
		move(ctx().ent, 6, 1)
		showFrame(0)
	end
end
-- 🔴Doom 1, Roulette 1
BattleAnimEffect[60]=||do
-- 🔴Doom 1, Roulette 1
	setSpeedAndAlign(0, 32)
	if not attackHit() then return endScript() end
	setTargetSpriteTilePriority()
	if ctx().threadIndex == 4 then
		moveThreadToThisThreadPos(1)
		setThreadVisible(1, false) -- 160
		for i=1,89 do
			move(ctx().ent, 6, 1)
			showFrame(15)
		end
		_105c36()
		moveThreadToThisThreadPos(1)
		setThreadVisible(1, false) -- 160
		showFrame(15)
	elseif ctx().threadIndex == 0 then
		setBGScreenPos(129)
		showFrame(15)
		setBGScreenPos(130)
		showFrame(15)
		setBGScreenPos(131)
		showFrame(15)
		for i=1,89 do
			move(ctx().ent, 6, 1)
			showFrame(0)
		end
		_105c36()
		move(ctx().ent, 1, 32)
		move(ctx().ent, 1, 32)
		move(ctx().ent, 1, 25)
		showFrame(15)
	elseif ctx().threadIndex == 1 then
		setBGScreenPos(129)
		showFrame(15)
		setBGScreenPos(130)
		showFrame(15)
		setBGScreenPos(131)
		showFrame(15)
		for i=1,89 do
			move(ctx().ent, 6, 1)
			showFrame(1)
		end
		_105c36()
		move(ctx().ent, 1, 32)
		move(ctx().ent, 1, 32)
		move(ctx().ent, 1, 25)
		showFrame(15)
	elseif ctx().threadIndex == 2 then
		setBGScreenPos(129)
		showFrame(15)
		setBGScreenPos(130)
		showFrame(15)
		setBGScreenPos(131)
		showFrame(15)
		for i=1,89 do
			move(ctx().ent, 6, 1)
			showFrame(2)
		end
		_105c36()
		move(ctx().ent, 1, 32)
		move(ctx().ent, 1, 32)
		move(ctx().ent, 1, 25)
		showFrame(15)
	elseif ctx().threadIndex == 3 then
		setBGScreenPos(129)
		showFrame(15)
		setBGScreenPos(130)
		showFrame(15)
		setBGScreenPos(131)
		showFrame(15)
		for i=1,89 do
			move(ctx().ent, 6, 1)
			showFrame(3)
		end
		_105c36()
		move(ctx().ent, 1, 32)
		move(ctx().ent, 1, 32)
		move(ctx().ent, 1, 25)
		showFrame(15)
	else
		return
	end
end
_105c36=||do
	setThreadVisible(1, false) -- 160
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,17 do
		move(ctx().ent, 6, 1)
		showFrame(31)
		changeSprite2PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
	end
	setAllObjsSpriteData(48)
	setThreadVisible(1, true) -- 128
end

-- 🔴Bolt 0
BattleAnimEffect[198]=||do
-- 🔴Bolt 0
	setSpeedAndAlign(32, 0)
	setFixedDrawOrder(1)
	setThreadSpriteTilePriorityTo(0)
	move(ctx().ent, 4, 32)
	move(ctx().ent, 4, 32)
	playSoundDefault()
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	setTargetColorPalToAnimPal()
	showFrame(4)
	setTargetColorPaletteToNormal()
	showFrame(5)
	setTargetColorPalToAnimPal()
	showFrame(6)
	setTargetColorPaletteToNormal()
	showFrame(7)
	setTargetColorPalToAnimPal()
	showFrame(8)
	setTargetColorPaletteToNormal()
	showFrame(9)
	setSpriteLayerPriority(1)
	showFrame(10)
	showFrame(11)
	showFrame(12)
	setSpriteLayerPriority(0)
	showFrame(13)
	showFrame(14)
	showFrame(15)
	endScript()
end
-- 🔴Bolt 2 0, Mega Volt 0
BattleAnimEffect[199]=||do
-- 🔴Bolt 2 0, Mega Volt 0
	setSpeedAndAlign(0, 0)
	setFixedDrawOrder(1)
	playSoundDefault()
	for k=0,15+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	setTargetColorPalToAnimPal()
	showFrame(17)
	showFrame(18)
	setTargetColorPaletteToNormal()
	showFrame(19)
	showFrame(20)
	setTargetColorPalToAnimPal()
	showFrame(21)
	showFrame(22)
	setTargetColorPaletteToNormal()
	showFrame(23)
	showFrame(24)
	setTargetColorPalToAnimPal()
	showFrame(25)
	showFrame(26)
	setTargetColorPaletteToNormal()
	setAnimSpeed(5)
	setThreadLayer(1)
	updateSpriteLayerPriorityBasedOnTarget()
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	endScript()
end
-- 🔴Fire 2 0
BattleAnimEffect[194]=||do
-- 🔴Fire 2 0
	setSpeedAndAlign(48, 0)
	setFixedDrawOrder(1)
	playSoundDefault()
	showFrame(0)
	showFrame(1)
	setTargetColorPalToAnimPal()
	showFrame(2)
	setTargetColorPaletteToNormal()
	showFrame(3)
	setTargetColorPalToAnimPal()
	showFrame(4)
	setThreadLayer(1)
	updateSpriteLayerPriorityBasedOnTarget()
	move(ctx().ent, 3, 10)
	showFrame(0)
	setTargetColorPaletteToNormal()
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	endScript()
end
-- 🔴Fire 0, Blaze 0
BattleAnimEffect[193]=||do
-- 🔴Fire 0, Blaze 0
	setSpeedAndAlign(64, 0)
	setThreadSpriteTilePriorityTo(0)
	if ctx().threadIndex == 0
	or ctx().threadIndex == 1
	then
		if ctx().threadIndex == 0 then
			playSoundDefault()
			setTargetColorPalToAnimPal()
			move(ctx().ent, 4, 26)
		end
		for k=0,3+1 do ctx().frameIndexOffset=k
			showFrame(0)
			setTargetColorPaletteToNormal()
		end
	elseif ctx().threadIndex == 2 then
		move(ctx().ent, 3, 26)
		for k=0,3+1 do ctx().frameIndexOffset=k
			showFrame(0)
		end
	end
end
-- 🔵Dispel 0
BattleAnimEffect[190]=||do
-- 🔵Dispel 0
	setSpeedAndAlign(0, 32)
	_105f25()
	circleReset()
	if ctx().threadIndex == 0 then
		setFixedDrawOrder(1)
		moveToPolar(0x28, 0x00)
	elseif ctx().threadIndex == 1 then
		moveToPolar(0x28, 0x2a)
	elseif ctx().threadIndex == 2 then
		moveToPolar(0x28, 0x54)
	elseif ctx().threadIndex == 3 then
		moveToPolar(0x28, 0x7e)
	elseif ctx().threadIndex == 4 then
		moveToPolar(0x28, 0xa8)
	elseif ctx().threadIndex == 5 then
		moveToPolar(0x28, 0xd2)
	else
		return
	end
	for i=1,65 do
		moveToPolar(0x00, 0xfa)
		updateRotatingSpriteLayerPriority()
		waitAndIncFrame(4, 3)
		showFrame(0)
	end
	unpauseLayer(128)
	for i=1,21 do
		move(ctx().ent, 6, 8)
		moveToPolar(0x06, 0xfa)
		updateRotatingSpriteLayerPriority()
		waitAndIncFrame(4, 3)
		showFrame(0)
	end
end
-- 🔵Dispel 1
BattleAnimEffect[191]=||do
-- 🔵Dispel 1
	setSpeedAndAlign(0, 32)
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	for i=1,6 do
		rotatePalette(12823)
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	for i=1,6 do
		rotatePalette(12823)
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(1)
	end
	for i=1,6 do
		rotatePalette(12823)
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(2)
	end
	for i=1,6 do
		rotatePalette(12823)
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(3)
	end
	for i=1,33 do
		rotatePalette(12823)
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(4)
	end
	endScript()
end
-- 🔵Warp 1, WARP_STONE 1
BattleAnimEffect[188]=||do
-- 🔵Warp 1, WARP_STONE 1
	setSpeedAndAlign(64, 32)
	if not attackHit() then return end
	playSound(0x00) panCenter()
	showFrame(15)
	setMosaic(0x13)
	showFrame(15)
	setMosaic(0x23)
	showFrame(15)
	setMosaic(0x33)
	showFrame(15)
	setMosaic(0x43)
	showFrame(15)
	setMosaic(0x53)
	showFrame(15)
	setMosaic(0x63)
	showFrame(15)
	setMosaic(0x73)
	showFrame(15)
	setMosaic(0x93)
	showFrame(15)
	setMosaic(0xa3)
	showFrame(15)
	setMosaic(0xb3)
	showFrame(15)
	setMosaic(0xc3)
	showFrame(15)
	setMosaic(0xd3)
	showFrame(15)
	setMosaic(0xe3)
	showFrame(15)
	setMosaic(0xf3)
	setAnimSpeed(3)
	for i=1,16 do
		decrScreenBrightness()
		showFrame(15)
	end
end
-- 🔵Vanish 1
BattleAnimEffect[185]=||do
-- 🔵Vanish 1
	setSpeedAndAlign(48, 32)
	playSoundDefault()
	for k=0,6+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	showFrame(7)
	showFrame(7)
	showFrame(7)
	showFrame(7)
	showFrame(7)
	showFrame(7)
	playSound(0x47)
	for k=0,6+1 do ctx().frameIndexOffset=k
		showFrame(8)
	end
	if not attackHit() then return end
	makeTargetVanish()
end -- return
-- 🔵Quick 0
BattleAnimEffect[189]=||do
-- 🔵Quick 0
	setSpeedAndAlign(64, 32)
	setFixedDrawOrder(1)
	playSoundDefault()
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	showFrame(5)
	showFrame(6)
	showFrame(7)
	playSound(0x40)
	showFrame(8)
	showFrame(9)
	showFrame(10)
	showFrame(11)
	showFrame(12)
	endScript()
end
-- TekBarrier 2
BattleAnimEffect[184]=||do
-- TekBarrier 2
	setSpeedAndAlign(0, 32)
	showFrame(0)
	setThreadVisible(3, false) -- 80
	for i=1,97 do
		showFrame(0)
	end
	endScript()
end
-- TekBarrier 0
BattleAnimEffect[182]=||do
-- TekBarrier 0
	setSpeedAndAlign(48, 32)
	move(ctx().ent, 5, 16)
	moveRandomly(31, 31)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	showFrame(5)
	showFrame(6)
	showFrame(7)
	showFrame(8)
	showFrame(9)
	showFrame(10)
	endScript()
end
-- TekBarrier 1
BattleAnimEffect[183]=||do
-- TekBarrier 1
	setSpeedAndAlign(0, 32)
	playSoundDefault()
	setFixedDrawOrder(1)
	initTriangle(0, 0, 0, 0)
	moveTriangleToTargetPosition()
	rotateTriangle2D()
	showFrame(0)
	setThreadVisible(1, false) -- 160
	for i=1,49 do
		modifyTriangle(0, 0, 2, 8)
		rotateTriangle2D()
		rotatePalette(13078)
		showFrame(0)
	end
	for i=1,49 do
		modifyTriangle(0, 0, 254, 8)
		rotateTriangle2D()
		rotatePalette(13078)
		showFrame(0)
	end
	endScript()
end
-- 🔵Rflect 0
BattleAnimEffect[180]=||do
-- 🔵Rflect 0
	setSpeedAndAlign(32, 32)
	for i=1,3 do
		playSoundDefault()
		showFrame(0)
		showFrame(1)
		showFrame(2)
		showFrame(3)
	end
	endScript()
end
-- 🔵Shell 1
BattleAnimEffect[181]=||do
-- 🔵Shell 1
	setSpeedAndAlign(0, 32)
	playSoundDefault()
	setFixedDrawOrder(1)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	for i=1,65 do
		rotatePalette{numcolors=6, offset=1, speed=3, paletteIndex=1}
		showFrame(0)
	end
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,33 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette{numcolors=6, offset=1, speed=3, paletteIndex=1}
		showFrame(0)
	end
	endScript()
end
-- 🔵Imp 0
BattleAnimEffect[178]=||do
-- 🔵Imp 0
	setSpeedAndAlign(32, 32)
	setThreadSpriteTilePriorityTo(0)
	move(ctx().ent, 5, 17)
	playSoundDefault()
	moveRandomly(31, 31)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	showFrame(5)
	unpauseLayer(128)
	endScript()
end
-- 🔵Imp 1
BattleAnimEffect[179]=||do
-- 🔵Imp 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	circleSeProps(128, 128, 0, 12543, 255, 0)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	moveCircleToTarget()
	playSound(0x38)
	for i=1,45 do
		circleMoveAndResize(0, 0, 1)
		circleUpdate()
		showFrame(0)
	end
	setTargetSpriteTilePriority()
	if not attackHit() then
		for i=1,45 do
			circleMoveAndResize(0, 0, -1)
			circleUpdate()
			showFrame(0)
		end
	else
		makeTargetImp()
		for i=1,45 do
			circleMoveAndResize(0, 0, -1)
			circleUpdate()
			showFrame(0)
		end
	end
end
-- 🔵Float 0
BattleAnimEffect[177]=||do
-- 🔵Float 0
	setSpeedAndAlign(64, 32)
	setFixedDrawOrder(1)
	playSoundDefault()
	for k=0,7+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
end
_105f25=||do
	if ctx().threadIndex == 0 then
		playSoundDefault()
	end
end
-- 🔵Stop 0
BattleAnimEffect[174]=||do
-- 🔵Stop 0
	setSpeedAndAlign(48, 32)
	playSoundDefault()
	for k=0,15+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	playSound(0x29)
	showFrame(17)
	showFrame(18)
	showFrame(19)
	endScript()
end
-- 🔵Haste 0, 🔵Haste2 0
BattleAnimEffect[172]=||do
-- 🔵Haste 0, 🔵Haste2 0
	setSpeedAndAlign(32, 32)
	playSoundDefault()
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	showFrame(5)
	showFrame(6)
	showFrame(7)
	showFrame(8)
	showFrame(9)
	showFrame(10)
	showFrame(15)
	showFrame(16)
	showFrame(17)
	showFrame(18)
	showFrame(11)
	showFrame(12)
	showFrame(13)
	showFrame(14)
	showFrame(15)
	showFrame(16)
	showFrame(17)
	showFrame(18)
	showFrame(9)
	showFrame(8)
	showFrame(7)
	showFrame(5)
	showFrame(4)
	showFrame(3)
	showFrame(2)
	showFrame(1)
	showFrame(0)
	endScript()
end
-- 🔵Haste 2, 🔵Haste2 2, ⚪Antdot 2, ⚪Regen 2
BattleAnimEffect[173]=BattleAnimEffect[192]:=||do
-- 🔵Haste 2, 🔵Haste2 2, ⚪Antdot 2, ⚪Regen 2
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	playSoundDefault()
	moveThreadToThisThreadPos(3)
	waitForScanline(160)
	setMainScreenDesignation(19)
	changeSprite3PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	showFrame(0)
	setBGScreenPos(65)
	showFrame(0)
	setThreadVisible(3, false) -- 80
	waitForScanline(160)
	setMainScreenDesignation(23)
	for i=1,32 do
		move(ctx().ent, 3, 1)
		changeSprite3PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	for i=1,65 do
		move(ctx().ent, 3, 1)
		showFrame(0)
	end
	for i=1,32 do
		move(ctx().ent, 3, 1)
		changeSprite3PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	setThreadVisible(3, true) -- 64
	setBGScreenPos(65)
	showFrame(9)
end
-- 🔵Slow 1, 🔵Haste 1, 🔵Bserk 1, ⚪Antdot 1, ⚪Regen 1, Dispatch 1, Slash 1, Bum Rush 1, Dischord 1, X_POTION 1, X_ETHER 1, REVIVIFY 1, EYEDROP 1
BattleAnimEffect[59]=||do
-- 🔵Slow 1, 🔵Haste 1, 🔵Bserk 1, ⚪Antdot 1, ⚪Regen 1, Dispatch 1, Slash 1, Bum Rush 1, Dischord 1, X_POTION 1, X_ETHER 1, REVIVIFY 1, EYEDROP 1
	setSpeedAndAlign(0, 32)
	updateSpriteLayerPriorityBasedOnTarget()
	setTargetSpriteTilePriority()
	if ctx().threadIndex == 0 then
		for i=1,129 do
			showFrame(0)
			targetSetVisible(false)
		end
		targetSetVisible(true)
		showFrame(0)
		showFrame(0)
	elseif ctx().threadIndex == 1 then
		for i=1,129 do
			showFrame(1)
			targetSetVisible(false)
		end
		targetSetVisible(true)
		showFrame(1)
		showFrame(1)
	elseif ctx().threadIndex == 2 then
		for i=1,129 do
			showFrame(2)
			targetSetVisible(false)
		end
		targetSetVisible(true)
		showFrame(2)
		showFrame(2)
	elseif ctx().threadIndex == 3 then
		for i=1,129 do
			showFrame(3)
			targetSetVisible(false)
		end
		targetSetVisible(true)
		showFrame(3)
		showFrame(3)
	end
end
_105fdf=||do
	move(ctx().ent, 3, 1)
	changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
	setBGScreenPos(128)
	showFrame(0)
	move(ctx().ent, 3, 1)
	changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
	setBGScreenPos(129)
	showFrame(2)
end
_105fee=||do
	move(ctx().ent, 3, 1)
	changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
	setBGScreenPos(128)
	showFrame(1)
	move(ctx().ent, 3, 1)
	changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
	setBGScreenPos(129)
	showFrame(3)
end
_105ffd=||do
	move(ctx().ent, 3, 1)
	changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
	setBGScreenPos(128)
	showFrame(0)
	move(ctx().ent, 3, 1)
	changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
	setBGScreenPos(129)
	showFrame(2)
end
_10600c=||do
	move(ctx().ent, 3, 1)
	changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
	setBGScreenPos(128)
	showFrame(1)
	move(ctx().ent, 3, 1)
	changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
	setBGScreenPos(129)
	showFrame(3)
end
-- 🔵Muddle 1, L.3 Muddle 1
BattleAnimEffect[171]=||do
-- 🔵Muddle 1, L.3 Muddle 1
	setSpeedAndAlign(0, 32)
	setAllObjsSpriteData(32)
	setFixedDrawOrder(1)
	playSoundDefault()
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	moveThreadToThisThreadPos(1)
	for i=1,16 do
		_105fdf()
		_105fdf()
		_105fee()
		_105fee()
	end
	for i=1,8 do
		_105ffd()
		_105ffd()
		_10600c()
		_10600c()
	end
	setBGScreenPos(129)
	showFrame(15)
	endScript()
end
-- 🔵Muddle 0, L.3 Muddle 0, Confusion 0
BattleAnimEffect[170]=||do
-- 🔵Muddle 0, L.3 Muddle 0, Confusion 0
	setSpeedAndAlign(16, 64)
	setThreadSpriteTilePriorityTo(2)
	if ctx().threadIndex == 0 then
		playSoundDefault()
		polarInit()
		moveToPolar(0x30, 0x40)
		_1060c5()
		_1060c5()
		_1060a0()
		_1060a0()
	elseif ctx().threadIndex == 1 then
		polarInit()
		moveToPolar(0x30, 0x80)
		_1060c5()
		_1060a0()
		_1060a0()
		_1060c5()
	elseif ctx().threadIndex == 2 then
		polarInit()
		moveToPolar(0x30, 0xc0)
		_1060a0()
		_1060a0()
		_1060c5()
		_1060c5()
	elseif ctx().threadIndex == 3 then
		polarInit()
		moveToPolar(0x30, 0x00)
		_1060a0()
		_1060c5()
		_1060c5()
		_1060a0()
	end
end
_1060a0=||do
	for i=1,4 do
		showFrame(2)
		moveToPolar(0x00, 0x04)
		updateRotatingSpriteLayerPriority()
	end
	for i=1,4 do
		showFrame(3)
		moveToPolar(0x00, 0x04)
		updateRotatingSpriteLayerPriority()
	end
	for i=1,4 do
		showFrame(2)
		moveToPolar(0x00, 0x04)
		updateRotatingSpriteLayerPriority()
	end
	for i=1,4 do
		showFrame(3)
		moveToPolar(0x00, 0x04)
		updateRotatingSpriteLayerPriority()
	end
end
_1060c5=||do
	for i=1,4 do
		showFrame(0)
		moveToPolar(0x00, 0x04)
		updateRotatingSpriteLayerPriority()
	end
	for i=1,4 do
		showFrame(1)
		moveToPolar(0x00, 0x04)
		updateRotatingSpriteLayerPriority()
	end
	for i=1,4 do
		showFrame(0)
		moveToPolar(0x00, 0x04)
		updateRotatingSpriteLayerPriority()
	end
	for i=1,4 do
		showFrame(1)
		moveToPolar(0x00, 0x04)
		updateRotatingSpriteLayerPriority()
	end
end
_1060ea=||do
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	for i=1,33 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(15)
	end
end
-- 🔵Rasp 2
BattleAnimEffect[165]=||do
-- 🔵Rasp 2
	setSpeedAndAlign(16, 32)
	playSoundDefault()
	setFixedDrawOrder(1)
	circleSeProps(128, 128, 46, 12543, 255, 0)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	moveCircleToTarget()
	circleUpdate()
	for i=1,45 do
		circleMoveAndResize(0, 0, -1)
		circleUpdate()
		showFrame(0)
	end
	setThreadVisible(1, true) -- 128
	for i=1,16 do
		showFrame(15)
	end
	playSound(0x0b)
	endScript()
end
-- 🔵Rasp 0
BattleAnimEffect[166]=||do
-- 🔵Rasp 0
	setSpeedAndAlign(0, 32)
	_106174()
	_106174()
	_106174()
	_106174()
	_106174()
	for i=1,65 do
		showFrame(31)
	end
	_10614e()
	_10614e()
	_10614e()
	endScript()
end
_10614e=||do
	randomizeVectorAngle()
	for i=1,3 do
		polarMove(12, 0)
		showFrame(0)
	end
	for i=1,3 do
		polarMove(12, 0)
		showFrame(1)
	end
	for i=1,3 do
		polarMove(12, 0)
		showFrame(2)
	end
	for i=1,3 do
		polarMove(12, 0)
		showFrame(3)
	end
	for i=1,3 do
		polarMove(12, 0)
		showFrame(4)
	end
end
_106174=||do
	randomizeVectorAngle()
	polarMove(128, 0)
	for i=1,3 do
		polarMove(248, 4)
		showFrame(4)
	end
	for i=1,3 do
		polarMove(248, 4)
		showFrame(3)
	end
	for i=1,3 do
		polarMove(248, 4)
		showFrame(2)
	end
	for i=1,3 do
		polarMove(248, 4)
		showFrame(1)
	end
	for i=1,3 do
		polarMove(248, 4)
		showFrame(0)
	end
end
-- 🔵Slow 0, 🔵Slow 2 0
BattleAnimEffect[164]=||do
-- 🔵Slow 0, 🔵Slow 2 0
	setSpeedAndAlign(0, 32)
	setThreadFacingDirToMatchAttacker()
	setFixedDrawOrder(1)
	if ctx().threadIndex == 0 then
		playSoundDefault()
		for i=1,9 do
			showFrame(31)
		end
		polarMove(0, 0)
	elseif ctx().threadIndex == 1 then
		showFrame(31)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		polarMove(0, 64)
	elseif ctx().threadIndex == 2 then
		showFrame(31)
		showFrame(31)
		showFrame(31)
		polarMove(0, -128)
	elseif ctx().threadIndex == 3 then
		polarMove(0, -64)
	else
		return
	end
	for i=1,8 do
		polarMove(1, 12)
		showFrame(0)
	end
	for i=1,8 do
		polarMove(1, 12)
		showFrame(1)
	end
	for i=1,8 do
		polarMove(1, 12)
		showFrame(2)
	end
	for i=1,8 do
		polarMove(1, 12)
		showFrame(3)
	end
	for i=1,8 do
		polarMove(0, 10)
		showFrame(4)
	end
	for i=1,8 do
		polarMove(0, 8)
		showFrame(4)
	end
	for i=1,8 do
		polarMove(0, 4)
		showFrame(4)
	end
	for i=1,8 do
		polarMove(0, 1)
		showFrame(4)
	end
	for i=1,33 do
		showFrame(4)
	end
end
-- 🔵Scan 0, Targetting 0
BattleAnimEffect[162]=||do
-- 🔵Scan 0, Targetting 0
	setSpeedAndAlign(0, 32)
	for i=1,33 do
		showFrame(31)
	end
	setAnimSpeed(7)
	setThreadSpriteTilePriorityTo(3)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	showFrame(5)
	showFrame(6)
	setAnimSpeed(2)
	for i=1,65 do
		showFrame(7)
	end
	endScript()
end
-- 🔵Scan 1, Targetting 1
BattleAnimEffect[163]=||do
-- 🔵Scan 1, Targetting 1
	setSpeedAndAlign(0, 32)
	playSoundDefault()
	setFixedDrawOrder(1)
	circleSeProps(128, 128, 0, 8447, 255, 0)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	moveCircleToTarget()
	for i=1,33 do
		circleMoveAndResize(0, 0, 1)
		circleUpdate()
		rotatePalette(13077)
		showFrame(0)
	end
	for i=1,65 do
		rotatePalette(13077)
		showFrame(0)
	end
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,31 do
		circleMoveAndResize(0, 0, -1)
		circleUpdate()
		rotatePalette(13077)
		showFrame(0)
	end
	endScript()
end
-- 🔴Drain 0, 🔵Osmose 0, Raid 0
BattleAnimEffect[186]=||do
-- 🔴Drain 0, 🔵Osmose 0, Raid 0
	setSpeedAndAlign(0, 32)
	if ctx().threadIndex == 0 then
		for i=1,15 do
			showFrame(31)
		end
		playSoundDefault()
		polarMove(124, 0)
	elseif ctx().threadIndex == 1 then
		for i=1,12 do
			showFrame(31)
		end
		polarMove(124, 42)
	elseif ctx().threadIndex == 2 then
		for i=1,9 do
			showFrame(31)
		end
		polarMove(124, 84)
	elseif ctx().threadIndex == 3 then
		for i=1,6 do
			showFrame(31)
		end
		polarMove(124, 126)
	elseif ctx().threadIndex == 4 then
		showFrame(31)
		showFrame(31)
		showFrame(31)
		polarMove(124, -88)
	elseif ctx().threadIndex == 5 then
		polarMove(124, -46)
	else
		return
	end
	for i=1,32 do
		polarMove(252, 8)
		showFrame(4)
	end
	if ctx().threadIndex == 0 then
		setVecFromTargetCenterToAttacker()
		repeat
			showFrame(4)
		until moveAlongVecUntil(8)
		unpauseLayer(128)
		setAttackerSprite(0, 0)
		return
	elseif ctx().threadIndex == 1 then
		showFrame(31)
		showFrame(31)
		showFrame(31)
	elseif ctx().threadIndex == 2 then
		for i=1,6 do
			showFrame(31)
		end
	elseif ctx().threadIndex == 3 then
		for i=1,9 do
			showFrame(31)
		end
	elseif ctx().threadIndex == 4 then
		for i=1,12 do
			showFrame(31)
		end
	elseif ctx().threadIndex == 5 then
		for i=1,15 do
			showFrame(31)
		end
	else
		return
	end
	setAnimSpeed(3)
	for i=1,2 do
		moveToFirstThread()
		showFrame(4)
		showFrame(3)
		showFrame(2)
		showFrame(1)
		showFrame(0)
	end
	moveToTargetPos()
	moveToAttacker_85()
	move(ctx().ent, 5, 16)
	setAnimSpeed(5)
	for i=1,3 do
		moveRandomly(31, 31)
		showFrame(5)
		showFrame(6)
		showFrame(7)
	end
end
-- 🔴Drain 1, 🔵Osmose 1, Raid 1
BattleAnimEffect[187]=||do
-- 🔴Drain 1, 🔵Osmose 1, Raid 1
	setSpeedAndAlign(0, 32)
	playSound(0x34)
	moveToAttacker_85()
	updateSpriteLayerPriorityBasedOnAttacker()
	circleSeProps(128, 128, 0, 8447, 255, 0)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	circleMoveToAttacker()
	for i=1,9 do
		circleMoveAndResize(0, 0, 4)
		circleUpdate()
		rotatePalette(13077)
		showFrame(0)
	end
	for i=1,33 do
		rotatePalette(13077)
		showFrame(0)
	end
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,8 do
		circleMoveAndResize(0, 0, -4)
		circleUpdate()
		rotatePalette(13077)
		showFrame(0)
	end
	endScript()
end
BattleAnimEffect[160]=||do
	setSpeedAndAlign(0, 32)
	if ctx().threadIndex == 0 then
		playSoundDefault()
		moveToAttacker_85()
		for i=1,5 do
			setFixedDrawOrder(1)
			setAttackerSprite(7, 7)
			showFrame(4)
			move(ctx().ent, 3, 8)
		end
		gravBombCalcVec()
		showFrame(4)
		moveVecGravBomb(8, 3)
		unpauseLayer(128)
		setAttackerSprite(0, 0)
		return
	elseif ctx().threadIndex >= 6 then
		return
	end
	setAnimSpeed(4)
	for i=1,2 do
		moveToFirstThread()
		showFrame(4)
		showFrame(3)
		showFrame(2)
		showFrame(1)
		showFrame(0)
	end
	moveToTargetPos()
	move(ctx().ent, 5, 16)
	setAnimSpeed(6)
	for i=1,5 do
		moveRandomly(31, 31)
		showFrame(5)
		showFrame(6)
		showFrame(7)
	end
end
BattleAnimEffect[161]=||do
	setSpeedAndAlign(0, 32)
	playSound(0x34)
	circleSeProps(128, 128, 0, 8447, 255, 0)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	moveCircleToTarget()
	for i=1,33 do
		circleMoveAndResize(0, 0, 1)
		circleUpdate()
		rotatePalette(13077)
		showFrame(0)
	end
	for i=1,33 do
		rotatePalette(13077)
		showFrame(0)
	end
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,31 do
		circleMoveAndResize(0, 0, -1)
		circleUpdate()
		rotatePalette(13077)
		showFrame(0)
	end
	endScript()
end
-- ⚪Life 3 0
BattleAnimEffect[155]=||do
-- ⚪Life 3 0
	setSpeedAndAlign(0, 32)
	if ctx().threadIndex == 0 then
		setFixedDrawOrder(1)
		playSoundDefault()
		move(ctx().ent, 7, 32)
		showFrame(0)
		showFrame(0)
		showFrame(0)
		showFrame(0)
		showFrame(1)
		showFrame(1)
		showFrame(1)
		showFrame(1)
		showFrame(2)
		showFrame(2)
		showFrame(2)
		showFrame(2)
		showFrame(3)
		showFrame(3)
		showFrame(3)
		showFrame(3)
		showFrame(4)
		showFrame(4)
		showFrame(4)
		showFrame(4)
		for i=1,2 do
			move(ctx().ent, 0, 1)
			showFrame(5)
			move(ctx().ent, 0, 1)
			showFrame(5)
			move(ctx().ent, 0, 1)
			showFrame(5)
			move(ctx().ent, 0, 1)
			showFrame(5)
			move(ctx().ent, 0, 1)
			showFrame(6)
			move(ctx().ent, 0, 1)
			showFrame(6)
			move(ctx().ent, 0, 1)
			showFrame(6)
			move(ctx().ent, 0, 1)
			showFrame(6)
			move(ctx().ent, 0, 1)
			showFrame(7)
			move(ctx().ent, 0, 1)
			showFrame(7)
			move(ctx().ent, 0, 1)
			showFrame(7)
			move(ctx().ent, 0, 1)
			showFrame(7)
			move(ctx().ent, 0, 1)
			showFrame(8)
			move(ctx().ent, 0, 1)
			showFrame(8)
			move(ctx().ent, 0, 1)
			showFrame(8)
			move(ctx().ent, 0, 1)
			showFrame(8)
		end
	elseif ctx().threadIndex == 1 then
		move(ctx().ent, 5, 32)
		showFrame(0)
		showFrame(0)
		showFrame(0)
		showFrame(0)
		showFrame(1)
		showFrame(1)
		showFrame(1)
		showFrame(1)
		showFrame(2)
		showFrame(2)
		showFrame(2)
		showFrame(2)
		showFrame(3)
		showFrame(3)
		showFrame(3)
		showFrame(3)
		showFrame(4)
		showFrame(4)
		showFrame(4)
		showFrame(4)
		for i=1,2 do
			move(ctx().ent, 2, 1)
			showFrame(5)
			move(ctx().ent, 2, 1)
			showFrame(5)
			move(ctx().ent, 2, 1)
			showFrame(5)
			move(ctx().ent, 2, 1)
			showFrame(5)
			move(ctx().ent, 2, 1)
			showFrame(6)
			move(ctx().ent, 2, 1)
			showFrame(6)
			move(ctx().ent, 2, 1)
			showFrame(6)
			move(ctx().ent, 2, 1)
			showFrame(6)
			move(ctx().ent, 2, 1)
			showFrame(7)
			move(ctx().ent, 2, 1)
			showFrame(7)
			move(ctx().ent, 2, 1)
			showFrame(7)
			move(ctx().ent, 2, 1)
			showFrame(7)
			move(ctx().ent, 2, 1)
			showFrame(8)
			move(ctx().ent, 2, 1)
			showFrame(8)
			move(ctx().ent, 2, 1)
			showFrame(8)
			move(ctx().ent, 2, 1)
			showFrame(8)
		end
	else
		return
	end
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	setThreadLayer(1)
	showFrame(8)
	setThreadLayer(0)
	showFrame(31)
	setThreadLayer(1)
	for i=1,3 do
		changeSprite2PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		showFrame(5)
		showFrame(5)
		changeSprite2PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		showFrame(5)
		showFrame(5)
		changeSprite2PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		showFrame(6)
		showFrame(6)
		changeSprite2PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		showFrame(6)
		showFrame(6)
		changeSprite2PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		showFrame(7)
		showFrame(7)
		changeSprite2PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		showFrame(7)
		showFrame(7)
		changeSprite2PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		showFrame(8)
		showFrame(8)
		changeSprite2PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		showFrame(8)
		showFrame(8)
	end
	showFrame(15)
	setThreadLayer(0)
end
-- ⚪Life 0, Fallen One 0
BattleAnimEffect[154]=||do
-- ⚪Life 0, Fallen One 0
	setSpeedAndAlign(0, 32)
	setThreadFacingDirToMatchAttacker()
	if ctx().threadIndex == 0 then
		setFixedDrawOrder(1)
		playSoundDefault()
		move(ctx().ent, 5, 32)
		move(ctx().ent, 5, 32)
		move(ctx().ent, 5, 32)
		move(ctx().ent, 5, 32)
		polarMove(16, 8)
		for i=1,64 do
			move(ctx().ent, 2, 2)
			polarMove(0, 8)
			showFrame(1)
		end
		playSound(0x8d)
		setAnimSpeed(5)
		showFrame(2)
		showFrame(2)
		showFrame(3)
		showFrame(3)
		showFrame(4)
		showFrame(4)
		showFrame(5)
		showFrame(5)
		showFrame(6)
		showFrame(6)
		showFrame(7)
		showFrame(7)
		showFrame(8)
		showFrame(9)
		showFrame(10)
		showFrame(11)
		showFrame(12)
		showFrame(13)
		showFrame(14)
		showFrame(15)
		return
	elseif ctx().threadIndex >= 6 then
		return
	end
	setAnimSpeed(7)
	for i=1,4 do
		moveToFirstThread()
		showFrame(1)
		showFrame(1)
		showFrame(0)
		showFrame(0)
	end
end
-- ⚪Life 2 0, THROW_ARISE 0
BattleAnimEffect[113]=||do
-- ⚪Life 2 0, THROW_ARISE 0
	setSpeedAndAlign(0, 32)
	setThreadFacingDirToMatchAttacker()
	if ctx().threadIndex == 0 then
		setFixedDrawOrder(1)
		playSoundDefault()
		move(ctx().ent, 5, 32)
		move(ctx().ent, 5, 32)
		move(ctx().ent, 5, 32)
		move(ctx().ent, 5, 32)
		polarMove(16, 8)
		for i=1,64 do
			move(ctx().ent, 2, 2)
			polarMove(0, 8)
			showFrame(1)
		end
		setAnimSpeed(5)
		showFrame(2)
		showFrame(2)
		showFrame(3)
		showFrame(3)
		showFrame(4)
		showFrame(4)
		showFrame(5)
		showFrame(5)
		showFrame(6)
		showFrame(6)
		showFrame(7)
		showFrame(7)
		polarMove(240, 0)
		move(ctx().ent, 5, 9)
		moveRandomly(15, 15)
		showFrame(8)
		showFrame(9)
		showFrame(10)
		showFrame(11)
		showFrame(12)
		showFrame(13)
		showFrame(14)
		showFrame(15)
		showFrame(5)
		showFrame(6)
		showFrame(7)
		showFrame(5)
		showFrame(6)
		showFrame(7)
		showFrame(8)
		showFrame(9)
		showFrame(10)
		showFrame(11)
		showFrame(12)
		showFrame(13)
		showFrame(14)
		showFrame(15)
	elseif ctx().threadIndex == 1
	or ctx().threadIndex == 4
	then
		setAnimSpeed(7)
		for i=1,4 do
			moveToFirstThread()
			showFrame(1)
			showFrame(1)
			showFrame(0)
			showFrame(0)
		end
		setAnimSpeed(5)
		move(ctx().ent, 5, 16)
		for i=1,2 do
			moveRandomly(31, 31)
			showFrame(5)
			showFrame(6)
			showFrame(7)
			showFrame(5)
			showFrame(6)
			showFrame(7)
			showFrame(8)
			showFrame(9)
			showFrame(10)
			showFrame(11)
			showFrame(12)
			showFrame(13)
			showFrame(14)
			showFrame(15)
		end
	elseif ctx().threadIndex == 2
	or ctx().threadIndex == 3
	or ctx().threadIndex == 5
	then
		setAnimSpeed(7)
		for i=1,4 do
			moveToFirstThread()
			showFrame(1)
			showFrame(1)
			showFrame(0)
			showFrame(0)
		end
		setAnimSpeed(5)
		move(ctx().ent, 5, 32)
		for i=1,2 do
			moveRandomly(63, 63)
			showFrame(8)
			showFrame(9)
			showFrame(10)
			showFrame(11)
			showFrame(12)
			showFrame(13)
			showFrame(14)
			showFrame(15)
		end
	end
end
-- ⚪Remedy 0
BattleAnimEffect[157]=||do
-- ⚪Remedy 0
	setSpeedAndAlign(0, 0)
	playSoundDefault()
	for i=1,32 do
		showFrame(31)
	end
	for k=0,21+1 do ctx().frameIndexOffset=k
		showFrame(0)
		showFrame(0)
		showFrame(0)
		showFrame(0)
	end
	endScript()
end
-- ⚪Remedy 1
BattleAnimEffect[158]=||do
-- ⚪Remedy 1
	setSpeedAndAlign(0, 0)
	setFixedDrawOrder(1)
	showFrame(0)
	setBGScreenPos(130)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	circleSeProps(128, 128, 0, 8447, 255, 0)
	moveCircleToTarget()
	circleMoveAndResize(0, -127, 0)
	circleMoveAndResize(0, -24, 0)
	for i=1,32 do
		move(ctx().ent, 1, 1)
		rotatePalette(12565)
		showFrame(0)
		circleMoveAndResize(0, 0, 2)
		circleUpdate()
		showFrame(0)
	end
	for i=1,49 do
		move(ctx().ent, 1, 1)
		rotatePalette(12565)
		showFrame(0)
		showFrame(0)
	end
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,17 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		move(ctx().ent, 1, 1)
		rotatePalette(12565)
		showFrame(0)
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	setThreadVisible(1, true) -- 128
	setBGScreenPos(130)
	showFrame(15)
	endScript()
end
-- ⚪Antdot 0, ⚪Regen 0
BattleAnimEffect[156]=BattleAnimEffect[159]:=||do
-- ⚪Antdot 0, ⚪Regen 0
	setSpeedAndAlign(80, 32)
	setThreadFacingDirToMatchAttacker()
	move(ctx().ent, 5, 16)
	for i=1,2 do
		moveRandomly(31, 31)
		showFrame(0)
		showFrame(1)
		showFrame(2)
		showFrame(3)
		showFrame(4)
		showFrame(5)
		showFrame(6)
		showFrame(7)
	end
	endScript()
end
-- GIL_TOSS 0
BattleAnimEffect[57]=||do
-- GIL_TOSS 0
	setSpeedAndAlign(0, 32)
	moveToAttacker_85()
	if not currentEntHasSteppedForwardToAttack() then
		move(ctx().ent, 3, 24)
		for i=1,8 do
			showFrame(31)
		end
	end
	if attackHit() then return endScript() end
	playSoundDefault()
	setVecFromAttackerToRandomLocOnTarget()
	setVectorOffset(8)
	repeat
		showFrame(0)
	until moveAlongVecUntil(8)
	for i=1,8 do
		move(ctx().target, 4, 0x02)
		showFrame(0)
		move(ctx().target, 3, 0x02)
		showFrame(0)
	end
end
BattleAnimEffect[58]=||do
	setSpeedAndAlign(0, 32)
	if not currentEntHasSteppedForwardToAttack() then
		_107019()
	end
	setAttackerSprite(18, 19)
	showFrame(31)
	showFrame(31)
	setAttackerSprite(4, 6)
	for i=1,32 do
		showFrame(31)
	end
	setAttackerSprite(0, 0)
	endScript()
end
-- THROW_SWORD 0, THROW_KATANA 0, THROW_ROD 0, THROW_SPEAR 0, THROW_FULL_MOON 0
BattleAnimEffect[143]=BattleAnimEffect[144]:=BattleAnimEffect[145]:=BattleAnimEffect[146]:=BattleAnimEffect[632]:=||do
-- THROW_SWORD 0, THROW_KATANA 0, THROW_ROD 0, THROW_SPEAR 0, THROW_FULL_MOON 0
	setSpeedAndAlign(0, 32)
	moveToAttacker_85()
	if not currentEntHasSteppedForwardToAttack() then
		_107019()
	end
	playSoundDefault()
	setAttackerSprite(18, 19)
	move(ctx().ent, 1, 8)
	setVecFromAttackerToTarget()
	setVectorOffset(8)
	repeat
		showFrame(1)
		setAttackerSprite(4, 6)
	until moveAlongVecUntil(8)
	playSound(0x94)
	for i=1,8 do
		move(ctx().target, 4, 0x02)
		showFrame(1)
		move(ctx().target, 3, 0x02)
		showFrame(1)
	end
	setAttackerSprite(0, 0)
	endScript()
end
-- THROW_BOOMERANG 0
BattleAnimEffect[633]=||do
-- THROW_BOOMERANG 0
	setSpeedAndAlign(0, 32)
	moveToAttacker_85()
	if not currentEntHasSteppedForwardToAttack() then
		_107019()
	end
	playSoundDefault()
	setAttackerSprite(18, 19)
	setVecFromAttackerToTarget()
	setVectorOffset(8)
	repeat
		waitAndIncFrame(2, 6)
		showFrame(0)
		setAttackerSprite(4, 6)
	until moveAlongVecUntil(8)
	playSound(0x94)
	for i=1,8 do
		move(ctx().target, 4, 0x02)
		waitAndIncFrame(2, 6)
		showFrame(0)
		move(ctx().target, 3, 0x02)
		waitAndIncFrame(2, 6)
		showFrame(0)
	end
	setAttackerSprite(0, 0)
	endScript()
end
-- THROW_THICK_KNIFE 0, THROW_THIN_KNIFE 0, THROW_HAWK_EYE 0
BattleAnimEffect[100]=BattleAnimEffect[141]:=BattleAnimEffect[142]:=||do
-- THROW_THICK_KNIFE 0, THROW_THIN_KNIFE 0, THROW_HAWK_EYE 0
	setSpeedAndAlign(0, 32)
	moveToAttacker_85()
	if not currentEntHasSteppedForwardToAttack() then
		_107019()
	end
	playSoundDefault()
	setAttackerSprite(18, 19)
	setVecFromAttackerToTarget()
	setVectorOffset(8)
	repeat
		waitAndIncFrame(2, 3)
		showFrame(1)
		setAttackerSprite(4, 6)
	until moveAlongVecUntil(8)
	playSound(0x94)
	for i=1,8 do
		move(ctx().target, 4, 0x02)
		waitAndIncFrame(2, 3)
		showFrame(1)
		move(ctx().target, 3, 0x02)
		waitAndIncFrame(2, 3)
		showFrame(1)
	end
	setAttackerSprite(0, 0)
	endScript()
end
BattleAnimEffect[63]=BattleAnimEffect[137]:=BattleAnimEffect[138]:=BattleAnimEffect[139]:=BattleAnimEffect[140]:=||do
	setSpeedAndAlign(0, 0)
	moveToAttacker_85()
	_106725()
	setAttackerSprite(20, 20)
	move(ctx().ent, 4, 11)
	move(ctx().ent, 1, 29)
	playSoundDefault()
	_10671c()
	_1066ec()
	if not dragonHornEffectIsActive() then
		_106753()
		return endScript()
	end
	return _1066ce()
end
BattleAnimEffect[135]=BattleAnimEffect[136]:=||do
	setSpeedAndAlign(0, 0)
	showFrame(0)
	moveToAttacker_85()
	_106725()
	playSoundDefault()
	_106704()
	setAttackerSprite(20, 20)
	move(ctx().ent, 4, 11)
	move(ctx().ent, 1, 29)
	_1066ec()
	if not dragonHornEffectIsActive() then
		_106753()
		return endScript()
	end
	return _1066ce()
end
_1066ce=||do
	setAttackerSprite(23, 23)
	for i=1,21 do
		move(ctx().attacker, 6, 0x08)
		showFrame(31)
	end
	attackerSetVisible(0)
	for i=1,9 do
		showFrame(31)
	end
	setAttackerSprite(0, 0)
	enableEchoSprites(1)
	for i=1,21 do
		move(ctx().attacker, 1, 0x08)
	end
	cmd_e6()
	showFrame(8)
	showFrame(2)
	use8x8BG1Tiles()
end -- return
_1066ec=||do
	for i=1,4 do
		move(ctx().attacker, 1, 0x08)
		move(ctx().ent, 1, 8)
		showFrame(0)
	end
	for i=1,8 do
		move(ctx().target, 3, 0x02)
		showFrame(0)
		move(ctx().target, 4, 0x02)
		showFrame(0)
	end
	for i=1,4 do
		move(ctx().attacker, 1, 0x08)
		showFrame(31)
	end
end
_106704=||do
	for i=1,3 do
		move(ctx().attacker, 1, 0x08)
		move(ctx().ent, 1, 8)
		showFrame(1)
		move(ctx().attacker, 1, 0x08)
		move(ctx().ent, 1, 8)
		showFrame(2)
		move(ctx().attacker, 1, 0x08)
		move(ctx().ent, 1, 8)
		showFrame(3)
		move(ctx().attacker, 1, 0x08)
		move(ctx().ent, 1, 8)
		showFrame(4)
	end
end
_10671c=||do
	for i=1,12 do
		move(ctx().attacker, 1, 0x08)
		move(ctx().ent, 1, 8)
		showFrame(0)
	end
end
_106725=||do
	attackerSetVisible(0)
	if not currentEntHasSteppedForwardToAttack() then
		move(ctx().attacker, 3, 0x18)
		move(ctx().ent, 3, 24)
	end
	showFrame(31)
	calcVelJump()
	repeat until moveCharAlongVecUntil(8, 32)
	setAttackerSprite(7, 7)
	showFrame(31)
	showFrame(31)
	setFixedDrawOrder(1)
	move(ctx().attacker, 6, 0x20)
	move(ctx().attacker, 6, 0x20)
	move(ctx().attacker, 6, 0x20)
	move(ctx().attacker, 6, 0x20)
	move(ctx().attacker, 6, 0x20)
	move(ctx().ent, 6, 32)
	move(ctx().ent, 6, 32)
	move(ctx().ent, 6, 32)
	move(ctx().ent, 6, 32)
	move(ctx().ent, 6, 32)
	enableEchoSprites(129)
	attackerSetVisible(1)
end
_106753=||do
	setAttackerSprite(68, 68)
	for i=1,7 do
		showFrame(31)
	end
	setAttackerSprite(55, 55)
	showFrame(31)
	cmd_e6()
	showFrame(8)
	showFrame(3)
	use8x8BG1Tiles()
	setAttackerSprite(0, 0)
	for i=1,9 do
		showFrame(31)
	end
	enableEchoSprites(1)
	setFixedDrawOrder(0)
end
BattleAnimEffect[130]=||do
	setSpeedAndAlign(0, 0)
	_106725()
	playSoundDefault()
	for i=1,20 do
		move(ctx().attacker, 1, 0x08)
		showFrame(31)
	end
	setAttackerSprite(20, 20)
	for i=1,8 do
		move(ctx().target, 4, 0x02)
		showFrame(31)
		move(ctx().target, 3, 0x02)
		showFrame(31)
	end
	if not dragonHornEffectIsActive() then
		_106753()
		return endScript()
	end
	return _1066ce()
end
BattleAnimEffect[133]=||do
	showFrame(0)
	showFrame(0)
	attackerSetVisible(0)
	if not currentEntHasSteppedForwardToAttack() then
		move(ctx().attacker, 3, 0x18)
	end
	setAttackerSprite(7, 7)
	move(ctx().attacker, 6, 0x20)
	move(ctx().attacker, 6, 0x20)
	move(ctx().attacker, 6, 0x20)
	move(ctx().attacker, 6, 0x20)
	move(ctx().attacker, 6, 0x20)
	enableEchoSprites(129)
	attackerSetVisible(1)
	setFixedDrawOrder(1)
	playSoundDefault()
	for i=1,20 do
		move(ctx().attacker, 1, 0x08)
		showFrame(31)
	end
	for i=1,7 do
		setAttackerSprite(4, 4)
		showFrame(31)
	end
	setAttackerSprite(0, 0)
	for i=1,9 do
		showFrame(31)
	end
	enableEchoSprites(1)
	setFixedDrawOrder(0)
	endScript()
end
BattleAnimEffect[481]=||do
	setSpeedAndAlign(0, 32)
	enableEchoSprites(129)
	setFixedDrawOrder(1)
	if not currentEntHasSteppedForwardToAttack() then
		_107019()
	end
	playSound(0) panBasedOnSpriteX()
	setAttackerSprite(20, 20)
	for i=1,9 do
		showFrame(31)
	end
	setAttackerSprite(7, 7)
	for i=1,21 do
		move(ctx().attacker, 6, 0x08)
		move(ctx().attacker, 3, 0x02)
		showFrame(31)
	end
	for i=1,17 do
		showFrame(31)
	end
	enableEchoSprites(1)
	attackerSetVisible(0)
	for i=1,21 do
		move(ctx().attacker, 1, 0x08)
		move(ctx().attacker, 4, 0x02)
	end
	if not currentEntHasSteppedForwardToAttack() then
		move(ctx().attacker, 4, 0x18)
	end
	setFixedDrawOrder(0)
	endScript()
end
-- JUMP_MONSTER_MISS 1
BattleAnimEffect[134]=||do
-- JUMP_MONSTER_MISS 1
	setSpeedAndAlign(0, 0)
	setFixedDrawOrder(1)
	for i=1,20 do
		move(ctx().attacker, 6, 0x08)
	end
	playSoundDefault()
	attackerSetVisible(129)
	for i=1,20 do
		move(ctx().attacker, 1, 0x08)
		showFrame(15)
	end
	setFixedDrawOrder(0)
	endScript()
end
-- JUMP_MONSTER_UP 1
BattleAnimEffect[131]=||do
-- JUMP_MONSTER_UP 1
	setSpeedAndAlign(0, 0)
	setFixedDrawOrder(1)
	playSoundDefault()
	for i=1,20 do
		move(ctx().attacker, 6, 0x08)
		move(ctx().attacker, 3, 0x02)
		showFrame(15)
	end
	attackerSetVisible(128)
	for i=1,20 do
		move(ctx().attacker, 1, 0x08)
		move(ctx().attacker, 4, 0x02)
	end
	setFixedDrawOrder(0)
	endScript()
end
-- JUMP_MONSTER_DOWN 1
BattleAnimEffect[132]=||do
-- JUMP_MONSTER_DOWN 1
	setSpeedAndAlign(0, 0)
	attackerSetVisible(128)
	initMonsterJumpPos()
	showFrame(15)
	calcVelJump()
	moveVecMonsterFwd(8, 2)
	showFrame(15)
	setFixedDrawOrder(1)
	move(ctx().attacker, 6, 0x20)
	move(ctx().attacker, 6, 0x20)
	move(ctx().attacker, 6, 0x20)
	move(ctx().attacker, 6, 0x20)
	move(ctx().attacker, 6, 0x20)
	attackerSetVisible(129)
	playSoundDefault()
	for i=1,20 do
		move(ctx().attacker, 1, 0x08)
		showFrame(15)
	end
	setFixedDrawOrder(0)
	showFrame(15)
	moveVecMonsterBack(8, 3)
	endScript()
end
BattleAnimEffect[128]=||do
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	showThread(1)
	moveToAttacker_85()
	if animationIsHflipped() then setDirAndMove(3, 0x02) end
	if not currentEntHasSteppedForwardToAttack() then
		_107019()
	end
	setAttackerSprite(18, 19)
	playSound(0x52)
	move(ctx().ent, 7, 9)
	move(ctx().ent, 3, 3)
	showFrame(0)
	showFrame(0)
	move(ctx().ent, 4, 6)
	showFrame(1)
	showFrame(1)
	move(ctx().ent, 3, 16)
	move(ctx().ent, 1, 5)
	showFrame(2)
	showFrame(2)
	move(ctx().ent, 4, 15)
	move(ctx().ent, 6, 4)
	showFrame(3)
	showFrame(3)
	setAttackerSprite(4, 6)
	move(ctx().ent, 4, 8)
	move(ctx().ent, 1, 32)
	move(ctx().ent, 1, 6)
	showFrame(4)
	showFrame(4)
	move(ctx().ent, 5, 8)
	move(ctx().ent, 1, 2)
	showFrame(5)
	showFrame(5)
	move(ctx().ent, 1, 8)
	move(ctx().ent, 3, 3)
	showFrame(6)
	showFrame(6)
	setAttackerSprite(18, 19)
	move(ctx().ent, 6, 8)
	move(ctx().ent, 3, 10)
	showFrame(7)
	showFrame(7)
	move(ctx().ent, 6, 15)
	move(ctx().ent, 4, 9)
	showFrame(8)
	showFrame(8)
	move(ctx().ent, 6, 9)
	move(ctx().ent, 4, 9)
	showFrame(9)
	showFrame(9)
	move(ctx().ent, 4, 8)
	move(ctx().ent, 1, 8)
	unpauseLayer(128)
	for i=1,33 do
		showFrame(10)
	end
	for i=1,33 do
		showFrame(31)
	end
	endScript()
end
-- Megahit 1
BattleAnimEffect[129]=||do
-- Megahit 1
	setSpeedAndAlign(0, 32)
	setAllObjsSpriteData(32)
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	moveThreadToThisThreadPos(1)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	playSoundDefault()
	for i=1,49 do
		rotatePalette(12823)
		showFrame(0)
		rotatePalette(12823)
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,33 do
		rotatePalette(12823)
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
		showFrame(0)
	end
	setFixedDrawOrder(0)
	endScript()
end
BattleAnimEffect[592]=||do
	setSpeedAndAlign(0, 32)
	if not currentEntHasSteppedForwardToAttack() then
		_107019()
	end
	setFixedDrawOrder(1)
	playSoundDefault()
	_106931()
	playSoundDefault()
	_106931()
	_10715d()
	for i=1,9 do
		showFrame(31)
	end
	_10715d()
	playSound(0xa9)
	setAttackerSprite(0, 0)
	attackerAction(1)
	for i=1,32 do
		showFrame(31)
	end
	attackerAction(0)
	endScript()
end
BattleAnimEffect[127]=||do
	setSpeedAndAlign(0, 32)
	if not currentEntHasSteppedForwardToAttack() then
		_107019()
	end
	setFixedDrawOrder(1)
	playSoundDefault()
	_106931()
	playSoundDefault()
	_106931()
	_10715d()
	for i=1,9 do
		showFrame(31)
	end
	playSound(0xf9)
	_10715d()
	setAttackerSprite(0, 0)
	endScript()
end
_106931=||do
	move(ctx().attacker, 6, 0x03)
	move(ctx().ent, 6, 3)
	showFrame(31)
	move(ctx().attacker, 6, 0x03)
	move(ctx().ent, 6, 3)
	showFrame(31)
	move(ctx().attacker, 6, 0x02)
	move(ctx().ent, 6, 2)
	showFrame(31)
	move(ctx().attacker, 6, 0x02)
	move(ctx().ent, 6, 2)
	showFrame(31)
	move(ctx().attacker, 6, 0x01)
	move(ctx().ent, 6, 1)
	showFrame(31)
	move(ctx().attacker, 1, 0x01)
	move(ctx().ent, 1, 1)
	showFrame(31)
	move(ctx().attacker, 1, 0x02)
	move(ctx().ent, 1, 2)
	showFrame(31)
	move(ctx().attacker, 1, 0x02)
	move(ctx().ent, 1, 2)
	showFrame(31)
	move(ctx().attacker, 1, 0x03)
	move(ctx().ent, 1, 3)
	showFrame(31)
	move(ctx().attacker, 1, 0x03)
	move(ctx().ent, 1, 3)
	showFrame(31)
end
BattleAnimEffect[126]=||do
	setSpeedAndAlign(0, 32)
	moveToAttacker_85()
	if not currentEntHasSteppedForwardToAttack() then
		_107019()
	end
	playSound(0) panBasedOnSpriteX()
	setAttackerSprite(7, 7)
	setAnimSpeed(5)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	showFrame(5)
	setAttackerSprite(0, 0)
	endScript()
end
-- BLITZ 1
BattleAnimEffect[125]=||do
-- BLITZ 1
	setSpeedAndAlign(0, 32)
	moveToAttacker_85()
	if not currentEntHasSteppedForwardToAttack() then
		_107067()
	end
	playSound(0) panBasedOnSpriteX()
	setAttackerSprite(7, 7)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	setAnimSpeed(3)
	for i=1,17 do
		changeSprite2PaletteSub{func='sub', intensity=0x02, red=true, green=true, blue=true}
		showFrame(0)
	end
	setAnimSpeed(3)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	showFrame(5)
	showFrame(6)
	showFrame(7)
	setAttackerSprite(0, 0)
	endScript()
end
-- BUSHIDO 1
BattleAnimEffect[124]=||do
-- BUSHIDO 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	if not currentEntHasSteppedForwardToAttack() then
		_107067()
	end
	playSound(0) panBasedOnSpriteX()
	setAttackerSprite(7, 7)
	moveToAttacker_85()
	circleSeProps(128, 128, 24, 6399, 255, 0)
	circleMoveToAttacker()
	move(ctx().ent, 4, 13)
	circleMove(-48, 0)
	showFrame(0)
	circleMove(12, 0)
	showFrame(0)
	circleUpdate()
	showFrame(0)
	setThreadVisible(1, false) -- 160
	for i=1,19 do
		rotatePalette(12822)
		circleMove(6, 0)
		circleUpdate()
		showFrame(0)
	end
	setAttackerSprite(0, 0)
	endScript()
end
BattleAnimEffect[122]=||do
	setSpeedAndAlign(0, 32)
	_107019()
	setFixedDrawOrder(1)
	_10715d()
	toggleAttackerStatus(0x08000000)
	_10715d()
	setAttackerSprite(0, 0)
	setFixedDrawOrder(0)
	endScript()
end
BattleAnimEffect[123]=||do
	setSpeedAndAlign(0, 0)
	playSoundDefault()
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	setVectorOffset(0)
	setAttackerSprite(7, 7)
	repeat
		showFrame(31)
	until jumpFwdAlongVecUntil(10)
	setAttackerSprite(20, 20)
	for i=1,9 do
		showFrame(31)
	end
	setAttackerSprite(55, 55)
	repeat
		showFrame(31)
	until jumpBackAlongVecUntil(10)
	setAttackerSprite(0, 0)
	endScript()
end
-- LEAP 0
BattleAnimEffect[323]=||do
-- LEAP 0
	setSpeedAndAlign(0, 0)
	_107019()
	if not attackHit() then
		return endScript()
	end
	playSoundDefault()
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	setVectorOffset(0)
	setAttackerSprite(7, 7)
	repeat
		showFrame(31)
	until jumpFwdAlongVecUntil(6)
end
-- MORPH 1
BattleAnimEffect[121]=||do
-- MORPH 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	_107067()
	setAttackerSprite(7, 7)
	playSound(0) panBasedOnSpriteX()
	moveToAttacker_85()
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	for i=1,8 do
		changeSprite2PaletteSub{func='sub', intensity=0x04, red=true, green=true, blue=true}
		rotatePalette(12822)
		showFrame(0)
		setThreadVisible(1, false) -- 160
	end
	rotatePalette(12566)
	toggleAttackerStatus(0x08000000)
	showFrame(0)
	for i=1,33 do
		rotatePalette(12822)
		showFrame(0)
	end
	for i=1,8 do
		changeSprite2PaletteSub{func='add', intensity=0x04, red=true, green=true, blue=true}
		rotatePalette(12822)
		showFrame(0)
	end
	setAttackerSprite(0, 0)
	endScript()
end
-- LORE 1
BattleAnimEffect[120]=||do
-- LORE 1
	setSpeedAndAlign(0, 32)
	if not currentEntHasSteppedForwardToAttack() then
		_107067()
	end
	setFixedDrawOrder(1)
	playSound(0) panBasedOnSpriteX()
	initTriangle(0, 0, 0, 0)
	moveTriangleToAttackerPos()
	setAttackerSprite(7, 7)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	modifyTriangle(0, 0, 0, 8)
	rotateTriangle2D()
	showFrame(0)
	setThreadVisible(1, false) -- 160
	moveToAttacker_85()
	for i=1,8 do
		changeSprite2PaletteSub{func='sub', intensity=0x04, red=true, green=true, blue=true}
		rotatePalette(13335)
		modifyTriangle(0, 0, 4, 16)
		rotateTriangle2D()
		showFrame(0)
	end
	for i=1,5 do
		rotatePalette(13335)
		modifyTriangle(0, 0, 4, 16)
		rotateTriangle2D()
		showFrame(0)
	end
	for i=1,16 do
		rotatePalette(13335)
		modifyTriangle(0, 0, 0, 16)
		rotateTriangle2D()
		showFrame(0)
	end
	for i=1,8 do
		changeSprite2PaletteSub{func='add', intensity=0x04, red=true, green=true, blue=true}
		rotatePalette(13335)
		modifyTriangle(0, 0, 252, 16)
		rotateTriangle2D()
		showFrame(0)
	end
	setFixedDrawOrder(0)
	setAttackerSprite(0, 0)
	endScript()
end
-- SUMMON 1
BattleAnimEffect[119]=||do
-- SUMMON 1
	setSpeedAndAlign(0, 32)
	changeSprite1PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	if not currentEntHasSteppedForwardToAttack() then
		_107067()
	end
	setAttackerSprite(7, 7)
	playSound(0) panBasedOnSpriteX()
	for i=1,8 do
		changeSprite1PaletteSub{func='sub', intensity=0x04, red=true, green=true, blue=true}
		showFrame(15)
	end
	for i=1,24 do
		showFrame(15)
	end
	for i=1,8 do
		changeSprite1PaletteSub{func='add', intensity=0x04, red=true, green=true, blue=true}
		showFrame(15)
	end
	setAttackerSprite(0, 0)
	endScript()
end
BattleAnimEffect[118]=||do
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	setThreadSpriteTilePriorityTo(0)
	moveToAttacker_85()
	if not currentEntHasSteppedForwardToAttack() then
		for i=1,8 do
			move(ctx().ent, 3, 3)
			showFrame(31)
		end
	end
	for i=1,32 do
		updateEsperPreAnimationBallsPos()
		showFrame(0)
	end
	endScript()
end
BattleAnimEffect[117]=||do
	setSpeedAndAlign(0, 32)
	moveToAttacker_85()
	if not currentEntHasSteppedForwardToAttack() then
		for i=1,8 do
			move(ctx().ent, 3, 3)
			showFrame(31)
		end
	end
	for i=1,33 do
		whiteEffectMagicIntro()
		showFrame(0)
	end
	endScript()
end
-- BLACK_MAGIC 1, WHITE_MAGIC 1
BattleAnimEffect[115]=BattleAnimEffect[116]:=||do
-- BLACK_MAGIC 1, WHITE_MAGIC 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	if not currentEntHasSteppedForwardToAttack() then
		_107067()
	end
	playSound(0) panBasedOnSpriteX()
	moveToAttacker_85()
	setAttackerSprite(7, 7)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	showFrame(0)
	setThreadVisible(1, false) -- 160
	for i=1,8 do
		changeSprite2PaletteSub{func='sub', intensity=0x04, red=true, green=true, blue=true}
		rotatePalette(13335)
		showFrame(0)
	end
	for i=1,16 do
		rotatePalette(13335)
		showFrame(0)
	end
	for i=1,8 do
		changeSprite2PaletteSub{func='add', intensity=0x04, red=true, green=true, blue=true}
		rotatePalette(13335)
		showFrame(0)
	end
	setAttackerSprite(0, 0)
	endScript()
end
BattleAnimEffect[65]=||do
	setSpeedAndAlign(0, 32)
	if not currentEntHasSteppedForwardToAttack() then
		_107019()
	end
	setAttackerSprite(7, 7)
	endScript()
end
BattleAnimEffect[114]=||do
	setSpeedAndAlign(0, 32)
	moveToAttacker_85()
	if animationIsHflipped() then setDirAndMove(3, 0x02) end
	if not currentEntHasSteppedForwardToAttack() then
		_107019()
	end
	playSoundDefault()
	setAttackerSprite(4, 6)
	setAnimSpeed(4)
	move(ctx().ent, 1, 20)
	move(ctx().ent, 3, 18)
	move(ctx().ent, 6, 7)
	showFrame(0)
	showFrame(2)
	showFrame(3)
	move(ctx().ent, 1, 9)
	showFrame(4)
	showFrame(5)
	showFrame(6)
	move(ctx().ent, 6, 9)
	showFrame(7)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	move(ctx().ent, 1, 9)
	showFrame(4)
	move(ctx().ent, 6, 9)
	showFrame(3)
	showFrame(2)
	showFrame(1)
	showFrame(0)
	setAnimSpeed(2)
	setAttackerSprite(0, 0)
	endScript()
end
-- Spiraler 1
BattleAnimEffect[112]=BattleAnimEffect[147]:=BattleAnimEffect[148]:=BattleAnimEffect[149]:=BattleAnimEffect[150]:=BattleAnimEffect[151]:=||do
-- Spiraler 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	playSoundDefault()
	waitForScanline(160)
	setScrollHDMA(0, 0x08)
	changeBackgroundPaletteAddAbs{intensity=0x00, red=false, green=false, blue=true}
	showFrame(15)
	for i=1,8 do
		changeBackgroundPaletteAdd{func='add', intensity=0x02, red=false, green=false, blue=true}
		showFrame(15)
	end
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	showFrame(0)
	setThreadVisible(1, false) -- 160

	setAttackerSprite(23, 7)
	showFrame(15)
	showFrame(15)
	setAttackerSprite(55, 24)
	showFrame(15)
	showFrame(15)
	setAttackerSprite(24, 55)
	showFrame(15)
	showFrame(15)
	setAttackerSprite(7, 23)
	showFrame(15)
	showFrame(15)

	setAttackerSprite(7, 7)
	moveToAttacker_85()
	move(ctx().ent, 6, 32)
	move(ctx().ent, 6, 32)
	setTargetPos(128, 96)
	setVecFromAttackerToTarget()
	setVectorOffset(0)
	initTornado()
	moveTornadoToThreadPos()
	for i=1,20 do
		tornadoUpdate(258)
		rotatePalette(12823)
		changeSprite2PaletteSub{func='sub', intensity=0x02, red=true, green=true, blue=true}
		move(ctx().attacker, 6, 0x08)
		updateObjSpriteTilePriorityForTornado()
		showFrame(0)
		moveThreadToVectorPosition()
	end
	attackerSetVisible(0)
	repeat
		moveTornadoToThreadPos()
		tornadoUpdate(258)
		rotatePalette(12823)
		updateObjSpriteTilePriorityForTornado()
		showFrame(0)
	until moveAlongVecUntil(1)
	for i=1,129 do
		tornadoUpdate(258)
		rotatePalette(12823)
		updateObjSpriteTilePriorityForTornado()
		showFrame(0)
	end
	for i=1,20 do
		tornadoUpdate(258)
		rotatePalette(12823)
		changeSprite2PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		move(ctx().attacker, 1, 0x08)
		updateObjSpriteTilePriorityForTornado()
		showFrame(0)
	end
	setScrollHDMA(0, 0x03)
	initTornado()
	setAttackerSprite(0, 0)
	for i=1,8 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=false, green=false, blue=true}
		showFrame(0)
	end
	setFixedDrawOrder(0)
	endScript()
end
BattleAnimEffect[111]=||do
	setSpeedAndAlign(0, 0)
	moveToAttacker_85()
	calcVecFromAttackerToTarget()
	enableEchoSprites(129)
	setAttackerSprite(7, 7)
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(6, 32)
	playSoundDefault()
	bumRushInitPos()
	setFixedDrawOrder(1)
	setScrollHDMA(0, 0x06)
	initScrollWave(130, 68)
	for i=1,16 do
		bumRushUpdate(8, 0, _106c1c)
		showFrame(31)
	end
	setAttackerSprite(0, 0)
	attackerAction(37)
	_106c76()
	_106c76()
	_106c76()
	attackerPriority(32)
	for i=1,16 do
		bumRushUpdate(4, 248, _106c32)
		updateScrollWave(68)
		showFrame(31)
	end
	attackerPriority(48)
	for i=1,4 do
		bumRushUpdate(248, 248, _106c3e)
		changeBackgroundPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
		updateScrollWave(68)
		showFrame(31)
		bumRushUpdate(248, 248, _106c47)
		changeBackgroundPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
		updateScrollWave(68)
		showFrame(31)
	end
	for i=1,17 do
		bumRushUpdate(248, 0, _106c53)
		changeBackgroundPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
		updateScrollWave(68)
		showFrame(31)
	end
	clear_BG1_HDMA_scrolldata()
	attackerAction(0)
	setScrollHDMA(0, 0x03)
	setFixedDrawOrder(0)
	setAttackerSprite(55, 55)
	showFrame(31)
	cmd_e6()
	showFrame(6)
	showFrame(3)
	use8x8BG1Tiles()
	setAttackerSprite(68, 68)
	for i=1,32 do
		showFrame(31)
	end
	setAttackerSprite(0, 0)
	enableEchoSprites(1)
	endScript()
end
_106c76=||do
	attackerPriority(32)
	for i=1,8 do
		bumRushUpdate(4, 248, _106c7e)
		changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
		updateScrollWave(68)
		showFrame(31)
		bumRushUpdate(4, 248, _106c87)
		changeBackgroundPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
		updateScrollWave(68)
		showFrame(31)
	end
	attackerPriority(48)
	for i=1,8 do
		bumRushUpdate(4, 248, _106c95)
		changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
		updateScrollWave(68)
		showFrame(31)
		bumRushUpdate(4, 248, _106c9e)
		changeBackgroundPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
		updateScrollWave(68)
		showFrame(31)
	end
end
-- Mantra 1
BattleAnimEffect[110]=||do
-- Mantra 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveThreadToThisThreadPos(1)
	playSoundDefault()
	initScrollWave(130, 68)
	setAttackerSprite(7, 7)
	setScrollHDMA(0, 0x06)
	changeSprite2PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	circleSeProps(128, 128, 2, 32767, 222, 0)
	circleMoveToAttacker()
	circleMove(0, 3)
	for i=1,41 do
		rotatePalette(12567)
		circleMoveAndResize(0, 0, 2)
		circleUpdate()
		updateScrollWave(68)
		showFrame(0)
	end
	waitForScanline(160)
	setBlend(258, 18)
	for i=1,16 do
		changeSprite2PaletteSub{func='add', intensity=0x02, red=true, green=true, blue=true}
		rotatePalette(12567)
		circleUpdate()
		updateScrollWave(68)
		showFrame(0)
	end
	clear_BG1_HDMA_scrolldata()
	setAttackerSprite(0, 0)
	setScrollHDMA(0, 0x03)
	setFixedDrawOrder(0)
	endScript()
end
-- Air Blade 0
BattleAnimEffect[108]=||do
-- Air Blade 0
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	setVectorOffset(16)
	move(ctx().ent, 4, 16)
	setAttackerSprite(7, 23)
	showFrame(0)
	showFrame(0)
	showFrame(1)
	showFrame(1)
	setAttackerSprite(24, 55)
	showFrame(2)
	showFrame(2)
	showFrame(3)
	showFrame(3)
	setAttackerSprite(55, 24)
	showFrame(4)
	showFrame(4)
	showFrame(5)
	showFrame(5)
	setAttackerSprite(23, 7)
	showFrame(6)
	showFrame(6)
	unpauseLayer(128)
	setAttackerSprite(4, 6)
	playSoundDefault()
	repeat
		showFrame(7)
	until moveAlongVecUntil(8)
	playSound(0x18)
	setAnimSpeed(3)
	move(ctx().ent, 3, 16)
	showFrame(8)
	move(ctx().target, 3, 0x02)
	showFrame(7)
	move(ctx().target, 4, 0x02)
	showFrame(9)
	move(ctx().target, 3, 0x02)
	showFrame(10)
	move(ctx().target, 4, 0x02)
	showFrame(11)
	move(ctx().target, 3, 0x02)
	showFrame(12)
	move(ctx().target, 4, 0x02)
	showFrame(13)
	move(ctx().target, 3, 0x02)
	showFrame(14)
	move(ctx().target, 4, 0x02)
	showFrame(15)
	move(ctx().target, 3, 0x02)
	showFrame(16)
	move(ctx().target, 4, 0x02)
	showFrame(17)
	move(ctx().target, 3, 0x02)
	showFrame(18)
	move(ctx().target, 4, 0x02)
	showFrame(19)
	showFrame(20)
	showFrame(21)
	showFrame(22)
	showFrame(23)
	setAttackerSprite(0, 0)
	setFixedDrawOrder(0)
	endScript()
end
-- Air Blade 1
BattleAnimEffect[109]=||do
-- Air Blade 1
	setSpeedAndAlign(0, 160)
	moveThreadToThisThreadPos(1)
	setAllObjsSpriteData(32)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
	rotatePalette(12823)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	for i=1,33 do
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12823)
		showFrame(0)
	end
	for i=1,33 do
		rotatePalette(12823)
		showFrame(0)
	end
	for i=1,33 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12823)
		showFrame(0)
	end
	endScript()
end
-- Fire Dance 1
BattleAnimEffect[107]=||do
-- Fire Dance 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	setThreadVisible(1, false) -- 160
	playSoundDefault()
	changeBackgroundPaletteSubAbs{intensity=0x00, red=false, green=true, blue=true}
	attackerAction(9)
	for i=1,8 do
		changeBackgroundPaletteSub{func='add', intensity=0x02, red=false, green=true, blue=true}
		showFrame(31)
	end
	initScrollWave(66, 72)
	for i=1,53 do
		updateScrollWave(66)
		showFrame(0)
		updateScrollWave(66)
		showFrame(0)
		updateScrollWave(66)
		showFrame(0)
	end
	initScrollWave(66, 70)
	_106dbd()
	initScrollWave(66, 68)
	_106dbd()
	initScrollWave(66, 66)
	_106dbd()
	initScrollWave(64, 64)
	updateScrollWave(66)
	for i=1,16 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=false, green=true, blue=true}
		showFrame(0)
		showFrame(0)
	end
	setFixedDrawOrder(0)
	endScript()
end
_106dbd=||do
	updateScrollWave(66)
	showFrame(0)
	updateScrollWave(66)
	showFrame(0)
	updateScrollWave(66)
	showFrame(0)
end
-- Fire Dance 0
BattleAnimEffect[106]=||do
-- Fire Dance 0
	setSpeedAndAlign(0, 32)
	for i=1,33 do
		showFrame(31)
	end
	moveToAttacker_85()
	move(ctx().ent, 6, 32)
	randomizeVectorAngleAndPosInitFireDanceSprites()
	for i=1,129 do
		fireDanceUpdate(127)
		move(ctx().ent, 3, 1)
		showFrame(0)
	end
	endScript()
end
-- Suplex 0
BattleAnimEffect[105]=||do
-- Suplex 0
	setSpeedAndAlign(0, 0)
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	setVectorOffset(0)
	setAttackerSprite(7, 7)
	playSound(0x5b)
	repeat
		showFrame(31)
	until jumpFwdAlongVecUntil(8)
	setFixedDrawOrder(1)
	setAttackerSprite(20, 20)
	for i=1,9 do
		showFrame(31)
	end
	setAttackerSprite(7, 7)
	if not attackHit() then
		setAttackerSprite(55, 55)
		repeat
			showFrame(31)
		until jumpBackAlongVecUntil(8)
		setAttackerSprite(0, 0)
		return endScript()
	end
	playSound(0x6a)
	for i=1,22 do
		move(ctx().attacker, 6, 8)
		move(ctx().target, 6, 8)
		showFrame(31)
	end
	for i=1,32 do
		showFrame(31)
	end
	setMonsterFlip(2)
	vflipTargetChar()
	setAttackerSprite(20, 20)
	for i=1,22 do
		move(ctx().attacker, 1, 8)
		move(ctx().target, 1, 8)
		showFrame(31)
	end
	playSound(0x60)
	for i=1,8 do
		scrollBG(2, 1)
		showFrame(31)
		scrollBG(-2, -1)
		showFrame(31)
	end
	scrollBG(0, 0)
	setMonsterFlip(2)
	vflipTargetChar()
	setAttackerSprite(55, 55)
	repeat
		showFrame(31)
	until jumpBackAlongVecUntil(8)
	setAttackerSprite(0, 0)
end
-- AuraBolt 1
BattleAnimEffect[102]=||do
-- AuraBolt 1
	setSpeedAndAlign(0, 32)
	waitForScanline(160)
	setBlend(258, 18)
	moveToAttacker_80_4f()
	move(ctx().ent, 3, 32)
	move(ctx().ent, 3, 32)
	move(ctx().ent, 3, 32)
	move(ctx().ent, 3, 32)
	move(ctx().ent, 3, 7)
	move(ctx().ent, 1, 16)
	showFrame(0)
	showFrame(0)
	showFrame(1)
	showFrame(1)
	showFrame(2)
	showFrame(2)
	showFrame(3)
	showFrame(3)
	showFrame(4)
	showFrame(4)
	move(ctx().target, 3, 0x05)
	showFrame(5)
	move(ctx().target, 3, 0x05)
	showFrame(5)
	move(ctx().target, 3, 0x05)
	showFrame(6)
	showFrame(6)
	showFrame(7)
	showFrame(7)
	showFrame(8)
	showFrame(8)
	showFrame(9)
	showFrame(9)
	showFrame(10)
	showFrame(10)
	showFrame(11)
	showFrame(11)
	move(ctx().target, 4, 0x05)
	showFrame(12)
	move(ctx().target, 4, 0x05)
	showFrame(12)
	move(ctx().target, 4, 0x05)
	showFrame(13)
	showFrame(13)
	endScript()
end
-- AuraBolt 2
BattleAnimEffect[103]=||do
-- AuraBolt 2
	setSpeedAndAlign(0, 128)
	moveThreadToThisThreadPos(3)
	changeSprite3PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	showFrame(0)
	setThreadVisible(3, false) -- 80
	circleSeProps(128, 128, 1, 32767, 255, 0)
	moveCircleToAttackingCharacter()
	circleMoveAndResize(0, -20, 0)
	circleMove(-8, 0)
	circleUpdate()
	for i=1,19 do
		changeSprite3PaletteSub{func='sub', intensity=0x02, red=true, green=true, blue=true}
		circleMoveAndResize(0, 0, 2)
		circleUpdate()
		showFrame(0)
	end
	for i=1,4 do
		circleMoveAndResize(0, 8, -8)
		circleUpdate()
		showFrame(0)
	end
	showFrame(0)
	setAttackerSprite(8, 8)
	unpauseLayer(128)
	endScript()
end
BattleAnimEffect[104]=||do
	setSpeedAndAlign(0, 192)
	moveToAttacker_85()
	calcVecFromAttackerToTarget()
	setAttackerSprite(7, 7)
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(8, 32)
	setFixedDrawOrder(1)
	unpauseLayer(64)
	playSoundDefault()
	for i=1,101 do
		showFrame(31)
	end
	setAttackerSprite(55, 55)
	showFrame(31)
	cmd_e6()
	showFrame(8)
	showFrame(3)
	use8x8BG1Tiles()
	setAttackerSprite(0, 0)
	setFixedDrawOrder(0)
	endScript()
end
-- MoogleRush 0
BattleAnimEffect[101]=||do
-- MoogleRush 0
	setSpeedAndAlign(0, 128)
	moveToAttacker_85()
	calcVecFromAttackerToTarget()
	setAttackerSprite(7, 7)
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(8, 32)
	setFixedDrawOrder(1)
	unpauseLayer(128)
	showThread(1)
	setAttackerSprite(18, 6)
	move(ctx().ent, 3, 10)
	if animationIsHflipped() then setDirAndMove(3, 0x02) end
	_107f31()
	setFixedDrawOrder(0)
	setAttackerSprite(55, 55)
	showFrame(31)
	cmd_e6()
	showFrame(8)
	showFrame(3)
	use8x8BG1Tiles()
	playSound(0xff)
	setAttackerSprite(0, 0)
	endScript()
end
BattleAnimEffect[473]=||do
	setSpeedAndAlign(0, 32)
	attackDirPush()
	enableEchoSprites(129)
	showThread(1)
	moveToAttacker_85()
	setTargetPos(16, 112)
	setVecFromAttackerToTarget()
	setVectorOffset(0)
	if animationIsHflipped() then setDirAndMove(3, 0x02) end
	setAttackerSprite(18, 19)
	move(ctx().ent, 1, 19)
	move(ctx().ent, 4, 22)
	playSound(0x5b)
	repeat
		showFrame(0)
	until jumpFwdAlongVecUntil(12)
	setFixedDrawOrder(1)
	setAttackerSprite(20, 20)
	for i=1,17 do
		showFrame(31)
	end
	playSound(0x65)
	setAttackerSprite(7, 7)
	for i=1,20 do
		move(ctx().attacker, 6, 0x08)
		showFrame(31)
	end
	attackDirPop()
	clearPosOffset()
	for i=1,20 do
		move(ctx().attacker, 6, 0x09)
	end
	setFixedDrawOrder(0)
	for i=1,20 do
		move(ctx().attacker, 1, 0x09)
		showFrame(31)
	end
	setAttackerSprite(20, 20)
	for i=1,9 do
		showFrame(31)
	end
	playSound(0x54)
	setAttackerSprite(18, 19)
	moveToAttacker_80_4f()
	move(ctx().ent, 4, 22)
	move(ctx().ent, 1, 26)
	showFrame(0)
	showFrame(0)
	move(ctx().ent, 3, 4)
	move(ctx().ent, 1, 3)
	showFrame(1)
	showFrame(1)
	move(ctx().ent, 3, 32)
	move(ctx().ent, 3, 2)
	move(ctx().ent, 6, 5)
	showFrame(2)
	showFrame(2)
	move(ctx().ent, 1, 2)
	move(ctx().ent, 3, 3)
	showFrame(3)
	showFrame(3)
	move(ctx().ent, 6, 32)
	move(ctx().ent, 6, 10)
	move(ctx().ent, 4, 3)
	showFrame(4)
	showFrame(4)
	move(ctx().ent, 4, 4)
	move(ctx().ent, 6, 2)
	showFrame(5)
	showFrame(5)
	move(ctx().ent, 4, 32)
	move(ctx().ent, 4, 5)
	move(ctx().ent, 1, 4)
	for i=1,17 do
		showFrame(6)
	end
	enableEchoSprites(3)
	setAttackerSprite(0, 0)
	endScript()
end
-- Empowerer 1
BattleAnimEffect[471]=||do
-- Empowerer 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	setScrollHDMA(0, 0x06)
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	setVectorOffset(16)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	showFrame(0)
	changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=false}
	setThreadVisible(1, false) -- 160
	for i=1,8 do
		changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=false}
		showFrame(0)
		showFrame(0)
	end
	repeat
		showFrame(0)
		changeSprite2PaletteSub{func='sub', intensity=0x04, red=true, green=true, blue=true}
	until moveAlongVecUntil(4)
	playSound(0x41)
	for i=1,16 do
		move(ctx().target, 3, 0x03)
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=false}
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
		move(ctx().target, 4, 0x03)
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=false}
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	for i=1,16 do
		changeBackgroundPaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=false}
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(0)
	end
	setFixedDrawOrder(0)
	setScrollHDMA(0, 0x03)
	endScript()
end
BattleAnimEffect[472]=||do
	setSpeedAndAlign(0, 32)
	moveToAttacker_85()
	showThread(1)
	setAttackerSprite(18, 19)
	move(ctx().ent, 7, 22)
	if animationIsHflipped() then setDirAndMove(3, 0x02) end
	unpauseLayer(128)
	for i=1,17 do
		showFrame(31)
	end
	playSoundDefault()
	showFrame(0)
	move(ctx().ent, 6, 17)
	move(ctx().ent, 3, 18)
	setAttackerSprite(4, 6)
	showFrame(1)
	showFrame(1)
	showFrame(2)
	showFrame(2)
	move(ctx().ent, 0, 29)
	for i=1,17 do
		showFrame(3)
	end
	for i=1,33 do
		showFrame(31)
	end
	setAttackerSprite(0, 0)
	endScript()
end
-- Stunner 1
BattleAnimEffect[89]=||do
-- Stunner 1
	setSpeedAndAlign(0, 160)
	moveThreadToThisThreadPos(1)
	setAllObjsSpriteData(32)
	move(ctx().ent, 7, 32)
	move(ctx().ent, 7, 32)
	move(ctx().ent, 7, 32)
	move(ctx().ent, 7, 32)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	for i=1,33 do
		move(ctx().ent, 0, 12)
		showFrame(0)
	end
	endScript()
end
_107019=||do
	if magitekMode() then
		magitekAction(1, 0, 0)
		attackerAction(4)
		for i=1,24 do
			move(ctx().ent, 3, 1)
			move(ctx().attacker, 3, 0x01)
			showFrame(31)
		end
		attackerAction(0)
		magitekAction(0, 0, 0)
	else
		attackerAction(4)
		for i=1,8 do
			move(ctx().ent, 3, 3)
			move(ctx().attacker, 3, 0x03)
			showFrame(31)
		end
		attackerAction(0)
	end
end
_107040=||do
	if magitekMode() then
		magitekAction(1, 0, 0)
		attackerAction(3)
		for i=1,24 do
			move(ctx().ent, 4, 1)
			move(ctx().attacker, 4, 0x01)
			showFrame(31)
		end
		attackerAction(0)
		magitekAction(0, 0, 0)
	else
		attackerAction(3)
		for i=1,8 do
			move(ctx().ent, 4, 3)
			move(ctx().attacker, 4, 0x03)
			showFrame(31)
		end
		attackerAction(0)
	end
end
_107067=||do
	if magitekMode() then
		magitekAction(1, 0, 0)
		attackerAction(4)
		for i=1,24 do
			move(ctx().ent, 3, 1)
			move(ctx().attacker, 3, 0x01)
			showFrame(15)
		end
		attackerAction(0)
		magitekAction(0, 0, 0)
	else
		attackerAction(4)
		for i=1,8 do
			move(ctx().ent, 3, 3)
			move(ctx().attacker, 3, 0x03)
			showFrame(15)
		end
		attackerAction(0)
	end
end
_10708e=||do
	if magitekMode() then
		magitekAction(1, 0, 0)
		attackerAction(3)
		for i=1,24 do
			move(ctx().ent, 4, 1)
			move(ctx().attacker, 4, 0x01)
			showFrame(15)
		end
		attackerAction(0)
		magitekAction(0, 0, 0)
	else
		attackerAction(3)
		for i=1,8 do
			move(ctx().ent, 4, 3)
			move(ctx().attacker, 4, 0x03)
			showFrame(15)
		end
		attackerAction(0)
	end
end
_107103=||do
	if magitekMode() then
		magitekAction(1, 0, 0)
		for i=1,24 do
			showFrameAndJumpFwdWithWeapon(0x00)
			showFrame(0)
		end
		magitekAction(0, 0, 0)
	else
		showFrameAndJumpFwdWithWeapon(0x00)
		showFrame(0)
		showFrameAndJumpFwdWithWeapon(0x01)
		showFrame(0)
		showFrameAndJumpFwdWithWeapon(0x02)
		showFrame(0)
		showFrameAndJumpFwdWithWeapon(0x03)
		showFrame(0)
		showFrameAndJumpFwdWithWeapon(0x04)
		showFrame(0)
		showFrameAndJumpFwdWithWeapon(0x05)
		showFrame(0)
		showFrameAndJumpFwdWithWeapon(0x06)
		showFrame(0)
		showFrameAndJumpFwdWithWeapon(0x07)
		showFrame(0)
	end
end
_107130=||do
	if magitekMode() then
		magitekAction(1, 0, 0)
		for i=1,24 do
			showFrameAndJumpFwdWithWeapon(0x00)
			showFrame(31)
			magitekAction(0, 0, 0)
		end
	else
		showFrameAndJumpFwdWithWeapon(0x00)
		showFrame(31)
		showFrameAndJumpFwdWithWeapon(0x01)
		showFrame(31)
		showFrameAndJumpFwdWithWeapon(0x02)
		showFrame(31)
		showFrameAndJumpFwdWithWeapon(0x03)
		showFrame(31)
		showFrameAndJumpFwdWithWeapon(0x04)
		showFrame(31)
		showFrameAndJumpFwdWithWeapon(0x05)
		showFrame(31)
		showFrameAndJumpFwdWithWeapon(0x06)
		showFrame(31)
		showFrameAndJumpFwdWithWeapon(0x07)
		showFrame(31)
	end
end
_10715d=||do
	setAttackerSprite(23, 7)
	showFrame(31)
	showFrame(31)
	setAttackerSprite(55, 24)
	showFrame(31)
	showFrame(31)
	setAttackerSprite(24, 55)
	showFrame(31)
	showFrame(31)
	setAttackerSprite(7, 23)
	showFrame(31)
	showFrame(31)
end

_107187=||do
	setAttackerSprite(23, 7)
	updateScrollWave(66)
	showFrame(31)
	updateScrollWave(66)
	showFrame(31)
	setAttackerSprite(55, 24)
	updateScrollWave(66)
	showFrame(31)
	updateScrollWave(66)
	showFrame(31)
	setAttackerSprite(24, 55)
	updateScrollWave(66)
	showFrame(31)
	updateScrollWave(66)
	showFrame(31)
	setAttackerSprite(7, 23)
	updateScrollWave(66)
	showFrame(31)
	updateScrollWave(66)
	showFrame(31)
end
BattleAnimEffect[470]=||do
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	playSoundDefault()
	moveToAttacker_85()
	showThread(1)
	if animationIsHflipped() then setDirAndMove(3, 0x02) end
	setAttackerSprite(7, 7)
	changeBackgroundPaletteAddAbs{intensity=0x00, red=false, green=false, blue=true}
	initScrollWave(66, 72)
	move(ctx().ent, 7, 29)
	changeBackgroundPaletteAdd{func='add', intensity=0x04, red=false, green=false, blue=true}
	updateScrollWave(66)
	showFrame(0)
	move(ctx().ent, 3, 10)
	move(ctx().ent, 6, 6)
	changeBackgroundPaletteAdd{func='add', intensity=0x04, red=false, green=false, blue=true}
	updateScrollWave(66)
	showFrame(1)
	move(ctx().ent, 3, 32)
	move(ctx().ent, 3, 9)
	move(ctx().ent, 1, 7)
	changeBackgroundPaletteAdd{func='add', intensity=0x04, red=false, green=false, blue=true}
	updateScrollWave(66)
	showFrame(2)
	move(ctx().ent, 1, 4)
	move(ctx().ent, 3, 6)
	changeBackgroundPaletteAdd{func='add', intensity=0x04, red=false, green=false, blue=true}
	updateScrollWave(66)
	showFrame(3)
	move(ctx().ent, 1, 32)
	move(ctx().ent, 1, 15)
	move(ctx().ent, 4, 7)
	changeBackgroundPaletteAdd{func='add', intensity=0x04, red=false, green=false, blue=true}
	updateScrollWave(66)
	showFrame(4)
	move(ctx().ent, 1, 5)
	move(ctx().ent, 4, 10)
	changeBackgroundPaletteAdd{func='add', intensity=0x04, red=false, green=false, blue=true}
	updateScrollWave(66)
	showFrame(5)
	move(ctx().ent, 4, 10)
	move(ctx().ent, 4, 32)
	move(ctx().ent, 6, 6)
	changeBackgroundPaletteAdd{func='add', intensity=0x04, red=false, green=false, blue=true}
	updateScrollWave(66)
	showFrame(6)
	move(ctx().ent, 6, 3)
	move(ctx().ent, 4, 5)
	changeBackgroundPaletteAdd{func='add', intensity=0x04, red=false, green=false, blue=true}
	updateScrollWave(66)
	showFrame(7)
	move(ctx().ent, 5, 19)
	move(ctx().ent, 3, 17)
	move(ctx().ent, 7, 29)
	changeBackgroundPaletteAdd{func='add', intensity=0x04, red=false, green=false, blue=true}
	updateScrollWave(66)
	showFrame(0)
	move(ctx().ent, 3, 10)
	move(ctx().ent, 6, 6)
	changeBackgroundPaletteAdd{func='add', intensity=0x04, red=false, green=false, blue=true}
	updateScrollWave(66)
	showFrame(1)
	move(ctx().ent, 0, 29)
	move(ctx().ent, 4, 10)
	move(ctx().ent, 1, 6)
	_107187()
	setAttackerSprite(18, 19)
	for i=1,21 do
		updateScrollWave(66)
		showFrame(31)
	end
	unpauseLayer(128)
	move(ctx().ent, 7, 23)
	updateScrollWave(66)
	showFrame(0)
	updateScrollWave(66)
	showFrame(0)
	setAttackerSprite(4, 6)
	move(ctx().ent, 6, 6)
	move(ctx().ent, 3, 25)
	updateScrollWave(66)
	showFrame(8)
	updateScrollWave(66)
	showFrame(8)
	updateScrollWave(66)
	showFrame(9)
	updateScrollWave(66)
	showFrame(9)
	move(ctx().ent, 0, 17)
	move(ctx().ent, 3, 6)
	for i=1,4 do
		updateScrollWave(66)
		showFrame(2)
	end
	for i=1,17 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=false, green=false, blue=true}
		updateScrollWave(66)
		setTargetColorPaletteToNormal()
		showFrame(2)
	end
	initScrollWave(66, 70)
	for i=1,4 do
		updateScrollWave(66)
		showFrame(31)
	end
	initScrollWave(66, 68)
	for i=1,4 do
		updateScrollWave(66)
		showFrame(31)
	end
	initScrollWave(66, 66)
	for i=1,4 do
		updateScrollWave(66)
		showFrame(31)
	end
	initScrollWave(64, 64)
	updateScrollWave(66)
	setAttackerSprite(0, 0)
	setFixedDrawOrder(0)
	endScript()
end
BattleAnimEffect[468]=||do
	setSpeedAndAlign(0, 128)
	setFixedDrawOrder(1)
	unpauseLayer(128)
	enableEchoSprites(129)
	attackDirPush()
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	setVectorOffset(0)
	move(ctx().ent, 6, 8)
	setAttackerSprite(7, 7)
	repeat
		showFrame(31)
	until jumpFwdAlongVecUntil(8)
	setFixedDrawOrder(0)
	showFrame(31)
	setFixedDrawOrder(1)
	showThread(1)
	setAttackerSprite(18, 19)
	move(ctx().ent, 4, 26)
	move(ctx().ent, 1, 20)
	if animationIsHflipped() then setDirAndMove(3, 0x02) end
	showFrame(0)
	showFrame(0)
	showFrame(0)
	showFrame(0)
	move(ctx().ent, 3, 18)
	setAttackerSprite(4, 6)
	showFrame(1)
	showFrame(1)
	showFrame(1)
	showFrame(1)
	showThread(0)
	move(ctx().ent, 6, 6)
	showFrame(2)
	showFrame(2)
	showFrame(2)
	showFrame(2)
	showFrame(3)
	showFrame(3)
	showFrame(3)
	showFrame(3)
	for i=1,3 do
		move(ctx().target, 3, 0x06)
		showFrame(31)
	end
	for i=1,9 do
		move(ctx().target, 3, 0x03)
		showFrame(31)
		move(ctx().target, 4, 0x03)
		showFrame(31)
	end
	for i=1,3 do
		move(ctx().target, 4, 0x06)
		showFrame(31)
	end
	move(ctx().ent, 6, 32)
	move(ctx().ent, 6, 6)
	move(ctx().ent, 4, 15)
	showThread(1)
	setAttackerSprite(18, 19)
	if animationIsHflipped() then setDirAndMove(3, 0x02) end
	move(ctx().attacker, 6, 0x03)
	move(ctx().attacker, 3, 0x04)
	move(ctx().ent, 6, 3)
	move(ctx().ent, 3, 4)
	showFrame(4)
	move(ctx().attacker, 6, 0x03)
	move(ctx().attacker, 3, 0x04)
	move(ctx().ent, 6, 3)
	move(ctx().ent, 3, 4)
	showFrame(4)
	move(ctx().attacker, 6, 0x02)
	move(ctx().attacker, 3, 0x04)
	move(ctx().ent, 6, 2)
	move(ctx().ent, 3, 4)
	showFrame(4)
	move(ctx().attacker, 6, 0x01)
	move(ctx().attacker, 3, 0x04)
	move(ctx().ent, 6, 1)
	move(ctx().ent, 3, 4)
	showFrame(4)
	move(ctx().attacker, 3, 0x04)
	move(ctx().ent, 3, 4)
	showFrame(4)
	move(ctx().attacker, 1, 0x02)
	move(ctx().attacker, 3, 0x04)
	move(ctx().ent, 1, 2)
	move(ctx().ent, 3, 4)
	showFrame(4)
	move(ctx().attacker, 1, 0x03)
	move(ctx().attacker, 3, 0x04)
	move(ctx().ent, 1, 3)
	move(ctx().ent, 3, 4)
	showFrame(4)
	move(ctx().attacker, 1, 0x04)
	move(ctx().attacker, 3, 0x04)
	move(ctx().ent, 1, 4)
	move(ctx().ent, 3, 4)
	showFrame(4)
	move(ctx().ent, 6, 11)
	move(ctx().ent, 3, 21)
	showFrame(5)
	showFrame(5)
	showFrame(6)
	showFrame(6)
	setAttackerSprite(4, 6)
	move(ctx().ent, 1, 25)
	move(ctx().ent, 3, 27)
	for i=1,9 do
		showFrame(7)
	end
	setAttackerSprite(20, 20)
	for i=1,9 do
		move(ctx().target, 1, 0x03)
		showFrame(31)
		move(ctx().target, 6, 0x03)
		showFrame(31)
	end
	setAttackerSprite(7, 7)
	for i=1,20 do
		move(ctx().attacker, 6, 0x09)
		showFrame(31)
	end
	move(ctx().attacker, 4, 0x20)
	attackDirPop()
	clearPosOffset()
	for i=1,20 do
		move(ctx().attacker, 6, 0x09)
	end
	setFixedDrawOrder(0)
	for i=1,20 do
		move(ctx().attacker, 1, 0x09)
		showFrame(31)
	end
	setAttackerSprite(20, 20)
	for i=1,33 do
		showFrame(31)
	end
	enableEchoSprites(3)
	setAttackerSprite(0, 0)
	endScript()
end
BattleAnimEffect[469]=||do
	setSpeedAndAlign(0, 160)
	moveThreadToThisThreadPos(1)
	setAllObjsSpriteData(32)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
	rotatePalette(12823)
	showFrame(0)
	setThreadVisible(1, false) -- 160
	playSoundDefault()
	for i=1,33 do
		changeSprite2PaletteSub{func='sub', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12823)
		showFrame(0)
	end
	for i=1,65 do
		rotatePalette(12823)
		showFrame(0)
	end
	for i=1,33 do
		changeSprite2PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		rotatePalette(12823)
		showFrame(0)
	end
	endScript()
end
BattleAnimEffect[467]=||do
	setSpeedAndAlign(0, 128)
	if ctx().swdtechHitIndex == 0 then
		attackDirPush()
		moveToAttacker_85()
		setVecFromAttackerToTarget()
		doubleActionSpeed()
		showFrame(1)
		setVectorOffset(0)
		showThread(1)
		setAttackerSprite(18, 19)
		move(ctx().ent, 6, 8)
		playSound(0x5b)
		repeat
			showFrame(31)
		until jumpFwdAlongVecUntil(6)
		unpauseLayer(128)
		playSoundDefault()
		showThread(1)
		setAttackerSprite(18, 19)
		attackerAction(0)
		if animationIsHflipped() then setDirAndMove(3, 0x02) end
		move(ctx().ent, 7, 23)
		showFrame(4)
		showFrame(4)
		showFrame(4)
		showFrame(4)
		setAttackerSprite(4, 6)
		move(ctx().ent, 6, 11)
		move(ctx().ent, 3, 21)
		changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
		showFrame(5)
		showFrame(5)
		showFrame(5)
		showFrame(5)
		showFrame(6)
		showFrame(6)
		showFrame(6)
		showFrame(6)
		move(ctx().ent, 1, 23)
		move(ctx().ent, 3, 27)
		for i=1,9 do
			move(ctx().target, 1, 0x04)
			changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
			showFrame(7)
			move(ctx().target, 6, 0x04)
			changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
			showFrame(7)
		end
		setAttackerSprite(0, 0)
		return endScript()
	elseif ctx().swdtechHitIndex == 1 then
		enableEchoSprites(129)
		move(ctx().ent, 6, 8)
		_107465()
		changeBackgroundPaletteAddAbs{intensity=0x1f, red=false, green=true, blue=false}
		attackerAction(0)
		moveToAttacker_80_4f()
		setAttackerSprite(18, 19)
		move(ctx().ent, 4, 26)
		move(ctx().ent, 1, 28)
		showFrame(0)
		showFrame(0)
		move(ctx().ent, 3, 18)
		setAttackerSprite(4, 6)
		showFrame(1)
		showFrame(1)
		showThread(0)
		move(ctx().ent, 6, 6)
		showFrame(2)
		showFrame(2)
		if animationIsHflipped() then setDirAndMove(3, 0x02) end
		for i=1,5 do
			move(ctx().target, 3, 0x03)
			changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=false, green=true, blue=false}
			showFrame(3)
			move(ctx().target, 4, 0x03)
			changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=false, green=true, blue=false}
			showFrame(3)
		end
		setAttackerSprite(0, 0)
		return
	elseif ctx().swdtechHitIndex == 2 then
		move(ctx().ent, 6, 8)
		_107465()
		changeBackgroundPaletteAddAbs{intensity=0x1f, red=false, green=false, blue=true}
		attackerAction(0)
		moveToAttacker_80_4f()
		setAttackerSprite(18, 19)
		move(ctx().ent, 4, 26)
		move(ctx().ent, 1, 28)
		showFrame(0)
		showFrame(0)
		move(ctx().ent, 3, 18)
		setAttackerSprite(4, 6)
		showFrame(1)
		showFrame(1)
		showThread(0)
		move(ctx().ent, 6, 6)
		showFrame(2)
		showFrame(2)
		if animationIsHflipped() then setDirAndMove(3, 0x02) end
		for i=1,5 do
			move(ctx().target, 3, 0x03)
			changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=false, green=false, blue=true}
			showFrame(3)
			move(ctx().target, 4, 0x03)
			changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=false, green=false, blue=true}
			showFrame(3)
		end
		setAttackerSprite(0, 0)
		return endScript()
	elseif ctx().swdtechHitIndex == 3 then
		showThread(1)
		quadraSlamSlice()
		move(ctx().ent, 6, 8)
		attackerAction(38)
		showFrame(31)
		quadraSlamSlice()
		unpauseLayer(128)
		for i=1,17 do
			showFrame(31)
		end
		playSoundDefault()
		enableEchoSprites(1)
		changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=false, blue=false}
		attackerAction(0)
		moveToAttacker_80_4f()
		setAttackerSprite(18, 19)
		move(ctx().ent, 4, 26)
		move(ctx().ent, 1, 28)
		showFrame(0)
		showFrame(0)
		move(ctx().ent, 3, 18)
		setAttackerSprite(4, 6)
		showFrame(1)
		showFrame(1)
		showThread(0)
		move(ctx().ent, 6, 6)
		showFrame(2)
		showFrame(2)
		if animationIsHflipped() then setDirAndMove(3, 0x02) end
		for i=1,5 do
			move(ctx().target, 3, 0x03)
			changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=false, blue=false}
			showFrame(3)
			move(ctx().target, 4, 0x03)
			changeBackgroundPaletteAdd{func='sub', intensity=0x04, red=true, green=false, blue=false}
			showFrame(3)
		end
		setAttackerSprite(0, 0)
		attackDirPop()
		quadraSlamSlice()
		attackerAction(3)
		showFrame(31)
		quadraSlamSlice()
		clearPosOffset()
		attackerAction(38)
		for i=1,9 do
			showFrame(31)
		end
		attackerAction(0)
		doubleActionSpeed()
		showFrame(0)
	end
end
_107465=||do
	showThread(1)
	quadraSlamSlice()
	attackerAction(38)
	playSound(0x5b)
	showFrame(31)
	quadraSlamSlice()
	unpauseLayer(128)
	for i=1,17 do
		showFrame(31)
	end
	playSoundDefault()
end
-- Slash 0
BattleAnimEffect[465]=||do
-- Slash 0
	setSpeedAndAlign(0, 128)
	moveToAttacker_85()
	calcVecFromAttackerToTarget()
	setScrollHDMA(0, 0x06)
	showThread(1)
	setAttackerSprite(18, 19)
	move(ctx().ent, 4, 27)
	move(ctx().ent, 1, 12)
	playSound(0x5b)
	repeat
		showFrame(0)
	until moveCharAlongVecUntil(8, 24)
	unpauseLayer(64)
	playSoundDefault()
	initScrollWave(132, 70)
	move(ctx().ent, 3, 17)
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	setAttackerSprite(4, 6)
	for i=1,8 do
		updateScrollWave(68)
		changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		showFrame(1)
	end
	move(ctx().ent, 6, 8)
	for i=1,8 do
		updateScrollWave(68)
		changeBackgroundPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		showFrame(2)
	end
	for i=1,8 do
		updateScrollWave(68)
		showFrame(3)
	end
	initScrollWave(129, 68)
	updateScrollWave(68)
	showFrame(31)
	showFrame(31)
	initScrollWave(129, 66)
	updateScrollWave(68)
	showFrame(31)
	showFrame(31)
	initScrollWave(129, 65)
	updateScrollWave(68)
	showFrame(31)
	showFrame(31)
	clear_BG1_HDMA_scrolldata()
	setAttackerSprite(55, 55)
	waitForScanline(160)
	setScrollHDMA(0, 0x03)
	showFrame(31)
	cmd_e6()
	showFrame(8)
	showFrame(3)
	showFrame(24)
	setAttackerSprite(0, 0)
	endScript()
end
-- Slash 2
BattleAnimEffect[466]=||do
-- Slash 2
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	changeSprite3PaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	circleSeProps(128, 128, 66, 32767, 255, 0)
	moveCircleToTarget()
	for i=1,16 do
		changeSprite3PaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=true}
		circleMoveAndResize(0, 0, -4)
		circleUpdate()
		showFrame(0)
		setThreadVisible(3, false) -- 80
	end
	setFixedDrawOrder(0)
	endScript()
end
BattleAnimEffect[464]=||do
	setSpeedAndAlign(0, 128)
	moveToAttacker_85()
	calcVecFromAttackerToTarget()
	showThread(1)
	setAttackerSprite(18, 19)
	move(ctx().ent, 7, 22)
	move(ctx().ent, 6, 8)
	playSound(0x5b)
	repeat
		showFrame(0)
	until moveCharAlongVecUntil(8, 24)
	playSound(0x65)
	unpauseLayer(128)
	move(ctx().ent, 6, 17)
	move(ctx().ent, 3, 18)
	setAttackerSprite(4, 6)
	showFrame(1)
	showFrame(1)
	showFrame(2)
	showFrame(2)
	move(ctx().ent, 0, 29)
	if animationIsHflipped() then setDirAndMove(3, 0x02) end
	for i=1,17 do
		showFrame(3)
	end
	setAttackerSprite(55, 55)
	showFrame(31)
	cmd_e6()
	showFrame(8)
	showFrame(3)
	showFrame(24)
	setAttackerSprite(0, 0)
	endScript()
end
-- Dispatch 0
BattleAnimEffect[463]=||do
-- Dispatch 0
	setSpeedAndAlign(0, 128)
	moveToAttacker_85()
	calcVecFromAttackerToTarget()
	showThread(1)
	setAttackerSprite(4, 6)
	if animationIsHflipped() then setDirAndMove(3, 0x02) end
	move(ctx().ent, 6, 18)
	move(ctx().ent, 3, 26)
	setScrollHDMA(0, 0x06)
	enableEchoSprites(129)
	playSound(0x4c)
	repeat
		showFrame(3)
	until moveCharAlongVecUntil(8, 24)
	setFixedDrawOrder(1)
	playSoundDefault()
	initScrollWave(132, 71)
	for i=1,33 do
		updateScrollWave(68)
		showFrame(3)
	end
	initScrollWave(132, 69)
	updateScrollWave(68)
	showFrame(3)
	showFrame(3)
	initScrollWave(132, 67)
	updateScrollWave(68)
	showFrame(3)
	showFrame(3)
	initScrollWave(132, 65)
	updateScrollWave(68)
	showFrame(3)
	showFrame(3)
	clear_BG1_HDMA_scrolldata()
	setScrollHDMA(0, 0x03)
	setFixedDrawOrder(0)
	setAttackerSprite(55, 55)
	showFrame(31)
	cmd_e6()
	showFrame(8)
	showFrame(3)
	showFrame(24)
	setAttackerSprite(0, 0)
	for i=1,32 do
		showFrame(31)
	end
	enableEchoSprites(1)
	endScript()
end
-- AIR_ANCHOR 0
BattleAnimEffect[87]=||do
-- AIR_ANCHOR 0
	setSpeedAndAlign(0, 32)
	for i=1,17 do
		showFrame(31)
	end
	moveToAttacker_85()
	setVecFromAttackerToTarget()
	if not currentEntHasSteppedForwardToAttack() then
		move(ctx().ent, 3, 24)
	end
	playSoundDefault()
	move(ctx().ent, 1, 4)
	showFrame(1)
	move(ctx().ent, 3, 8)
	showFrame(1)
	setVectorOffset(0)
	repeat
		showFrame(1)
	until moveAlongVecInArcUntil(8)
	move(ctx().target, 3, 0x08)
	repeat
		showFrame(1)
	until moveAlongVecInArcUntil(8)
	for i=1,5 do
		move(ctx().target, 3, 0x01)
		move(ctx().ent, 3, 1)
		showFrame(31)
		move(ctx().target, 4, 0x01)
		move(ctx().ent, 4, 1)
		showFrame(31)
	end
	move(ctx().target, 4, 0x08)
	endScript()
end
BattleAnimEffect[88]=||do
	setSpeedAndAlign(0, 32)
	if not currentEntHasSteppedForwardToAttack() then
		_107019()
	end
	moveToAttacker_85()
	setAttackerSprite(21, 21)
	move(ctx().ent, 3, 13)
	move(ctx().ent, 1, 5)
	for i=1,65 do
		showFrame(0)
	end
	setAttackerSprite(0, 0)
	endScript()
end
-- DEBILITATOR 0
BattleAnimEffect[83]=||do
-- DEBILITATOR 0
	setSpeedAndAlign(64, 32)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	showFrame(5)
	endScript()
end
-- DEBILITATOR 1
BattleAnimEffect[84]=||do
-- DEBILITATOR 1
	setSpeedAndAlign(0, 32)
	setThreadVisible(1, false) -- 160
	for i=1,41 do
		showFrame(15)
	end
	moveToAttacker_85()
	circleSeProps(0, 203, 1, 7679, 255, 0)
	circleMoveToAttacker()
	if not currentEntHasSteppedForwardToAttack() then
		move(ctx().ent, 3, 24)
		circleMove(-24, 0)
	end
	setThreadVisible(1, true) -- 128
	showFrame(0)
	setThreadVisible(1, false) -- 160
	for i=1,33 do
		circleMoveAndResize(0, 0, 1)
		circleUpdate()
		rotatePalette(13347)
		showFrame(0)
	end
	for i=1,65 do
		rotatePalette(13347)
		showFrame(0)
	end
	for i=1,29 do
		circleMoveAndResize(0, 0, -1)
		circleUpdate()
		rotatePalette(13347)
		showFrame(0)
	end
	endScript()
end
-- DEBILITATOR 2
BattleAnimEffect[85]=||do
-- DEBILITATOR 2
	setSpeedAndAlign(0, 160)
	moveToAttacker_85()
	if not currentEntHasSteppedForwardToAttack() then
		move(ctx().ent, 3, 24)
	end
	playSoundDefault()
	setThreadVisible(3, false) -- 80
	for i=1,71 do
		showFrame(1)
	end
	setMosaic(0xf4)
	setThreadVisible(3, true) -- 64
	showFrame(0)
	setThreadVisible(3, false) -- 80
	setMosaic(0x84)
	_1076b6()
	setMosaic(0x74)
	_1076b6()
	setMosaic(0x64)
	_1076b6()
	setMosaic(0x54)
	_1076b6()
	setMosaic(0x44)
	_1076b6()
	setMosaic(0x34)
	_1076b6()
	setMosaic(0x24)
	_1076b6()
	setMosaic(0x14)
	_1076b6()
	setMosaic(0x00)
	for i=1,21 do
		_1076b6()
	end
	endScript()
end
_1076b6=||do
	rotatePalette(6163)
	showFrame(0)
	showFrame(0)
end
BattleAnimEffect[86]=||do
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	if not currentEntHasSteppedForwardToAttack() then
		_107019()
	end
	moveToAttacker_85()
	move(ctx().ent, 2, 25)
	for i=1,161 do
		showFrame(0)
	end
	setFixedDrawOrder(0)
	endScript()
end
BattleAnimEffect[80]=||do
	setSpeedAndAlign(0, 128)
	if not currentEntHasSteppedForwardToAttack() then
		_107019()
	end
	setAttackerSprite(21, 21)
	moveToAttacker_85()
	calcVecFromAttackerToTarget()
	move(ctx().ent, 3, 12)
	move(ctx().ent, 1, 5)
	repeat
		rotatePalette(47139)
		showFrame(0)
	until moveCharAlongVecUntil(4, 32)
	playSoundDefault()
	for i=1,3 do
		move(ctx().ent, 4, 20)
		move(ctx().ent, 1, 3)
		setAttackerSprite(3, 3)
		move(ctx().attacker, 3, 0x01)
		move(ctx().ent, 3, 1)
		_1077d5()
		showFrame(1)
		_1077db()
		showFrame(1)
		_1077d5()
		showFrame(1)
		move(ctx().ent, 4, 4)
		move(ctx().ent, 6, 3)
		setAttackerSprite(69, 69)
		move(ctx().attacker, 3, 0x01)
		move(ctx().ent, 3, 1)
		_1077db()
		showFrame(2)
		_1077d5()
		showFrame(2)
		_1077db()
		showFrame(2)
		move(ctx().ent, 3, 4)
		move(ctx().ent, 6, 21)
		showThread(128)
		setAttackerSprite(16, 16)
		move(ctx().attacker, 3, 0x01)
		move(ctx().ent, 3, 1)
		_1077d5()
		showFrame(3)
		_1077db()
		showFrame(3)
		_1077d5()
		showFrame(3)
		showThread(64)
		move(ctx().ent, 3, 20)
		move(ctx().ent, 1, 21)
		setAttackerSprite(21, 21)
		move(ctx().attacker, 3, 0x01)
		move(ctx().ent, 3, 1)
		_1077db()
		showFrame(0)
		_1077d5()
		showFrame(0)
		_1077db()
		showFrame(0)
	end
	for i=1,3 do
		move(ctx().ent, 4, 20)
		move(ctx().ent, 1, 3)
		setAttackerSprite(3, 3)
		move(ctx().attacker, 4, 0x01)
		move(ctx().ent, 4, 1)
		_1077e1()
		showFrame(1)
		_1077e7()
		showFrame(1)
		_1077e1()
		showFrame(1)
		move(ctx().ent, 4, 4)
		move(ctx().ent, 6, 3)
		setAttackerSprite(69, 69)
		move(ctx().attacker, 4, 0x01)
		move(ctx().ent, 4, 1)
		_1077e7()
		showFrame(2)
		_1077e1()
		showFrame(2)
		_1077e7()
		showFrame(2)
		move(ctx().ent, 3, 4)
		move(ctx().ent, 6, 21)
		showThread(128)
		setAttackerSprite(16, 16)
		move(ctx().attacker, 4, 0x01)
		move(ctx().ent, 4, 1)
		_1077e1()
		showFrame(3)
		_1077e7()
		showFrame(3)
		_1077e1()
		showFrame(3)
		showThread(64)
		move(ctx().ent, 3, 20)
		move(ctx().ent, 1, 21)
		setAttackerSprite(21, 21)
		move(ctx().attacker, 4, 0x01)
		move(ctx().ent, 4, 1)
		_1077e7()
		showFrame(0)
		_1077e1()
		showFrame(0)
		_1077e7()
		showFrame(0)
	end
	move(ctx().ent, 4, 20)
	move(ctx().ent, 1, 3)
	setAttackerSprite(3, 3)
	rotatePalette(47139)
	showFrame(1)
	rotatePalette(47139)
	showFrame(1)
	rotatePalette(47139)
	showFrame(1)
	move(ctx().ent, 4, 4)
	move(ctx().ent, 6, 3)
	setAttackerSprite(69, 69)
	rotatePalette(47139)
	showFrame(2)
	cmd_e6()
	showFrame(4)
	showFrame(6)
	use8x8BG1Tiles()
	setAttackerSprite(0, 0)
	endScript()
end
_1077d5=||do
	move(ctx().target, 3, 0x01)
	rotatePalette(47139)
end
_1077db=||do
	move(ctx().target, 4, 0x01)
	rotatePalette(47139)
end
_1077e1=||do
	move(ctx().target, 3, 0x01)
	rotatePalette(47139)
end
_1077e7=||do
	move(ctx().target, 4, 0x01)
	rotatePalette(47139)
end
-- AUTOCROSSBOW 1
BattleAnimEffect[75]=||do
-- AUTOCROSSBOW 1
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	waitForScanline(160)
	setBlend(0, 0)
	if not currentEntHasSteppedForwardToAttack() then
		_107067()
	end
	playSoundDefault()
	moveToAttacker_85()
	setAttackerSprite(21, 21)
	move(ctx().ent, 3, 11)
	move(ctx().ent, 1, 4)
	for i=1,ctx().numThreads do
		waitAndIncFrame(2, 2)
		showFrame(0)
	end
	resetFrameOffset()
	for i=1,17 do
		showFrame(0)
	end
	setAttackerSprite(0, 0)
	setFixedDrawOrder(0)
	endScript()
end
-- AUTOCROSSBOW 0
BattleAnimEffect[76]=||do
-- AUTOCROSSBOW 0
	setSpeedAndAlign(0, 32)
	moveToAttacker_85()
	if not currentEntHasSteppedForwardToAttack() then
		for i=1,8 do
			showFrame(31)
		end
		move(ctx().ent, 3, 8)
	end
	playSoundDefault()
	setVecFromAttackerToRandomLocOnTarget()
	setVectorOffset(16)
	repeat
		showFrame(2)
	until moveAlongVecUntil(8)
	for i=1,9 do
		move(ctx().target, 3, 1)
		move(ctx().ent, 3, 1)
		showFrame(3)
		move(ctx().target, 4, 1)
		move(ctx().ent, 4, 1)
		showFrame(3)
	end
	endScript()
end
BattleAnimEffect[82]=||do
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	if not currentEntHasSteppedForwardToAttack() then
		_107019()
	end
	playSoundDefault()
	moveToAttacker_85()
	setAttackerSprite(21, 21)
	move(ctx().ent, 5, 16)
	for i=1,17 do
		showFrame(0)
	end
	changeBackgroundPaletteAddAbs{intensity=0x1f, red=true, green=true, blue=true}
	changeMonsterPaletteAddAbs{intensity=0x00, red=true, green=true, blue=false}
	for i=1,17 do
		changeMonsterPaletteAdd{func='add', intensity=0x02, red=true, green=true, blue=false}
		showFrame(0)
	end
	for i=1,33 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		changeMonsterPaletteAdd{func='sub', intensity=0x02, red=true, green=true, blue=false}
		showFrame(0)
	end
	setAttackerSprite(0, 0)
	setFixedDrawOrder(0)
	endScript()
end
-- NOISEBLASTER 0
BattleAnimEffect[77]=||do
-- NOISEBLASTER 0
	setSpeedAndAlign(0, 32)
	for i=1,33 do
		move(ctx().target, 3, 0x01)
		showFrame(31)
		move(ctx().target, 4, 0x01)
		showFrame(31)
	end
	endScript()
end
BattleAnimEffect[78]=||do
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	if not currentEntHasSteppedForwardToAttack() then
		_107019()
	end
	setAttackerSprite(21, 21)
	moveToAttacker_85()
	move(ctx().ent, 3, 21)
	move(ctx().ent, 6, 13)
	playSoundDefault()
	initScrollWave(68, 64)
	initScrollWave(66, 130)
	updateScrollWave(194)
	showFrame(0)
	showFrame(0)
	showFrame(0)
	showFrame(0)
	initScrollWave(68, 66)
	initScrollWave(66, 132)
	for i=1,65 do
		updateScrollWave(194)
		showFrame(0)
	end
	initScrollWave(68, 65)
	initScrollWave(66, 131)
	updateScrollWave(194)
	for i=1,4 do
		showFrame(0)
	end
	initScrollWave(68, 64)
	initScrollWave(66, 130)
	updateScrollWave(194)
	showFrame(0)
	showFrame(0)
	initScrollWave(68, 129)
	updateScrollWave(194)
	showFrame(0)
	showFrame(0)
	initScrollWave(64, 128)
	updateScrollWave(194)
	showFrame(0)
	setAttackerSprite(0, 0)
	setFixedDrawOrder(0)
	endScript()
end
-- Sour Mouth 2, BIO_BLASTER 2
BattleAnimEffect[74]=||do
-- Sour Mouth 2, BIO_BLASTER 2
	setSpeedAndAlign(0, 160)
	setFixedDrawOrder(1)
	circleSeProps(0, 203, 4, 32767, 222, 32)
	circleMoveToAttacker()
	if not currentEntHasSteppedForwardToAttack() then
		circleMove(-24, 0)
		for i=1,8 do
			showFrame(9)
		end
	end
	playSoundDefault()
	circleMove(-40, -5)
	setScrollHDMA(2, 0x07)
	initScrollWave(33, 72)
	initScrollWave(34, 130)
	for i=1,56 do
		circleMove(-2, 0)
		circleMoveAndResize(0, 0, 2)
		circleUpdate()
		updateScrollWave(193)
		showFrame(0)
	end
	changeSprite3PaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,33 do
		changeSprite3PaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
		circleMoveAndResize(0, 0, 1)
		circleUpdate()
		updateScrollWave(193)
		showFrame(0)
	end
	clear_BG3_HDMA_scrolldata()
	setScrollHDMA(2, 0x05)
	setFixedDrawOrder(0)
	endScript()
end
BattleAnimEffect[73]=||do
	setSpeedAndAlign(0, 32)
	if not currentEntHasSteppedForwardToAttack() then
		_107019()
	end
	moveToAttacker_85()
	setAttackerSprite(21, 21)
	move(ctx().ent, 3, 12)
	move(ctx().ent, 6, 12)
	for i=1,65 do
		showFrame(0)
	end
	setAttackerSprite(0, 0)
	endScript()
end
BattleAnimEffect[81]=||do
	setSpeedAndAlign(0, 128)
	if not currentEntHasSteppedForwardToAttack() then
		_107019()
	end
	calcVecFromAttackerToTarget()
	setAttackerSprite(21, 21)
	moveToAttacker_85()
	move(ctx().ent, 1, 8)
	move(ctx().ent, 4, 2)
	return _107945()
end
BattleAnimEffect[79]=||do
	showFrame(0)
	while jumpStep() do
		_107019()
	end
	calcVecFromAttackerToTarget()
	setAttackerSprite(21, 21)
	moveToAttacker_85()
	return _107945()
end
_107945=||do
	move(ctx().ent, 3, 13)
	move(ctx().ent, 6, 16)
	repeat
		rotatePalette(47139)
		showFrame(0)
	until moveCharAlongVecUntil(4, 32)
	playSoundDefault()
	for i=1,9 do
		move(ctx().attacker, 3, 0x01)
		move(ctx().ent, 3, 1)
		move(ctx().target, 4, 0x01)
		rotatePalette(47139)
		showFrame(0)
		move(ctx().target, 3, 0x01)
		rotatePalette(47139)
		showFrame(0)
	end
	for i=1,9 do
		move(ctx().attacker, 4, 0x01)
		move(ctx().ent, 4, 1)
		move(ctx().target, 4, 0x01)
		rotatePalette(47139)
		showFrame(0)
		move(ctx().target, 3, 0x01)
		rotatePalette(47139)
		showFrame(0)
	end
	hflipAnim(64)
	setAttackerSprite(69, 69)
	move(ctx().ent, 3, 26)
	rotatePalette(47139)
	showFrame(0)
	cmd_e6()
	showFrame(4)
	showFrame(6)
	use8x8BG1Tiles()
	move(ctx().ent, 4, 26)
	setAttackerSprite(21, 21)
	hflipAnim(64)
	for i=1,17 do
		rotatePalette(47139)
		showFrame(0)
	end
	setAttackerSprite(0, 0)
	endScript()
end
BattleAnimEffect[67]=||do
	setSpeedAndAlign(0, 32)
	setThreadFacingDirToMatchAttacker()
	for i=1,15 do
		showFrame(31)
	end
	playSoundDefault()
	moveBlock()
	move(ctx().ent, 3, 16)
	move(ctx().ent, 1, 8)
	for i=1,17 do
		move(ctx().ent, 3, 1)
		showFrame(24)
		move(ctx().ent, 4, 1)
		showFrame(24)
	end
	unpauseLayer(192)
	endScript()
end
BattleAnimEffect[68]=||do
	setSpeedAndAlign(0, 32)
	setThreadFacingDirToMatchAttacker()
	for i=1,15 do
		showFrame(31)
	end
	playSoundDefault()
	moveBlock()
	move(ctx().ent, 3, 17)
	move(ctx().ent, 1, 8)
	for i=1,17 do
		move(ctx().ent, 3, 1)
		showFrame(25)
		move(ctx().ent, 4, 1)
		showFrame(25)
	end
	unpauseLayer(192)
	endScript()
end
BattleAnimEffect[69]=||do
	setSpeedAndAlign(0, 32)
	for i=1,15 do
		showFrame(31)
	end
	playSound(0xc2)
	setThreadFacingDirToMatchAttacker()
	setTargetSprite(4, 6)
	moveIfBlockFlipped(97)
	for i=1,17 do
		moveBlock()
		move(ctx().ent, 3, 12)
		move(ctx().ent, 1, 24)
		showFrame(26)
	end
	setTargetSprite(0, 0)
	unpauseLayer(192)
	endScript()
end
BattleAnimEffect[70]=||do
	setSpeedAndAlign(0, 32)
	for i=1,15 do
		showFrame(31)
	end
	playSound(0xc2)
	setThreadFacingDirToMatchAttacker()
	setTargetSprite(4, 6)
	moveIfBlockFlipped(97)
	for i=1,17 do
		moveBlock()
		move(ctx().ent, 3, 12)
		move(ctx().ent, 1, 24)
		showFrame(27)
	end
	setTargetSprite(0, 0)
	unpauseLayer(192)
	endScript()
end
BattleAnimEffect[64]=||do
	setSpeedAndAlign(0, 32)
	for i=1,7 do
		showFrame(31)
	end
	playSoundDefault()
	setTargetSprite(7, 7)
	for i=1,17 do
		showFrame(31)
	end
	setTargetSprite(0, 0)
	unpauseLayer(192)
	endScript()
end
BattleAnimEffect[71]=||do
	setSpeedAndAlign(0, 32)
	for i=1,15 do
		showFrame(31)
	end
	playSound(0x0d)
	blockDrawOrder(1)
	setThreadFacingDirToMatchAttacker()
	moveBlock()
	move(ctx().ent, 1, 14)
	move(ctx().ent, 3, 2)
	setTargetSprite(18, 19)
	moveIfBlockFlipped(130)
	flipTargetDir(64, 0)
	for i=1,17 do
		showFrame(28)
	end
	blockDrawOrder(64)
	move(ctx().ent, 1, 3)
	move(ctx().ent, 4, 2)
	setTargetSprite(4, 6)
	for i=1,17 do
		showFrame(29)
	end
	setTargetSprite(0, 0)
	unpauseLayer(192)
	endScript()
end
BattleAnimEffect[99]=||do
	setSpeedAndAlign(0, 32)
	setThreadFacingDirToMatchAttacker()
	for i=1,8 do
		showFrame(31)
	end
	playSoundChing()
	setTargetSprite(6, 4)
	for i=1,33 do
		moveBlock()
		move(ctx().ent, 3, 8)
		move(ctx().ent, 1, 16)
		showFrame(30)
	end
	setTargetSprite(0, 0)
	unpauseLayer(192)
	endScript()
end
BattleAnimEffect[72]=||do
	setSpeedAndAlign(0, 32)
	setThreadFacingDirToMatchAttacker()
	for i=1,8 do
		showFrame(31)
	end
	setTargetSprite(6, 4)
	playSound(0xa0)
	for i=1,33 do
		moveBlock()
		move(ctx().ent, 3, 8)
		move(ctx().ent, 1, 16)
		showFrame(30)
	end
	setTargetSprite(0, 0)
	unpauseLayer(192)
	endScript()
end
BattleAnimEffect[66]=||do
	setSpeedAndAlign(240, 32)
	playSoundChing()
	setThreadFacingDirToMatchAttacker()
	move(ctx().ent, 3, 8)
	setPalette(0x07)
	showFrame(29)
	showFrame(29)
	unpauseLayer(192)
	endScript()
end
BattleAnimEffect[152]=||do
	setSpeedAndAlign(32, 0)
	move(ctx().ent, 4, 9)
	setThreadSpriteTilePriorityTo(0)
	showFrame(0)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	blockDrawOrder(128)
	showFrame(5)
	showFrame(6)
	showFrame(7)
	showFrame(8)
	blockDrawOrder(64)
	showFrame(9)
	showFrame(10)
	showFrame(11)
	showFrame(12)
	showFrame(13)
	showFrame(14)
	endScript()
end
BattleAnimEffect[2]=||do
	setSpeedAndAlign(0, 32)
	if magitekMode() then
		for i=1,13 do
			showFrame(15)
		end
	else
		for i=1,7 do
			showFrame(15)
		end
	end
	playSound(0) panBasedOnSpriteY()
	setTargetSprite(22, 22)
	for k=0,4+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for i=1,9 do
		move(ctx().target, 3, 0x01)
		showFrame(15)
		move(ctx().target, 4, 0x01)
		showFrame(15)
	end
	setTargetSprite(0, 0)
	endScript()
end
BattleAnimEffect[3]=BattleAnimEffect[61]:=BattleAnimEffect[62]:=||do
	setSpeedAndAlign(0, 32)
	if magitekMode() then
		for i=1,13 do
			showFrame(15)
		end
	else
		for i=1,7 do
			showFrame(15)
		end
	end
	playSound(0) panBasedOnSpriteY()
	setTargetSprite(22, 22)
	for k=0,5+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for i=1,9 do
		move(ctx().target, 3, 0x01)
		showFrame(15)
		move(ctx().target, 4, 0x01)
		showFrame(15)
	end
	setTargetSprite(0, 0)
	endScript()
end
BattleAnimEffect[4]=||do
	setSpeedAndAlign(0, 32)
	if magitekMode() then
		for i=1,13 do
			showFrame(15)
		end
	else
		for i=1,7 do
			showFrame(15)
		end
	end
	playSound(0) panBasedOnSpriteY()
	setTargetSprite(22, 22)
	for k=0,3+1 do ctx().frameIndexOffset=k
		showFrame(0)
		showFrame(0)
		showFrame(0)
		showFrame(0)
	end
	for i=1,9 do
		move(ctx().target, 3, 0x01)
		showFrame(15)
		move(ctx().target, 4, 0x01)
		showFrame(15)
	end
	setTargetSprite(0, 0)
	endScript()
end
BattleAnimEffect[5]=||do
	setSpeedAndAlign(0, 32)
	if magitekMode() then
		for i=1,13 do
			showFrame(15)
		end
	else
		for i=1,7 do
			showFrame(15)
		end
	end
	playSound(0) panBasedOnSpriteY()
	setTargetSprite(22, 22)
	for k=0,10+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for i=1,9 do
		move(ctx().target, 3, 0x01)
		showFrame(15)
		move(ctx().target, 4, 0x01)
		showFrame(15)
	end
	setTargetSprite(0, 0)
	endScript()
end
BattleAnimEffect[6]=||do
	setSpeedAndAlign(0, 32)
	if magitekMode() then
		for i=1,13 do
			showFrame(15)
		end
	else
		for i=1,7 do
			showFrame(15)
		end
	end
	playSound(0) panBasedOnSpriteY()
	setTargetSprite(22, 22)
	for k=0,8+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for i=1,9 do
		move(ctx().target, 3, 0x01)
		showFrame(15)
		move(ctx().target, 4, 0x01)
		showFrame(15)
	end
	setTargetSprite(0, 0)
	endScript()
end
-- Pummel 1, Revenge 1, MoogleRush 1
BattleAnimEffect[8]=||do
-- Pummel 1, Revenge 1, MoogleRush 1
	setSpeedAndAlign(0, 32)
	if magitekMode() then
		for i=1,13 do
			showFrame(15)
		end
	else
		for i=1,7 do
			showFrame(15)
		end
	end
	playSoundDefault()
	setTargetSprite(22, 22)
	for k=0,12+1 do ctx().frameIndexOffset=k
		showFrame(0)
		showFrame(0)
	end
	for i=1,9 do
		move(ctx().target, 3, 0x01)
		showFrame(15)
		move(ctx().target, 4, 0x01)
		showFrame(15)
	end
	setTargetSprite(0, 0)
	endScript()
end
BattleAnimEffect[9]=||do
	setSpeedAndAlign(0, 32)
	if magitekMode() then
		for i=1,13 do
			showFrame(15)
		end
	else
		for i=1,7 do
			showFrame(15)
		end
	end
	playSound(0) panBasedOnSpriteY()
	setTargetSprite(22, 22)
	for k=0,10+1 do ctx().frameIndexOffset=k
		showFrame(0)
		showFrame(0)
	end
	for i=1,9 do
		move(ctx().target, 3, 0x01)
		showFrame(15)
		move(ctx().target, 4, 0x01)
		showFrame(15)
	end
	setTargetSprite(0, 0)
	endScript()
end
BattleAnimEffect[1]=||do
	setSpeedAndAlign(0, 32)
	if magitekMode() then
		for i=1,13 do
			showFrame(15)
		end
	else
		for i=1,7 do
			showFrame(15)
		end
	end
	playSound(0) panBasedOnSpriteY()
	setTargetSprite(22, 22)
	for k=0,7+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for i=1,9 do
		move(ctx().target, 3, 0x01)
		showFrame(15)
		move(ctx().target, 4, 0x01)
		showFrame(15)
	end
	setTargetSprite(0, 0)
	endScript()
end
-- Retort 1, Quadra Slam 1, Quadra Slice 1
BattleAnimEffect[0]=BattleAnimEffect[7]:=||do
-- Retort 1, Quadra Slam 1, Quadra Slice 1
	setSpeedAndAlign(0, 32)
	if magitekMode() then
		for i=1,13 do
			showFrame(15)
		end
	else
		for i=1,7 do
			showFrame(15)
		end
	end
	playSound(0) panBasedOnSpriteY()
	setTargetSprite(22, 22)
	for k=0,12+1 do ctx().frameIndexOffset=k
		showFrame(0)
	end
	for i=1,5 do
		move(ctx().target, 3, 0x01)
		showFrame(15)
		move(ctx().target, 4, 0x01)
		showFrame(15)
	end
	setTargetSprite(0, 0)
	endScript()
end
BattleAnimEffect[10]=||do
	setSpeedAndAlign(0, 32)
	if magitekMode() then
		for i=1,13 do
			showFrame(31)
		end
	else
		for i=1,24 do
			showFrame(31)
		end
	end
	moveThreadToAttackerThreadPos()
	move(ctx().ent, 4, 16)
	move(ctx().ent, 6, 24)
	setVecFromAttackerToRandomLocOnTarget()
	setVectorOffset(16)
	repeat
		showFrame(4)
	until moveAlongVecUntil(6)
	playSound(0x8e)
	for i=1,17 do
		showFrame(5)
	end
	endScript()
end
BattleAnimEffect[11]=BattleAnimEffect[14]:=||do
	setSpeedAndAlign(0, 32)
	if magitekMode() then
		for i=1,15 do
			showFrame(31)
		end
	else
		for i=1,8 do
			showFrame(31)
		end
	end
	moveThreadToAttackerThreadPos()
	move(ctx().ent, 4, 16)
	move(ctx().ent, 6, 24)
	setVecFromAttackerToRandomLocOnTarget()
	setVectorOffset(16)
	repeat
		showFrame(4)
	until moveAlongVecUntil(6)
	playSound(0x8e)
	for i=1,17 do
		showFrame(5)
	end
	endScript()
end
BattleAnimEffect[12]=BattleAnimEffect[13]:=||do
	setSpeedAndAlign(0, 32)
	if magitekMode() then
		for i=1,17 do
			showFrame(31)
		end
	else
		for i=1,9 do
			showFrame(31)
		end
	end
	moveThreadToAttackerThreadPos()
	move(ctx().ent, 7, 16)
	setVecFromAttackerToRandomLocOnTarget()
	setVectorOffset(16)
	repeat
		showFrame(0)
	until moveAlongVecUntil(6)
	playSound(0x94)
	for i=1,17 do
		showFrame(4)
	end
	endScript()
end
BattleAnimEffect[53]=||do
	setSpeedAndAlign(0, 32)
	if magitekMode() then
		for i=1,15 do
			showFrame(31)
		end
	else
		for i=1,8 do
			showFrame(31)
		end
	end
	moveThreadToAttackerThreadPos()
	move(ctx().ent, 6, 9)
	move(ctx().ent, 4, 7)
	move(ctx().ent, 3, 17)
	boomerang()
	showFrame(0)
	waitAndIncFrame(2, 6)
	showFrame(0)
	moveVecBoomerang(0x02, 0x06)
	endScript()
end
BattleAnimEffect[52]=||do
	setSpeedAndAlign(0, 32)
	if magitekMode() then
		for i=1,15 do
			showFrame(31)
		end
	else
		for i=1,8 do
			showFrame(31)
		end
	end
	moveThreadToAttackerThreadPos()
	move(ctx().ent, 4, 16)
	move(ctx().ent, 6, 24)
	boomerang()
	showFrame(4)
	showFrame(0)
	moveVecBoomerang(0x02, 0x03)
	endScript()
end
BattleAnimEffect[15]=||do
	setSpeedAndAlign(0, 32)
	showThread(1)
	setAttackerSprite(18, 19)
	move(ctx().ent, 7, 7)
	_107103()
	playSoundDefault()
	setAttackerSprite(4, 6)
	showFrame(31)
	endScript()
end
BattleAnimEffect[16]=BattleAnimEffect[17]:=||do
	setSpeedAndAlign(0, 32)
	showThread(1)
	setAttackerSprite(18, 19)
	move(ctx().ent, 4, 2)
	move(ctx().ent, 7, 23)
	_107130()
	for i=1,2 do
		setAttackerSprite(23, 24)
		showFrame(31)
		showFrame(31)
		setAttackerSprite(55, 7)
		showFrame(31)
		showFrame(31)
		setAttackerSprite(24, 23)
		showFrame(31)
		showFrame(31)
		setAttackerSprite(7, 55)
		showFrame(31)
		showFrame(31)
	end
	playSoundDefault()
	move(ctx().ent, 3, 17)
	move(ctx().ent, 0, 23)
	setAttackerSprite(4, 6)
	showFrame(1)
	showFrame(1)
	showFrame(1)
	showFrame(1)
	showFrame(2)
	showFrame(2)
	showFrame(2)
	showFrame(2)
	showThread(0)
	showFrame(3)
	showFrame(3)
	showFrame(3)
	showFrame(3)
	endScript()
end
BattleAnimEffect[47]=BattleAnimEffect[48]:=||do
	setSpeedAndAlign(0, 32)
	showThread(1)
	setAttackerSprite(18, 19)
	move(ctx().ent, 4, 2)
	move(ctx().ent, 7, 23)
	_107103()
	playSoundDefault()
	move(ctx().ent, 3, 17)
	move(ctx().ent, 0, 23)
	setAttackerSprite(4, 6)
	showFrame(1)
	showFrame(1)
	showFrame(1)
	showFrame(1)
	showFrame(2)
	showFrame(2)
	showFrame(2)
	showFrame(2)
	showThread(0)
	showFrame(3)
	showFrame(3)
	showFrame(3)
	showFrame(3)
	endScript()
end
BattleAnimEffect[19]=BattleAnimEffect[20]:=BattleAnimEffect[21]:=BattleAnimEffect[49]:=||do
	setSpeedAndAlign(0, 32)
	showThread(1)
	setAttackerSprite(18, 19)
	move(ctx().ent, 4, 2)
	move(ctx().ent, 7, 23)
	_107103()
	playSoundDefault()
	move(ctx().ent, 3, 17)
	move(ctx().ent, 0, 23)
	setAttackerSprite(4, 6)
	showFrame(1)
	showFrame(1)
	showFrame(1)
	showFrame(1)
	showFrame(2)
	showFrame(2)
	showFrame(2)
	showFrame(2)
	showThread(0)
	showFrame(3)
	showFrame(3)
	showFrame(3)
	showFrame(3)
	endScript()
end
BattleAnimEffect[34]=||do
	setSpeedAndAlign(0, 32)
	showThread(1)
	setAttackerSprite(18, 19)
	move(ctx().ent, 1, 15)
	move(ctx().ent, 3, 7)
	_107103()
	playSoundDefault()
	setAttackerSprite(4, 6)
	move(ctx().ent, 6, 15)
	showFrame(1)
	showFrame(1)
	showFrame(1)
	showFrame(1)
	showFrame(2)
	showFrame(2)
	showFrame(2)
	showFrame(2)
	move(ctx().ent, 6, 8)
	showThread(64)
	showFrame(3)
	showFrame(3)
	showFrame(3)
	showFrame(3)
	endScript()
end
BattleAnimEffect[33]=||do
	setSpeedAndAlign(0, 32)
	showThread(1)
	setAttackerSprite(18, 19)
	move(ctx().ent, 6, 9)
	move(ctx().ent, 3, 7)
	_107103()
	playSoundDefault()
	setAttackerSprite(4, 6)
	showFrame(1)
	showFrame(1)
	showFrame(1)
	showFrame(1)
	showFrame(2)
	showFrame(2)
	showFrame(2)
	showFrame(2)
	move(ctx().ent, 1, 8)
	showThread(128)
	showFrame(3)
	showFrame(3)
	showFrame(3)
	showFrame(3)
	endScript()
end
BattleAnimEffect[22]=BattleAnimEffect[23]:=BattleAnimEffect[26]:=BattleAnimEffect[27]:=BattleAnimEffect[28]:=BattleAnimEffect[32]:=BattleAnimEffect[35]:=BattleAnimEffect[38]:=BattleAnimEffect[39]:=BattleAnimEffect[41]:=BattleAnimEffect[42]:=BattleAnimEffect[43]:=BattleAnimEffect[44]:=BattleAnimEffect[90]:=BattleAnimEffect[91]:=||do
	setSpeedAndAlign(0, 32)
	showThread(1)
	setAttackerSprite(18, 19)
	move(ctx().ent, 4, 2)
	move(ctx().ent, 7, 23)
	_107103()
	playSoundDefault()
	move(ctx().ent, 3, 31)
	move(ctx().ent, 1, 23)
	setAttackerSprite(4, 6)
	showFrame(1)
	showFrame(1)
	showFrame(1)
	showFrame(1)
	move(ctx().ent, 6, 8)
	showThread(0)
	showFrame(2)
	showFrame(2)
	showFrame(2)
	showFrame(2)
	showFrame(3)
	showFrame(3)
	showFrame(3)
	showFrame(3)
	endScript()
end
BattleAnimEffect[24]=||do
	setSpeedAndAlign(0, 32)
	showThread(1)
	setAttackerSprite(18, 19)
	move(ctx().ent, 4, 2)
	move(ctx().ent, 7, 25)
	_107103()
	playSoundDefault()
	setAttackerSprite(4, 6)
	move(ctx().ent, 3, 32)
	showFrame(1)
	showFrame(1)
	showFrame(2)
	showFrame(2)
	move(ctx().ent, 3, 23)
	move(ctx().ent, 1, 11)
	showThread(128)
	if animationIsHflipped() then setDirAndMove(3, 0x02) end
	for i=1,17 do
		showFrame(3)
	end
	endScript()
end
BattleAnimEffect[25]=||do
	setSpeedAndAlign(0, 32)
	showThread(1)
	setAttackerSprite(18, 19)
	move(ctx().ent, 4, 2)
	move(ctx().ent, 7, 23)
	_107103()
	playSoundDefault()
	move(ctx().ent, 3, 32)
	showFrame(1)
	showFrame(1)
	setAttackerSprite(4, 6)
	showFrame(2)
	showFrame(2)
	move(ctx().ent, 3, 19)
	move(ctx().ent, 1, 10)
	showThread(128)
	if animationIsHflipped() then setDirAndMove(3, 0x02) end
	for i=1,17 do
		showFrame(3)
	end
	endScript()
end
BattleAnimEffect[56]=||do
	setSpeedAndAlign(0, 32)
	showThread(1)
	setAttackerSprite(18, 19)
	move(ctx().ent, 7, 22)
	move(ctx().ent, 4, 2)
	if animationIsHflipped() then setDirAndMove(3, 0x02) end
	setThreadSpriteTilePriorityTo(0)
	_107103()
	playSoundDefault()
	setAttackerSprite(4, 6)
	move(ctx().ent, 3, 2)
	move(ctx().ent, 1, 1)
	showFrame(1)
	move(ctx().ent, 3, 1)
	move(ctx().ent, 1, 2)
	showFrame(2)
	move(ctx().ent, 3, 6)
	move(ctx().ent, 1, 1)
	showFrame(3)
	move(ctx().ent, 3, 32)
	move(ctx().ent, 3, 8)
	move(ctx().ent, 1, 2)
	showFrame(4)
	move(ctx().ent, 1, 1)
	showFrame(5)
	move(ctx().ent, 1, 1)
	for i=1,17 do
		showFrame(6)
	end
	endScript()
end
BattleAnimEffect[55]=||do
	setSpeedAndAlign(0, 32)
	showThread(1)
	setAttackerSprite(18, 19)
	move(ctx().ent, 7, 22)
	move(ctx().ent, 4, 2)
	setThreadSpriteTilePriorityTo(0)
	_107103()
	playSoundDefault()
	move(ctx().ent, 6, 17)
	move(ctx().ent, 3, 19)
	setAttackerSprite(4, 6)
	showFrame(1)
	showFrame(1)
	showFrame(2)
	showFrame(2)
	move(ctx().ent, 6, 5)
	move(ctx().ent, 0, 31)
	if animationIsHflipped() then setDirAndMove(3, 0x02) end
	for i=1,17 do
		showFrame(3)
	end
	endScript()
end
BattleAnimEffect[54]=||do
	setSpeedAndAlign(0, 32)
	showThread(1)
	setAttackerSprite(18, 19)
	move(ctx().ent, 4, 2)
	move(ctx().ent, 7, 23)
	setThreadSpriteTilePriorityTo(0)
	_107103()
	playSoundDefault()
	move(ctx().ent, 3, 31)
	move(ctx().ent, 1, 23)
	setAttackerSprite(4, 6)
	showFrame(1)
	showFrame(1)
	showFrame(1)
	showFrame(1)
	move(ctx().ent, 6, 8)
	showThread(0)
	showFrame(2)
	showFrame(2)
	showFrame(2)
	showFrame(2)
	showFrame(3)
	showFrame(3)
	showFrame(3)
	showFrame(3)
	endScript()
end
BattleAnimEffect[92]=||do
	setSpeedAndAlign(0, 32)
	showThread(1)
	setAttackerSprite(18, 19)
	move(ctx().ent, 7, 22)
	move(ctx().ent, 1, 8)
	move(ctx().ent, 4, 4)
	_107103()
	playSoundDefault()
	move(ctx().ent, 6, 17)
	move(ctx().ent, 3, 22)
	setAttackerSprite(4, 6)
	showFrame(1)
	showFrame(1)
	showFrame(2)
	showFrame(2)
	move(ctx().ent, 0, 29)
	if animationIsHflipped() then setDirAndMove(3, 0x02) end
	for i=1,17 do
		showFrame(3)
	end
	endScript()
end
BattleAnimEffect[29]=BattleAnimEffect[97]:=||do
	setSpeedAndAlign(0, 32)
	showThread(1)
	setAttackerSprite(18, 19)
	move(ctx().ent, 7, 22)
	_107103()
	playSoundDefault()
	move(ctx().ent, 6, 17)
	move(ctx().ent, 3, 18)
	setAttackerSprite(4, 6)
	showFrame(1)
	showFrame(1)
	showFrame(2)
	showFrame(2)
	move(ctx().ent, 0, 29)
	if animationIsHflipped() then setDirAndMove(3, 0x02) end
	for i=1,17 do
		showFrame(3)
	end
	endScript()
end
BattleAnimEffect[30]=BattleAnimEffect[31]:=||do
	setSpeedAndAlign(0, 32)
	showThread(1)
	setAttackerSprite(18, 19)
	move(ctx().ent, 4, 5)
	move(ctx().ent, 7, 19)
	_107103()
	playSoundDefault()
	move(ctx().ent, 5, 19)
	setAttackerSprite(4, 6)
	showFrame(1)
	showFrame(1)
	showFrame(2)
	showFrame(2)
	move(ctx().ent, 1, 27)
	move(ctx().ent, 3, 30)
	if animationIsHflipped() then setDirAndMove(3, 0x02) end
	for i=1,17 do
		showFrame(3)
	end
	endScript()
end
BattleAnimEffect[36]=BattleAnimEffect[94]:=||do
	setSpeedAndAlign(0, 32)
	showThread(1)
	setAttackerSprite(18, 6)
	move(ctx().ent, 3, 9)
	move(ctx().ent, 1, 12)
	if animationIsHflipped() then setDirAndMove(3, 0x02) end
	_107103()
	playSoundDefault()
	for i=1,9 do
		move(ctx().ent, 4, 2)
		showFrame(0)
		move(ctx().ent, 3, 2)
		showFrame(0)
	end
	setAttackerSprite(4, 6)
	endScript()
end
BattleAnimEffect[37]=||do
	setSpeedAndAlign(0, 32)
	showThread(1)
	setAttackerSprite(18, 6)
	move(ctx().ent, 3, 10)
	move(ctx().ent, 1, 13)
	if animationIsHflipped() then setDirAndMove(3, 0x02) end
	_107103()
	playSoundDefault()
	_107f31()
	setAttackerSprite(4, 6)
	endScript()
end
_107f31=||do
	for i=1,5 do
		move(ctx().ent, 4, 1)
		move(ctx().target, 3, 0x03)
		showFrame(0)
		move(ctx().ent, 3, 1)
		move(ctx().target, 4, 0x03)
		showFrame(0)
		move(ctx().ent, 6, 3)
		move(ctx().ent, 4, 1)
		move(ctx().target, 3, 0x03)
		showFrame(1)
		move(ctx().ent, 3, 1)
		move(ctx().target, 3, 0x03)
		showFrame(1)
		move(ctx().ent, 4, 1)
		move(ctx().target, 4, 0x03)
		showFrame(2)
		move(ctx().ent, 3, 1)
		move(ctx().target, 4, 0x03)
		showFrame(2)
		move(ctx().ent, 1, 3)
	end
end
BattleAnimEffect[45]=BattleAnimEffect[46]:=BattleAnimEffect[93]:=BattleAnimEffect[96]:=||do
	setSpeedAndAlign(0, 32)
	showThread(128)
	setAttackerSprite(4, 6)
	move(ctx().ent, 3, 27)
	move(ctx().ent, 6, 7)
	_107130()
	playSoundDefault()
	showFrame(0)
	showFrame(0)
	for i=1,17 do
		showFrame(1)
	end
	endScript()
end
BattleAnimEffect[50]=BattleAnimEffect[51]:=||do
	setSpeedAndAlign(0, 32)
	showThread(1)
	setAttackerSprite(18, 19)
	move(ctx().ent, 4, 2)
	move(ctx().ent, 7, 21)
	_107103()
	playSoundDefault()
	setAttackerSprite(4, 6)
	if animationIsHflipped() then setDirAndMove(0, 0x02) end
	move(ctx().ent, 0, 17)
	move(ctx().ent, 3, 22)
	showFrame(1)
	showFrame(1)
	showFrame(1)
	showFrame(1)
	showFrame(2)
	showFrame(2)
	showFrame(2)
	showFrame(2)
	move(ctx().ent, 3, 9)
	move(ctx().ent, 6, 3)
	for i=1,17 do
		showFrame(3)
	end
	endScript()
end
BattleAnimEffect[40]=BattleAnimEffect[95]:=||do
	setSpeedAndAlign(0, 32)
	showThread(1)
	setAttackerSprite(4, 6)
	move(ctx().ent, 3, 19)
	move(ctx().ent, 6, 11)
	_107130()
	playSoundDefault()
	setAnimSpeed(5)
	for i=1,3 do
		showFrame(0)
		showFrame(1)
	end
	showFrame(2)
	showFrame(3)
	endScript()
end

return BattleAnimEffect
