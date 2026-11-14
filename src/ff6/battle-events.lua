--[[
this was part of the auto-generated script
but I just cut out the battleEvent specifics
--]]
local battleEventsEnv = require 'ff6.battle-events-env'

-- hidden ... or should I just write all globals back to battleEventsEnv?
local env = setmetatable({}, {__index=battleEventsEnv})
setfenv(1, env)

local battleEvents = {}

battleEvents[0]=||do
	resetAnim()
	allCharsAnim(
		_10987b,
		_109894,
		_1098c4,
		_1098f4,
		_10991b,
		_10993b,
		_109963,
		_109985,
		_1099b5,
		_1099f5,
		_109a26,
		_109a61,
		_109a8b,
		_109ad3,
		_1098f4,
		_109b51,
		_10987b,
		_109894,
		_1098c4,
		_1098f4,
		_10991b,
		_10993b,
		_109b90,
		_109876
	)
	execAnim()
	endScript()
end
_109876=||do
	setSpeedAndAlign(0, 224)
	targetSetVisible(true)
end
_10987b=||do
	setSpeedAndAlign(0, 224)
	saveAttackingCharacterPosition()
	setFixedDrawOrder(1)
	move(attacker, 4, 0x20)
	move(attacker, 4, 0x10)
	targetSetVisible(true)
	attackerAction(4)
	for i=1,16 do
		move(attacker, 3, 0x03)
		showFrame(31)
	end
	attackerAction(0)
	restoreAttackerPosAndResetOffsets()
	endScript()
end
_109894=||do
	setSpeedAndAlign(0, 224)
	saveAttackingCharacterPosition()
	setFixedDrawOrder(1)
	for i=1,5 do
		move(attacker, 1, 0x20)
	end
	move(attacker, 6, 0x04)
	move(attacker, 3, 0x20)
	move(attacker, 3, 0x20)
	move(attacker, 3, 0x20)
	targetSetVisible(true)
	attackerAction(25)
	for i=1,13 do
		move(attacker, 6, 0x0c)
		showFrame(31)
	end
	resetPositionOffsetsForAttackingCharacter()
	restoreAttackerPos()
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionArmsUp()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(8, 32)
	resetPositionOffsetsForAttackingCharacter()
	attackerAction(0)
	restoreAttackerPosAndResetOffsets()
	endScript()
end
_1098c4=||do
	setSpeedAndAlign(0, 224)
	saveAttackingCharacterPosition()
	setFixedDrawOrder(1)
	for i=1,5 do
		move(attacker, 6, 0x20)
	end
	move(attacker, 1, 0x04)
	move(attacker, 3, 0x20)
	move(attacker, 3, 0x20)
	move(attacker, 3, 0x20)
	targetSetVisible(true)
	attackerAction(25)
	for i=1,13 do
		move(attacker, 1, 0x0c)
		showFrame(31)
	end
	resetPositionOffsetsForAttackingCharacter()
	restoreAttackerPos()
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionArmsUp()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(8, 32)
	resetPositionOffsetsForAttackingCharacter()
	attackerAction(0)
	restoreAttackerPosAndResetOffsets()
	endScript()
end
_1098f4=||do
	setSpeedAndAlign(0, 224)
	saveAttackingCharacterPosition()
	setFixedDrawOrder(1)
	move(attacker, 4, 0x20)
	move(attacker, 4, 0x10)
	targetSetVisible(true)
	attackerAction(25)
	for i=1,6 do
		move(attacker, 3, 0x20)
		showFrame(31)
	end
	resetPositionOffsetsForAttackingCharacter()
	restoreAttackerPos()
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionArmsUp()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(8, 32)
	resetPositionOffsetsForAttackingCharacter()
	attackerAction(0)
	restoreAttackerPosAndResetOffsets()
	endScript()
end
_10991b=||do
	setSpeedAndAlign(0, 224)
	saveAttackingCharacterPosition()
	setFixedDrawOrder(1)
	for i=1,5 do
		move(attacker, 6, 0x20)
	end
	targetSetVisible(true)
	attackerAction(26)
	for i=1,10 do
		move(attacker, 1, 0x10)
		showFrame(31)
	end
	attackerAction(10)
	for i=1,16 do
		showFrame(31)
	end
	attackerAction(0)
	restoreAttackerPosAndResetOffsets()
	endScript()
end
_10993b=||do
	setSpeedAndAlign(0, 224)
	saveAttackingCharacterPosition()
	setFixedDrawOrder(1)
	for i=1,5 do
		move(attacker, 5, 0x20)
	end
	targetSetVisible(true)
	attackerAction(25)
	for i=1,20 do
		move(attacker, 2, 0x08)
		showFrame(31)
	end
	resetPositionOffsetsForAttackingCharacter()
	restoreAttackerPos()
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionArmsUp()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(8, 32)
	resetPositionOffsetsForAttackingCharacter()
	attackerAction(0)
	restoreAttackerPosAndResetOffsets()
	endScript()
end
_109963=||do
	setSpeedAndAlign(0, 224)
	saveAttackingCharacterPosition()
	move(attacker, 4, 0x20)
	move(attacker, 4, 0x10)
	targetSetVisible(true)
	attackerAction(4)
	for i=1,16 do
		move(attacker, 3, 0x03)
		showFrame(31)
	end
	setFixedDrawOrder(1)
	setAttackerSprite(28, 28)
	_10c0de()
	setAttackerSprite(0, 0)
	attackerAction(0)
	restoreAttackerPosAndResetOffsets()
	endScript()
end
_109985=||do
	setSpeedAndAlign(0, 224)
	saveAttackingCharacterPosition()
	setFixedDrawOrder(1)
	move(attacker, 4, 0x20)
	move(attacker, 4, 0x10)
	targetSetVisible(true)
	attackerAction(4)
	for i=1,16 do
		move(attacker, 3, 0x03)
		showFrame(31)
	end
	setAnimSpeed(7)
	setAttackerSprite(2, 2)
	showFrame(31)
	setAttackerSprite(53, 53)
	showFrame(31)
	setAttackerSprite(15, 15)
	showFrame(31)
	setAttackerSprite(5, 5)
	showFrame(31)
	setAnimSpeed(2)
	setAttackerSprite(0, 0)
	attackerAction(0)
	restoreAttackerPosAndResetOffsets()
	endScript()
end
_1099b5=||do
	setSpeedAndAlign(0, 224)
	saveAttackingCharacterPosition()
	setFixedDrawOrder(1)
	move(attacker, 4, 0x20)
	move(attacker, 4, 0x10)
	targetSetVisible(true)
	attackerAction(4)
	for i=1,16 do
		move(attacker, 3, 0x03)
		showFrame(31)
	end
	setAnimSpeed(9)
	setAttackerSprite(30, 30)
	showFrame(31)
	setAttackerSprite(31, 31)
	showFrame(31)
	setAttackerSprite(30, 30)
	showFrame(31)
	setAttackerSprite(31, 31)
	showFrame(31)
	setAttackerSprite(30, 30)
	showFrame(31)
	setAttackerSprite(31, 31)
	showFrame(31)
	setAttackerSprite(30, 30)
	showFrame(31)
	setAttackerSprite(31, 31)
	showFrame(31)
	setAnimSpeed(2)
	setAttackerSprite(0, 0)
	attackerAction(0)
	restoreAttackerPosAndResetOffsets()
	endScript()
end
_1099f5=||do
	setSpeedAndAlign(0, 224)
	saveAttackingCharacterPosition()
	setFixedDrawOrder(1)
	move(attacker, 4, 0x20)
	move(attacker, 4, 0x10)
	targetSetVisible(true)
	attackerAction(12)
	for i=1,12 do
		move(attacker, 3, 0x09)
		showFrame(31)
	end
	for i=1,11 do
		setAttackerSprite(22, 22)
		showFrame(31)
	end
	setAttackerSprite(0, 0)
	resetPositionOffsetsForAttackingCharacter()
	restoreAttackerPos()
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionArmsUp()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(4, 40)
	resetPositionOffsetsForAttackingCharacter()
	attackerAction(0)
	restoreAttackerPosAndResetOffsets()
	endScript()
end
_109a26=||do
	setSpeedAndAlign(0, 224)
	saveAttackingCharacterPosition()
	setFixedDrawOrder(1)
	move(attacker, 3, 0x20)
	targetSetVisible(true)
	setAnimSpeed(9)
	setAttackerSprite(2, 2)
	showFrame(31)
	setAttackerSprite(2, 2)
	showFrame(31)
	for i=1,3 do
		setAttackerSprite(26, 26)
		showFrame(31)
		setAttackerSprite(27, 27)
		showFrame(31)
	end
	setAttackerSprite(23, 23)
	showFrame(31)
	setAnimSpeed(2)
	setAttackerSprite(0, 0)
	resetPositionOffsetsForAttackingCharacter()
	restoreAttackerPos()
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionArmsUp()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(5, 40)
	resetPositionOffsetsForAttackingCharacter()
	attackerAction(0)
	restoreAttackerPosAndResetOffsets()
	endScript()
end
_109a61=||do
	setSpeedAndAlign(0, 224)
	saveAttackingCharacterPosition()
	setFixedDrawOrder(1)
	for i=1,5 do
		move(attacker, 1, 0x20)
	end
	move(attacker, 6, 0x04)
	for i=1,6 do
		move(attacker, 3, 0x20)
	end
	targetSetVisible(true)
	setAttackerSprite(0, 0)
	resetPositionOffsetsForAttackingCharacter()
	restoreAttackerPos()
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionArmsUp()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(8, 32)
	resetPositionOffsetsForAttackingCharacter()
	attackerAction(0)
	restoreAttackerPosAndResetOffsets()
	endScript()
end
_109a8b=||do
	setSpeedAndAlign(0, 224)
	saveAttackingCharacterPosition()
	setFixedDrawOrder(1)
	targetSetVisible(true)
	for i=1,13 do
		setAnimSpeed(2)
		attackerSetVisible(0)
		showFrame(31)
		attackerSetVisible(1)
		showFrame(31)
	end
	setAnimSpeed(3)
	attackerSetVisible(0)
	showFrame(31)
	attackerSetVisible(1)
	showFrame(31)
	setAnimSpeed(4)
	attackerSetVisible(0)
	showFrame(31)
	attackerSetVisible(1)
	showFrame(31)
	setAnimSpeed(5)
	attackerSetVisible(0)
	showFrame(31)
	attackerSetVisible(1)
	showFrame(31)
	setAnimSpeed(6)
	attackerSetVisible(0)
	showFrame(31)
	attackerSetVisible(1)
	showFrame(31)
	setAnimSpeed(2)
	resetPositionOffsetsForAttackingCharacter()
	restoreAttackerPos()
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionArmsUp()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(8, 32)
	resetPositionOffsetsForAttackingCharacter()
	attackerAction(0)
	restoreAttackerPosAndResetOffsets()
	endScript()
end
_109ad3=||do
	setSpeedAndAlign(0, 224)
	saveAttackingCharacterPosition()
	setFixedDrawOrder(1)
	setCharPos(0, 80)
	resetPositionOffsetsForAttackingCharacter()
	move(attacker, 3, 0x08)
	targetSetVisible(true)
	for i=1,4 do
		move(attacker, 4, 0x02)
		showFrame(31)
	end
	setTargetPos(64, 80)
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionWalking()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(5, 40)
	resetPositionOffsetsForAttackingCharacter()
	setTargetPos(112, 80)
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionWalking()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(5, 40)
	resetPositionOffsetsForAttackingCharacter()
	setTargetPos(144, 80)
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionWalking()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(5, 40)
	resetPositionOffsetsForAttackingCharacter()
	restoreAttackerPos()
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionArmsUp()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(8, 32)
	resetPositionOffsetsForAttackingCharacter()
	attackerAction(0)
	restoreAttackerPosAndResetOffsets()
	endScript()
end
_109b51=||do
	setSpeedAndAlign(0, 224)
	saveAttackingCharacterPosition()
	setFixedDrawOrder(1)
	targetSetVisible(true)
	endScript()
end
_109b90=||do
	setSpeedAndAlign(0, 224)
	saveAttackingCharacterPosition()
	setFixedDrawOrder(1)
	move(attacker, 4, 0x20)
	move(attacker, 4, 0x10)
	targetSetVisible(true)
	magitekAction(1, 0, 0)
	for i=1,16 do
		move(attacker, 3, 0x03)
		showFrame(31)
	end
	attackerAction(0)
	restoreAttackerPosAndResetOffsets()
	magitekAction(0, 0, 0)
	setAttackerSprite(0, 0)
	attackerAction(0)
	endScript()
end
battleEvents[17]=||do
	resetAnim()
	charAnim(0, 41, ||do
		setSpeedAndAlign(0, 224)
		move(attacker, 1, 0x20)
		move(attacker, 1, 0x20)
		move(attacker, 1, 0x20)
		targetSetVisible(true)
		magitekAction(1, 0, 0)
		setTargetPos(144, 128)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		magitekAction(0, 0, 0)
		for i=1,16 do
			attackerAction(22)
			showFrame(31)
		end
	end)
	execAnim()
	openDialog()
	dialogBottom("KEFKA:\nUwee, hee, hee![SLEEP 1] Good![SLEEP 1][PAUSE]\nBurn up everything![SLEEP 1][SLEEP 1][SLEEP 1]")
	resetAnim()
	charAnim(0, 41, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(15, 15)
		setAttackerSprite(0, 0)
		attackerAction(35)
		endScript()
	end)
	charAnim(1, 0, ||do
		setSpeedAndAlign(0, 224)
		setCharColorPalUpdates(true)
		changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
		for i=1,32 do
			changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
			showFrame(31)
			showFrame(31)
		end
		changeMonsterPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
		for i=1,32 do
			changeMonsterPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
			showFrame(31)
			showFrame(31)
		end
		for i=1,32 do
			attackerAction(0)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		disableBattleMenu()
		for i=1,16 do
			decrScreenBrightness()
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		endScript()
	end)
	execAnim()
	closeDialog()
	endScript()
end

battleEvents[4]=||do
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 32)
		spc(0x10, 0x21, 0xff)
		changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
		for i=1,7 do
			changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		endScript()
	end)
	charAnim(1, 32, ||do
		setSpeedAndAlign(0, 32)
		changeMonsterPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
		for i=1,11 do
			changeMonsterPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		for i=1,11 do
			changeMonsterPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		for i=1,11 do
			changeMonsterPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		for i=1,11 do
			changeMonsterPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		endScript()
	end)
	execAnim()
	openDialog()
	dialogBottom("WEDGE:\nHey! What's the matter?[PAUSE]\nDo you know something we\ndon't……?[PAUSE]")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setCharColorPalUpdates(true)
		setAttackerSprite(0, 0)
	end)
	monsterAnim(5, 32, _109e42)
	execAnim()
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		magitekAction(1, 0, 0)
		setTargetPos(112, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		magitekAction(0, 0, 0)
		attackerAction(0)
		endScript()
	end)
	execAnim()
	dialogBottom("GIRL:\n……[PAUSE]")
	dialogBottom("The frozen creature began\nemitting an eerie light……[PAUSE]")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 32)
		saveAttackingCharacterPosition()
		setCharColorPalUpdates(true)
		changeMonsterPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
		for i=1,11 do
			changeMonsterPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
			showFrame(31)
		end
		for i=1,11 do
			changeCharPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
			showFrame(31)
		end
		for i=1,11 do
			changeMonsterPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
			showFrame(31)
		end
		for i=1,11 do
			changeCharPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
			showFrame(31)
		end
		for i=1,11 do
			changeMonsterPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
			showFrame(31)
		end
		for i=1,11 do
			changeCharPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
			showFrame(31)
		end
		for i=1,11 do
			changeMonsterPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
			showFrame(31)
		end
		for i=1,11 do
			changeCharPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
			showFrame(31)
		end
		for i=1,11 do
			changeMonsterPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
			showFrame(31)
		end
		for i=1,11 do
			changeCharPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
			showFrame(31)
		end
		for i=1,11 do
			changeMonsterPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
			showFrame(31)
		end
		for i=1,11 do
			changeCharPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
			showFrame(31)
		end
		setCharColorPalUpdates(false)
		endScript()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 0, _109d2b)
	charAnim(1, 32, _109d02)
	charAnim(2, 33, _109d02)
	execAnim()
	dialogBottom("WEDGE:\nWhere's that light coming\nfrom?![PAUSE] Uwaaaaaaa!!!![PAUSE]")
	resetAnim()
	charAnim(0, 0, _109d2b)
	charAnim(1, 32, _109da4)
	execAnim()
	dialogBottom("VICKS:\nHey![PAUSE]\nWedge……where are you?\nW……what's happening?![PAUSE]")
	resetAnim()
	charAnim(0, 0, _109d2b)
	charAnim(1, 33, _109da4)
	execAnim()
	dialogBottom("Girl:\n……[PAUSE] ……[PAUSE] ……[PAUSE]")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		magitekAction(1, 0, 0)
		setTargetPos(160, 102)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		magitekAction(0, 0, 0)
		attackerAction(0)
		endScript()
	end)
	monsterAnim(5, 20, _109e42)
	execAnim()
	battleAnim(0, 0, 1)
	execAnim()
	closeDialog()
	endScript()
end

_109d02=||do
	setSpeedAndAlign(0, 32)
	saveAttackingCharacterPosition()
	setAnimSpeed(13)
	setAttackerSprite(15, 15)
	showFrame(31)
	setAttackerSprite(5, 5)
	showFrame(31)
	setAttackerSprite(2, 2)
	showFrame(31)
	setAttackerSprite(5, 5)
	showFrame(31)
	setAttackerSprite(15, 15)
	showFrame(31)
	setAttackerSprite(5, 5)
	showFrame(31)
	setAttackerSprite(2, 2)
	showFrame(31)
	setAnimSpeed(2)
	setAttackerSprite(0, 0)
	showFrame(31)
	endScript()
end

_109d2b=||do
	setSpeedAndAlign(0, 32)
	saveAttackingCharacterPosition()
	setCharColorPalUpdates(true)
	changeMonsterPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,11 do
		changeMonsterPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(31)
	end
	for i=1,11 do
		changeCharPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(31)
	end
	for i=1,11 do
		changeMonsterPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(31)
	end
	for i=1,11 do
		changeCharPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(31)
	end
	for i=1,11 do
		changeMonsterPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(31)
	end
	for i=1,11 do
		changeCharPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(31)
	end
	for i=1,11 do
		changeMonsterPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(31)
	end
	for i=1,11 do
		changeCharPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(31)
	end
	setCharColorPalUpdates(false)
	endScript()
end

_109da4=||do
	setSpeedAndAlign(0, 224)
	saveAttackingCharacterPosition()
	magitekAction(1, 0, 0)
	playSound(0xac)
	setAnimSpeed(2)
	attackerSetVisible(0)
	showFrame(31)
	attackerSetVisible(1)
	showFrame(31)
	for i=1,11 do
		attackerSetVisible(0)
		showFrame(31)
		attackerSetVisible(1)
		showFrame(31)
	end
	setAnimSpeed(3)
	attackerSetVisible(0)
	showFrame(31)
	attackerSetVisible(1)
	showFrame(31)
	setAnimSpeed(4)
	attackerSetVisible(0)
	showFrame(31)
	attackerSetVisible(1)
	showFrame(31)
	setAnimSpeed(5)
	attackerSetVisible(0)
	showFrame(31)
	attackerSetVisible(1)
	showFrame(31)
	setAnimSpeed(6)
	attackerSetVisible(0)
	showFrame(31)
	attackerSetVisible(1)
	showFrame(31)
	attackerSetVisible(0)
	showFrame(31)
	setAnimSpeed(2)
	endScript()
