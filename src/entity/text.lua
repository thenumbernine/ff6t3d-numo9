local vec3 = require 'vec.vec3'
local matpush = require 'numo9.matstack'.push
local matpop = require 'numo9.matstack'.pop
local drawTextWithBorder = require 'util'.drawTextWithBorder
local Entity = require 'entity'

local Text = Entity:subclass()
-- TODO font border ... >1bpp then ...
Text.canBattle = false
Text.width = 0
Text.init = |:, args| do
	-- call super or nah, too bloated?
	self.stage = args!.stage
	self.stage.ents:insert(self)
	self.text = tostring(args.text)
	self.pos = args.pos + vec3(0, 0, 1)
	self.color = args.color
	self.borderColor = args.borderColor
	self.startTime = time()
end
Text.update = |:|do
	self.pos.z += .03
	if time() > self.startTime + 1 then
		self:delete()
	end
end
Text.draw = |:, client|do
	local view = client.view

	local x,y,z = self.pos:unpack()

	matpush()
	mattrans(x, y, z)
	matscale(view.spriteZoomScale, view.spriteZoomScale, view.spriteZoomScale)

	-- align to camera
	matrot(math.rad(view.angle + 90), 0, 0, 1)
	matrot(-math.rad(view.tiltUpAngle), 1, 0, 0)
	-- move towards camera  abit
	matscale(-1/16, 1/16, 1/16)	-- why -x?
	mattrans(-self.width * .5, -4, 4)

	self.width = drawTextWithBorder(self.text, self.color, self.borderColor)

	matpop()
end

return Text
