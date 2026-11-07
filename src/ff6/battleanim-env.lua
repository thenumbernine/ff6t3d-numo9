local env = setmetatable({}, {__index=_G})
setfenv(1, env)

contextPerThread = {}
ctx=||contextPerThread![coroutine.running()]

-- what about when one of these overlaps with another battle anim not in this list?
numThreadsForAnim = {
	[0x7d] = 3,
	[0x7a] = 8,
	[0x78] = 4,
	[0x75] = 3,
	[0x74] = 1,
	[0x5b] = 3,
	[0x56] = 3,
	[0x53] = 6,
	[0x4d] = 3,
	[0x4c] = 8,
	[0x4a] = 8,
	[0x47] = 4,
	[0x1e] = 6,
	[0x20] = 6,
	[0x31] = 3,
	[0x1a] = 6,
	[0x15] = 6,
	[0x30] = 8,
	[0x22] = 6,
	[0x2e] = 6,
	[0x21] = 6,
	[0x14] = 6,
	[0x1c] = 4,
	[0x28] = 6,	-- = {1,6,3,2,2,1,1} ... meteor is weird
	[0x18] = 6,
	[0x25] = 3,
	[0x17] = 2,
}

-- how to do this ... same as monster battle scripts? ctx() obj?

jumpStep=||do end

setSpeedAndAlign=|speed, align|do end

local matpush = require 'numo9.matstack'.push
local matpop = require 'numo9.matstack'.pop
local Lights = require 'numo9.lights'
showFrame=|frameIndex|do
	frameIndex += ctx().frameIndexOffset

	local client = ctx().client
	local animeffect = ctx().animeffect

	local effect = animeffect.effect
	local view = client.view

	local x,y,z = ctx().ent.pos:unpack()

	for i=1,effect.animSpeed do
--print('...drawing animFrame', frameIndex, 'screenFrame', i)
		local pushHD2DFlags = peek(ramaddr'HD2DFlags')
		poke(ramaddr'HD2DFlags', 0)
		matpush()
		mattrans(x,y,z)
		matscale(
			view.spriteZoomScale,
			view.spriteZoomScale,
			view.spriteZoomScale
		)
		matrot(math.rad(view.angle + 90), 0, 0, 1)
		matrot(-math.rad(view.tiltUpAngle), 1, 0, 0)
		-- right-align with sprite
		-- TODO what about sprite flip?
		-- TODO figure out alignment with flip and with our weird billboard coordinate system
		mattrans(
			-2 + ctx().billboardXOfs,
			-effect.height,
			.1
		)

-- fire sprite: offset 26 back...

		matscale(1/16, 1/16, 1/16)
		local result = animeffect:draw(frameIndex)
--print('drawBattleAnim', animeffect.effectNo, frameIndex, 'result', result)
		matpop()
		poke(ramaddr'HD2DFlags', pushHD2DFlags)

		-- also add a light or something?
		-- but only if it's not daytime?
		if not client.useSunlight then
			Lights.makePointLight(x, y, z - 3)
		end

		yield()
	end
end

-- is 'ent' ever nto ctx().ent ?
move=|ent, dir, dist|do
	ctx().billboardXOfs = dist/16
end

use8x8BG1Tiles=||do end
quadraSlamSlice=||do end
clearPosOffset=||do end
attackDirPush=||do end
attackDirPop=||do end
randomizeVectorAngleAndPosInitFireDanceSprites=||do end
bumRushInitPos=||do end
initTornado=||do end
moveTornadoToThreadPos=||do end
moveThreadToVectorPosition=||do end
updateObjSpriteTilePriorityForTornado=||do end
whiteEffectMagicIntro=||do end
updateEsperPreAnimationBallsPos=||do end
moveToFirstThread=||do end
initMonsterJumpPos=||do end
gravBombCalcVec=||do end
moveToTargetPos=||do end
randomizeVectorAngle=||do end
polarInit=||do end
makeTargetImp=||do end
makeTargetVanish=||do end
moveCircleToThreadPos=||do end
circleReset=||do end
updateSpriteLayerPriorityBasedOnTarget=||do end
loadSketchedMonsterPalette=||do end
sketch=||do end
validateMonsterEntry=|i|do end
transformIntoMagicite=||do end
decrScreenBrightness=||do end
transformIntoMagicite=||do end
holyUpdateBG3Scroll=||do end
holyInitBG3ScrollX=||do end
holyInitBG3ScrollY=||do end
updateRotatingSpriteLayerPriority=||do end
pearlWind=|i|do end
clear_BG3_HDMA_scrolldata=||do end
clear_BG1_HDMA_scrolldata=||do end
setCharColorPalUpdates=|i|do end
showCharsForEsperAttack=|i|do end
setAllCharsSpritePriority=|i|do end
showEsperAttackCursorSprite=|i|do end
loadSpriteAndAnimPal=|i|do end
loadBG1AnimPal=|i|do end
loadBG3AnimPal=|i|do end

