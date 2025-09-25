View=class()

View.init=|:|do
	self.zNear = 1
	self.zFar = 1000
	self.dist = 10
	self.alt = 10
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
	matfrustum(
		-ar * self.zNear,
		ar * self.zNear,
		-self.zNear,
		self.zNear,
		self.zNear,
		self.zFar
	)
	matscale(-1, 1, 1)	-- go from lhs to rhs coord system
	matlookat(
		viewX, viewY, viewZ,
		viewX + fwdx * math.sin(math.rad(self.tiltUpAngle)),
		viewY + fwdy * math.sin(math.rad(self.tiltUpAngle)),
		viewZ - math.cos(math.rad(self.tiltUpAngle)),	-- TODO pick a 60' slope to match above
		0, 0, 1
	)
	matscale(1/16, 1/16, 1/16)
end

-- used for drawing borders around battles etc
View.drawBorder=|:,b|do
	matpush()
	mattrans(0,0,1)
	rectb(
		16 * b.min.x,
		16 * b.min.y,
		16 * (b.max.x - b.min.x + 1),
		16 * (b.max.y - b.min.y + 1),
		colors.white
	)
	matpop()
end
