local env = setmetatable({}, {__index=_G})
setfenv(1, env)

local vec2 = require 'vec.vec2'

contextPerThread = {}
ctx=||contextPerThread![coroutine.running()]

-- how to do this ... same as monster battle scripts? ctx() obj?

jumpStep=||do end

setSpeedAndAlign=|animSpeed, imageAlignment|do
--print('setSpeedAndAlign', animSpeed, imageAlignment)
	ctx().animSpeed = 8 - (7 & (animSpeed >> 4))
	ctx().imageAlignment = 7 & (imageAlignment >> 5)
	yield()
end

-- TODO mapping from speed to frame-delay
setAnimSpeed=|animSpeed|do
	-- already mapped to 1 + (7 & animSpeed)
	ctx().animSpeed = 8 - (7 & (animSpeed-1))
end

magitekMode=||do
	local ent = ctx().ent
	if not ent then return end
	local vehicle = ent.vehicle or ent.eventVehicle
	return vehicle == 'magitek'
end

baseXOfs = 0
baseYOfs = 0
baseZOfs = .1
baseFrameDelay = 1
zScale = .1

--[[ imageAlignment values:
BOTTOM     = 0 ; bottom of attacker/target
CENTER     = 1 ; center of attacker/target
TOP        = 2 ; top of attacker/target
UNUSED     = 3 ; center of attacker/target (unused)
FRONT_NEAR = 4 ; front of attacker/target (near, 16/24 pixels away)
SCREEN     = 5 ; center of screen
FRONT_FAR  = 6 ; front of attacker/target (far, 32/24 pixels away)
CHAR       = 7 ; character
--]]
alignInfos = {
			-- bottom
	[0]={x=-3, y=0, z=0, sx=0, sy=-1},
			-- center
	[1]={
		x = 0,
		y = 0,
		z = 1,
		sx = -.5,
		-- this should be half the target's sprite's height, whatever that is
		-- characters will be 1.5 tall, so meh
		sy = -1,
	},
			-- top
	[2]={x=0, y=0, z=0, sx=0, sy=-1},

	[3]={x=0, y=0, z=0, sx=0, sy=0},

			-- front near
	[4]={x=1, y=0, z=0, sx=.5, sy=-1},
			-- screen center
	[5]={x=0, y=0, z=0, sx=-.5, sy=-1},
			-- front near
	[6]={x=2, y=0, z=0, sx=.5, sy=-1},
			-- char ... does that mean attacker?
	[7]={x=0, y=0, z=0, sx=-.5, sy=-1},
}

local matpush = require 'numo9.matstack'.push
local matpop = require 'numo9.matstack'.pop
local Lights = require 'numo9.lights'
showFrame=|frameIndex|do
	local ctxObj = ctx()
	frameIndex += ctxObj.frameIndexOffset

	local client = ctxObj.client
	local effect = ctxObj.effect
	local layer = ctxObj.layer
	local colorMath = ctxObj.colorMath

	local imageAlignment = ctxObj.imageAlignment
	local alignInfo = alignInfos[imageAlignment]

	local view = client.view

	local x,y,z
	if imageAlignment == 5 then
		-- screen center
		x,y,z = view.center:unpack()
	else
		x,y,z = ctxObj.pos3DX, ctxObj.pos3DY, ctxObj.pos3DZ
	end

	do --for i=1,ctxObj.animSpeed*baseFrameDelay do
		local pushHD2DFlags = peek(ramaddr'HD2DFlags')
		poke(ramaddr'HD2DFlags', 0)

		-- colorMath when we want to do multiply blend for Fire Beam == 131
		if colorMath == 0x120402 then
			blend(0)
		end

		matpush()
		mattrans(x,y,z)
		matscale(
			view.spriteZoomScale,
			view.spriteZoomScale,
			view.spriteZoomScale
		)
		matrot(math.rad(view.angle + 90), 0, 0, 1)
		matrot(-math.rad(view.tiltUpAngle), 1, 0, 0)
		-- TODO atm left-align of effect matches center of target
		-- i think in snes left-align of effect matches left-align of target
		-- how big will the target sprite be?
		-- wait does this just cancel out the effect.width/2 offset?
		mattrans(
			baseXOfs + ctxObj.pos2DX + alignInfo.x + alignInfo.sx * effect.width,
			baseYOfs + ctxObj.pos2DY + alignInfo.y + alignInfo.sy * effect.height,
			alignInfo.z + baseZOfs + zScale * layer
		)

