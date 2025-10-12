View=class()

View.init=|:|do
	self.zNear = 1
	self.zFar = 1000
	self.dist = 5
	self.alt = 7
	self.tiltUpAngle = 45
	self.angle = 90
	self.destAngle = self.angle
	self.center = vec3()
end

View.setup=|:|do
	local deltaAngle = self.destAngle - self.angle
	if math.abs(deltaAngle) > 1 then
		self.angle += deltaAngle * .1
	else
		self.destAngle %= 360
		self.angle = self.destAngle
	end

	local screenWidth, screenHeight = getScreenSize()
	local ar = screenWidth / screenHeight

	local fwdx = math.cos(math.rad(self.angle))
	local fwdy = math.sin(math.rad(self.angle))
	local viewX = self.center.x - self.dist * fwdx
	local viewY = self.center.y - self.dist * fwdy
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
	matlookat(
		0, 0, 0,
		fwdx * math.sin(math.rad(self.tiltUpAngle)),
		fwdy * math.sin(math.rad(self.tiltUpAngle)),
		-math.cos(math.rad(self.tiltUpAngle)),	-- TODO pick a 60' slope to match above
		0, 0, 1
	)
	--TODO convert this into mat on view
	mattrans(-viewX, -viewY, -viewZ, 1)
end

-- used for drawing borders around battles etc
View.drawBorder=|:,b|do
	poke(ramaddr'useHardwareLighting', 0)

	matpush()
	for i=0,stage.size.z do
		mattrans(0,0,1)
		rectb(
			b.min.x,
			b.min.y,
			b.max.x - b.min.x + 1,
			b.max.y - b.min.y + 1,
			colors.white
		)
	end
	matpop()

	poke(ramaddr'useHardwareLighting', useHardwareLighting)
end