end

_109e42=||do
	setSpeedAndAlign(0, 224)
	_109e4f()
	for i=1,129 do
		showFrame(31)
	end
	_109e4f()
	endScript()
end

_109e4f=||do
	cmd_c7_0d()
	showFrame(31)
	showFrame(31)
	showFrame(31)
	spc(0x18, 0x8d, 0x10)
	cmd_c7_0d()
	showFrame(31)
	showFrame(31)
	showFrame(31)
	showFrame(31)
	cmd_c7_0d()
	showFrame(31)
	showFrame(31)
	showFrame(31)
	showFrame(31)
	showFrame(31)
	cmd_c7_0d()
	showFrame(31)
	showFrame(31)
	showFrame(31)
	showFrame(31)
	showFrame(31)
	showFrame(31)
	cmd_c7_0d()
	showFrame(31)
end
battleEvents[5]=||do
	resetAnim()
	charAnim(0, 33, _109eaa)
	execAnim()
	openDialog()
	dialogBottom("VICKS:\nHold it![PAUSE]\nThink back to our briefing……[PAUSE]")
	resetAnim()
	charAnim(0, 32, ||do
		setSpeedAndAlign(0, 32)
		setFixedDrawOrder(1)
		setAttackerSprite(19, 19)
		_10c0de()
		setAttackerSprite(0, 0)
		attackerAction(0)
		setFixedDrawOrder(0)
		endScript()
	end)
	execAnim()
	dialogBottom("WEDGE:\nWhat about it?![PAUSE]")
	resetAnim()
	charAnim(0, 33, _109ebf)
	execAnim()
	dialogBottom("VICKS:\nDo you recall hearing about a\nmonster that eats lightning……[PAUSE]")
	resetAnim()
	charAnim(0, 32, _109ebf)
	execAnim()
	dialogBottom("WEDGE:\n……and stores the energy in\nits shell![PAUSE]")
	resetAnim()
	charAnim(0, 33, _109ebf)
	execAnim()
	dialogBottom("VICKS:\nRight. So whatever you do,[PAUSE]\ndon't attack the shell![PAUSE]")
	resetAnim()
	charAnim(0, 32, _109eaa)
	execAnim()
	dialogBottom("WEDGE:\nAlright already![PAUSE]")
	closeDialog()
	endScript()
end

_109eaa=||do
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	setAttackerSprite(20, 20)
	for i=1,2 do
		_10c0de()
	end
	setAttackerSprite(0, 0)
	attackerAction(0)
	setFixedDrawOrder(0)
end

_109ebf=||do
	setSpeedAndAlign(0, 32)
	saveAttackingCharacterPosition()
	setAttackerSprite(0, 0)
	for i=1,32 do
		attackerAction(8)
		showFrame(31)
		showFrame(31)
	end
	attackerAction(0)
	setAttackerSprite(0, 0)
	endScript()
end

battleEvents[6]=||do
	resetAnim()
	charAnim(0, 4, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setAttackerSprite(0, 0)
		for i=1,32 do
			setAttackerSprite(28, 28)
			showFrame(31)
		end
		setAttackerSprite(28, 28)
		setTargetPos(136, 104)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 56)
		resetPositionOffsetsForAttackingCharacter()
		_10c0de()
		_10c0de()
		setAttackerSprite(28, 28)
	end)
	charAnim(1, 1, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setAttackerSprite(0, 0)
		_10c0de()
		setAttackerSprite(21, 21)
		endScript()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 0, _10a198)
	charAnim(1, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(160, 104)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(4, 32)
		resetPositionOffsetsForAttackingCharacter()
		_10c0de()
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	openDialog()
	dialogBottom("[LOCKE]:\n[EDGAR],\nWhat's the matter?[PAUSE] You look\npositively spooked![PAUSE][END][EDGAR]")
	resetAnim()
	charAnim(0, 4, ||do
		setSpeedAndAlign(0, 224)
		setAnimSpeed(5)
		setAttackerSprite(55, 55)
		showFrame(31)
		setAttackerSprite(24, 24)
		showFrame(31)
		setAttackerSprite(7, 7)
		showFrame(31)
		setAttackerSprite(23, 23)
		showFrame(31)
		setAttackerSprite(55, 55)
		showFrame(31)
		setAnimSpeed(2)
		setAttackerSprite(53, 53)
		endScript()
	end)
	execAnim()
	dialogBottom("[EDGAR]:\nDddddddid you just see what\nI saw…?[PAUSE][END]")
	resetAnim()
	charAnim(0, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		for i=1,32 do
			setAttackerSprite(53, 53)
			showFrame(31)
			showFrame(31)
		end
		for i=1,32 do
			setAttackerSprite(5, 5)
			showFrame(31)
		end
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	dialogBottom("[LOCKE]:\nYeah……this kid seems loaded\nfor bear……[PAUSE][END]")
	dialogBottom("[EDGAR]:\nShe's amazing![PAUSE]\nThat was magic! [PAUSE]M[PAUSE]A[PAUSE]G[PAUSE]I[PAUSE]C![PAUSE][END]")
	resetAnim()
	charAnim(0, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(28, 28)
		_10c0de()
		_10c0de()
		_10c0de()
		_10c0de()
		endScript()
	end)
	execAnim()
	dialogBottom("[LOCKE]:\nM[PAUSE]\nM\nM\nM\nM\nM\nM\nMAGIC?![PAUSE]\nShe used magic?[PAUSE][END]")
	resetAnim()
	charAnim(0, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(152, 88)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(15, 15)
		endScript()
	end)
	charAnim(1, 4, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(144, 88)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(15, 15)
		endScript()
	end)
	execAnim()
	dialogBottom("[EDGAR]  [LOCKE]:\nPswswswsw![PAUSE]\npswswswsw!![PAUSE][END][EDGAR]")
	resetAnim()
	charAnim(0, 4, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(176, 88)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 24)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(53, 53)
		endScript()
	end)
	charAnim(1, 1, _10a198)
	execAnim()
	dialogBottom("[EDGAR]:\n[TERRA]…")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setAttackerSprite(0, 0)
		setTargetPos(176, 120)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(11, 11)
		endScript()
	end)
	charAnim(1, 4, _10a192)
	charAnim(2, 1, _10a192)
	execAnim()
	dialogBottom("[TERRA]")
	resetAnim()
	charAnim(0, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(168, 88)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 24)
		resetPositionOffsetsForAttackingCharacter()
		setTargetPos(168, 104)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(2, 2)
		endScript()
	end)
	charAnim(1, 4, ||do
		setSpeedAndAlign(0, 224)
		for i=1,10 do
			setAttackerSprite(0, 0)
			showFrame(31)
		end
		setTargetPos(200, 88)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(4, 24)
		resetPositionOffsetsForAttackingCharacter()
		for i=1,21 do
			setAttackerSprite(10, 10)
			showFrame(31)
		end
		setAttackerSprite(2, 2)
		endScript()
	end)
	execAnim()
	dialogBottom("[LOCKE]:\nLook, I didn't mean to make\nsuch a big deal of this……[PAUSE][END]")
	resetAnim()
	charAnim(0, 4, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(200, 128)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	dialogBottom("[EDGAR]:\nMe either……[PAUSE]it's just that\nI've never actually SEEN magic\nbefore! [PAUSE]Where did you…?[PAUSE][END]")
	dialogBottom("[TERRA]")
	resetAnim()
	charAnim(0, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(152, 128)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 40)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(53, 53)
		endScript()
	end)
	execAnim()
	dialogBottom("[LOCKE]:\n[EDGAR], [TERRA] c")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		for i=1,16 do
			attackerAction(16)
			showFrame(31)
		end
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	dialogBottom("[TERRA]")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		for i=1,16 do
			attackerAction(15)
			showFrame(31)
		end
		setAttackerSprite(53, 53)
		endScript()
	end)
	execAnim()
	dialogBottom("[TERRA]")
	resetAnim()
	charAnim(0, 1, _10a1a4)
	charAnim(1, 4, _10a1a4)
	charAnim(2, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(192, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		for i=1,32 do
			setAttackerSprite(2, 2)
			showFrame(31)
			showFrame(31)
		end
		setAnimSpeed(5)
		setAttackerSprite(12, 12)
		showFrame(31)
		showFrame(31)
		setAnimSpeed(2)
		for i=1,32 do
			setAttackerSprite(2, 2)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(0, 0)
		restoreAttackerPos()
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionArmsUp()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 16)
		resetPositionOffsetsForAttackingCharacter()
		attackerAction(0)
		restoreAttackerPosAndResetOffsets()
		endScript()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 1, _10a111)
	charAnim(1, 4, _10a111)
	execAnim()
	dialogBottom("Stop swooning…![SLEEP 1]")
	resetAnim()
	charAnim(0, 1, _10a131)
	charAnim(1, 4, _10a131)
	execAnim()
	closeDialog()
	endScript()
end

_10a111=||do
	setSpeedAndAlign(0, 224)
	for i=1,32 do
		setAttackerSprite(2, 2)
		showFrame(31)
		showFrame(31)
		showFrame(31)
	end
	for i=1,32 do
		setAttackerSprite(26, 26)
		showFrame(31)
		showFrame(31)
	end
	setAttackerSprite(26, 26)
	for i=1,32 do
		move(attacker, 1, 0x01)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		showFrame(31)
	end
	endScript()
end

_10a131=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(0, 0)
	restoreAttackerPos()
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionArmsUp()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(3, 40)
	resetPositionOffsetsForAttackingCharacter()
	attackerAction(0)
	restoreAttackerPosAndResetOffsets()
	endScript()
end

_10a192=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(2, 2)
	endScript()
end

_10a198=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(53, 53)
	endScript()
end

_10a1a4=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(15, 15)
	endScript()
end

battleEvents[10]=||do
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		spc(0x10, 0x2b, 0xff)
		endScript()
	end)
	execAnim()
	openDialog()
	resetAnim()
	charAnim(0, 4, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(176, 104)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(5, 5)
	end)
	charAnim(1, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(184, 128)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(5, 5)
		endScript()
	end)
	charAnim(2, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(168, 80)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(5, 5)
		endScript()
	end)
	charAnim(3, 14, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(216, 72)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(15, 15)
		endScript()
	end)
	execAnim()
	openDialog()
	dialogBottom("[SABIN]:\nI guess we thrashed it.[PAUSE][END]")
	dialogBottom("[EDGAR]:\nDon't bet on it……[PAUSE]\nIt's probably just hiding\nfrom us……[PAUSE][END]")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setTargetPos(208, 128)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(6, 16)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(0, 0)
		setAnimSpeed(9)
		setAttackerSprite(28, 28)
		showFrame(31)
		setAttackerSprite(28, 28)
		showFrame(31)
		setAttackerSprite(20, 20)
		showFrame(31)
		setAnimSpeed(2)
		endScript()
	end)
	charAnim(1, 4, _10a441)
	charAnim(2, 5, _10a441)
	charAnim(3, 14, _10a441)
	execAnim()
	dialogBottom("[TERRA]")
	resetAnim()
	charAnim(0, 4, _10a2f5)
	execAnim()
	dialogBottom("[EDGAR]:\n[TERRA]!")
	resetAnim()
	charAnim(0, 4, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(208, 80)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 32)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(15, 15)
		setAttackerSprite(0, 0)
		setTargetPos(192, 80)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(53, 53)
		endScript()
	end)
	charAnim(1, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(208, 80)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 32)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(20, 20)
		endScript()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 14, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(224, 80)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(5, 5)
		endScript()
	end)
	charAnim(1, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(53, 53)
		endScript()
	end)
	execAnim()
	dialogBottom("BANON:\nIt's all right now.[PAUSE]")
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(200, 104)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 40)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(21, 21)
		for i=1,2 do
			move(attacker, 6, 0x0a)
			showFrame(31)
			move(attacker, 6, 0x06)
			showFrame(31)
			showFrame(31)
			move(attacker, 6, 0x02)
			showFrame(31)
			showFrame(31)
			move(attacker, 6, 0x01)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			move(attacker, 1, 0x01)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			move(attacker, 1, 0x02)
			showFrame(31)
			showFrame(31)
			move(attacker, 1, 0x06)
			showFrame(31)
			showFrame(31)
			move(attacker, 1, 0x0a)
			showFrame(31)
		end
		endScript()
	end)
	charAnim(1, 4, _10a441)
	charAnim(2, 14, _10a441)
	execAnim()
	dialogBottom("[SABIN]:\nWatch out![PAUSE]\nI'm going to hit it with a\nBlitz![PAUSE][END]")
	resetAnim()
	charAnim(0, 4, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(184, 104)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 40)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(53, 53)
		endScript()
	end)
	execAnim()
	dialogBottom("[EDGAR]:\nNo! [SABIN]!![PAUSE][END][SABIN]")
	dialogBottom("[SABIN]:\nDon't distract me, brother!![PAUSE][END]")
	resetAnim()
	battleAnim(3, 5, 255)
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(192, 104)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(7, 7)
		setTargetPos(96, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 96)
		resetPositionOffsetsForAttackingCharacter()
		playSound(0xce)
		targetSetVisible(false)
		endScript()
	end)
	charAnim(1, 4, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(184, 88)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 16)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(28, 28)
		endScript()
	end)
	charAnim(2, 14, _10a44d)
	charAnim(3, 0, _10a44d)
	execAnim()
	resetAnim()
	charAnim(0, 4, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(176, 88)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(5, 5)
		endScript()
	end)
	charAnim(1, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(184, 112)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(5, 5)
		endScript()
	end)
	charAnim(3, 14, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		disableBattleMenu()
		setTargetPos(192, 104)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	dialogBottom("[EDGAR]:\nHe's always been a tad\nzealous……[PAUSE][END]")
	dialogBottom("[TERRA]")
	dialogBottom("BANON:\nDon't worry about him![PAUSE]")
	dialogBottom("[EDGAR]:\nAre you sure he's okay,\nBanon?[PAUSE][END]")
	dialogBottom("BANON:\nYou should know better than\nany of us! [PAUSE]Any moment he'll\nflop right onto the raft![PAUSE]")
	resetAnim()
	battleAnim(4, 5, 255)
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		targetSetVisible(true)
		attackerAction(13)
		playSound(0xce)
		for i=1,32 do
			move(attacker, 6, 0x06)
			showFrame(31)
		end
		endScript()
	end)
	charAnim(1, 4, _10a459)
	charAnim(2, 0, _10a459)
	charAnim(3, 14, _10a459)
	execAnim()
	resetAnim()
	charAnim(0, 4, _10a453)
	charAnim(1, 0, _10a453)
	charAnim(2, 14, _10a453)
	execAnim()
	dialogBottom("[SABIN]:\nWhat the…?[SLEEP 1][END]")
	dialogBottom("BANON:\n……[PAUSE] ……[PAUSE]")
	dialogBottom("[EDGAR]:\nSeems a little too perky……[PAUSE]\nHa…![PAUSE][END]")
	dialogBottom("[TERRA]")
	dialogBottom("[EDGAR]:\n[SABIN]!!!![PAUSE]\nTake care of yourself![PAUSE][END][GAU]")
	resetAnim()
	charAnim(0, 4, ||do
		setSpeedAndAlign(0, 224)
		disableBattleMenu()
		for i=1,16 do
			decrScreenBrightness()
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		endScript()
	end)
	execAnim()
	closeDialog()
	endScript()
end

_10a2f5=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(0, 0)
	setTargetPos(208, 136)
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionWalking()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(2, 16)
	resetPositionOffsetsForAttackingCharacter()
	setAttackerSprite(15, 15)
	endScript()
end

_10a441=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(2, 2)
	endScript()
end

_10a44d=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(5, 5)
	endScript()
end

_10a453=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(15, 15)
	endScript()
end

_10a459=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(28, 28)
	for i=1,2 do
		move(attacker, 6, 0x0a)
		showFrame(31)
		move(attacker, 6, 0x06)
		showFrame(31)
		showFrame(31)
		move(attacker, 6, 0x02)
		showFrame(31)
		showFrame(31)
		move(attacker, 6, 0x01)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		move(attacker, 1, 0x01)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		move(attacker, 1, 0x02)
		showFrame(31)
		showFrame(31)
		move(attacker, 1, 0x06)
		showFrame(31)
		showFrame(31)
		move(attacker, 1, 0x0a)
		showFrame(31)
	end
	setAttackerSprite(5, 5)
	endScript()
end

battleEvents[7]=||do
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		attackerSetVisible(0)
		setTargetPos(32, 200)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(8, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(0, 0)
		endScript()
	end)
	execAnim()
	openDialog()
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		spc(0x10, 0x32, 0xff)
		endScript()
	end)
	execAnim()
	dialogBottom("Give it up, Vargas![PAUSE]")
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		attackerSetVisible(1)
		playSound(0x6a)
		setTargetPos(120, 128)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(8, 64)
		resetPositionOffsetsForAttackingCharacter()
		playSound(0x6a)
		setTargetPos(184, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(8, 64)
		resetPositionOffsetsForAttackingCharacter()
		attackerAction(0)
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	dialogBottom("VARGAS:\nIs that you,  [SABIN]?![PAUSE][END]")
	addCharTarget(5)
	showCharMenu(5)
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(144, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(5, 5)
	end)
	charAnim(1, 4, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setAttackerSprite(0, 0)
		setTargetPos(120, 72)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(16, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(2, 2)
		endScript()
	end)
	charAnim(2, 0, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setAttackerSprite(0, 0)
		setTargetPos(136, 64)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(16, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(2, 2)
		endScript()
	end)
	charAnim(3, 1, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setAttackerSprite(0, 0)
		setTargetPos(152, 72)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(16, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(2, 2)
		endScript()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 1, _10a658)
	charAnim(1, 0, _10a658)
	charAnim(2, 4, _10a658)
	execAnim()
	dialogBottom("[SABIN]:\nVargas, why'd you do it?[PAUSE]\nHow could you do your own\nfather in like that?![PAUSE][END]")
	resetAnim()
	charAnim(0, 1, _10a64c)
	charAnim(1, 0, _10a64c)
	charAnim(2, 4, _10a64c)
	execAnim()
	dialogBottom("VARGAS:\nFool! He made the mistake of\nchoosing you as his successor![PAUSE]\nHe snubbed me,[PAUSE]\nhis only son![PAUSE]")
	resetAnim()
	charAnim(0, 1, _10a658)
	charAnim(1, 0, _10a658)
	charAnim(2, 4, _10a658)
	execAnim()
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(11, 11)
		endScript()
	end)
	execAnim()
	dialogBottom("[SABIN]:\nNo![PAUSE]\nYou were the one he chose![PAUSE][END]")
	resetAnim()
	charAnim(0, 1, _10a64c)
	charAnim(1, 0, _10a64c)
	charAnim(2, 4, _10a64c)
	execAnim()
	dialogBottom("VARGAS:\nYou're a liar![PAUSE]")
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 1, _10a658)
	charAnim(1, 0, _10a658)
	charAnim(2, 4, _10a658)
	execAnim()
	dialogBottom("[SABIN]:\nOur Master wanted you to be\nhis successor, not me. [PAUSE]\nHe appreciated your fine\nspirit……[PAUSE][END]")
	resetAnim()
	charAnim(0, 1, _10a64c)
	charAnim(1, 0, _10a64c)
	charAnim(2, 4, _10a64c)
	execAnim()
	dialogBottom("VARGAS:\nEnough of your lies![PAUSE]\nNow, have a taste of my\nsuperior technique![PAUSE]")
	dialogTop("Mortal Attack! Blizzard Fist![PAUSE]")
	resetAnim()
	battleAnim(1, 0, 1)
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(22, 22)
		for i=1,64 do
			move(attacker, 4, 0x01)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(20, 20)
		endScript()
	end)
	charAnim(1, 4, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(22, 22)
		for i=1,24 do
			move(attacker, 4, 0x01)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(28, 28)
		for i=1,16 do
			move(attacker, 4, 0x11)
			showFrame(31)
		end
		targetSetVisible(false)
		endScript()
	end)
	charAnim(2, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(22, 22)
		for i=1,41 do
			move(attacker, 4, 0x01)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(28, 28)
		for i=1,16 do
			move(attacker, 4, 0x11)
			showFrame(31)
		end
		targetSetVisible(false)
		endScript()
	end)
	charAnim(3, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(22, 22)
		for i=1,34 do
			move(attacker, 4, 0x01)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(28, 28)
		for i=1,16 do
			move(attacker, 4, 0x11)
			showFrame(31)
		end
		targetSetVisible(false)
		endScript()
	end)
	execAnim()
	addCharTarget(128)
	addCharTarget(129)
	addCharTarget(132)
	showCharMenu(128)
	showCharMenu(129)
	showCharMenu(132)
	resetAnim()
	charAnim(0, 0, _10a6a7)
	charAnim(1, 1, _10a6a7)
	charAnim(2, 4, _10a6a7)
	execAnim()
	dialogBottom("")
	dialogBottom("VARGAS:\nAhh, [SABIN]![PAUSE]\nThe master taught you well![PAUSE][END]")
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		attackerAction(0)
		setAttackerSprite(21, 21)
		endScript()
	end)
	execAnim()
	dialogBottom("[SABIN]:\nI guess there's no avoiding\nthis![PAUSE][END]")
	dialogBottom("VARGAS:\nFate made us train together,[PAUSE]\nand fate will send you to\nyour doom![PAUSE]")
	closeDialog()
	endScript()