-- fire sprite: offset 26 back...

		matscale(1/16, 1/16, 1/16)
		effect:draw(frameIndex, ctxObj.paletteOffset, ctxObj.paletteBlobIndex)
		matpop()
		poke(ramaddr'HD2DFlags', pushHD2DFlags)

		blend(-1)

		-- also add a light or something?
		-- but only if it's not daytime?

		-- welp this became ugly...
		local clientEnt = client.army.currentEnt
			or client.army.leader
		local stage = clientEnt and clientEnt.stage
			or client.stage
			or (scene and scene.stage)	-- should I use scene.stage?
		local useSunlight = true
		if stage then
			useSunlight = stage.useSunlight
		end

		if not stage.useSunlight then
			Lights.makePointLight(x, y, z - 3)
		end

		yield()
	end
end

-- y-down
local dirs = {
	[0] = vec2(-1, 1),
	vec2(0, 1),
	vec2(1, 1),
	vec2(-1, 0),
	vec2(1, 0),
	vec2(-1, -1),
	vec2(0, -1),
	vec2(1, -1),
}

-- is 'ent' ever nto ctx().ent ?
-- move-by or move-to?
-- I think 'ctx().ent' is ... the animated sprite itself ...
-- ... that means I need to make a few more temp objs...
move=|ent, dirIndex, dist|do
	local dir = dirs[dirIndex & 7]
	dist *= 1/16
	ctx().pos2DX = dir.x * dist
	ctx().pos2DY = dir.y * dist
end

polarMove=|r,th8|do
	local th = th8/128*math.pi
	ctx().pos2DX = r * math.cos(th)
	ctx().pos2DY = r * math.sin(th)
end

waitForScanline=|| yield()

setBlend=|colorMathAndMainLayers, subLayers|do
--[[ what a weird function
--colorMathFlags
; math flags
	ADD				= $0000
	FULL			= $0000
	FIXED_CLR		= $0000
	ALWAYS_MAIN		= $0000
	ALWAYS_SUB		= $0000
	SUBSCREEN		= $0002
	INSIDE_SUB		= $0010
	OUTSIDE_SUB		= $0020
	NEVER_SUB		= $0030
	INSIDE_MAIN		= $0040
	OUTSIDE_MAIN	= $0080
	NEVER_MAIN		= $00c0

	HALF			= $4000
	SUB				= $8000
; layers
	BG1				= $0100
	BG2				= $0200
	BG3				= $0400
	BG4				= $0800
	SPRITE			= $1000
	BACK			= $2000
-- subLayers
--]]
	--local addVsSub = 1 & (colorMathAndMainLayers >> 15)
	--local addVsSubLayersAffected = 0x7f & (colorMathAndMainLayers >> 8)
	--local fixedColor = 1 & (colorMathAndMainLayers >> 1)
	-- everything8215/ff6/src/btlgfx/anim_cmd.asm SetColorMathHDMA
	ctx().colorMath = colorMathAndMainLayers | (subLayers << 16)
end

-- does this mean "is the monster on the left" ?
-- i see when it is false we are flipping a register so i guess that's hflip
-- so I guess that happens when monsters are on the right?
isLeft=||false

waitAndIncFrame=|numFrames, x|do
	local endFrame = x & 0xf
	local startFrame = (x >> 4) & 0xf
	if startFrame > endFrame then
print('!!! HERE !!!\n'..traceback())
	end
	for i=startFrame,endFrame do
		ctx().frameIndexOffset = i
		showFrame(0)
		for j=1,numFrames do
			yield()
		end
	end
end

resetFrameOffset=||do
	ctx().frameIndexOffset = 0
end

moveToAttacker_85=||do
	local ctxObj = ctx()
	ctxObj.pos3DX, ctxObj.pos3DY, ctxObj.pos3DZ
	= ctxObj.attacker.pos:unpack()
end

setVecFromAttackerToTarget=||do
	local ctxObj = ctx()
	ctxObj.moveDist = 0

	local attackerPos = ctxObj.attacker.pos
	ctxObj.from3DX, ctxObj.from3DY, ctxObj.from3DZ
	= attackerPos:unpack()

	local targetPos = ctxObj.target.pos
	ctxObj.to3DX, ctxObj.to3DY, ctxObj.to3DZ
	= targetPos:unpack()

	ctxObj.pos3DX, ctxObj.pos3DY, ctxObj.pos3DZ
	= ctxObj.from3DX, ctxObj.from3DY, ctxObj.from3DZ
end