moveSpriteTo=|x,y|do end
loadChar1AnimPal=|i|do end
moveInWideSineWave=|speed|do end
isLeft=||do end -- gotoForLRDir=|lfunc, rfunc|do end
updateRainbowGradient=|arg|do end
copyMonsterToCharPalettes=||do end
useCharPalsForMonsterSpriteData=||do end
restoreMonsterSpritePals=||do end
clearFixedColorValueHDMAData=||do end
enableHighPriorityBG3=||do end
updateBlueGradient=|arg|do end
initBlueGradient=|arg|do end
setTargetColorPalToAnimPal=||do end
setTargetColorPaletteToNormal=||do end
quadraSlamSlice=||do end
setMainScreenDesignation=|arg|do end
sonicDive=||do end
setScreenMode=|arg|do end
shrinkBG1AndMove=|cx, cy, dx, dy|do end
set_MODE7_register=|vflip, hflip|do end
moonSongCharm=||do end
fireBoltIceBeam=||do end
set_BG12_mask_register=|arg|do end
setBG1TilemapLocation=|arg|do end
setBG1GfxAddr=|arg|do end
clear=||do end
inkHitVirite=||do end
disableStepBack=||do end
updateRedYellowGradient=||do end
moveTriangleToThreadPosition=||do end
setVectorFromTriangleToTarget=||do end
resetFrameOffset=||do end
moveToAttacker_80_4f=||do end
scrollBG3Random=|i|do end
rippler=||do end
stone=||do end
rpolarity=|arg|do end
quasar=||do end
bg1ScrollGoner=||do end
set_BG34_window_mask=|arg|do end
setCircleShape=|arg|do end
setWindow2Size=|arg|do end
mindBlast=|arg|do end
updateVecWave=||do end
overcast=|arg|do end
incBlueBgGrad=|arg|do end
toggleAttackerStatus=|flags|do end
eyedropUpdate=|x,y,z|do end
evilTootFader=||do end
moveInNarrowVertSineWave=|arg|do end
purifierInvizEdge=||do end
shockWave=||do end
loadExtraEsperPalette=||do end
purifier=||do end
updateSpriteLayerPriorityBasedOnAttacker=||do end
setTargetSpriteTilePriority=||do end
alignBottomOfThreadWithBottomOfTarget=||do end
lqpearl=||do end
disableBattleMenu=||do end
updateWindowHDMA=||do end
alignBG3VScroll=||do end
restoreCharPals=||do end
attackHit=||do end
setDiceGraphics=|arg|do end
superball=|x,y,z|do end
seize=|arg|do end
discard=||do end
runToLeftSideOfScreen=||do end
runToRightSideOfScreen=||do end
flipAllChars=||do end
swapTargetAndAttacker=||do end
dragonHornEffectIsActive=||do end
vflipTargetChar=||do end
hideAllMonsters=||do end
bossDeathSetPal=|a,b,c|do end
enemyMoveX=|x|do end
chadarnookExit=|arg|do end
chadarnookSavePos=||do end
playSound=|arg|do end
panBasedOnSpriteX=||do end
panBasedOnSpriteY=||do end
moveBlock=||do end
setKefkaHeadShakeEnabled=||do end
clearTargetMonsterSpritePriority=||do end
playSoundChing=||do end
panCenter=||do end
setAttackerSprite=|l,r|do end
setTargetSprite=|l,r|do end
setAnimSpeed=|speed|do end
moveToAttacker_84=||do end
showFrameAndJumpFwdWithWeapon=|arg|do end
animationIsHflipped=||do end
setDirAndMove=|dir, move|do end
showThread=|i|do end
setThreadSpriteTilePriorityTo=|i|do end
moveThreadToAttackerThreadPos=||do end
moveAlongVec=|speed, fn|do end
setVectorOffset=|arg|do end
setVecFromAttackerToRandomLocOnTarget=||do end
setVecFromAttackerToTarget=||do end
moveVecBoomerang=||do end
boomerang=||do end
waitAndIncFrame=|numFrames, x|do end
setPalette=|x|do end
setThreadFacingDirToMatchAttacker=||do end
blockDrawOrder=|x|do end
moveIfBlockFlipped=|x|do end
flipTargetDir=|i,j|do end
moveAlongVecAndGoto=|speed, fn|do end
jumpBackAlongVec=|v, fn|do end
hflipAnim=|i|do end
rotatePalette=|arg|do end
circleSeProps=|x,y,dr,rmax,p,q|do end
circleMoveAndResize=|dx,dy,dr|do end
circleUpdate=||do end
circleMoveToAttacker=||do end
circleMove=|dx,dy|do end
initScrollWave=|x,y|do end
setScrollHDMA=|i,j|do end
updateScrollWave=|x|do end
setThreadVisible=|bg,visible|do end
setMosaic=|arg|do end
moveAlongVecInArcUntil=|speed|do end
unpauseLayer=|layer|do end
moveCircleToTarget=||do end
moveThreadToThisThreadPos=|i|do end
quadraSlamSlice=||do end
setAttackingCharacterDirectionToFace=|dir|do end
resetPositionOffsetsForAttackingCharacter=||do end
saveAttackingCharacterPosition=||do end
restoreAttackerPosAndResetOffsets=||do end
restoreAttackerPos=||do end
setCharPos=|x,y|do end
updateCharacterActionBasedOnVectorDirectionWalking=||do end
setVectorTargetFromAttacker=|x,y|do end
updateCharacterActionBasedOnVectorDirectionArmsUp=||do end
spc=|x,y,z|do end
setActorGraphicIndex=|actor,graphics|do end
screenShaking=|arg|do end
attackerAction=|arg|do end
playSoundDefault=||do end
doubleActionSpeed=||do end
enableEchoSprites=|arg|do end

