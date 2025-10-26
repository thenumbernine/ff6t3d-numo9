modelMatrixIndex = 0
viewMatrixIndex = 1
projMatrixIndex = 2

-- TODO this is in numo9/rom.lua
-- gotta think of a way of how to provide it to ramaddr / ramsize
local lightStructSize = 0xc8
local lightEnabledOffset = 0x00 -- size=0x01 type=unsigned char
local lightRegionOffset = 0x02 -- size=0x08 type=unsigned short [4]
local lightAmbientColorOffset = 0x0c -- size=0x0c type=float [3]
local lightDiffuseColorOffset = 0x18 -- size=0x0c type=float [3]
local lightSpecularColorOffset = 0x24 -- size=0x10 type=float [4]
local lightDistAttenOffset = 0x34 -- size=0x0c type=float [3]
local lightCosAngleRangeOffset = 0x40 -- size=0x08 type=float [2]
local lightViewMatOffset = 0x48 -- size=0x40 type=float [16]
local lightProjMatOffset = 0x88 -- size=0x40 type=float [16]


-- TODO rect allocator
-- do everything in 128x128 blocks?
-- allocate by this:
local lightmapWidth = peekw(ramaddr'lightmapWidth')
local lightmapHeight = peekw(ramaddr'lightmapHeight')

local lightsAddr = ramaddr'lights'
local lightAddrEnd = ramaddr'depthOfFieldPos'	-- the field after 'lights'
local maxLights = (lightAddrEnd - lightsAddr) / lightStructSize	-- TODO match RAM somehow, or use blobs'light' size TODO
assert.eq((lightAddrEnd - lightsAddr) % lightStructSize, 0, 'lightsAddr block not aligned to light size')
assert.eq(lightsAddr + maxLights * lightStructSize, lightAddrEnd)

-- how many lights to use
-- must be less than max lights,
--  which is hard coded to the ram size ...
-- tell user somehow ... offsetof struct after lights?
--  or make it a 'light' blob?
local numLightsAddr = ramaddr'numLights'
numLights = 0

local lightSubSize = 128	-- 128 x 128 subregions in our uber-lightmap
local lightmapWidthInSubRegions = math.floor(lightmapWidth / lightSubSize)
local lightmapHeightInSubRegions = math.floor(lightmapHeight / lightSubSize)
local lightmapRegionCurX, lightmapRegionCurY

-- make sure we use no more than we have subregion room for
do
	local maxLightSubRegions = lightmapWidthInSubRegions * lightmapHeightInSubRegions
	if maxLights > maxLightSubRegions then
		trace('!!! mem maxLights is '..maxLights..' but subregion only has room for '..maxLightSubRegions)
		maxLights = maxLightSubRegions
	end
end

-- w,h = width and height in our subregion units (128x128)
-- current allocation scheme is intentionally poor.
-- it's made for 1x1 unit subregions.
--  it'll just inc by x, then if it overflows it'll increment y
-- so if you do this on w,h > 1 (like the skylight) then don't expect it to work for any more lights than this.
local newLight = |w,h|do
	if numLights >= maxLights then
		trace'!!! light overflow'
		return
	end

	w = w or 1
	h = h or 1
	local lightAddr = lightsAddr + numLights * lightStructSize
	numLights += 1
	local x = lightmapRegionCurX
	local y = lightmapRegionCurY
	lightmapRegionCurX += w
	if lightmapRegionCurX >= lightmapWidthInSubRegions then
		lightmapRegionCurX = 0
		lightmapRegionCurY += h
	end
	return lightAddr,
		x * lightSubSize,
		y * lightSubSize,
		w * lightSubSize,
		h * lightSubSize
end