setVecFromAttackerToRandomLocOnTarget=||do
	local ctxObj = ctx()
	ctxObj.moveDist = 0

	local attackerPos = ctxObj.attacker.pos
	ctxObj.from3DX, ctxObj.from3DY, ctxObj.from3DZ
	= attackerPos:unpack()

	local targetPos = ctxObj.target.pos
	ctxObj.to3DX = targetPos.x + math.random() * 2 - 1
	ctxObj.to3DY = targetPos.y + math.random() * 2 - 1
	ctxObj.to3DZ = targetPos.z + math.random() * 2

	ctxObj.pos3DX, ctxObj.pos3DY, ctxObj.pos3DZ
	= ctxObj.from3DX, ctxObj.from3DY, ctxObj.from3DZ
end

-- is this our vector iteration counter?
-- this just sets x pos?
setVectorOffset=|x|do
	local ctxObj = ctx()
	ctxObj.pos2DX = x/16
	ctxObj.pos2DY = 0
end

-- does this increment pos by delta?
-- how does it know the counter?
-- how does it know when to reset?
moveAlongVecUntil=|speed, fn|do
	local ctxObj = ctx()
	local deltaX = ctxObj.to3DX - ctxObj.from3DX
	local deltaY = ctxObj.to3DY - ctxObj.from3DY
	local deltaZ = ctxObj.to3DZ - ctxObj.from3DZ
	local dist = math.sqrt(deltaX^2 + deltaY^2 + deltaZ^2)
	ctxObj.moveDist += speed/16
	local done
	if ctxObj.moveDist >= dist then
		ctxObj.moveDist = dist
		done = true
	end
	local frac = ctxObj.moveDist/math.max(dist, 1e-3)
	ctxObj.pos3DX = math.mix(ctxObj.from3DX, ctxObj.to3DX, frac)
	ctxObj.pos3DY = math.mix(ctxObj.from3DY, ctxObj.to3DY, frac)
	ctxObj.pos3DZ = math.mix(ctxObj.from3DZ, ctxObj.to3DZ, frac)
	return done
end

moveAlongVecInArcUntil = moveAlongVecUntil -- TODO

-- for attacker:
jumpFwdAlongVecUntil=|speed, fn| true
jumpBackAlongVecUntil=|speed, fn| true
-- ... this too?
moveCharAlongVecUntil=|x,y,fn| true

setAttackerSprite=|l,r|do
	ctx().attacker?.seq = 'frame'..l
end
setTargetSprite=|l,r|do
	ctx().target?.seq = 'frame'..l
end

attackHit=||ctx().isHit

-- 'monster' or 'target' ?
-- 1 = horz, 2 = vert
setMonsterFlip=|flipFlags|do
	local target = ctx().target
	if not target then return end
	target.spriteScale.x = 1 - 2 * (flipFlags & 1)
	target.spriteScale.y = 1 - 2 * ((flipFlags >> 1) & 1)
end

moveCircleToThreadPos=||do end
moveCircleToAttackingCharacter=||do end
moveCircleToTarget=||do end
setCircleShape=|arg|do end
circleReset=||do end
circleSeProps=|x,y,dr,rmax,p,q|do end
circleMoveAndResize=|dx,dy,dr|do end
circleUpdate=||do end
circleMoveToAttacker=||do end
circleMove=|dx,dy|do end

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
moveToAttacker_80_4f=||do end
scrollBG3Random=|i|do end
rippler=||do end
stone=||do end
rpolarity=|arg|do end
quasar=||do end
bg1ScrollGoner=||do end
set_BG34_window_mask=|arg|do end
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
showFrameAndJumpFwdWithWeapon=|arg|do end
animationIsHflipped=||do end
setDirAndMove=|dir, move|do end
showThread=|i|do end
setThreadSpriteTilePriorityTo=|i|do end
moveThreadToAttackerThreadPos=||do end
setVecFromTargetCenterToAttacker=||do end
moveVecBoomerang=||do end
boomerang=||do end
setPalette=|x|do end
setThreadFacingDirToMatchAttacker=||do end
blockDrawOrder=|x|do end
moveIfBlockFlipped=|x|do end
flipTargetDir=|i,j|do end
hflipAnim=|i|do end
rotatePalette=|arg|do end
initScrollWave=|x,y|do end
setScrollHDMA=|i,j|do end
updateScrollWave=|x|do end
setThreadVisible=|bg,visible|do end
setMosaic=|arg|do end
unpauseLayer=|layer|do end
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
cmd_e6=||do end
calcVecFromAttackerToTarget=||do end
moveRandomly=|dx,dy|do end
setBGScreenPos=|arg|do end
moveToPolar=|r,theta|do end
endScript=||do end
setThreadLayer=||do end
setSpriteLayerPriority=||do end
rotateTriangle2D=||do end
rotateTriangle3D=||do end
targetSetVisible=|tf|do end
magitekAction=|a,b,c|do end
disableRunFromBattle=||do end
cmd_c7_10=||do end
cmd_c7_0d=||do end

return env
