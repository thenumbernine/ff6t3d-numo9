View=class()

View.init=|:|do
	self.zNear = 1
	self.zFar = 1000
	self.dist = 5
	self.alt = 7
	-- don't use 45 because its perfectly aligned with our 1:1 slopes....
	self.tiltUpAngle = 50
	self.angle = 90
	self.destAngle = self.angle
	self.center = vec3()
	self.destCenter = vec3()
end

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

	self.fwdx = math.cos(math.rad(self.angle))
	self.fwdy = math.sin(math.rad(self.angle))
	local viewX = self.center.x - self.dist * self.fwdx
	local viewY = self.center.y - self.dist * self.fwdy
	local viewZ = self.center.z + self.alt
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
