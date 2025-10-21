modelMatrixIndex = 0
viewMatrixIndex = 1
projMatrixIndex = 2

-- TODO this is in numo9/rom.lua
-- gotta think of a way of how to provide it to ramaddr / ramsize
local lightMemSize = 0xc8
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
local maxLights = (lightAddrEnd - lightsAddr) / lightMemSize	-- TODO match RAM somehow, or use blobs'light' size TODO
assert.eq((lightAddrEnd - lightsAddr) % lightMemSize, 0, 'lightsAddr block not aligned to light size')
assert.eq(lightsAddr + maxLights * lightMemSize, lightAddrEnd)

-- for now, one giant map
-- TODO eventually make it use a bunch of 128x128 blocks like point lights below do
-- for now this will overwrite any dir lights (or vice versa)
makeSunLight = ||do
	pokew(ramaddr'numLights', 1)
	pokef(ramaddr'lightAmbientColor', .6)
	pokef(ramaddr'lightAmbientColor'+4, .5)
	pokef(ramaddr'lightAmbientColor'+8, .4)

	-- TODO using mat for our light math causes tri buf flushes and mat dirty bit flags ... meh?
	matpush(2)
	matpush(1)	-- push the view mat

	matident(2)
	local znear, zfar = -4, 64
	local orthoSize = .5 * stage.size:len()	-- max diagonal 
	matortho(-orthoSize, orthoSize, -orthoSize, orthoSize, znear, zfar)	-- projMatrixIndex by default
	
	matident(1)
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
		-(.5 * stage.size.x - 32 * fwdx),
		-(.5 * stage.size.y - 32 * fwdy),
		-(.5 * stage.size.z - 32 * fwdz),
		viewMatrixIndex)

	local lightAddr = lightsAddr
	poke(lightAddr + lightEnabledOffset, 1)	-- light is enabled

	memcpy(lightAddr + lightViewMatOffset, ramaddr'viewMat', 64)	-- matrix #1
	memcpy(lightAddr + lightProjMatOffset, ramaddr'projMat', 64)	-- matrix #2

	matpop(1)
	matpop(2)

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
	pokef(lightAddr + lightCosAngleRangeOffset, 1)
	pokef(lightAddr + lightCosAngleRangeOffset+4, 2)		-- don't set equal so we don't get divide-by-zero

	-- subimage/viewport on the lightmap
	pokew(lightAddr + lightRegionOffset, 0)
	pokew(lightAddr + lightRegionOffset+2, 0)
	pokew(lightAddr + lightRegionOffset+4, lightmapWidth)
	pokew(lightAddr + lightRegionOffset+6, lightmapHeight)
end

-- TODO spotlight angle attenuation (min/max angle)
makePointLight = |x,y,z|do
	-- set up a torch point light at the player
	-- TODO lightmap block allocation system ...
	local lightAddr = lightsAddr
	pokew(ramaddr'numLights', 6)	-- how many lights to use (must be less than max lights, which is hard coded to the ram size ... tell user somehow ... offsetof struct after lights?  or make it a 'light' blob?
	pokef(ramaddr'lightAmbientColor', .4)
	pokef(ramaddr'lightAmbientColor'+4, .3)
	pokef(ramaddr'lightAmbientColor'+8, .2)
	for lightIndex=0,5 do
		-- TODO using mat for our light math causes tri buf flushes and mat dirty bit flags ... meh?
		matpush(2)
		matpush(1)	-- push the view mat

		matident(2)
		local znear, zfar = .01, 10	-- light znear/zfar
		matfrustum(-znear, znear, -znear, znear, znear, zfar)	-- projMatrixIndex by default

		matident(1)
		if lightIndex < 4 then
			matrot(-math.rad(90), 1, 0, 0, viewMatrixIndex)	-- initial view angle is straight down ...
			matrot(-math.rad(lightIndex * 90 - 90), 0, 0, 1, viewMatrixIndex)
		elseif lightIndex == 4 then	-- down
			-- init dir is down
		elseif lightIndex == 5 then	-- up
			matrot(-math.rad(180), 1, 0, 0, viewMatrixIndex)
		end
		mattrans(-x, -y, -z, viewMatrixIndex)

		poke(lightAddr + lightEnabledOffset, 1)	-- light is enabled

		memcpy(lightAddr + lightViewMatOffset, ramaddr'viewMat', 64)	-- matrix #1
		memcpy(lightAddr + lightProjMatOffset, ramaddr'projMat', 64)	-- matrix #2

		matpop(1)
		matpop(2)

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
		pokef(lightAddr + lightCosAngleRangeOffset, 1)
		pokef(lightAddr + lightCosAngleRangeOffset+4, 2)		-- don't set equal so we don't get divide-by-zero

		-- subimage/viewport on the lightmap
		pokew(lightAddr + lightRegionOffset, 128 * lightIndex)
		pokew(lightAddr + lightRegionOffset+2, 0)
		pokew(lightAddr + lightRegionOffset+4, 128)
		pokew(lightAddr + lightRegionOffset+6, 128)
		lightAddr += lightMemSize
	end
end

-- TODO spotlight angle attenuation (min/max angle)
makeSpotLight = |x,y,z, yawAngle, pitchAngle, spotOuterAngle, spotInnerAngle|do
	-- set up a torch point light at the player
	-- TODO lightmap block allocation system ...
	local lightAddr = lightsAddr
	pokew(ramaddr'numLights', 6)	-- how many lights to use (must be less than max lights, which is hard coded to the ram size ... tell user somehow ... offsetof struct after lights?  or make it a 'light' blob?
	pokef(ramaddr'lightAmbientColor', .4)
	pokef(ramaddr'lightAmbientColor'+4, .3)
	pokef(ramaddr'lightAmbientColor'+8, .2)

	-- TODO using mat for our light math causes tri buf flushes and mat dirty bit flags ... meh?
	matpush(2)
	matpush(1)	-- push the view mat

	matident(2)
	local tanHalfFov = math.tan(math.rad(spotOuterAngle))
	local znear, zfar = .01, 10	-- light znear/zfar
	matfrustum(
		-tanHalfFov * znear,
		tanHalfFov * znear,
		-tanHalfFov * znear,
		tanHalfFov * znear,
		znear, zfar)	-- projMatrixIndex by default

	matident(1)
	matrot(-math.rad(90 + pitchAngle), 1, 0, 0, viewMatrixIndex)	-- initial view angle is straight down ...
	matrot(-math.rad(yawAngle), 0, 0, 1, viewMatrixIndex)

	mattrans(-x, -y, -z, viewMatrixIndex)

	poke(lightAddr + lightEnabledOffset, 1)	-- light is enabled

	memcpy(lightAddr + lightViewMatOffset, ramaddr'viewMat', 64)	-- matrix #1
	memcpy(lightAddr + lightProjMatOffset, ramaddr'projMat', 64)	-- matrix #2

	matpop(1)
	matpop(2)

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
	pokew(lightAddr + lightRegionOffset, 0)
	pokew(lightAddr + lightRegionOffset+2, 0)
	pokew(lightAddr + lightRegionOffset+4, 128)
	pokew(lightAddr + lightRegionOffset+6, 128)

	--lightAddr += lightMemSize
end