end


_10a64c=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(5, 5)
	endScript()
end

_10a658=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(2, 2)
	endScript()
end

_10a6a7=||do
	setSpeedAndAlign(0, 224)
	attackerSetVisible(0)
	endScript()
end

battleEvents[8]=||do
	openDialog()
	dialogBottom("VARGAS:\nTime to put an end to this![PAUSE]")
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(11, 11)
	end)
	execAnim()
	dialogBottom("[SABIN]\nThe Master's teachings……[PAUSE]\nMust use a Blitz technique……[PAUSE][END]")
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(2, 2)
		endScript()
	end)
	execAnim()
	dialogBottom("Choose Blitz, [PAUSE]press the\nControl Pad left, [PAUSE]right,[PAUSE]\nleft, [PAUSE]then press the A Button![PAUSE]")
	dialogBottom("How to use “Blitz”:[PAUSE]")
	dialogBottom("1. Choose “Blitz” and press the\nA Button.[PAUSE]")
	dialogBottom("2. When the cursor appears,\nenter your technique.[PAUSE]")
	dialogBottom("3. Using the Control Pad, press\nleft, right, and left again.[PAUSE]")
	dialogBottom("4. Finally, press the A Button\nto engage the attack.[PAUSE]")
	dialogBottom("5. If you make a mistake,\nnothing will happen. Relax,\nthere's no need to hurry![PAUSE]")
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	dialogBottom("[SABIN]\nChoose Blitz, [PAUSE]press the\nControl Pad left [PAUSE]right[PAUSE]\nleft, [PAUSE]then press A![PAUSE][END]")
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		endScript()
	end)
	execAnim()
	closeDialog()
	endScript()
end
battleEvents[9]=||do
	openDialog()
	dialogBottom("VARGAS:\nW……what the……?! He……[PAUSE]\nalready taught you that?![PAUSE]")
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(11, 11)
	end)
	execAnim()
	dialogBottom("[SABIN]:\nIf only you hadn't been in\nsuch a rush for power……[PAUSE][END]")
	closeDialog()
	endScript()
end
battleEvents[12]=||do
	resetAnim()
	charAnim(0, 2, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setAttackerSprite(2, 2)
	end)
	execAnim()
	openDialog()
	dialogBottom("")
	resetAnim()
	charAnim(1, 1, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setAttackerSprite(15, 15)
		endScript()
	end)
	execAnim()
	dialogBottom("")
	dialogBottom("")
	resetAnim()
	charAnim(0, 2, _10a749)
	charAnim(1, 1, _10a749)
	execAnim()
	closeDialog()
	endScript()
end

_10a749=||do
	setSpeedAndAlign(0, 224)
	attackerAction(0)
	setAttackerSprite(0, 0)
	endScript()
end

battleEvents[14]=||do
	openDialog()
	dialogBottom("Stole his clothing, too!![PAUSE]")
	resetAnim()
	charAnim(0, 1, ||do
		setSpeedAndAlign(0, 32)
		saveAttackingCharacterPosition()
		setAttackerSprite(0, 0)
		setTargetPos(136, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 64)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(2, 2)
	end)
	execAnim()
	dialogBottom("[LOCKE]:\nHere we go![PAUSE][END]")
	resetAnim()
	charAnim(0, 1, ||do
		setSpeedAndAlign(0, 32)
		setAttackerSprite(0, 0)
		setAnimSpeed(11)
		setAttackerSprite(23, 23)
		showFrame(31)
		setAttackerSprite(7, 7)
		showFrame(31)
		setAttackerSprite(24, 24)
		showFrame(31)
		setAttackerSprite(55, 55)
		showFrame(31)
		setActorGraphicIndex(0x01, 0x17)
		setAttackerSprite(23, 23)
		showFrame(31)
		setAttackerSprite(7, 7)
		showFrame(31)
		setAttackerSprite(24, 24)
		showFrame(31)
		setAttackerSprite(55, 55)
		showFrame(31)
		setAnimSpeed(2)
		setAttackerSprite(2, 2)
		endScript()
	end)
	execAnim()
	dialogBottom("These are a little too big,[PAUSE]\nbut they'll do.[PAUSE]")
	closeDialog()
	resetAnim()
	charAnim(0, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		restoreAttackerPos()
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionArmsUp()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 40)
		resetPositionOffsetsForAttackingCharacter()
		attackerAction(0)
		restoreAttackerPosAndResetOffsets()
		endScript()
	end)
	execAnim()
	endScript()
end

battleEvents[15]=||do
	openDialog()
	dialogBottom("Stole his clothing, too!![PAUSE]")
	resetAnim()
	charAnim(0, 1, ||do
		setSpeedAndAlign(0, 32)
		saveAttackingCharacterPosition()
		setAttackerSprite(0, 0)
		setTargetPos(136, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 64)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(2, 2)
	end)
	execAnim()
	dialogBottom("[LOCKE]:\nHere we go![PAUSE][END]")
	resetAnim()
	charAnim(0, 1, ||do
		setSpeedAndAlign(0, 32)
		setAttackerSprite(0, 0)
		setAnimSpeed(11)
		setAttackerSprite(23, 23)
		showFrame(31)
		setAttackerSprite(7, 7)
		showFrame(31)
		setAttackerSprite(24, 24)
		showFrame(31)
		setAttackerSprite(55, 55)
		showFrame(31)
		setActorGraphicIndex(0x01, 0x13)
		setAttackerSprite(23, 23)
		showFrame(31)
		setAttackerSprite(7, 7)
		showFrame(31)
		setAttackerSprite(24, 24)
		showFrame(31)
		setAttackerSprite(55, 55)
		showFrame(31)
		setAnimSpeed(2)
		setAttackerSprite(2, 2)
		endScript()
	end)
	execAnim()
	dialogBottom("These are a little tight,[PAUSE]\nbut the price was right.[PAUSE]")
	closeDialog()
	resetAnim()
	charAnim(0, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		restoreAttackerPos()
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionArmsUp()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 40)
		resetPositionOffsetsForAttackingCharacter()
		attackerAction(0)
		restoreAttackerPosAndResetOffsets()
		endScript()
	end)
	execAnim()
	endScript()
end

battleEvents[11]=||do
	resetAnim()
	charAnim(0, 3, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setAttackerSprite(0, 0)
		attackerAction(4)
		for i=1,31 do
			move(attacker, 3, 0x01)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(5, 5)
	end)
	execAnim()
	openDialog()
	dialogBottom("[SHADOW]:\nMy job here's over.[PAUSE]\nI've earned my fee![PAUSE][END]")
	resetAnim()
	charAnim(0, 3, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		attackerAction(4)
		for i=1,41 do
			move(attacker, 3, 0x01)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(5, 5)
		resetPositionOffsetsForAttackingCharacter()
		endScript()
	end)
	execAnim()
	dialogBottom("[SHADOW]:\nTa-ta……![PAUSE][END]")
	resetAnim()
	charAnim(0, 3, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		attackerAction(4)
		setVectorTargetFromAttacker(0xd8,0x00)
		calcVecFromAttackerToTarget()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(7, 7)
		setVectorTargetFromAttacker(0xd0,0x00)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 24)
		resetPositionOffsetsForAttackingCharacter()
		attackerAction(0)
		setAttackerSprite(0, 0)
		attackerAction(21)
		for i=1,20 do
			move(attacker, 5, 0x08)
			showFrame(31)
		end
		endScript()
	end)
	execAnim()
	closeDialog()
	endScript()
end

battleEvents[16]=||do
	openDialog()
	dialogBottom("[CELES]:\nTunnelArmr!![PAUSE]\nI'll draw its magic attack.[PAUSE]\nIt won't hurt us.[PAUSE][END]")
	dialogBottom("[LOCKE]:\nCome again?![PAUSE][END]")
	dialogBottom("[CELES]:\nI can simply absorb the\nattack with my Runic Blade.[PAUSE][END]")
	dialogBottom("[LOCKE]:\nAre you sure you'll be okay?![PAUSE][END]")
	dialogBottom("[CELES]:\nJust you watch!![PAUSE][END]")
	closeDialog()
	endScript()
end

battleEvents[18]=||do
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 32)
		setAttackerSprite(0, 0)
		setTargetPos(184, 104)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(5, 5)
		endScript()
	end)
	charAnim(1, 0, _10a925)
	execAnim()
	openDialog()
	dialogBottom("[TERRA]")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 32)
		setAttackerSprite(0, 0)
		setAnimSpeed(9)
		setAttackerSprite(13, 13)
		showFrame(31)
		setAttackerSprite(5, 5)
		showFrame(31)
		setAttackerSprite(13, 13)
		showFrame(31)
		setAttackerSprite(5, 5)
		showFrame(31)
		setAnimSpeed(2)
		endScript()
	end)
	charAnim(1, 0, _10a925)
	execAnim()
	dialogBottom("[TERRA]")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 32)
		setAttackerSprite(0, 0)
		setTargetPos(168, 104)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(5, 5)
		endScript()
	end)
	charAnim(1, 0, _10a925)
	execAnim()
	dialogBottom("[TERRA]")
	resetAnim()
	charAnim(0, 0, _10a925)
	execAnim()
	dialogBottom("[LOCKE]:\n[TERRA]!")
	resetAnim()
	charAnim(0, 0, _10a925)
	execAnim()
	dialogBottom("[CELES]:\nAn Esper……[PAUSE]\nI can actually feel its mind……[PAUSE][END]")
	resetAnim()
	charAnim(0, 0, _10a925)
	execAnim()
	dialogBottom("[EDGAR]:\n[TERRA]…")
	resetAnim()
	charAnim(0, 0, _10a925)
	execAnim()
	battleAnim(2, 0, 1)
	execAnim()
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		for i=1,5 do
			setActorGraphicIndex(0x00, 0x12)
			showFrame(31)
			setActorGraphicIndex(0x00, 0x00)
			showFrame(31)
		end
		for i=1,4 do
			setActorGraphicIndex(0x00, 0x12)
			showFrame(31)
		end
		setAttackerSprite(0, 0)
		for i=1,32 do
			setAttackerSprite(5, 5)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		for i=1,32 do
			setAttackerSprite(2, 2)
			showFrame(31)
			showFrame(31)
		end
		for i=1,32 do
			setAttackerSprite(26, 26)
			showFrame(31)
		end
		endScript()
	end)
	charAnim(1, 0, ||do
		setSpeedAndAlign(0, 224)
		disableBattleMenu()
		for i=1,9 do
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		for i=1,16 do
			decrScreenBrightness()
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		endScript()
	end)
	execAnim()
	closeDialog()
	endScript()
end

_10a925=||do
	setSpeedAndAlign(0, 224)
	setCharColorPalUpdates(true)
	changeMonsterPaletteAddAbs{intensity=0x00, red=true, green=true, blue=true}
	for i=1,11 do
		changeMonsterPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(31)
	end
	for i=1,11 do
		changeCharPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(31)
	end
	for i=1,11 do
		changeMonsterPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(31)
	end
	for i=1,11 do
		changeCharPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(31)
	end
	for i=1,11 do
		changeMonsterPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(31)
	end
	for i=1,11 do
		changeCharPaletteAdd{func='add', intensity=0x01, red=true, green=true, blue=true}
		showFrame(31)
	end
	for i=1,11 do
		changeMonsterPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(31)
	end
	for i=1,11 do
		changeCharPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
		showFrame(31)
	end
	setCharColorPalUpdates(false)
end

battleEvents[27]=||do
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		setAttackingCharacterDirectionToFace(1)
		disableRunFromBattle()
		saveAttackingCharacterPosition()
		attackerSetVisible(1)
		setAnimSpeed(13)
		setAttackerSprite(23, 7)
		showFrame(31)
		setAttackerSprite(55, 24)
		showFrame(31)
		setAttackerSprite(24, 55)
		showFrame(31)
		setAttackerSprite(7, 23)
		showFrame(31)
		setAnimSpeed(2)
		setAttackerSprite(5, 5)
	end)
	execAnim()
	addCharTarget(11)
	openDialog()
	dialogBottom("[GAU]:\nUwaoo~!![PAUSE][END]")
	closeDialog()
	endScript()
end