changeSprite1PaletteSubAbs=|arg|do end
changeSprite2PaletteSubAbs=|arg|do end
changeSprite3PaletteSubAbs=|arg|do end
changeCharPaletteSubAbs=|arg|do end
changeBackgroundPaletteSubAbs=|arg|do end
changeMonsterPaletteSubAbs=|arg|do end

changeSprite1PaletteAddAbs=|arg|do end
changeSprite2PaletteAddAbs=|arg|do end
changeSprite3PaletteAddAbs=|arg|do end
changeCharPaletteAddAbs=|arg|do end
changeBackgroundPaletteAddAbs=|arg|do end
changeMonsterPaletteAddAbs=|arg|do end

changeSprite1PaletteAdd=|arg|do end
changeSprite2PaletteAdd=|arg|do end
changeSprite3PaletteAdd=|arg|do end
changeCharPaletteAdd=|arg|do end
changeBackgroundPaletteAdd=|arg|do end
changeMonsterPaletteAdd=|arg|do end

changeSprite1PaletteSub=|arg|do end
changeSprite2PaletteSub=|arg|do end
changeSprite3PaletteSub=|arg|do end
changeCharPaletteSub=|arg|do end
changeBackgroundPaletteSub=|arg|do end
changeMonsterPaletteSub=|arg|do end

setAllObjsSpriteData=|arg|do end
setFixedDrawOrder=|arg|do end
setTargetPos=|x,y|do end
moveCircleToAttackingCharacter=||do end
setBlend=|colors,layers|do end
scrollBG=|x,y|do end
fireDanceUpdate=|arg|do end
bumRushUpdate=|x,y,destOfs|do end
attackerPriority=|arg|do end
tornadoUpdate=|arg|do end
currentEntHasSteppedForwardToAttack=||do end
initTriangle=|x,y,d,r|do end
moveTriangleToAttackerPos=||do end
moveTriangleToTargetPosition=||do end
modifyTriangle=|x,y,d,r|do end
attackerSetVisible=|arg|do end
moveVecMonsterFwd=|a,b|do end
moveVecMonsterBack=|a,b|do end
calcVelJump=||do end
moveCharAlongVecUntil=|x,y,fn|true
cmd_e6=||do end
calcVecFromAttackerToTarget=||do end
polarMove=|r,theta|do end
moveRandomly=|dx,dy|do end
setBGScreenPos=|arg|do end
moveToPolar=|r,theta|do end
endScript=||do end
setThreadLayer=||do end

return env
