local Entity = require 'entity'
local matpush = require 'numo9.matstack'.push
local matpop = require 'numo9.matstack'.pop
local Lights = require 'numo9.lights'
local viewMatrixIndex = require 'numo9.matstack'.viewMatrixIndex
local projMatrixIndex = require 'numo9.matstack'.projMatrixIndex

local Light = Entity:subclass()
Light.zrange = {.01, 10}
Light.tanHalfFOV = 1 -- math.tan(math.rad(.5 * 90))	-- used for 90 degrees
Light.ambient = {.4, .3, .2}
Light.diffuse = {1,1,1}
Light.specular = {.6, .5, .4, 30}
Light.distAtten = {.7, 0, .01}	-- quadratic attenuation
Light.cosAngleRange = {-2, -1}			-- don't set equal so we don't get divide-by-zero
Light.diffuseNoise = {1, 1}
Light.numSides = 1		-- default just the one
Light.init = |:, args| do
	Light.super.init(self, args)
	self.zrange = args.zrange
	self.tanHalfFOV = args.tanHalfFOV
	self.ambient = args.ambient
	self.diffuse = args.diffuse
	self.specular = args.specular
	self.distAtten = args.distAtten
	self.cosAngleRange = args.cosAngleRange
	self.diffuseNoise = args.diffuseNoise
end
Light.draw=|:|do
	-- copied from lights.lua cuz that might be too rigid...
	-- TODO update frequency ...
	-- on same frames, leave the light on for calcs,
	--  but dont render over it

	local znear, zfar, tanHalfFOV = self.zrange[1], self.zrange[2], self.tanHalfFOV
	matpush(projMatrixIndex)	-- push proj mat
	matpush(viewMatrixIndex)	-- push view mat
	-- set up a torch point light at the client
	-- TODO lightmap block allocation system ...
	for lightIndex=0,self.numSides-1 do
		local lightAddr, lx, ly, lw, lh = Lights:new()
		if lightAddr then
			-- TODO using mat for our light math causes tri buf flushes and mat dirty bit flags ... meh?

			poke(lightAddr + Lights.lightEnabledOffset, 0xff)	-- light is enabled for depth-write and for surface-calculations
			-- subimage/viewport on the lightmap
			pokew(lightAddr + Lights.lightRegionOffset, lx)
			pokew(lightAddr + Lights.lightRegionOffset+2, ly)
			pokew(lightAddr + Lights.lightRegionOffset+4, lw)
			pokew(lightAddr + Lights.lightRegionOffset+6, lh)

			matident(projMatrixIndex)
			matfrustum(
				-tanHalfFOV * znear,
				tanHalfFOV * znear,
				-tanHalfFOV * znear,
				tanHalfFOV * znear,
				znear,
				zfar)	-- matfrustum sets projMatrixIndex by default

			matident(viewMatrixIndex)
			if self.sideTransform then
				self:sideTransform(lightIndex)
			end
			mattrans(-self.pos.x, -self.pos.y, -self.pos.z, viewMatrixIndex)

			memcpy(lightAddr + Lights.lightViewMatOffset, ramaddr'viewMat', 64)	-- matrix #1
			memcpy(lightAddr + Lights.lightProjMatOffset, ramaddr'projMat', 64)	-- matrix #2

			pokef(lightAddr + Lights.lightAmbientColorOffset, self.ambient[1])
			pokef(lightAddr + Lights.lightAmbientColorOffset+4, self.ambient[2])
			pokef(lightAddr + Lights.lightAmbientColorOffset+8, self.ambient[3])
			local ampl = math.random() * (self.diffuseNoise[2] - self.diffuseNoise[1]) + self.diffuseNoise[1]
			pokef(lightAddr + Lights.lightDiffuseColorOffset, self.diffuse[1] * ampl)
			pokef(lightAddr + Lights.lightDiffuseColorOffset+4, self.diffuse[2] * ampl)
			pokef(lightAddr + Lights.lightDiffuseColorOffset+8, self.diffuse[3] * ampl)
			pokef(lightAddr + Lights.lightSpecularColorOffset, self.specular[1])
			pokef(lightAddr + Lights.lightSpecularColorOffset+4, self.specular[2])
			pokef(lightAddr + Lights.lightSpecularColorOffset+8, self.specular[3])
			pokef(lightAddr + Lights.lightSpecularColorOffset+12, self.specular[4])
			pokef(lightAddr + Lights.lightDistAttenOffset, self.distAtten[1])
			pokef(lightAddr + Lights.lightDistAttenOffset+4, self.distAtten[2])
			pokef(lightAddr + Lights.lightDistAttenOffset+8, self.distAtten[3])
			pokef(lightAddr + Lights.lightCosAngleRangeOffset, self.cosAngleRange[1])
			pokef(lightAddr + Lights.lightCosAngleRangeOffset+4, self.cosAngleRange[2])
		end
	end
	matpop(viewMatrixIndex)	-- pop view mat
	matpop(projMatrixIndex)	-- pop proj mat
end

return Light