battleEvents[13]=||do
	openDialog()
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		setAttackingCharacterDirectionToFace(0)
		setAttackerSprite(0, 0)
		for i=1,32 do
			attackerAction(7)
			showFrame(31)
		end
		setTargetPos(96, 64)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(6, 40)
		resetPositionOffsetsForAttackingCharacter()
		setTargetPos(112, 128)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(5, 40)
		resetPositionOffsetsForAttackingCharacter()
		setTargetPos(128, 72)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(4, 40)
		resetPositionOffsetsForAttackingCharacter()
		setTargetPos(144, 120)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 40)
		resetPositionOffsetsForAttackingCharacter()
		setTargetPos(160, 80)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 40)
		resetPositionOffsetsForAttackingCharacter()
		setTargetPos(176, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 40)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(0, 0)
		for i=1,32 do
			attackerAction(15)
			showFrame(31)
			showFrame(31)
		end
		for i=1,32 do
			attackerAction(14)
			showFrame(31)
			showFrame(31)
		end
		for i=1,32 do
			attackerAction(16)
			showFrame(31)
			showFrame(31)
		end
		setTargetPos(120, 88)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 0)
		resetPositionOffsetsForAttackingCharacter()
		for i=1,32 do
			attackerAction(16)
			showFrame(31)
			showFrame(31)
		end
		setTargetPos(168, 88)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(53, 53)
	end)
	execAnim()
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		for i=1,32 do
			attackerAction(11)
			showFrame(31)
			showFrame(31)
		end
		endScript()
	end)
	execAnim()
	dialogBottom("[SABIN]:\nWhat the……[PAUSE][END]")
	dialogBottom("[CYAN]:\nThou art so……odd.[PAUSE][END]")
	resetAnim()
	charAnim(0, 2, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setAnimSpeed(9)
		setAttackerSprite(2, 2)
		showFrame(31)
		setAttackerSprite(53, 53)
		showFrame(31)
		setAttackerSprite(15, 15)
		showFrame(31)
		setAttackerSprite(5, 5)
		showFrame(31)
		setAnimSpeed(2)
		endScript()
	end)
	execAnim()
	dialogBottom("[CYAN]:\nI'm [CYAN] and he's [SABIN].[PAUSE][END][GAU]:")
	dialogBottom("[GAU]:\nYou [SABIN]…… you [CYAN],[PAUSE]\nme want more food!![PAUSE][END][SABIN]:")
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(53, 53)
		setTargetPos(96, 88)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(4, 64)
		resetPositionOffsetsForAttackingCharacter()
		endScript()
	end)
	charAnim(1, 5, ||do
		setSpeedAndAlign(0, 224)
		setTargetPos(120, 88)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(4, 80)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	dialogBottom("[SABIN]:\nNo more for you.[PAUSE][END]")
	dialogBottom("[GAU]:\nYou go……get more for me.[PAUSE][END]")
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		setTargetPos(40, 88)
		calcVecFromAttackerToTarget()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(5, 64)
		resetPositionOffsetsForAttackingCharacter()
		endScript()
	end)
	charAnim(1, 5, ||do
		setSpeedAndAlign(0, 224)
		setTargetPos(64, 88)
		calcVecFromAttackerToTarget()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(5, 64)
		resetPositionOffsetsForAttackingCharacter()
		endScript()
	end)
	execAnim()
	dialogBottom("[SABIN]:\nYou're a regular munchkin![PAUSE][END]")
	dialogBottom("[GAU]:\nAnd you……afraid of me![PAUSE][END]")
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		setTargetPos(80, 88)
		calcVecFromAttackerToTarget()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(5, 64)
		resetPositionOffsetsForAttackingCharacter()
		endScript()
	end)
	charAnim(1, 5, ||do
		setSpeedAndAlign(0, 224)
		setTargetPos(104, 88)
		calcVecFromAttackerToTarget()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(5, 64)
		resetPositionOffsetsForAttackingCharacter()
		endScript()
	end)
	execAnim()
	dialogBottom("[SABIN]:\nYou wanna fight?[PAUSE][END]")
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		setTargetPos(120, 88)
		calcVecFromAttackerToTarget()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(5, 32)
		resetPositionOffsetsForAttackingCharacter()
		endScript()
	end)
	charAnim(1, 5, ||do
		setSpeedAndAlign(0, 224)
		setTargetPos(144, 88)
		calcVecFromAttackerToTarget()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(5, 32)
		resetPositionOffsetsForAttackingCharacter()
		endScript()
	end)
	execAnim()
	dialogBottom("[GAU]:\nMe not wanna hurt you……[PAUSE][END]")
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		setTargetPos(160, 88)
		calcVecFromAttackerToTarget()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(5, 16)
		resetPositionOffsetsForAttackingCharacter()
		endScript()
	end)
	charAnim(1, 5, ||do
		setSpeedAndAlign(0, 224)
		setTargetPos(184, 88)
		calcVecFromAttackerToTarget()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(5, 16)
		resetPositionOffsetsForAttackingCharacter()
		endScript()
	end)
	execAnim()
	dialogBottom("[SABIN]:\nStop looking at me like that![PAUSE][END]")
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		attackerAction(0)
		for i=1,3 do
			setTargetPos(160, 136)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(3, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(192, 112)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(3, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(192, 88)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(3, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(160, 64)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(3, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(120, 64)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(3, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(88, 88)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(3, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(88, 112)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(3, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(120, 136)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(3, 40)
			resetPositionOffsetsForAttackingCharacter()
		end
		setTargetPos(128, 104)
		calcVecFromAttackerToTarget()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(5, 64)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(53, 53)
		endScript()
	end)
	charAnim(1, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		attackerAction(0)
		for i=1,3 do
			setTargetPos(168, 136)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(3, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(200, 112)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(3, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(200, 88)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(3, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(168, 64)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(3, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(128, 64)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(3, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(96, 88)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(3, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(96, 112)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(3, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(128, 136)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(3, 40)
			resetPositionOffsetsForAttackingCharacter()
		end
		setTargetPos(152, 104)
		calcVecFromAttackerToTarget()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(5, 64)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	dialogBottom("[SABIN]:\nWheeze……puff……!\nYou're pretty tough![PAUSE][END]")
	dialogBottom("[GAU]:\nWah, ha![PAUSE]\nThat fun! You strong![PAUSE][END]")
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		attackerAction(0)
		for i=1,2 do
			setTargetPos(160, 136)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(7, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(192, 112)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(7, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(192, 88)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(7, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(160, 64)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(7, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(120, 64)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(7, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(88, 88)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(7, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(88, 112)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(7, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(120, 136)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(7, 40)
			resetPositionOffsetsForAttackingCharacter()
		end
		setTargetPos(128, 96)
		calcVecFromAttackerToTarget()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(5, 64)
		resetPositionOffsetsForAttackingCharacter()
		for i=1,9 do
			setAnimSpeed(9)
			setAttackerSprite(26, 26)
			showFrame(31)
			setAttackerSprite(27, 27)
			showFrame(31)
			setAnimSpeed(2)
		end
		setAttackerSprite(53, 53)
		endScript()
	end)
	charAnim(1, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		attackerAction(0)
		for i=1,3 do
			setTargetPos(168, 136)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(7, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(200, 112)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(7, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(200, 88)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(7, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(168, 64)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(7, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(128, 64)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(7, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(96, 88)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(7, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(96, 112)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(7, 40)
			resetPositionOffsetsForAttackingCharacter()
			setTargetPos(128, 136)
			calcVecFromAttackerToTarget()
			updateCharacterActionBasedOnVectorDirectionWalking()
			repeat
				showFrame(31)
			until moveCharAlongVecUntil(7, 40)
			resetPositionOffsetsForAttackingCharacter()
		end
		setTargetPos(152, 96)
		calcVecFromAttackerToTarget()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(5, 64)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	dialogBottom("[GAU]:\nMe like dancing![PAUSE]\nYou good leader![PAUSE][END]")
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		for i=1,32 do
			attackerAction(21)
			showFrame(31)
		end
		attackerAction(0)
		endScript()
	end)
	execAnim()
	dialogBottom("[SABIN]:\nShut up!![PAUSE][END]")
	resetAnim()
	charAnim(0, 2, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(136, 72)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionArmsUp()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(6, 80)
		resetPositionOffsetsForAttackingCharacter()
		for i=1,32 do
			attackerAction(14)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(2, 2)
		endScript()
	end)
	charAnim(1, 11, ||do
		setSpeedAndAlign(0, 224)
		for i=1,12 do
			showFrame(31)
		end
		setTargetPos(104, 88)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionArmsUp()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(6, 160)
		resetPositionOffsetsForAttackingCharacter()
		for i=1,32 do
			attackerAction(15)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(2, 2)
		endScript()
	end)
	charAnim(2, 5, ||do
		setSpeedAndAlign(0, 224)
		for i=1,12 do
			showFrame(31)
		end
		setTargetPos(160, 88)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionArmsUp()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(6, 160)
		resetPositionOffsetsForAttackingCharacter()
		for i=1,32 do
			attackerAction(16)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(2, 2)
		endScript()
	end)
	execAnim()
	dialogBottom("[CYAN]:\nSimmer down, sirs![PAUSE]\nAnd thou, o wild one……\nwho might thou be?[PAUSE][END]")
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		setTargetPos(120, 72)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(6, 0)
		resetPositionOffsetsForAttackingCharacter()
		setTargetPos(120, 72)
		calcVecFromAttackerToTarget()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(5, 16)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(53, 53)
		endScript()
	end)
	charAnim(1, 2, _10b415)
	charAnim(2, 5, _10b415)
	execAnim()
	dialogBottom("[GAU]:\nThou?[PAUSE][END]")
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(136, 120)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 40)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(2, 2)
		endScript()
	end)
	charAnim(1, 2, _10b409)
	charAnim(2, 5, _10b409)
	execAnim()
	dialogBottom("[GAU]:\nThou! Thou![PAUSE][END]")
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(48, 104)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 40)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(5, 5)
		endScript()
	end)
	charAnim(1, 2, _10b415)
	charAnim(2, 5, _10b415)
	execAnim()
	dialogBottom("[GAU]:\nThou! Thou![PAUSE][END]")
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(208, 104)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(4, 40)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(53, 53)
		endScript()
	end)
	charAnim(1, 2, _10b40f)
	charAnim(2, 5, _10b40f)
	execAnim()
	dialogBottom("[GAU]:\nThou! Thou![PAUSE][END]")
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(136, 104)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 40)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(15, 15)
		endScript()
	end)
	charAnim(1, 2, _10b41b)
	charAnim(2, 5, _10b409)
	execAnim()
	dialogBottom("[GAU]:\nThou! Thou![PAUSE][END]")
	dialogBottom("[GAU]:\nYou angry?[PAUSE][END]")
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setTargetPos(176, 72)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		setTargetPos(136, 88)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 24)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(15, 15)
		endScript()
	end)
	execAnim()
	dialogBottom("[GAU]:\n[CYAN]![PAUSE]\nYou angry……me?[PAUSE][END][SABIN]")
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		setTargetPos(112, 72)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(6, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(68, 68)
		endScript()
	end)
	execAnim()
	dialogBottom("[GAU]:\n[CYAN]![PAUSE]\nYou angry……me?[PAUSE][END][SABIN]")
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		setTargetPos(160, 72)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(6, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(20, 20)
		endScript()
	end)
	execAnim()
	dialogBottom("[GAU]:\n[CYAN]![PAUSE]\nYou angry……me?[PAUSE][END][SABIN]")
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		attackerAction(0)
		setTargetPos(232, 80)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(5, 5)
		endScript()
	end)
	charAnim(1, 11, ||do
		setSpeedAndAlign(0, 224)
		setTargetPos(208, 80)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(68, 68)
		endScript()
	end)
	execAnim()
	dialogBottom("[SABIN]:\nListen, his family was just……[PAUSE][END]")
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		setTargetPos(152, 72)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(20, 20)
		endScript()
	end)
	execAnim()
	dialogBottom("[GAU]:\nMe understand……me sorry.[PAUSE]\nMe not mean person……[PAUSE][END]")
	resetAnim()
	charAnim(0, 2, _10b40f)
	execAnim()
	dialogBottom("[CYAN]:\nLook! We can't have ye two\nprancing 'round all day![PAUSE]\n[GAU], I think we're going\nto get on well together.[PAUSE]\nWhy don't you join us?[PAUSE][END][GAU]")
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		setTargetPos(144, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 40)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(2, 2)
		endScript()
	end)
	charAnim(1, 2, _10b409)
	charAnim(2, 5, _10b409)
	execAnim()
	dialogBottom("[GAU]:\nAh! I give you present![PAUSE]\n[GAU] give [CYAN] and\n[SABIN] nice gift in thanks\nfor food![PAUSE][END] [SABIN]:")
	resetAnim()
	charAnim(0, 11, _10b41b)
	charAnim(1, 2, _10b40f)
	charAnim(2, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		for i=1,32 do
			attackerAction(32)
			showFrame(31)
			showFrame(31)
		end
		endScript()
	end)
	execAnim()
	dialogBottom("[SABIN]:\nWhat manner of rubbish do\nyou suppose he's gonna…?[PAUSE][END]")
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		for i=1,32 do
			attackerAction(22)
			showFrame(31)
			showFrame(31)
		end
		endScript()
	end)
	charAnim(1, 2, _10b409)
	execAnim()
	dialogBottom("[GAU]:\n[GAU]'s treasure……\nshiny, shiny!![PAUSE]\nShiny, shiny, shiny!!![PAUSE][END][SABIN]")
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setTargetPos(208, 88)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 32)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(29, 29)
		endScript()
	end)
	charAnim(1, 2, _10b40f)
	charAnim(2, 11, _10b40f)
	execAnim()
	dialogBottom("[SABIN]:\nCan anything be THAT shiny?[PAUSE][END]")
	dialogBottom("[GAU]:\nDoes Mr. Thou like shiny\nthing?[PAUSE][END]")
	resetAnim()
	charAnim(0, 5, _10b415)
	execAnim()
	dialogBottom("[SABIN]:\nMr. Thou's that one,\nover THERE!![PAUSE][END]")
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setAttackerSprite(11, 11)
		endScript()
	end)
	execAnim()
	dialogBottom("A shiny thing, eh…?[PAUSE] Think how\njealous [LOCKE]'s gonna be\nwhen he hears about this![PAUSE][END]")
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		attackerAction(0)
		setTargetPos(184, 88)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(53, 53)
		endScript()
	end)
	charAnim(1, 5, _10b415)
	execAnim()
	dialogBottom("[GAU]:\nWho be [LOCKE]?\nHe bad man?[PAUSE] Maybe he try\nsteal my treasure![PAUSE][END][SABIN]")
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		attackerAction(37)
		endScript()
	end)
	execAnim()
	dialogBottom("[SABIN]:\n[LOCKE]? Well, he's……[PAUSE][END][SABIN]")
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		for i=1,32 do
			attackerAction(26)
			showFrame(31)
		end
		setAttackerSprite(0, 0)
		endScript()
	end)
	execAnim()
	dialogBottom("[SABIN]:\nListen when someone's talking\nto you![PAUSE][END]")
	resetAnim()
	charAnim(0, 2, _10b40f)
	execAnim()
	resetAnim()
	charAnim(0, 2, _10b409)
	charAnim(1, 5, _10b415)
	execAnim()
	dialogBottom("[CYAN]:\nI think he's trying to tell us\nsomething![PAUSE][END]")
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		for i=1,32 do
			attackerAction(14)
			showFrame(31)
		end
		setAttackerSprite(0, 0)
		endScript()
	end)
	execAnim()
	dialogBottom("[SABIN]:\nUrgh……[PAUSE]all right……carry on……[PAUSE][END]")
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		attackerAction(0)
		setTargetPos(136, 128)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(4, 0)
		resetPositionOffsetsForAttackingCharacter()
		attackerAction(0)
		setAttackerSprite(0, 0)
		setAnimSpeed(9)
		setAttackerSprite(4, 4)
		showFrame(31)
		showFrame(31)
		setAttackerSprite(68, 68)
		showFrame(31)
		showFrame(31)
		setAttackerSprite(4, 4)
		showFrame(31)
		showFrame(31)
		setAttackerSprite(68, 68)
		showFrame(31)
		showFrame(31)
		setAttackerSprite(4, 4)
		showFrame(31)
		showFrame(31)
		setAttackerSprite(68, 68)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		setAnimSpeed(2)
		setAttackerSprite(15, 15)
		endScript()
	end)
	charAnim(1, 5, _10b409)
	execAnim()
	dialogBottom("[GAU]:\nHere! Here![PAUSE]\nShiny thing here!![PAUSE][END]")
	dialogBottom("[GAU]:\n[SABIN],[PAUSE]\nplace where you buy food…\nit called Mobliz![PAUSE][END][GAU]")
	dialogBottom("[GAU]:\n[CYAN],[PAUSE]\nplace where you stand……\nriver brought you there……[PAUSE][END]N")
	dialogBottom("Now,\nwe go Crescent Mountain![PAUSE]\nShiny thing, there![PAUSE]")
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		attackerAction(0)
		setTargetPos(136, 112)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 16)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(15, 15)
		endScript()
	end)
	charAnim(1, 2, ||do
		setSpeedAndAlign(0, 224)
		attackerAction(0)
		setTargetPos(136, 80)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(2, 2)
		endScript()
	end)
	charAnim(2, 5, ||do
		setSpeedAndAlign(0, 224)
		attackerAction(0)
		setTargetPos(152, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 24)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	dialogBottom("[CYAN]:\nLook, let's just go along with\nhim to this Crescent Mountain.[PAUSE][END]")
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setAttackerSprite(0, 0)
		attackerAction(4)
		for i=1,161 do
			move(attacker, 3, 0x01)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		endScript()
	end)
	charAnim(1, 2, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setAttackerSprite(0, 0)
		attackerAction(4)
		for i=1,161 do
			move(attacker, 3, 0x01)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		endScript()
	end)
	charAnim(2, 5, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setAttackerSprite(0, 0)
		attackerAction(4)
		for i=1,41 do
			move(attacker, 3, 0x01)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		attackerAction(0)
		setAttackerSprite(2, 2)
		endScript()
	end)
	execAnim()
	dialogBottom("[SABIN]:\nPhew……[PAUSE]why'd we invite him\nalong, anyway…?[PAUSE][END]")
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setAttackerSprite(0, 0)
		attackerAction(4)
		for i=1,61 do
			move(attacker, 4, 0x01)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(67, 67)
		move(attacker, 6, 0x04)
		showFrame(31)
		move(attacker, 6, 0x03)
		showFrame(31)
		move(attacker, 6, 0x03)
		showFrame(31)
		move(attacker, 6, 0x03)
		showFrame(31)
		move(attacker, 6, 0x02)
		showFrame(31)
		move(attacker, 6, 0x02)
		showFrame(31)
		move(attacker, 6, 0x01)
		showFrame(31)
		move(attacker, 6, 0x01)
		showFrame(31)
		move(attacker, 6, 0x01)
		showFrame(31)
		move(attacker, 1, 0x01)
		showFrame(31)
		move(attacker, 1, 0x01)
		showFrame(31)
		move(attacker, 1, 0x01)
		showFrame(31)
		move(attacker, 1, 0x02)
		showFrame(31)
		move(attacker, 1, 0x02)
		showFrame(31)
		move(attacker, 1, 0x03)
		showFrame(31)
		move(attacker, 1, 0x03)
		showFrame(31)
		move(attacker, 1, 0x03)
		showFrame(31)
		move(attacker, 1, 0x04)
		showFrame(31)
		setAttackerSprite(0, 0)
		attackerAction(0)
		endScript()
	end)
	execAnim()
	dialogBottom("[GAU]:\nMr. Thou! Hurry up![PAUSE]\nWe're leaving!![PAUSE][END]")
	resetAnim()
	charAnim(0, 5, _10b415)
	execAnim()
	dialogBottom("[SABIN]:\nHey! I told you once,\nI'm not Mr. Thou!!![PAUSE][END]")
	resetAnim()
	charAnim(0, 5, _10b2e1)
	charAnim(1, 11, _10b2e1)
	execAnim()
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		changeBackgroundPaletteSubAbs{intensity=0x00, red=true, green=true, blue=true}
		for i=1,32 do
			changeBackgroundPaletteSub{func='add', intensity=0x01, red=true, green=true, blue=true}
			showFrame(31)
			showFrame(31)
		end
		spc(0x10, 0x3d, 0xff)
		endScript()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setAttackerSprite(0, 0)
		setActorGraphicIndex(0x05, 0x0f)
		setAttackerSprite(0, 0)
		attackerAction(3)
		for i=1,161 do
			move(attacker, 4, 0x01)
			showFrame(31)
			showFrame(31)
		end
		for i=1,32 do
			attackerAction(33)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(0, 0)
		attackerAction(32)
		endScript()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 5, _10b409)
	execAnim()
	dialogBottom("KAPPA:\nHere's how to build up\n[GAU]'s skills.[PAUSE][END]")
	dialogBottom("1. Choose “Leap”, a command\nthat only appears when you\nare on the Veldt.[PAUSE]")
	resetAnim()
	battleAnim(3, 5, 255)
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		for i=1,16 do
			attackerAction(14)
			showFrame(31)
		end
		setAttackerSprite(7, 7)
		setTargetPos(96, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 96)
		resetPositionOffsetsForAttackingCharacter()
		playSound(0xce)
		targetSetVisible(false)
		endScript()
	end)
	execAnim()
	dialogBottom("2. Keep fighting on the Veldt,\nand [GAU] will reappear.\nHe'll have learned the…[PAUSE][END]")
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(128, 104)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(7, 0)
		resetPositionOffsetsForAttackingCharacter()
		setActorGraphicIndex(0x05, 0x0b)
		targetSetVisible(true)
		setAttackerSprite(0, 0)
		for i=1,32 do
			attackerAction(37)
			showFrame(31)
		end
		setAttackerSprite(2, 2)
		endScript()
	end)
	execAnim()
	dialogBottom("3. …attacks of the monsters\nyou were fighting when he\nleapt and returned![PAUSE]")
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		for i=1,32 do
			attackerAction(37)
			showFrame(31)
		end
		setAttackerSprite(20, 20)
		endScript()
	end)
	execAnim()
	dialogBottom("Uwaau~!![PAUSE]")
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		for i=1,32 do
			attackerAction(37)
			showFrame(31)
		end
		setAttackerSprite(68, 68)
		endScript()
	end)
	execAnim()
	dialogBottom("Uwaau~!![PAUSE]")
	dialogBottom("4. Choose the command “Rage”\nand you can use any of the\nattacks he's learned.[PAUSE]")
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		attackerAction(0)
		for i=1,32 do
			attackerAction(37)
			showFrame(31)
		end
		setActorGraphicIndex(0x05, 0x0f)
		for i=1,32 do
			attackerAction(37)
			showFrame(31)
		end
		setAttackerSprite(2, 2)
		endScript()
	end)
	execAnim()
	dialogBottom("And now, please continue your\nquest![PAUSE]")
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		attackerAction(3)
		for i=1,56 do
			move(attacker, 4, 0x01)
			showFrame(31)
			showFrame(31)
		end
		for i=1,32 do
			setAttackerSprite(48, 48)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		for i=1,32 do
			setAttackerSprite(5, 5)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		for i=1,4 do
			setAttackerSprite(5, 5)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			setAttackerSprite(4, 4)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		for i=1,32 do
			setAttackerSprite(5, 5)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(0, 0)
		for i=1,32 do
			attackerAction(32)
			showFrame(31)
			showFrame(31)
		end
		endScript()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		attackerAction(3)
		for i=1,82 do
			move(attacker, 4, 0x01)
			showFrame(31)
			showFrame(31)
		end
		endScript()
	end)
	charAnim(1, 5, ||do
		setSpeedAndAlign(0, 224)
		disableBattleMenu()
		for i=1,16 do
			decrScreenBrightness()
			showFrame(31)
			showFrame(31)
		end
		endScript()
	end)
	execAnim()
	closeDialog()
	endScript()
end

_10b2e1=||do
	setSpeedAndAlign(0, 224)
	saveAttackingCharacterPosition()
	setAttackerSprite(0, 0)
	attackerAction(4)
	for i=1,36 do
		move(attacker, 3, 0x04)
		showFrame(31)
	end
	attackerAction(0)
	setAttackerSprite(2, 2)
	endScript()
end

_10b409=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(2, 2)
	endScript()