-- for now, one giant map
-- TODO eventually make it use a bunch of 128x128 blocks like point lights below do
-- for now this will overwrite any dir lights (or vice versa)
makeSunLight = ||do
	local lightAddr, lx, ly, lw, lh = newLight(lightmapWidthInSubRegions, lightmapHeightInSubRegions)

	-- TODO using mat for our light math causes tri buf flushes and mat dirty bit flags ... meh?
	matpush(projMatrixIndex)
	matpush(viewMatrixIndex)	-- push the view mat

	matident(projMatrixIndex)
	local orthoSize = .5 * stage.size:len()	-- max diagonal
	local znear, zfar = -4, 2 * orthoSize
	matortho(-orthoSize, orthoSize, -orthoSize, orthoSize, znear, zfar)	-- projMatrixIndex by default

	matident(viewMatrixIndex)
	-- negative rotation because inverse for view transform
	-- angle starts looking down i.e. towards z- (cuz opengl)
	-- tilting up 45 degrees means its still tilted at a pitch down of 45 degrees.
	matrot(-math.rad(45), 1, 0, 0, viewMatrixIndex)	-- initial view angle is straight down ...
	-- cam starts looking along y+ so 45 to the right
	matrot(-math.rad(-45), 0, 0, 1, viewMatrixIndex)
	local fwdx = -peekf(ramaddr'viewMat' + 2*4)	 -- -.5
	local fwdy = -peekf(ramaddr'viewMat' + 6*4)	-- .5
	local fwdz = -peekf(ramaddr'viewMat' + 10*4)	-- -math.sqrt(2)
	-- position the light a way from the center.
	-- ortho can do +- z ranges, but the light calcs still look at light view mat pos
	-- a TODO could be using a lightpos vec4 instead of calculating it from the light view matrix
	-- this would provide better directional lights (set w=0)
	--  but would mean more redundant variables for the cart programmer to correlate.
	mattrans(
		-(.5 * stage.size.x - orthoSize * fwdx),
		-(.5 * stage.size.y - orthoSize * fwdy),
		-(.5 * stage.size.z - orthoSize * fwdz),
		viewMatrixIndex)

	poke(lightAddr + lightEnabledOffset, 0xff)	-- light is enabled for depth-write and for surface-calculations

	memcpy(lightAddr + lightViewMatOffset, ramaddr'viewMat', 64)	-- matrix #1
	memcpy(lightAddr + lightProjMatOffset, ramaddr'projMat', 64)	-- matrix #2

	matpop(viewMatrixIndex)
	matpop(projMatrixIndex)

	-- is per-light ambient color dumb?
	pokef(lightAddr + lightAmbientColorOffset, 0)
	pokef(lightAddr + lightAmbientColorOffset+4, 0)
	pokef(lightAddr + lightAmbientColorOffset+8, 0)
	pokef(lightAddr + lightDiffuseColorOffset, 1)
	pokef(lightAddr + lightDiffuseColorOffset+4, 1)
	pokef(lightAddr + lightDiffuseColorOffset+8, 1)
	pokef(lightAddr + lightSpecularColorOffset, .3)
	pokef(lightAddr + lightSpecularColorOffset+4, .2)
	pokef(lightAddr + lightSpecularColorOffset+8, .1)
	pokef(lightAddr + lightSpecularColorOffset+12, 30)
	pokef(lightAddr + lightDistAttenOffset, 1)	-- constant / global attenuation
	pokef(lightAddr + lightDistAttenOffset+4, 0)
	pokef(lightAddr + lightDistAttenOffset+8, 0)
	pokef(lightAddr + lightCosAngleRangeOffset, -2)	-- set cos angle range to [-2,-1] so all values map to 1
	pokef(lightAddr + lightCosAngleRangeOffset+4, -1)

	-- subimage/viewport on the lightmap
	pokew(lightAddr + lightRegionOffset, lx)
	pokew(lightAddr + lightRegionOffset+2, ly)
	pokew(lightAddr + lightRegionOffset+4, lw)
	pokew(lightAddr + lightRegionOffset+6, lh)
end


