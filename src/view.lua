local class = require 'ext.class'
local vec3 = require 'vec.vec3'
local getScreenSize = require 'numo9.screen'.getScreenSize


local View=class()

View.init=|:|do
	self.zNear = 1
	self.zFar = 1000

	--self.dist = 5
	--self.alt = 7
	self.zoomed = false
	self.zoomParam = 1	-- from 0=zoomed to 1=unzoomed

	-- don't use 45 because its perfectly aligned with our 1:1 slopes....
	-- tiltUpAngle = 0 <-> looking straight down
	-- tiltUpAngle = 90 <-> looking along the horizon
	self.tiltUpAngle = 50

	self.angle = 90		-- yaw angle

	self.destAngle = self.angle
	self.center = vec3()
	self.destCenter = vec3()
end

-- how far behind the fwd-dir the cam should be
View.distBase = 5

-- how far up in the air the cam should be
View.altBase = 7

View.setup=|:|do
	local deltaAngle = self.destAngle - self.angle
	if math.abs(deltaAngle) > 1 then
		self.angle += .1 * deltaAngle
	else
		self.destAngle %= 360
		self.angle = self.destAngle
	end

	self.center.x += .5 * (self.destCenter.x - self.center.x)
	self.center.y += .5 * (self.destCenter.y - self.center.y)
	self.center.z += .5 * (self.destCenter.z - self.center.z)

	local screenWidth, screenHeight = getScreenSize()
	local ar = screenWidth / screenHeight

	-- do convergence here, means you should call setup() reguarly, i.e. once per frame
	self.zoomParam += ((self.zoomed and 0 or 1) - self.zoomParam) * .1
	self.spriteZoomScale = math.mix(1/2, 1, self.zoomParam)
	local dist = math.mix(1/2 * self.distBase, self.distBase, self.zoomParam)
	local alt = math.mix(1/2 * self.altBase, self.altBase, self.zoomParam)

	self.fwdx = math.cos(math.rad(self.angle))
	self.fwdy = math.sin(math.rad(self.angle))
	local viewX = self.center.x - dist * self.fwdx
	local viewY = self.center.y - dist * self.fwdy
	local viewZ = self.center.z + alt
	matident()
	matident(1)
	matident(2)
	-- proj transform
	matfrustum(
		-ar * self.zNear,
		ar * self.zNear,
		-self.zNear,
		self.zNear,
		self.zNear,
		self.zFar
	)

	-- view transform
	-- TODO why isn't this inverse of the billboard functions? are they right?
	-- TODO why -90 / +90?
	matrot(-math.rad(self.tiltUpAngle), 1, 0, 0, 1)
	matrot(-math.rad(self.angle - 90), 0, 0, 1, 1)

	--TODO convert this into mat on view
	mattrans(-viewX, -viewY, -viewZ, 1)
end

return View