end

_10b40f=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(53, 53)
	endScript()
end

_10b415=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(5, 5)
	endScript()
end

_10b41b=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(15, 15)
	endScript()
end

battleEvents[28]=||do
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setAttackingCharacterDirectionToFace(0)
		setAnimSpeed(11)
		setAttackerSprite(23, 7)
		showFrame(31)
		setAttackerSprite(55, 24)
		showFrame(31)
		setAttackerSprite(24, 55)
		showFrame(31)
		setAttackerSprite(7, 23)
		showFrame(31)
		setAnimSpeed(2)
		setAttackerSprite(53, 53)
	end)
	execAnim()
	openDialog()
	dialogBottom("[GAU]:\nUwaou!! [PAUSE]Waooo……ooo![PAUSE]\nYou……strangers…! [PAUSE]Go away![PAUSE]\nYou scare animals![PAUSE][END]")
	resetAnim()
	charAnim(0, 11, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(128, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(4, 40)
		resetPositionOffsetsForAttackingCharacter()
		setTargetPos(104, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(4, 40)
		resetPositionOffsetsForAttackingCharacter()
		setTargetPos(80, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(4, 40)
		resetPositionOffsetsForAttackingCharacter()
		setTargetPos(56, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(4, 40)
		resetPositionOffsetsForAttackingCharacter()
		setTargetPos(32, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(4, 40)
		resetPositionOffsetsForAttackingCharacter()
		setTargetPos(8, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(4, 40)
		resetPositionOffsetsForAttackingCharacter()
		attackerSetVisible(0)
		endScript()
	end)
	charAnim(1, 11, ||do
		setSpeedAndAlign(0, 224)
		disableBattleMenu()
		for i=1,16 do
			decrScreenBrightness()
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		endScript()
	end)
	execAnim()
	closeDialog()
	endScript()
end


battleEvents[19]=||do
	openDialog()
	resetAnim()
	charAnim(0, 1, _10b5f2)
	charAnim(1, 2, _10b5f2)
	charAnim(2, 4, _10b5f2)
	execAnim()
	resetAnim()
	charAnim(0, 5, _10b5f2)
	charAnim(1, 9, _10b5f2)
	charAnim(2, 10, _10b5f2)
	execAnim()
	resetAnim()
	charAnim(0, 11, _10b5f2)
	charAnim(1, 12, _10b5f2)
	charAnim(2, 13, _10b5f2)
	execAnim()
	dialogBottom("K……[PAUSE]Kefka!![PAUSE]\nYou followed us![PAUSE]")
	resetAnim()
	charAnim(0, 42, _10b569)
	execAnim()
	dialogBottom("KEFKA:\nU'hee, hee, heeee!!!![PAUSE]\nThe Emperor was right![PAUSE]\nLet [TERRA]")
	dialogBottom("……![PAUSE]")
	resetAnim()
	charAnim(0, 42, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(53, 53)
		endScript()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 42, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		attackerAction(32)
		endScript()
	end)
	execAnim()
	dialogBottom("KEFKA:\nHow does it feel to know\nyou've been working for us?![PAUSE]")
	resetAnim()
	charAnim(0, 42, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	dialogBottom("KEFKA:\nNow I fear you've outlived\nyour usefulness……[PAUSE]")
	resetAnim()
	charAnim(0, 1, _10b5a2)
	charAnim(1, 2, _10b5a2)
	charAnim(2, 4, _10b5a2)
	execAnim()
	resetAnim()
	charAnim(0, 5, _10b5a2)
	charAnim(1, 9, _10b5a2)
	charAnim(2, 10, _10b5a2)
	execAnim()
	resetAnim()
	charAnim(0, 11, _10b5a2)
	charAnim(1, 12, _10b5a2)
	charAnim(2, 13, _10b5a2)
	execAnim()
	dialogBottom("You'd better think again,\nKefka![PAUSE]")
	resetAnim()
	charAnim(0, 42, _10b569)
	execAnim()
	dialogBottom("KEFKA:\nOh dear……[PAUSE]\nyou wanna fight me?![PAUSE]\nThis is just dreadful![PAUSE]")
	dialogBottom("Keep Kefka busy[PAUSE]\nuntil [TERRA]")
	resetAnim()
	charAnim(0, 1, _10b586)
	charAnim(1, 2, _10b586)
	charAnim(2, 4, _10b586)
	execAnim()
	resetAnim()
	charAnim(0, 5, _10b586)
	charAnim(1, 9, _10b586)
	charAnim(2, 10, _10b586)
	execAnim()
	resetAnim()
	charAnim(0, 11, _10b586)
	charAnim(1, 12, _10b586)
	charAnim(2, 13, _10b586)
	execAnim()
	closeDialog()
	endScript()
end

_10b569=||do
	setSpeedAndAlign(0, 224)
	for i=1,9 do
		setAnimSpeed(9)
		setAttackerSprite(26, 26)
		showFrame(31)
		setAttackerSprite(27, 27)
		showFrame(31)
		setAnimSpeed(2)
	end
	setAttackerSprite(5, 5)
end

_10b586=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(0, 0)
	restoreAttackerPos()
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionArmsUp()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(3, 40)
	resetPositionOffsetsForAttackingCharacter()
	attackerAction(0)
	restoreAttackerPosAndResetOffsets()
	endScript()
end

_10b5a2=||do
	setSpeedAndAlign(0, 224)
	saveAttackingCharacterPosition()
	showFrame(31)
	setFixedDrawOrder(1)
	attackerAction(4)
	for i=1,13 do
		move(attacker, 3, 0x04)
		showFrame(31)
	end
	attackerAction(0)
	setAttackerSprite(7, 7)
	move(attacker, 6, 0x04)
	showFrame(31)
	move(attacker, 6, 0x03)
	showFrame(31)
	move(attacker, 6, 0x03)
	showFrame(31)
	move(attacker, 6, 0x03)
	showFrame(31)
	move(attacker, 6, 0x02)
	showFrame(31)
	move(attacker, 6, 0x02)
	showFrame(31)
	move(attacker, 6, 0x01)
	showFrame(31)
	move(attacker, 6, 0x01)
	showFrame(31)
	move(attacker, 6, 0x01)
	showFrame(31)
	move(attacker, 1, 0x01)
	showFrame(31)
	move(attacker, 1, 0x01)
	showFrame(31)
	move(attacker, 1, 0x01)
	showFrame(31)
	move(attacker, 1, 0x02)
	showFrame(31)
	move(attacker, 1, 0x02)
	showFrame(31)
	move(attacker, 1, 0x03)
	showFrame(31)
	move(attacker, 1, 0x03)
	showFrame(31)
	move(attacker, 1, 0x03)
	showFrame(31)
	move(attacker, 1, 0x04)
	showFrame(31)
	setAttackerSprite(21, 21)
	setFixedDrawOrder(0)
	endScript()
end

_10b5f2=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(21, 21)
	endScript()
end

battleEvents[20]=||do
	openDialog()
	resetAnim()
	charAnim(0, 1, _10b7c8)
	charAnim(1, 2, _10b7c8)
	charAnim(2, 4, _10b7c8)
	execAnim()
	resetAnim()
	charAnim(0, 5, _10b7c8)
	charAnim(1, 9, _10b7c8)
	charAnim(2, 10, _10b7c8)
	execAnim()
	resetAnim()
	charAnim(0, 11, _10b7c8)
	charAnim(1, 12, _10b7c8)
	charAnim(2, 13, _10b7c8)
	execAnim()
	resetAnim()
	charAnim(0, 42, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(128, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(53, 53)
		setAttackingCharacterDirectionToFace(1)
		endScript()
	end)
	execAnim()
	dialogBottom("KEFKA:\nIt opened!![PAUSE]")
	dialogBottom("[TERRA]")
	resetAnim()
	charAnim(0, 1, _10b7c8)
	charAnim(1, 2, _10b7c8)
	charAnim(2, 4, _10b7c8)
	execAnim()
	resetAnim()
	charAnim(0, 5, _10b7c8)
	charAnim(1, 9, _10b7c8)
	charAnim(2, 10, _10b7c8)
	execAnim()
	resetAnim()
	charAnim(0, 11, _10b7c8)
	charAnim(1, 12, _10b7c8)
	charAnim(2, 13, _10b7c8)
	execAnim()
	resetAnim()
	charAnim(0, 1, _10b7ee)
	charAnim(1, 2, _10b7ee)
	charAnim(2, 4, _10b7ee)
	execAnim()
	resetAnim()
	charAnim(0, 5, _10b7ee)
	charAnim(1, 9, _10b7ee)
	charAnim(2, 10, _10b7ee)
	execAnim()
	resetAnim()
	charAnim(0, 11, _10b7ee)
	charAnim(1, 12, _10b7ee)
	charAnim(2, 13, _10b7ee)
	execAnim()
	dialogBottom("KEFKA:\nI, [PAUSE]I, [PAUSE]I, [PAUSE]I feel so anxious.[PAUSE]")
	dialogBottom("Something's coming!!![PAUSE]")
	resetAnim()
	charAnim(0, 42, ||do
		setSpeedAndAlign(0, 224)
		spc(0x10, 0x1f, 0xff)
		endScript()
	end)
	charAnim(1, 42, _10b7db)
	execAnim()
	resetAnim()
	charAnim(0, 1, _10b7ce)
	charAnim(1, 2, _10b7ce)
	charAnim(2, 4, _10b7ce)
	execAnim()
	resetAnim()
	charAnim(0, 5, _10b7ce)
	charAnim(1, 9, _10b7ce)
	charAnim(2, 10, _10b7ce)
	execAnim()
	resetAnim()
	charAnim(0, 11, _10b7ce)
	charAnim(1, 12, _10b7ce)
	charAnim(2, 13, _10b7ce)
	execAnim()
	resetAnim()
	battleAnim(5, 0, 1)
	charAnim(0, 42, ||do
		setSpeedAndAlign(0, 32)
		showFrame(31)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		setAllObjsSpriteData(32)
		screenShaking( 0x01)
		for i=1,7 do
			move(currentEnt, 4, 32)
			move(currentEnt, 6, 1)
		end
		for i=1,52 do
			move(currentEnt, 3, 7)
			move(currentEnt, 6, 2)
			moveInWideSineWave(0x04)
			showFrame(0)
		end
		screenShaking( 0x00)
		endScript()
	end)
	charAnim(1, 42, _10b881)
	charAnim(2, 12, _10b98a)
	charAnim(3, 11, _10b98a)
	execAnim()
	battleAnim(6, 0, 1)
	charAnim(0, 42, ||do
		setSpeedAndAlign(0, 32)
		showFrame(31)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		setAllObjsSpriteData(32)
		screenShaking( 0x01)
		for i=1,7 do
			move(currentEnt, 4, 32)
			move(currentEnt, 1, 6)
		end
		for i=1,49 do
			move(currentEnt, 3, 7)
			move(currentEnt, 6, 2)
			moveInNarrowVertSineWave(15)
			showFrame(0)
		end
		screenShaking( 0x00)
		endScript()
	end)
	charAnim(1, 42, _10b881)
	charAnim(2, 5, _10b98a)
	charAnim(3, 13, _10b98a)
	execAnim()
	resetAnim()
	charAnim(0, 42, ||do
		setSpeedAndAlign(0, 224)
		for i=1,16 do
			setAttackerSprite(20, 20)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		for i=1,16 do
			setAttackerSprite(68, 68)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		for i=1,16 do
			setAttackerSprite(20, 20)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		for i=1,16 do
			setAttackerSprite(68, 68)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(53, 53)
		showFrame(31)
		showFrame(31)
		endScript()
	end)
	execAnim()
	dialogBottom("KEFKA:\nFrightful energy!![PAUSE]")
	resetAnim()
	battleAnim(7, 0, 1)
	charAnim(0, 42, ||do
		setSpeedAndAlign(0, 32)
		showFrame(31)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		setAllObjsSpriteData(32)
		screenShaking( 0x01)
		for i=1,7 do
			move(currentEnt, 4, 32)
			move(currentEnt, 6, 3)
		end
		for i=1,49 do
			move(currentEnt, 3, 8)
			move(currentEnt, 6, 3)
			moveInNarrowVertSineWave(4)
			showFrame(0)
		end
		screenShaking( 0x00)
		endScript()
	end)
	charAnim(1, 42, _10b881)
	charAnim(2, 42, _10b7db)
	charAnim(3, 10, _10b98a)
	execAnim()
	resetAnim()
	battleAnim(8, 0, 1)
	charAnim(0, 42, ||do
		setSpeedAndAlign(0, 32)
		showFrame(31)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		setAllObjsSpriteData(32)
		screenShaking( 0x01)
		for i=1,7 do
			move(currentEnt, 4, 32)
			move(currentEnt, 1, 11)
		end
		for i=1,49 do
			move(currentEnt, 3, 8)
			move(currentEnt, 6, 3)
			moveInNarrowVertSineWave(4)
			showFrame(0)
		end
		screenShaking( 0x00)
		endScript()
	end)
	charAnim(1, 42, _10b881)
	charAnim(2, 1, _10b98a)
	charAnim(3, 2, _10b98a)
	execAnim()
	resetAnim()
	battleAnim(9, 0, 1)
	charAnim(0, 42, ||do
		setSpeedAndAlign(0, 32)
		showFrame(31)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		setAllObjsSpriteData(32)
		screenShaking( 0x01)
		for i=1,7 do
			move(currentEnt, 4, 32)
			move(currentEnt, 1, 2)
		end
		for i=1,64 do
			move(currentEnt, 3, 5)
			move(currentEnt, 6, 2)
			moveInWideSineWave(0x01)
			showFrame(0)
		end
		screenShaking( 0x00)
		endScript()
	end)
	charAnim(1, 42, _10b881)
	charAnim(2, 4, _10b98a)
	charAnim(3, 42, ||do
		setSpeedAndAlign(0, 224)
		for i=1,22 do
			move(attacker, 3, 0x06)
			move(attacker, 6, 0x02)
			showFrame(31)
		end
		attackerSetVisible(0)
		endScript()
	end)
	execAnim()
	dialogBottom("KEFKA:\nUwaaa![SLEEP 1]")
	resetAnim()
	charAnim(0, 42, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setActorGraphicIndex(0x2a, 0x00)
		endScript()
	end)
	execAnim()
	resetAnim()
	battleAnim(10, 0, 1)
	charAnim(0, 42, ||do
		setSpeedAndAlign(0, 32)
		showFrame(31)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		setAllObjsSpriteData(32)
		screenShaking( 0x01)
		for i=1,7 do
			move(currentEnt, 4, 32)
			move(currentEnt, 1, 3)
		end
		for i=1,64 do
			move(currentEnt, 3, 6)
			move(currentEnt, 6, 3)
			moveInNarrowVertSineWave(5)
			showFrame(0)
		end
		screenShaking( 0x00)
		endScript()
	end)
	charAnim(1, 42, _10b881)
	charAnim(2, 9, _10b98a)
	charAnim(3, 42, ||do
		setSpeedAndAlign(0, 224)
		for i=1,32 do
			move(attacker, 4, 0x08)
			showFrame(31)
		end
		attackerSetVisible(1)
		setAttackerSprite(48, 48)
		for i=1,22 do
			move(attacker, 3, 0x06)
			move(attacker, 1, 0x02)
		end
		showFrame(31)
		setFixedDrawOrder(1)
		for i=1,22 do
			move(attacker, 4, 0x06)
			move(attacker, 6, 0x02)
		end
		for i=1,22 do
			move(attacker, 3, 0x06)
			move(attacker, 1, 0x02)
			showFrame(31)
		end
		setAttackerSprite(10, 10)
		for i=1,6 do
			move(attacker, 3, 0x04)
			showFrame(31)
		end
		setAttackerSprite(20, 20)
		endScript()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 1, _10b7e8)
	charAnim(1, 2, _10b7e8)
	charAnim(2, 4, _10b7e8)
	execAnim()
	resetAnim()
	charAnim(0, 5, _10b7e8)
	charAnim(1, 9, _10b7e8)
	charAnim(2, 10, _10b7e8)
	execAnim()
	resetAnim()
	charAnim(0, 11, _10b7e8)
	charAnim(1, 12, _10b7e8)
	charAnim(2, 13, _10b7e8)
	execAnim()
	dialogBottom("[TERRA]")
	resetAnim()
	charAnim(0, 1, _10b9f0)
	charAnim(1, 2, _10b9f0)
	charAnim(2, 4, _10b9f0)
	execAnim()
	resetAnim()
	charAnim(0, 5, _10b9f0)
	charAnim(1, 9, _10b9f0)
	charAnim(2, 10, _10b9f0)
	execAnim()
	resetAnim()
	charAnim(0, 11, _10b9f0)
	charAnim(1, 12, _10b9f0)
	charAnim(2, 13, _10b9f0)
	execAnim()
	dialogBottom("[TERRA]")
	resetAnim()
	charAnim(0, 42, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(10, 10)
		endScript()
	end)
	charAnim(1, 42, ||do
		setSpeedAndAlign(0, 224)
		disableBattleMenu()
		for i=1,16 do
			decrScreenBrightness()
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		endScript()
	end)
	execAnim()
	closeDialog()
	endScript()
end

_10b7c8=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(53, 53)
end

_10b7ce=||do
	setSpeedAndAlign(0, 224)
	for i=1,32 do
		setAttackerSprite(28, 28)
		showFrame(31)
	end
	setAttackerSprite(10, 10)
	endScript()
end

_10b7db=||do
	setSpeedAndAlign(0, 224)
	for i=1,32 do
		setAttackerSprite(28, 28)
		showFrame(31)
	end
	setAttackerSprite(58, 58)
	endScript()
end

_10b7e8=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(5, 5)
	endScript()
end

_10b7ee=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(53, 53)
	setVectorTargetFromAttacker(0xf8,0x00)
	calcVecFromAttackerToTarget()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(2, 0)
	resetPositionOffsetsForAttackingCharacter()
	endScript()
end

_10b881=||do
	setSpeedAndAlign(0, 32)
	setCharColorPalUpdates(true)
	changeBackgroundPaletteAddAbs{intensity=0x1d, red=true, green=true, blue=true}
	changeCharPaletteAddAbs{intensity=0x1d, red=true, green=true, blue=true}
	for i=1,6 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x06, red=true, green=true, blue=true}
		showFrame(31)
		changeCharPaletteAdd{func='sub', intensity=0x06, red=true, green=true, blue=true}
		showFrame(31)
	end
	changeBackgroundPaletteAddAbs{intensity=0x1d, red=true, green=true, blue=true}
	changeCharPaletteAddAbs{intensity=0x1d, red=true, green=true, blue=true}
	for i=1,6 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x06, red=true, green=true, blue=true}
		showFrame(31)
		changeCharPaletteAdd{func='sub', intensity=0x06, red=true, green=true, blue=true}
		showFrame(31)
	end
	changeBackgroundPaletteAddAbs{intensity=0x1d, red=true, green=true, blue=true}
	changeCharPaletteAddAbs{intensity=0x1d, red=true, green=true, blue=true}
	for i=1,6 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x06, red=true, green=true, blue=true}
		showFrame(31)
		changeCharPaletteAdd{func='sub', intensity=0x06, red=true, green=true, blue=true}
		showFrame(31)
	end
	changeBackgroundPaletteAddAbs{intensity=0x1d, red=true, green=true, blue=true}
	changeCharPaletteAddAbs{intensity=0x1d, red=true, green=true, blue=true}
	for i=1,6 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x06, red=true, green=true, blue=true}
		showFrame(31)
		changeCharPaletteAdd{func='sub', intensity=0x06, red=true, green=true, blue=true}
		showFrame(31)
	end
	setCharColorPalUpdates(false)
	endScript()
end

_10b98a=||do
	setSpeedAndAlign(0, 224)
	for i=1,13 do
		move(attacker, 3, 0x03)
		showFrame(31)
		showFrame(31)
	end
	endScript()
end

_10b9f0=||do
	setSpeedAndAlign(0, 224)
	saveAttackingCharacterPosition()
	setAttackerSprite(0, 0)
	attackerAction(4)
	for i=1,13 do
		move(attacker, 3, 0x04)
		showFrame(31)
	end
	setAttackerSprite(5, 5)
	endScript()
end

battleEvents[21]=||do
	openDialog()
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(120, 88)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(15, 15)
	end)
	execAnim()
	resetAnim()
	charAnim(0, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(120, 120)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(15, 15)
		endScript()
	end)
	execAnim()
	dialogBottom("[LOCKE]:\nWhat's wrong, [TERRA]?")
	dialogBottom("[TERRA]")
	dialogBottom("[LOCKE]:\nWhat do you mean you can\nfeel it?[PAUSE][END]")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(120, 72)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(15, 15)
		endScript()
	end)
	charAnim(1, 1, ||do
		setSpeedAndAlign(0, 32)
		setFixedDrawOrder(1)
		changeBackgroundPaletteAddAbs{intensity=0x07, red=true, green=true, blue=true}
		for i=1,8 do
			changeBackgroundPaletteAdd{func='sub', intensity=0x01, red=true, green=true, blue=true}
			showFrame(31)
		end
		endScript()
	end)
	execAnim()
	dialogBottom("[TERRA]")
	resetAnim()
	charAnim(0, 1, _10bd75)
	charAnim(1, 9, _10bd75)
	execAnim()
	dialogBottom("[LOCKE]:\nThey seemed……angry.[PAUSE][END]")
	resetAnim()
	charAnim(0, 0, _10bd5d)
	execAnim()
	dialogBottom("[TERRA]")
	resetAnim()
	charAnim(0, 9, _10bd69)
	execAnim()
	dialogBottom("[SETZER]:\nForget that……\nwhat's with this vibration?![PAUSE]\nIs it from the Espers?[PAUSE][END]")
	dialogBottom("[EDGAR]:\nUm……[SETZER] !!!![PAUSE][END][PAUSE]")
	resetAnim()
	charAnim(0, 1, _10bd63)
	charAnim(1, 9, _10bd63)
	charAnim(2, 0, _10bd63)
	execAnim()
	dialogBottom("[PAUSE]I've lost control!!![PAUSE]")
	resetAnim()
	charAnim(0, 1, _10bbd3)
	charAnim(1, 9, _10bbd3)
	charAnim(2, 0, _10bbd3)
	charAnim(3, 0, _10bce2)
	execAnim()
	closeDialog()
	endScript()
end

_10bb55=||do
	setSpeedAndAlign(0, 224)
	for i=1,16 do
		setAttackerSprite(15, 15)
		showFrame(31)
	end
	setAttackerSprite(48, 48)
	endScript()
end

_10bbd3=||do
	setSpeedAndAlign(0, 224)
	attackerAction(0)
	setAttackerSprite(28, 28)
	move(attacker, 6, 0x04)
	showFrame(31)
	move(attacker, 6, 0x03)
	showFrame(31)
	move(attacker, 6, 0x03)
	showFrame(31)
	move(attacker, 6, 0x03)
	showFrame(31)
	move(attacker, 6, 0x02)
	showFrame(31)
	move(attacker, 6, 0x02)
	showFrame(31)
	move(attacker, 6, 0x01)
	showFrame(31)
	move(attacker, 6, 0x01)
	showFrame(31)
	move(attacker, 6, 0x01)
	showFrame(31)
	move(attacker, 1, 0x01)
	showFrame(31)
	move(attacker, 1, 0x01)
	showFrame(31)
	move(attacker, 1, 0x01)
	showFrame(31)
	move(attacker, 1, 0x02)
	showFrame(31)
	move(attacker, 1, 0x02)
	showFrame(31)
	move(attacker, 1, 0x03)
	showFrame(31)
	move(attacker, 1, 0x03)
	showFrame(31)
	move(attacker, 1, 0x03)
	showFrame(31)
	move(attacker, 1, 0x04)
	showFrame(31)
	attackerAction(0)
	setTargetPos(120, 176)
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionWalking()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(3, 0)
	resetPositionOffsetsForAttackingCharacter()
	setAttackerSprite(0, 0)
	endScript()
end

_10bd63=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(2, 2)
	endScript()
end

_10bd75=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(15, 15)
	endScript()
end

battleEvents[2]=battleEvent22:=||do
	resetAnim()
	charAnim(0, 8, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		cmd_c7_10(8)
		spc(0x10, 0x0f, 0xff)
		setTargetPos(144, 152)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(8, 0)
		resetPositionOffsetsForAttackingCharacter()
	end)
	execAnim()
	openDialog()
	resetAnim()
	charAnim(0, 8, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(2, 2)
		for i=1,32 do
			move(attacker, 6, 0x07)
		end
		attackerSetVisible(1)
		attackerAction(37)
		showFrame(31)
		for i=1,40 do
			move(attacker, 1, 0x04)
			showFrame(31)
		end
		setAttackerSprite(20, 20)
		_10c0de()
		setAttackerSprite(53, 53)
		endScript()
	end)
	execAnim()
	dialogBottom("[RELM]:\nGrandpa![PAUSE]\nI'm here……![PAUSE][END]")
	resetAnim()
	charAnim(0, 7, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setAttackerSprite(28, 28)
		_10c0de()
		setAnimSpeed(5)
		setAttackerSprite(55, 55)
		showFrame(31)
		setAttackerSprite(24, 24)
		showFrame(31)
		setAttackerSprite(7, 7)
		showFrame(31)
		setAttackerSprite(23, 23)
		showFrame(31)
		setAttackerSprite(55, 55)
		showFrame(31)
		setAttackerSprite(24, 24)
		showFrame(31)
		setAttackerSprite(7, 7)
		showFrame(31)
		setAnimSpeed(2)
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	dialogBottom("[STRAGO]:\n[RELM]![PAUSE]\nI told you to stay at home![PAUSE][END][RELM]")
	resetAnim()
	charAnim(0, 8, ||do
		setSpeedAndAlign(0, 224)
		setAnimSpeed(5)
		setAttackerSprite(24, 24)
		showFrame(31)
		setAttackerSprite(7, 7)
		showFrame(31)
		setAttackerSprite(23, 23)
		showFrame(31)
		setAttackerSprite(55, 55)
		showFrame(31)
		setAttackerSprite(24, 24)
		showFrame(31)
		setAttackerSprite(7, 7)
		showFrame(31)
		setAttackerSprite(23, 23)
		showFrame(31)
		setAnimSpeed(2)
		setAttackerSprite(2, 2)
		endScript()
	end)
	execAnim()
	dialogBottom("[RELM]:\nI couldn't miss the chance to\npractice my drawing![PAUSE][END]")
	resetAnim()
	charAnim(0, 8, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(120, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 32)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	dialogBottom("Say, sweetie, who are you?[PAUSE]")
	dialogBottom("ULTROS:\nHow dare you![PAUSE]\nI'm Ultros!![PAUSE]")
	resetAnim()
	charAnim(0, 1, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setAttackerSprite(0, 0)
		setTargetPos(152, 152)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 40)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(2, 2)
		for i=1,16 do
			move(attacker, 6, 0x01)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		for i=1,16 do
			attackerAction(14)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(2, 2)
		endScript()
	end)
	execAnim()
	dialogBottom("[LOCKE]:\n[RELM] and Ultros……[PAUSE]\nWhat ARE you doing……?[PAUSE][END][RELM]")
	resetAnim()
	charAnim(0, 8, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		for i=1,32 do
			attackerAction(8)
			showFrame(31)
		end
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	dialogBottom("[RELM]:\nListen, Ulty……[PAUSE]\nWhy don't you pose for me?[PAUSE][END]")
	dialogBottom("ULTROS:\nI'm not one of your kiddy\nfriends![PAUSE] Don't talk to me as if\nI were!![PAUSE]\nI don't want a portrait![PAUSE]")
	resetAnim()
	charAnim(0, 8, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(128, 80)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(10, 10)
		endScript()
	end)
	charAnim(1, 1, _10c12d)
	execAnim()
	dialogBottom("[RELM]:\nForget it![PAUSE]\nI don't wanna draw it\nanymore![PAUSE][END]")
	resetAnim()
	charAnim(0, 8, _10c12d)
	execAnim()
	dialogBottom("[RELM]:\nIt's okay……[PAUSE]\nI'll just jump down from\nhere.[SLEEP 1][END]")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setAttackerSprite(0, 0)
		setTargetPos(160, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 0)
		resetPositionOffsetsForAttackingCharacter()
		setTargetPos(144, 104)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 16)
		resetPositionOffsetsForAttackingCharacter()
		setTargetPos(112, 80)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(53, 53)
		endScript()
	end)
	charAnim(1, 7, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(28, 28)
		for i=1,2 do
			_10c0de()
		end
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	dialogBottom("[TERRA]")
	resetAnim()
	charAnim(0, 8, ||do
		setSpeedAndAlign(0, 224)
		for i=1,32 do
			setAttackerSprite(15, 15)
			showFrame(31)
			showFrame(31)
		end
		for i=1,32 do
			setAttackerSprite(5, 5)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(15, 15)
		setTargetPos(120, 80)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(15, 15)
		endScript()
	end)
	execAnim()
	dialogBottom("Whisper, whisper……[PAUSE]")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		for i=1,32 do
			setAttackerSprite(53, 53)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(0, 0)
		setTargetPos(112, 104)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		for i=1,32 do
			setAttackerSprite(5, 5)
			showFrame(31)
			showFrame(31)
		end
		setTargetPos(112, 104)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 16)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(0, 0)
		for i=1,32 do
			attackerAction(8)
			showFrame(31)
		end
		setAttackerSprite(5, 5)
		endScript()
	end)
	charAnim(1, 8, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(20, 20)
	end)
	execAnim()
	dialogBottom("[TERRA]")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(136, 104)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setTargetPos(160, 88)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 24)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(29, 29)
		endScript()
	end)
	execAnim()
	dialogBottom("ULTROS:\nWell, whadduya want I should\ndo?[PAUSE]")
	resetAnim()
	charAnim(0, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(112, 160)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 32)
		resetPositionOffsetsForAttackingCharacter()
		setTargetPos(64, 120)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(15, 15)
		endScript()
	end)
	execAnim()
	dialogBottom("[LOCKE]:\nAsk her to draw your\nportrait. [PAUSE]She may actually\nmake you look pleasant![PAUSE][END]")
	resetAnim()
	charAnim(0, 1, ||do
		setSpeedAndAlign(0, 224)
		setAnimSpeed(5)
		setAttackerSprite(21, 21)
		showFrame(31)
		setAttackerSprite(29, 29)
		showFrame(31)
		setAttackerSprite(21, 21)
		showFrame(31)
		setAttackerSprite(29, 29)
		showFrame(31)
		setAttackerSprite(21, 21)
		showFrame(31)
		setAttackerSprite(29, 29)
		showFrame(31)
		setAnimSpeed(2)
		setAttackerSprite(29, 29)
		showFrame(31)
		endScript()
	end)
	execAnim()
	dialogBottom("[LOCKE]:\nDon't be so heartless![PAUSE][END]")
	dialogBottom("ULTROS:\n………[PAUSE]\n………[PAUSE]\n………[PAUSE]\n………[PAUSE]\n………[PAUSE]\n………[PAUSE]\n………[PAUSE]\n………[PAUSE]\nOh, all right, Uncle Ulty REALLY\nwants you to do his portrait!!![PAUSE]")
	resetAnim()
	charAnim(0, 8, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(128, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 16)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(20, 20)
		_10c0de()
		setAttackerSprite(2, 2)
		for i=1,32 do
			attackerAction(18)
			showFrame(31)
		end
		setAttackerSprite(2, 2)
		endScript()
	end)
	execAnim()
	dialogBottom("[RELM]:\nHee, hee, hee…[PAUSE]\nYou're gonna love it![PAUSE][END]")
	resetAnim()
	charAnim(0, 7, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		for i=1,32 do
			attackerAction(16)
			showFrame(31)
		end
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	dialogBottom("[STRAGO]:\nAt any rate, come here![PAUSE][END]")
	resetAnim()
	charAnim(0, 0, _10c05f)
	charAnim(1, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(144, 112)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 0)
		resetPositionOffsetsForAttackingCharacter()
		setTargetPos(160, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 32)
		resetPositionOffsetsForAttackingCharacter()
		resetPositionOffsetsForAttackingCharacter()
		restoreAttackerPos()
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionArmsUp()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 32)
		resetPositionOffsetsForAttackingCharacter()
		attackerAction(0)
		restoreAttackerPosAndResetOffsets()
		endScript()
	end)
	charAnim(2, 7, _10c05f)
	charAnim(3, 8, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(144, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 0)
		resetPositionOffsetsForAttackingCharacter()
		setTargetPos(160, 80)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 24)
		resetPositionOffsetsForAttackingCharacter()
		resetPositionOffsetsForAttackingCharacter()
		restoreAttackerPos()
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionArmsUp()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 32)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(0, 0)
		attackerAction(0)
		restoreAttackerPosAndResetOffsets()
		endScript()
	end)
	execAnim()
	addCharTarget(8)
	showCharMenu(8)
	closeDialog()
	endScript()