-- static, singleton, class for object
local MakeLight = class()
MakeLight.znear = .01
MakeLight.zfar = 10
MakeLight.tanHalfFOV = 1 -- math.tan(math.rad(.5 * 90))	-- used for 90 degrees
MakeLight.go = |:, x,y,z| do
	local znear, zfar, tanHalfFOV = self.znear, self.zfar, self.tanHalfFOV
	matpush(projMatrixIndex)	-- push proj mat
	matpush(viewMatrixIndex)	-- push view mat
	-- set up a torch point light at the player
	-- TODO lightmap block allocation system ...
	for lightIndex=0,self.numSides-1 do
		local lightAddr, lx, ly, lw, lh = newLight()
		-- TODO using mat for our light math causes tri buf flushes and mat dirty bit flags ... meh?

		poke(lightAddr + lightEnabledOffset, 0xff)
		-- subimage/viewport on the lightmap
		pokew(lightAddr + lightRegionOffset, lx)
		pokew(lightAddr + lightRegionOffset+2, ly)
		pokew(lightAddr + lightRegionOffset+4, lw)
		pokew(lightAddr + lightRegionOffset+6, lh)

		matident(projMatrixIndex)
		matfrustum(
			-tanHalfFOV * znear,
			tanHalfFOV * znear,
			-tanHalfFOV * znear,
			tanHalfFOV * znear,
			znear,
			zfar)	-- matfrustum sets projMatrixIndex by default

		matident(viewMatrixIndex)
		self:sideTransform(lightIndex)
		mattrans(-x, -y, -z, viewMatrixIndex)

		memcpy(lightAddr + lightViewMatOffset, ramaddr'viewMat', 64)	-- matrix #1
		memcpy(lightAddr + lightProjMatOffset, ramaddr'projMat', 64)	-- matrix #2

		pokef(lightAddr + lightAmbientColorOffset, .4)
		pokef(lightAddr + lightAmbientColorOffset+4, .3)
		pokef(lightAddr + lightAmbientColorOffset+8, .2)
		pokef(lightAddr + lightDiffuseColorOffset, 1)
		pokef(lightAddr + lightDiffuseColorOffset+4, 1)
		pokef(lightAddr + lightDiffuseColorOffset+8, 1)
		pokef(lightAddr + lightSpecularColorOffset, .6)
		pokef(lightAddr + lightSpecularColorOffset+4, .5)
		pokef(lightAddr + lightSpecularColorOffset+8, .4)
		pokef(lightAddr + lightSpecularColorOffset+12, 30)
		pokef(lightAddr + lightDistAttenOffset, .7)
		pokef(lightAddr + lightDistAttenOffset+4, 0)
		pokef(lightAddr + lightDistAttenOffset+8, .01)	-- quadratic attenuation
		pokef(lightAddr + lightCosAngleRangeOffset, -2)
		pokef(lightAddr + lightCosAngleRangeOffset+4, -1)		-- don't set equal so we don't get divide-by-zero
	end
	matpop(viewMatrixIndex)	-- pop view mat
	matpop(projMatrixIndex)	-- pop proj mat
end

-- cube point light
MakePointCubeLight = MakeLight:subclass()
MakePointCubeLight.numSides = 6
MakePointCubeLight.sideTransform = |:, lightIndex| do
	if lightIndex < 4 then
		matrot(-math.rad(90), 1, 0, 0, viewMatrixIndex)	-- initial view angle is straight down ...
		matrot(-math.rad(lightIndex * 90), 0, 0, 1, viewMatrixIndex)
	elseif lightIndex == 4 then	-- down
		-- init dir is down
	elseif lightIndex == 5 then	-- up
		matrot(-math.rad(180), 1, 0, 0, viewMatrixIndex)
	end
end
makePointLight = |...|do
	MakePointCubeLight:go(...)
end


-- point light but with 4 sides
-- this has overlap, but I could batch light depth test calcs and skip on testing redundant lights (i.e. 1 in 6 of a cube light, or 1 in 4 of a tetrad light)
MakePointTetrahedronLight = MakeLight:subclass()
MakePointTetrahedronLight.numSides = 4
--MakePointTetrahedronLight.tanHalfFOV = math.tan(.5 * math.acos(-1/3))	-- -1/3 is the dot product of normalized tetrahedron vertices ... still just gives me sqrt(2)
MakePointTetrahedronLight.tanHalfFOV = 3	-- oops but that wasnt enough so I just set it to 3
MakePointTetrahedronLight.sideTransform = |:, lightIndex| do
	if lightIndex == 3 then
		-- identity
	else	-- 0-2, rotate down acos(-1/3) = 1.910633236249 radians, then rotate around by 120 each 
		matrot(-math.rad(109), 1, 0, 0, viewMatrixIndex)	-- rotate up by 109 degrees
		matrot(-math.rad(lightIndex * 120), 0, 0, 1, viewMatrixIndex)	-- rotate around by 120 degrees
	end
