View=class()
View.init=|:|do
	self.zNear = 1
	self.zFar = 1000
	self.dist = 10
	self.alt = 10
	self.tiltUpAngle = 45
	self.angle = -90
	self.center = vec3()
end
View.setup=|:|do
	local fwdx = math.cos(math.rad(self.angle))
	local fwdy = math.sin(math.rad(self.angle))
	local viewX = self.center.x - self.dist * fwdx
	local viewY = self.center.y- self.dist * fwdy
	local viewZ = self.center.z + self.alt
	matfrustum(
		-self.zNear,
		self.zNear,
		-self.zNear,
		self.zNear,
		self.zNear,
		self.zFar
	)
	matlookat(
		viewX, viewY, viewZ,
		viewX + fwdx * math.sin(math.rad(self.tiltUpAngle)),
		viewY + fwdy * math.sin(math.rad(self.tiltUpAngle)),
		viewZ - math.cos(math.rad(self.tiltUpAngle)),	-- TODO pick a 60' slope to match above
		0, 0, 1
	)
	matscale(1/16, 1/16, 1/16)
end
view = View()