end


_10c05f=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(0, 0)
	resetPositionOffsetsForAttackingCharacter()
	restoreAttackerPos()
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionArmsUp()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(3, 32)
	resetPositionOffsetsForAttackingCharacter()
	attackerAction(0)
	restoreAttackerPosAndResetOffsets()
	endScript()
end

_10c0de=||do
	move(attacker, 6, 0x04)
	showFrame(31)
	move(attacker, 6, 0x03)
	showFrame(31)
	move(attacker, 6, 0x03)
	showFrame(31)
	move(attacker, 6, 0x03)
	showFrame(31)
	move(attacker, 6, 0x02)
	showFrame(31)
	move(attacker, 6, 0x02)
	showFrame(31)
	move(attacker, 6, 0x01)
	showFrame(31)
	move(attacker, 6, 0x01)
	showFrame(31)
	move(attacker, 6, 0x01)
	showFrame(31)
	move(attacker, 1, 0x01)
	showFrame(31)
	move(attacker, 1, 0x01)
	showFrame(31)
	move(attacker, 1, 0x01)
	showFrame(31)
	move(attacker, 1, 0x02)
	showFrame(31)
	move(attacker, 1, 0x02)
	showFrame(31)
	move(attacker, 1, 0x03)
	showFrame(31)
	move(attacker, 1, 0x03)
	showFrame(31)
	move(attacker, 1, 0x03)
	showFrame(31)
	move(attacker, 1, 0x04)
	showFrame(31)
end

_10c12d=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(15, 15)
	endScript()
end

battleEvents[23]=||do
	openDialog()
	dialogBottom("KEFKA:\nAh……Leo……always the\nconsummate soldier……[PAUSE]")
	resetAnim()
	charAnim(0, 15, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		spc(0x10, 0x1b, 0xff)
		setTargetPos(136, 104)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		for i=1,32 do
			setAttackerSprite(5, 5)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		for i=1,16 do
			setAttackerSprite(53, 53)
			showFrame(31)
			showFrame(31)
		end
		for i=1,16 do
			setAttackerSprite(5, 5)
			showFrame(31)
			showFrame(31)
		end
		for i=1,16 do
			setAttackerSprite(53, 53)
			showFrame(31)
			showFrame(31)
		end
		for i=1,16 do
			setAttackerSprite(5, 5)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(5, 5)
		showFrame(31)
		showFrame(31)
	end)
	execAnim()
	dialogBottom("LEO:\nWhere are you, Kefka……[PAUSE]\nShow yourself!![PAUSE]")
	dialogBottom("KEFKA:\nE[PAUSE]M[PAUSE]P[PAUSE]E[PAUSE]R[PAUSE]O[PAUSE]R[PAUSE] G[PAUSE]E[PAUSE]S[PAUSE]T[PAUSE]A[PAUSE]H[PAUSE]L……[PAUSE]\nI need you here……[PAUSE]")
	resetAnim()
	battleAnim(15, 0, 1)
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(136, 56)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(4, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(2, 2)
		setActorGraphicIndex(0x00, 0x16)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		setAllObjsSpriteData(32)
		move(currentEnt, 2, 8)
		setAnimSpeed(7)
		showFrame(0)
		showFrame(1)
		attackerSetVisible(1)
		showFrame(2)
		showFrame(3)
		setAnimSpeed(2)
		attackerAction(0)
		endScript()
	end)
	execAnim()
	dialogBottom("EMPEROR GESTAHL:\nLeo……[PAUSE]")
	resetAnim()
	charAnim(0, 15, _10c37c)
	execAnim()
	dialogBottom("LEO:\nMy liege![PAUSE]")
	resetAnim()
	charAnim(0, 15, _10c1fb)
	execAnim()
	dialogBottom("I'm sorry I deceived even\nyou, Leo.[PAUSE] My purpose has been\nto gather Magicite, [PAUSE]and grow\npowerful……[PAUSE]\nPlease understand me……[PAUSE]")
	resetAnim()
	charAnim(0, 15, _10c37c)
	execAnim()
	dialogBottom("LEO:\nBut, Emperor…![PAUSE]")
	resetAnim()
	charAnim(0, 15, _10c1fb)
	execAnim()
	dialogBottom("GESTAHL:\nDon't say anything.[PAUSE]\nI understand how you feel.[PAUSE]")
	resetAnim()
	charAnim(0, 15, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(136, 80)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	dialogBottom("KEFKA:\nUwee, hee, hee……[PAUSE]\nThat's right! [PAUSE]\nWhat we have to do now is\nto collect Magicite![PAUSE]")
	resetAnim()
	charAnim(0, 15, _10c37c)
	execAnim()
	dialogBottom("LEO:\nBut my liege……what have I\nbeen fighting for…?[PAUSE]")
	dialogBottom("GESTAHL:\nLeo, I'd like you to take a\nnice, long snooze…![PAUSE]\nVery long! Uwa, ha![PAUSE]")
	resetAnim()
	battleAnim(15, 0, 1)
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		setAllObjsSpriteData(32)
		move(currentEnt, 2, 8)
		setAnimSpeed(7)
		showFrame(0)
		showFrame(1)
		attackerSetVisible(0)
		showFrame(2)
		showFrame(3)
		for i=1,8 do
			showFrame(15)
		end
		setActorGraphicIndex(0x00, 0x15)
		showFrame(0)
		showFrame(1)
		attackerSetVisible(1)
		showFrame(2)
		showFrame(3)
		setAnimSpeed(2)
		attackerAction(0)
		for i=1,32 do
			attackerAction(35)
			showFrame(15)
			showFrame(15)
		end
		endScript()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 15, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(136, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(15, 15)
		endScript()
	end)
	execAnim()
	dialogBottom("LEO:\n!!![PAUSE]")
	dialogBottom("KEFKA:\nSo……you think you hit me?![PAUSE]\nThat was simply my shadow![PAUSE]\nAnd how did you like my\nGestahl? [PAUSE]I should've been on\nthe stage![PAUSE] Well, General……[PAUSE]")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(136, 88)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 32)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(2, 2)
		endScript()
	end)
	charAnim(1, 15, ||do
		setSpeedAndAlign(0, 224)
		for i=1,32 do
			setAttackerSprite(0, 0)
			showFrame(31)
		end
		setTargetPos(136, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 32)
		resetPositionOffsetsForAttackingCharacter()
		setTargetPos(136, 112)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 32)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(10, 10)
		endScript()
	end)
	execAnim()
	dialogBottom("You're such a goody\ntwo-shoes![PAUSE]")
	dialogBottom("LEO:\nShut up, Kefka![PAUSE]\nI oughtta……[PAUSE]")
	dialogBottom("KEFKA:\nOh! A threat…?[PAUSE] You're such a\nviolent little brute![PAUSE]\nI'll tell your “liege” I had to\nexterminate a traitor…![PAUSE]")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(28, 28)
		setTargetPos(136, 112)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 96)
		resetPositionOffsetsForAttackingCharacter()
		changeBackgroundPaletteSubAbs{intensity=0x1f, red=false, green=true, blue=true}
		playSound(0x2e)
		setAttackerSprite(0, 0)
		for i=1,32 do
			attackerAction(35)
			showFrame(31)
			showFrame(31)
		end
		endScript()
	end)
	charAnim(1, 15, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(2, 2)
		setTargetPos(136, 120)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		for i=1,32 do
			setAttackerSprite(10, 10)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		setAnimSpeed(2)
		attackerSetVisible(0)
		showFrame(31)
		attackerSetVisible(1)
		showFrame(31)
		setAnimSpeed(2)
		attackerSetVisible(0)
		showFrame(31)
		attackerSetVisible(1)
		showFrame(31)
		setAnimSpeed(2)
		attackerSetVisible(0)
		showFrame(31)
		attackerSetVisible(1)
		showFrame(31)
		setAnimSpeed(2)
		attackerSetVisible(0)
		showFrame(31)
		attackerSetVisible(1)
		showFrame(31)
		setAnimSpeed(2)
		attackerSetVisible(0)
		showFrame(31)
		attackerSetVisible(1)
		showFrame(31)
		setAnimSpeed(2)
		attackerSetVisible(0)
		showFrame(31)
		endScript()
	end)
	execAnim()
	dialogBottom("KEFKA:\nHate……hate……HATE!![PAUSE]")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		disableBattleMenu()
		for i=1,16 do
			decrScreenBrightness()
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		endScript()
	end)
	execAnim()
	closeDialog()
	endScript()