end
makePointLightTetrahedron = |...| do
	MakePointTetrahedronLight:go(...)
end



-- TODO spotlight angle attenuation (min/max angle)
makeSpotLight = |x,y,z, yawAngle, pitchAngle, spotOuterAngle, spotInnerAngle|do
	-- set up a torch point light at the player
	-- TODO lightmap block allocation system ...
	local lightAddr, lx, ly, lw, lh = newLight()

	-- TODO using mat for our light math causes tri buf flushes and mat dirty bit flags ... meh?
	matpush(projMatrixIndex)
	matpush(viewMatrixIndex)	-- push the view mat

	matident(projMatrixIndex)
	local tanHalfFOV = math.tan(math.rad(spotOuterAngle))
	local znear, zfar = .01, 10	-- light znear/zfar
	matfrustum(
		-tanHalfFOV * znear,
		tanHalfFOV * znear,
		-tanHalfFOV * znear,
		tanHalfFOV * znear,
		znear, zfar)	-- projMatrixIndex by default

	matident(viewMatrixIndex)
	matrot(-math.rad(90 + pitchAngle), 1, 0, 0, viewMatrixIndex)	-- initial view angle is straight down ...
	matrot(-math.rad(yawAngle), 0, 0, 1, viewMatrixIndex)

	mattrans(-x, -y, -z, viewMatrixIndex)

	poke(lightAddr + lightEnabledOffset, 0xff)		-- light is enabled for depth-write and for surface-calculations

	memcpy(lightAddr + lightViewMatOffset, ramaddr'viewMat', 64)	-- matrix #1
	memcpy(lightAddr + lightProjMatOffset, ramaddr'projMat', 64)	-- matrix #2

	matpop(viewMatrixIndex)
	matpop(projMatrixIndex)

	pokef(lightAddr + lightAmbientColorOffset, .4)
	pokef(lightAddr + lightAmbientColorOffset+4, .3)
	pokef(lightAddr + lightAmbientColorOffset+8, .2)
	pokef(lightAddr + lightDiffuseColorOffset, 1)
	pokef(lightAddr + lightDiffuseColorOffset+4, 1)
	pokef(lightAddr + lightDiffuseColorOffset+8, 1)
	pokef(lightAddr + lightSpecularColorOffset, .6)
	pokef(lightAddr + lightSpecularColorOffset+4, .5)
	pokef(lightAddr + lightSpecularColorOffset+8, .4)
	pokef(lightAddr + lightSpecularColorOffset+12, 30)
	-- [[ quadratic distance attenuation
	pokef(lightAddr + lightDistAttenOffset, .7)
	pokef(lightAddr + lightDistAttenOffset+4, 0)
	pokef(lightAddr + lightDistAttenOffset+8, .1)	-- quadratic attenuation
	--]]
	--[[ no distance attenuation
	pokef(lightAddr + lightDistAttenOffset, 1)
	pokef(lightAddr + lightDistAttenOffset+4, 0)
	pokef(lightAddr + lightDistAttenOffset+8, 0)
	--]]
	pokef(lightAddr + lightCosAngleRangeOffset, math.cos(math.rad(spotOuterAngle)))
	pokef(lightAddr + lightCosAngleRangeOffset+4, math.cos(math.rad(spotInnerAngle)))

	-- subimage/viewport on the lightmap
	pokew(lightAddr + lightRegionOffset, lx)
	pokew(lightAddr + lightRegionOffset+2, ly)
	pokew(lightAddr + lightRegionOffset+4, lw)
	pokew(lightAddr + lightRegionOffset+6, lh)
end

lights_beginFrame = ||do
	-- reset light counters
	numLights = 0
	lightmapRegionCurX = 0
	lightmapRegionCurY = 0
end

lights_endFrame = ||do
	pokew(numLightsAddr, numLights)
end