end

_10c1fb=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(0, 0)
	setTargetPos(168, 80)
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionWalking()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(2, 0)
	resetPositionOffsetsForAttackingCharacter()
	setAttackerSprite(20, 20)
	endScript()
end

_10c37c=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(15, 15)
	endScript()
end

battleEvents[24]=||do
	openDialog()
	resetAnim()
	battleAnim(5, 0, 1)
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 32)
		showFrame(31)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		setAllObjsSpriteData(32)
		moveSpriteTo(128, 112)
		screenShaking( 0x01)
		for i=1,7 do
			move(currentEnt, 4, 32)
			move(currentEnt, 6, 1)
		end
		for i=1,52 do
			move(currentEnt, 3, 7)
			move(currentEnt, 6, 2)
			moveInWideSineWave(0x04)
			showFrame(0)
		end
		screenShaking( 0x00)
	end)
	execAnim()
	dialogBottom("Wait! We're here to help![SLEEP 1]")
	resetAnim()
	battleAnim(6, 0, 1)
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 32)
		showFrame(31)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		setAllObjsSpriteData(32)
		moveSpriteTo(128, 112)
		screenShaking( 0x01)
		for i=1,7 do
			move(currentEnt, 4, 32)
			move(currentEnt, 1, 6)
		end
		for i=1,49 do
			move(currentEnt, 3, 7)
			move(currentEnt, 6, 2)
			moveInNarrowVertSineWave(15)
			showFrame(0)
		end
		screenShaking( 0x00)
		endScript()
	end)
	execAnim()
	resetAnim()
	battleAnim(7, 0, 1)
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 32)
		showFrame(31)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		setAllObjsSpriteData(32)
		moveSpriteTo(128, 112)
		screenShaking( 0x01)
		for i=1,7 do
			move(currentEnt, 4, 32)
			move(currentEnt, 6, 3)
		end
		for i=1,49 do
			move(currentEnt, 3, 8)
			move(currentEnt, 6, 3)
			moveInNarrowVertSineWave(4)
			showFrame(0)
		end
		screenShaking( 0x00)
		endScript()
	end)
	execAnim()
	dialogBottom("Hurry![SLEEP 1]")
	resetAnim()
	battleAnim(9, 0, 1)
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 32)
		showFrame(31)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		setAllObjsSpriteData(32)
		moveSpriteTo(128, 112)
		screenShaking( 0x01)
		for i=1,7 do
			move(currentEnt, 4, 32)
			move(currentEnt, 1, 11)
		end
		for i=1,64 do
			move(currentEnt, 3, 8)
			move(currentEnt, 6, 3)
			moveInNarrowVertSineWave(4)
			showFrame(0)
		end
		screenShaking( 0x00)
		endScript()
	end)
	execAnim()
	dialogBottom("Get going![SLEEP 1]")
	resetAnim()
	battleAnim(10, 0, 1)
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 32)
		showFrame(31)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		setAllObjsSpriteData(32)
		moveSpriteTo(128, 112)
		screenShaking( 0x01)
		for i=1,7 do
			move(currentEnt, 4, 32)
			move(currentEnt, 1, 3)
		end
		for i=1,64 do
			move(currentEnt, 3, 6)
			move(currentEnt, 6, 3)
			moveInNarrowVertSineWave(5)
			showFrame(0)
		end
		screenShaking( 0x00)
		endScript()
	end)
	execAnim()
	resetAnim()
	battleAnim(11, 0, 1)
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 32)
		showFrame(31)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		setAllObjsSpriteData(32)
		moveSpriteTo(128, 112)
		screenShaking( 0x01)
		for i=1,7 do
			move(currentEnt, 4, 32)
			move(currentEnt, 1, 3)
		end
		for i=1,64 do
			move(currentEnt, 3, 6)
			move(currentEnt, 6, 3)
			moveInNarrowVertSineWave(5)
			showFrame(0)
		end
		screenShaking( 0x00)
		endScript()
	end)
	execAnim()
	resetAnim()
	battleAnim(12, 0, 1)
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 32)
		showFrame(31)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		setAllObjsSpriteData(32)
		moveSpriteTo(128, 112)
		screenShaking( 0x01)
		for i=1,7 do
			move(currentEnt, 4, 32)
			move(currentEnt, 1, 3)
		end
		for i=1,64 do
			move(currentEnt, 3, 6)
			moveInNarrowVertSineWave(5)
			showFrame(0)
		end
		screenShaking( 0x00)
		endScript()
	end)
	execAnim()
	resetAnim()
	battleAnim(13, 0, 1)
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 32)
		showFrame(31)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		setAllObjsSpriteData(32)
		moveSpriteTo(128, 112)
		screenShaking( 0x01)
		for i=1,7 do
			move(currentEnt, 4, 32)
			move(currentEnt, 1, 3)
		end
		for i=1,64 do
			move(currentEnt, 3, 6)
			move(currentEnt, 6, 2)
			moveInNarrowVertSineWave(5)
			showFrame(0)
		end
		screenShaking( 0x00)
		endScript()
	end)
	charAnim(1, 0, ||do
		setSpeedAndAlign(0, 224)
		disableBattleMenu()
		for i=1,16 do
			decrScreenBrightness()
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		endScript()
	end)
	execAnim()
	dialogBottom("We've no time to lose![SLEEP 1]")
	closeDialog()
	endScript()
end

battleEvents[25]=||do
	openDialog()
	resetAnim()
	charAnim(0, 2, ||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(0, 0)
	setTargetPos(144, 96)
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionWalking()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(1, 0)
	resetPositionOffsetsForAttackingCharacter()
	setAttackerSprite(15, 15)
	end)
	execAnim()
	resetAnim()
	charAnim(0, 2, _10c6a9)
	execAnim()
	resetAnim()
	battleAnim(9, 0, 1)
	charAnim(0, 3, ||do
		setSpeedAndAlign(0, 32)
		showFrame(31)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		setAllObjsSpriteData(32)
		moveSpriteTo(128, 112)
		for i=1,7 do
			move(currentEnt, 4, 32)
			move(currentEnt, 1, 1)
		end
		for i=1,64 do
			move(currentEnt, 3, 7)
			move(currentEnt, 6, 1)
			moveInNarrowVertSineWave(4)
			showFrame(0)
		end
		endScript()
	end)
	charAnim(1, 3, _10c79c)
	execAnim()
	resetAnim()
	charAnim(0, 2, _10c672)
	execAnim()
	dialogBottom("1. Choose “Blitz” and press the\nA Button.[PAUSE]")
	resetAnim()
	charAnim(0, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(104, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(15, 15)
		endScript()
	end)
	execAnim()
	dialogBottom("2. When the cursor appears,\nenter your technique.[PAUSE]")
	resetAnim()
	charAnim(0, 1, _10c6a9)
	charAnim(1, 2, _10c6a9)
	execAnim()
	resetAnim()
	battleAnim(13, 0, 1)
	charAnim(0, 3, ||do
		setSpeedAndAlign(0, 32)
		showFrame(31)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		setAllObjsSpriteData(32)
		moveSpriteTo(128, 112)
		for i=1,7 do
			move(currentEnt, 3, 32)
			move(currentEnt, 1, 3)
		end
		for i=1,64 do
			move(currentEnt, 4, 6)
			move(currentEnt, 6, 2)
			moveInNarrowVertSineWave(5)
			showFrame(0)
		end
		endScript()
	end)
	charAnim(1, 3, _10c79c)
	execAnim()
	resetAnim()
	battleAnim(10, 0, 1)
	charAnim(0, 3, _10c73c)
	charAnim(1, 3, _10c79c)
	execAnim()
	resetAnim()
	charAnim(0, 1, _10c672)
	charAnim(1, 2, _10c672)
	execAnim()
	dialogBottom("3. Using the Control Pad, press\nleft, right, and left again.[PAUSE]")
	resetAnim()
	charAnim(0, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(88, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(5, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(53, 53)
		endScript()
	end)
	charAnim(1, 2, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(80, 104)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(5, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(53, 53)
		endScript()
	end)
	execAnim()
	dialogBottom("4. Finally, press the A Button\nto engage the attack.[PAUSE]")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(128, 104)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(15, 15)
		endScript()
	end)
	execAnim()
	dialogBottom("5. If you make a mistake,\nnothing will happen. Relax,\nthere's no need to hurry![PAUSE]")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		for i=1,32 do
			attackerAction(35)
			showFrame(31)
		end
		setAttackerSprite(0, 0)
		endScript()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 1, _10c6a9)
	charAnim(1, 2, _10c6a9)
	execAnim()
	resetAnim()
	battleAnim(11, 0, 1)
	charAnim(0, 3, ||do
		setSpeedAndAlign(0, 32)
		showFrame(31)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		setAllObjsSpriteData(32)
		moveSpriteTo(128, 112)
		for i=1,7 do
			move(currentEnt, 4, 32)
			move(currentEnt, 1, 5)
		end
		for i=1,64 do
			move(currentEnt, 3, 6)
			move(currentEnt, 6, 3)
			moveInNarrowVertSineWave(5)
			showFrame(0)
		end
		endScript()
	end)
	charAnim(1, 3, _10c79c)
	execAnim()
	resetAnim()
	battleAnim(5, 0, 1)
	charAnim(0, 3, ||do
		setSpeedAndAlign(0, 32)
		showFrame(31)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		setAllObjsSpriteData(32)
		moveSpriteTo(128, 112)
		for i=1,7 do
			move(currentEnt, 3, 32)
			move(currentEnt, 6, 1)
		end
		for i=1,52 do
			move(currentEnt, 4, 7)
			move(currentEnt, 6, 1)
			moveInWideSineWave(0x03)
			showFrame(0)
		end
		endScript()
	end)
	charAnim(1, 3, _10c79c)
	execAnim()
	resetAnim()
	charAnim(0, 1, _10c672)
	charAnim(1, 2, _10c672)
	execAnim()
	resetAnim()
	charAnim(0, 1, _10c6a9)
	charAnim(1, 2, _10c6a9)
	execAnim()
	resetAnim()
	battleAnim(6, 0, 1)
	charAnim(0, 3, ||do
		setSpeedAndAlign(0, 32)
		showFrame(31)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		setAllObjsSpriteData(32)
		moveSpriteTo(128, 112)
		for i=1,7 do
			move(currentEnt, 4, 32)
			move(currentEnt, 1, 6)
		end
		for i=1,49 do
			move(currentEnt, 3, 7)
			move(currentEnt, 6, 2)
			moveInNarrowVertSineWave(5)
			showFrame(0)
		end
		endScript()
	end)
	charAnim(1, 3, _10c79c)
	execAnim()
	resetAnim()
	charAnim(0, 1, _10c672)
	charAnim(1, 2, _10c672)
	execAnim()
	resetAnim()
	charAnim(0, 1, _10c6a9)
	charAnim(1, 2, _10c6a9)
	execAnim()
	resetAnim()
	battleAnim(10, 0, 1)
	charAnim(0, 3, _10c73c)
	charAnim(1, 0, ||do
		setSpeedAndAlign(0, 224)
		disableBattleMenu()
		for i=1,16 do
			decrScreenBrightness()
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		endScript()
	end)
	charAnim(1, 3, _10c79c)
	execAnim()
	closeDialog()
	endScript()
end


_10c672=||do
	setSpeedAndAlign(0, 224)
	for i=1,16 do
		setAttackerSprite(53, 53)
		showFrame(31)
		showFrame(31)
	end
	for i=1,16 do
		setAttackerSprite(5, 5)
		showFrame(31)
		showFrame(31)
	end
	for i=1,16 do
		setAttackerSprite(53, 53)
		showFrame(31)
		showFrame(31)
	end
	for i=1,16 do
		setAttackerSprite(5, 5)
		showFrame(31)
		showFrame(31)
	end
	setAttackerSprite(2, 2)
	showFrame(31)
	showFrame(31)
	endScript()
end

_10c6a9=||do
	setSpeedAndAlign(0, 224)
	for i=1,32 do
		setAttackerSprite(28, 28)
		showFrame(31)
	end
	setAttackerSprite(10, 10)
	endScript()
end

_10c73c=||do
	setSpeedAndAlign(0, 32)
	showFrame(31)
	updateSpriteLayerPriorityBasedOnTarget()
	setThreadLayer(1)
	setAllObjsSpriteData(32)
	moveSpriteTo(128, 112)
	for i=1,7 do
		move(currentEnt, 4, 32)
		move(currentEnt, 1, 3)
	end
	for i=1,64 do
		move(currentEnt, 3, 6)
		move(currentEnt, 6, 2)
		moveInNarrowVertSineWave(5)
		showFrame(0)
	end
	endScript()
end

_10c79c=||do
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	setCharColorPalUpdates(true)
	changeBackgroundPaletteAddAbs{intensity=0x1d, red=true, green=true, blue=true}
	changeCharPaletteAddAbs{intensity=0x1d, red=true, green=true, blue=true}
	for i=1,6 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x06, red=true, green=true, blue=true}
		showFrame(31)
		changeCharPaletteAdd{func='sub', intensity=0x06, red=true, green=true, blue=true}
		showFrame(31)
	end
	changeBackgroundPaletteAddAbs{intensity=0x1d, red=true, green=true, blue=true}
	changeCharPaletteAddAbs{intensity=0x1d, red=true, green=true, blue=true}
	for i=1,6 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x06, red=true, green=true, blue=true}
		showFrame(31)
		changeCharPaletteAdd{func='sub', intensity=0x06, red=true, green=true, blue=true}
		showFrame(31)
	end
	changeBackgroundPaletteAddAbs{intensity=0x1d, red=true, green=true, blue=true}
	changeCharPaletteAddAbs{intensity=0x1d, red=true, green=true, blue=true}
	for i=1,6 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x06, red=true, green=true, blue=true}
		showFrame(31)
		changeCharPaletteAdd{func='sub', intensity=0x06, red=true, green=true, blue=true}
		showFrame(31)
	end
	changeBackgroundPaletteAddAbs{intensity=0x1d, red=true, green=true, blue=true}
	changeCharPaletteAddAbs{intensity=0x1d, red=true, green=true, blue=true}
	for i=1,6 do
		changeBackgroundPaletteAdd{func='sub', intensity=0x06, red=true, green=true, blue=true}
		showFrame(31)
		changeCharPaletteAdd{func='sub', intensity=0x06, red=true, green=true, blue=true}
		showFrame(31)
	end
	endScript()
end

battleEvents[26]=||do
	openDialog()
	resetAnim()
	charAnim(0, 43, _10c803)
	execAnim()
	dialogBottom("KEFKA:\nImagine! Thinking you could\ndefeat ME!![PAUSE]\nThis is rich! Mwa, ha, ha![PAUSE]")
	resetAnim()
	charAnim(0, 43, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		for i=1,6 do
			attackerAction(9)
			showFrame(31)
		end
		endScript()
	end)
	execAnim()
	dialogBottom("KEFKA:\nNow, my little Magicite\npretties……[PAUSE]come, and help me\nbuild the magical empire of\n“Kefka”![PAUSE]")
	resetAnim()
	battleAnim(14, 30, 1)
	execAnim()
	resetAnim()
	charAnim(0, 43, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(2, 2)
		endScript()
	end)
	execAnim()
	dialogBottom("KEFKA:\nG'haw, haw……[PAUSE]\nOoh! They're warm to the\ntouch![PAUSE] What treasures![PAUSE]")
	resetAnim()
	charAnim(0, 43, _10c803)
	charAnim(1, 43, ||do
		setSpeedAndAlign(0, 224)
		disableBattleMenu()
		for i=1,16 do
			decrScreenBrightness()
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		endScript()
	end)
	execAnim()
	closeDialog()
	endScript()
end

_10c803=||do
	setSpeedAndAlign(0, 224)
	for i=1,9 do
		setAnimSpeed(9)
		setAttackerSprite(26, 26)
		showFrame(31)
		setAttackerSprite(27, 27)
		showFrame(31)
		setAnimSpeed(2)
	end
	setAttackerSprite(5, 5)
end

battleEvents[30]=||do
	openDialog()
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setTargetPos(176, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(5, 5)
		endScript()
	end)
	charAnim(1, 1, ||do
		setSpeedAndAlign(0, 224)
		setTargetPos(64, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(53, 53)
		endScript()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(80, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(53, 53)
	end)
	execAnim()
	dialogBottom("GESTAHL:\nKefka! Are you nuts?![PAUSE]")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		_10c0de()
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	dialogBottom("KEFKA:\nNuts…?![PAUSE]\nEmperor! Don't disturb me![PAUSE]\nI'm showing them the\nmeaning of power![PAUSE]")
	resetAnim()
	charAnim(0, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		_10c0de()
		setAttackerSprite(53, 53)
		endScript()
	end)
	execAnim()
	dialogBottom("GESTAHL:\nI don't think so, friend.[PAUSE]\nYour days are now over.[PAUSE]")
	resetAnim()
	charAnim(0, 0, _10ca0d)
	execAnim()
	dialogBottom("GESTAHL:\nNow relax……[PAUSE]I'm simply going\nto put you to sleep with the\nvery power you unleashed……[PAUSE]")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		attackerAction(35)
		endScript()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 1, _10ca3c)
	execAnim()
	dialogBottom("GESTAHL:\nWhat's so funny?![PAUSE]")
	resetAnim()
	charAnim(0, 1, _10ca3c)
	execAnim()
	dialogBottom("GESTAHL:\nVery well. [PAUSE]It is only fitting\nthat you go to sleep laughing![PAUSE]")
	dialogTop("Fire 3!!![SLEEP 1]")
	resetAnim()
	battleAnim(17, 0, 129)
	charAnim(0, 1, _10cd72)
	charAnim(1, 1, _10ca36)
	execAnim()
	resetAnim()
	charAnim(0, 0, _10ca0d)
	charAnim(1, 1, _10ca3c)
	execAnim()
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		attackerAction(32)
		endScript()
	end)
	charAnim(1, 1, _10ca56)
	execAnim()
	resetAnim()
	charAnim(0, 1, _10cce5)
	execAnim()
	dialogTop("Flare!!![SLEEP 1]")
	resetAnim()
	battleAnim(17, 0, 129)
	charAnim(0, 1, _10cd72)
	charAnim(1, 1, _10ca36)
	execAnim()
	resetAnim()
	charAnim(0, 0, _10ca0d)
	charAnim(1, 1, _10ca3c)
	execAnim()
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		attackerAction(33)
		endScript()
	end)
	charAnim(1, 1, _10ca56)
	execAnim()
	resetAnim()
	charAnim(0, 0, _10cc6f)
	charAnim(1, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(2, 2)
		_10c0de()
		_10c0de()
		setAttackerSprite(53, 53)
		endScript()
	end)
	execAnim()
	dialogBottom("GESTAHL:\nN……noooo!![PAUSE]\nWhy isn't my magic working?![PAUSE]")
	dialogTop("Merton!!![SLEEP 1]")
	resetAnim()
	battleAnim(17, 0, 129)
	charAnim(0, 0, _10cc94)
	charAnim(1, 1, _10cd72)
	charAnim(2, 1, _10ca36)
	execAnim()
	resetAnim()
	charAnim(1, 1, _10ca3c)
	execAnim()
	resetAnim()
	charAnim(0, 0, _10cc6f)
	charAnim(1, 1, _10ca56)
	execAnim()
	resetAnim()
	charAnim(0, 0, _10cc94)
	charAnim(1, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(128, 88)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 16)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(15, 15)
		_10c0de()
		setAttackerSprite(15, 15)
		endScript()
	end)
	execAnim()
	dialogBottom("GESTAHL:\nK……Kefka!!!!![PAUSE]\nH……how…?![PAUSE]")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(144, 88)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 16)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		for i=1,32 do
			setAttackerSprite(5, 5)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		endScript()
	end)
	charAnim(1, 1, _10ca3c)
	execAnim()
	dialogBottom("GESTAHL:\nHow are you doing this?![PAUSE]")
	resetAnim()
	charAnim(0, 0, _10caa7)
	charAnim(1, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(25, 25)
		setTargetPos(80, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 16)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(25, 25)
		endScript()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 0, _10cceb)
	execAnim()
	dialogBottom("KEFKA:\nHow? [PAUSE]Simple! [PAUSE]I'm standing\nwithin the field of the\nStatues![PAUSE] Their strong field\nabsorbs all magic sent their\nway![PAUSE] Or didn't you notice?![PAUSE]")
	resetAnim()
	charAnim(0, 1, _10cce5)
	execAnim()
	dialogBottom("GESTAHL:\n…………!!![PAUSE]")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(55, 55)
		endScript()
	end)
	execAnim()
	dialogBottom("KEFKA:\nAnd now, Statues!\nYou've shown me a sign! [PAUSE]\nIt is time you show this old\nman your true power![PAUSE]")
	resetAnim()
	charAnim(0, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(112, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(54, 54)
		endScript()
	end)
	execAnim()
	dialogBottom("GESTAHL:\nNo! Kefka!![PAUSE]\nDon't do something stupid……[PAUSE]")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(7, 7)
		endScript()
	end)
	execAnim()
	dialogBottom("KEFKA:\nI command you, Statues!!![SLEEP 1]")
	resetAnim()
	battleAnim(16, 0, 1)
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 0)
		moveThreadToThisThreadPos(1)
		move(currentEnt, 4, 16)
		move(currentEnt, 6, 32)
		move(currentEnt, 6, 32)
		return _10cd51()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(160, 112)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 8)
		resetPositionOffsetsForAttackingCharacter()
		for i=1,32 do
			setAttackerSprite(10, 10)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(5, 5)
		endScript()
	end)
	charAnim(1, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(144, 120)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 8)
		resetPositionOffsetsForAttackingCharacter()
		for i=1,32 do
			setAttackerSprite(25, 25)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	dialogBottom("KEFKA:\nI……incredible![PAUSE]")
	resetAnim()
	battleAnim(16, 0, 1)
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 0)
		showFrame(0)
		moveThreadToThisThreadPos(1)
		move(currentEnt, 4, 32)
		move(currentEnt, 4, 32)
		move(currentEnt, 4, 32)
		move(currentEnt, 4, 32)
		return _10cd51()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setAttackerSprite(28, 28)
		setTargetPos(144, 80)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 16)
		resetPositionOffsetsForAttackingCharacter()
		setTargetPos(128, 48)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 16)
		resetPositionOffsetsForAttackingCharacter()
		for i=1,32 do
			setAttackerSprite(10, 10)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(2, 2)
		endScript()
	end)
	charAnim(1, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(25, 25)
		setTargetPos(80, 120)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 8)
		resetPositionOffsetsForAttackingCharacter()
		for i=1,32 do
			setAttackerSprite(25, 25)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(25, 25)
		endScript()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setAttackerSprite(53, 53)
		_10c0de()
		_10c0de()
		_10c0de()
		setAttackerSprite(0, 0)
		attackerAction(20)
		endScript()
	end)
	execAnim()
	dialogBottom("KEFKA:\nYou're way off!!!![PAUSE]\nWhere're you aiming?![PAUSE]")
	resetAnim()
	battleAnim(16, 0, 1)
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 0)
		showFrame(0)
		moveThreadToThisThreadPos(1)
		move(currentEnt, 4, 32)
		move(currentEnt, 7, 16)
		return _10cd51()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		for i=1,32 do
			setAttackerSprite(28, 28)
			showFrame(31)
		end
		_10c0de()
		setAttackerSprite(0, 0)
		for i=1,32 do
			attackerAction(20)
			showFrame(31)
		end
		setAttackerSprite(2, 2)
		endScript()
	end)
	execAnim()
	dialogBottom("KEFKA:\nWhoa! More to the right![PAUSE]")
	resetAnim()
	battleAnim(16, 0, 1)
	charAnim(0, 0, ||do
		showFrame(0)
		showFrame(0)
		moveThreadToThisThreadPos(1)
		move(currentEnt, 3, 32)
		move(currentEnt, 6, 32)
		move(currentEnt, 6, 32)
		for i=1,9 do
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		return _10cd51()
	end)
	charAnim(1, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(40, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(25, 25)
		setTargetPos(64, 104)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(3, 8)
		resetPositionOffsetsForAttackingCharacter()
		for i=1,32 do
			setAttackerSprite(25, 25)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(25, 25)
		endScript()
	end)
	execAnim()
	dialogBottom("KEFKA:\nRun! Run![PAUSE]\nOr you'll be well done![PAUSE]")
	resetAnim()
	battleAnim(16, 0, 1)
	charAnim(0, 0, ||do
		showFrame(0)
		showFrame(0)
		moveThreadToThisThreadPos(1)
		move(currentEnt, 4, 32)
		move(currentEnt, 7, 16)
		move(currentEnt, 6, 21)
		for i=1,9 do
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		for i=1,5 do
			move(currentEnt, 7, 32)
		end
		move(currentEnt, 4, 32)
		move(currentEnt, 4, 24)
		updateSpriteLayerPriorityBasedOnTarget()
		setThreadLayer(1)
		for i=1,10 do
			move(currentEnt, 0, 16)
			showFrame(0)
		end
		playSound(0x3d)
		setAnimSpeed(5)
		showFrame(1)
		showFrame(2)
		showFrame(3)
		showFrame(4)
		showFrame(5)
		showFrame(6)
		showFrame(7)
		showFrame(8)
		showFrame(9)
		endScript()
	end)
	charAnim(1, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(128, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(0, 0)
		for i=1,32 do
			setAttackerSprite(2, 2)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(25, 25)
		endScript()
	end)
	execAnim()
	dialogBottom("KEFKA:\nYES!!![SLEEP 1]")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(144, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		for i=1,32 do
			setAttackerSprite(5, 5)
			showFrame(31)
			showFrame(31)
		end
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 0, _10caa7)
	charAnim(1, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(25, 25)
		setTargetPos(112, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 8)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(25, 25)
		endScript()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(128, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 0)
		resetPositionOffsetsForAttackingCharacter()
		for i=1,32 do
			setAttackerSprite(5, 5)
			showFrame(31)
		end
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 0, _10caa7)
	charAnim(1, 1, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(25, 25)
		setTargetPos(96, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(1, 8)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(25, 25)
		endScript()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 0, _10cceb)
	execAnim()
	dialogBottom("KEFKA:\nPoor old……[PAUSE]\nOh well, what a worthless\nexcuse of an Emperor!![PAUSE]")
	resetAnim()
	charAnim(0, 0, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		attackerAction(35)
		endScript()
	end)
	charAnim(1, 1, ||do
		setSpeedAndAlign(0, 224)
		disableBattleMenu()
		for i=1,16 do
			decrScreenBrightness()
			showFrame(31)
			showFrame(31)
			showFrame(31)
			showFrame(31)
		end
		endScript()
	end)
	execAnim()
	closeDialog()
	endScript()
end

_10ca0d=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(28, 28)
	endScript()
end

_10ca36=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(52, 52)
	endScript()
end

_10ca3c=||do
	setSpeedAndAlign(0, 224)
	for i=1,32 do
		setAttackerSprite(53, 53)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		showFrame(31)
	end
	endScript()
end

_10ca56=||do
	setSpeedAndAlign(0, 224)
	for i=1,32 do
		setAttackerSprite(2, 2)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		showFrame(31)
		showFrame(31)
	end
	endScript()
end

_10caa7=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(4, 4)
	endScript()
end

_10cc6f=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(0, 0)
	setTargetPos(152, 104)
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionWalking()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(2, 16)
	resetPositionOffsetsForAttackingCharacter()
	setTargetPos(168, 120)
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionWalking()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(2, 16)
	resetPositionOffsetsForAttackingCharacter()
	setAttackerSprite(0, 0)
	attackerAction(35)
	endScript()
end

_10cc94=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(0, 0)
	setTargetPos(184, 96)
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionWalking()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(2, 16)
	resetPositionOffsetsForAttackingCharacter()
	setTargetPos(160, 72)
	calcVecFromAttackerToTarget()
	updateCharacterActionBasedOnVectorDirectionWalking()
	repeat
		showFrame(31)
	until moveCharAlongVecUntil(2, 16)
	resetPositionOffsetsForAttackingCharacter()
	setAttackerSprite(0, 0)
	attackerAction(35)
	endScript()
end

_10cce5=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(53, 53)
	endScript()
end

_10cceb=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(5, 5)
	endScript()
end

_10cd51=||do
	for i=1,5 do
		move(currentEnt, 7, 32)
	end--for
	move(currentEnt, 4, 32)
	move(currentEnt, 4, 24)
	updateSpriteLayerPriorityBasedOnTarget()
	setThreadLayer(1)
	for i=1,10 do
		move(currentEnt, 0, 16)
		showFrame(0)
	end--for
	playSound(0x3d)
	setAnimSpeed(5)
	showFrame(1)
	showFrame(2)
	showFrame(3)
	showFrame(4)
	showFrame(5)
	showFrame(6)
	showFrame(7)
	showFrame(8)
	showFrame(9)
	endScript()
end

_10cd72=||do
	setSpeedAndAlign(0, 32)
	setFixedDrawOrder(1)
	playSound(0x01)
	updateSpriteLayerPriorityBasedOnTarget()
	setThreadLayer(1)
	setAttackerSprite(7, 7)
	changeSprite2PaletteSubAbs{intensity=0x1f, red=true, green=true, blue=true}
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

battleEvents[29]=||do
	openDialog()
	dialogBottom("KEFKA:\nYeouch!![PAUSE]")
	charAnim(0, 41, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		for i=1,3 do
			setAttackerSprite(28, 28)
			move(attacker, 6, 0x04)
			showFrame(31)
			move(attacker, 6, 0x03)
			showFrame(31)
			move(attacker, 6, 0x03)
			showFrame(31)
			move(attacker, 6, 0x03)
			showFrame(31)
			move(attacker, 6, 0x02)
			showFrame(31)
			move(attacker, 6, 0x02)
			showFrame(31)
			move(attacker, 6, 0x01)
			showFrame(31)
			move(attacker, 6, 0x01)
			showFrame(31)
			move(attacker, 6, 0x01)
			showFrame(31)
			move(attacker, 1, 0x01)
			showFrame(31)
			move(attacker, 1, 0x01)
			showFrame(31)
			move(attacker, 1, 0x01)
			showFrame(31)
			move(attacker, 1, 0x02)
			showFrame(31)
			move(attacker, 1, 0x02)
			showFrame(31)
			move(attacker, 1, 0x03)
			showFrame(31)
			move(attacker, 1, 0x03)
			showFrame(31)
			move(attacker, 1, 0x03)
			showFrame(31)
			move(attacker, 1, 0x04)
		end
		setAttackerSprite(5, 5)
	end)
	execAnim()
	dialogBottom("[SABIN]:\nKefka! [PAUSE]Wait!!![PAUSE][END]")
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		setTargetPos(144, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 40)
		resetPositionOffsetsForAttackingCharacter()
		setTargetPos(120, 96)
		calcVecFromAttackerToTarget()
		updateCharacterActionBasedOnVectorDirectionWalking()
		repeat
			showFrame(31)
		until moveCharAlongVecUntil(2, 0)
		resetPositionOffsetsForAttackingCharacter()
		setAttackerSprite(21, 21)
		endScript()
	end)
	charAnim(1, 41, ||do
		setSpeedAndAlign(0, 224)
		setAttackerSprite(0, 0)
		for i=1,7 do
			setAnimSpeed(9)
			setAttackerSprite(26, 26)
			showFrame(31)
			setAttackerSprite(27, 27)
			showFrame(31)
			setAnimSpeed(2)
		end
		setAttackerSprite(5, 5)
		endScript()
	end)
	execAnim()
	dialogBottom("KEFKA:\n“Wait,” he says……[PAUSE]\nDo I look like a waiter?[PAUSE]")
	resetAnim()
	charAnim(0, 5, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setAttackerSprite(0, 0)
		attackerAction(4)
		for i=1,81 do
			move(attacker, 3, 0x02)
			showFrame(31)
		end
		endScript()
	end)
	charAnim(1, 41, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setAttackerSprite(0, 0)
		attackerAction(3)
		for i=1,81 do
			move(attacker, 4, 0x02)
			showFrame(31)
		end
		endScript()
	end)
	execAnim()
	resetAnim()
	charAnim(0, 3, ||do
		setSpeedAndAlign(0, 224)
		saveAttackingCharacterPosition()
		setAttackerSprite(0, 0)
		attackerAction(4)
		for i=1,100 do
			move(attacker, 3, 0x03)
			showFrame(31)
		end
		endScript()
	end)
	charAnim(1, 41, ||do
		setSpeedAndAlign(0, 224)
		disableBattleMenu()
		for i=1,16 do
			decrScreenBrightness()
			showFrame(31)
			showFrame(31)
		end
		endScript()
	end)
	execAnim()
	closeDialog()
	endScript()
end

battleEvents[32]=||do
	openDialog()
	dialogBottom("KEFKA:\nLife… [SLEEP 1]Dreams… [SLEEP 1]Hope…[SLEEP 1][SLEEP 1][SLEEP 1]")
	dialogBottom("Where'd they come from?[SLEEP 1]\nAnd where are they headed…?[SLEEP 1][SLEEP 1][SLEEP 1]")
	dialogBottom("These things…[SLEEP 1][SLEEP 1]\nI am going to destroy!![SLEEP 1]")
	resetAnim()
	charAnim(0, 0, _10cee1)
	execAnim()
	resetAnim()
	charAnim(0, 1, _10cee1)
	execAnim()
	resetAnim()
	charAnim(0, 2, _10cee1)
	execAnim()
	resetAnim()
	charAnim(0, 3, _10cee1)
	execAnim()
	resetAnim()
	charAnim(0, 4, _10cee1)
	execAnim()
	resetAnim()
	charAnim(0, 5, _10cee1)
	execAnim()
	resetAnim()
	charAnim(0, 6, _10cee1)
	execAnim()
	resetAnim()
	charAnim(0, 7, _10cee1)
	execAnim()
	resetAnim()
	charAnim(0, 8, _10cee1)
	execAnim()
	resetAnim()
	charAnim(0, 9, _10cee1)
	execAnim()
	resetAnim()
	charAnim(0, 10, _10cee1)
	execAnim()
	resetAnim()
	charAnim(0, 11, _10cee1)
	execAnim()
	resetAnim()
	charAnim(0, 12, _10cee1)
	execAnim()
	resetAnim()
	charAnim(0, 13, _10cee1)
	execAnim()
	closeDialog()
	endScript()
end

_10cee1=||do
	setSpeedAndAlign(0, 224)
	setAttackerSprite(0, 0)
	playSound(0xcd)
	setAttackerSprite(0, 0)
	showFrame(31)
	setAttackerSprite(0, 0)
end

battleEvents[1]=battleEvent3:=||do
	resetAnim()
	allCharsAnim(
		_10cf24,
		_10cf24,
		_10cf24,
		_10cf24,
		_10cf24,
		_10cf24,
		_10cf24,
		_10cf24,
		_10cf24,
		_10cf24,
		_10cf24,
		_10cf24,
		_10cf24,
		_10cf24,
		_10cf24,
		_10cf24,
		_10cf24,
		_10cf24,
		_10cf24,
		_10cf24,
		_10cf24,
		_10cf24,
		_10cf24,
		_10cf42
	)
	execAnim()
	endScript()
end

_10cf24=||do
	setSpeedAndAlign(48, 32)
	_10cf2c()
	attackerAction(21)
end

_10cf2c=||do
	setAttackerSprite(23, 7)
	showFrame(31)
	setAttackerSprite(55, 24)
	showFrame(31)
	setAttackerSprite(24, 55)
	showFrame(31)
	setAttackerSprite(7, 23)
	showFrame(31)
	setAttackerSprite(0, 0)
	setAnimSpeed(2)
end

_10cf42=||do
	setSpeedAndAlign(0, 32)
end

battleEvents[31]=||do
	openDialog()
	dialogBottom("WREXSOUL:\nI'm gonna possess your body![PAUSE]\nI'll only appear in this form\nagain when you're about to\nexpire![PAUSE]")
	closeDialog()
	endScript()
end

return battleEvents
