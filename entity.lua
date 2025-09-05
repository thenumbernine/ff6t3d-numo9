--#include ext/class.lua

ents = table()
local Entity = class()
Entity.init=|:,args|do
	self.walking = false
	self.dir = 'down'
	self.pos = vec3(16, 16, 0)
	ents:insert(self)
end
Entity.getClientInput=|:|do
	local speed = 5
	local dt = 1/60
	self.walking = false
	if btn'up' then
		self.pos.y -= speed * dt
		self.walking = true
		self.dir = 'up'
	end
	if btn'down' then
		self.pos.y += speed * dt
		self.walking = true
		self.dir = 'down'
	end
	if btn'left' then
		self.pos.x -= speed * dt
		self.walking = true
		self.dir = 'left'
	end
	if btn'right' then
		self.pos.x += speed * dt
		self.walking = true
		self.dir = 'right'
	end
end
Entity.update=|:|do end
Entity.draw=|:|do
	local spriteIndex
	local flip = false
	if self.dir == 'up' then
		if self.walking then
			spriteIndex = getFrame(seqs.walku, time() * 8)
		else
			spriteIndex = frames.standu
		end
	elseif self.dir == 'down' then
		if self.walking then
			spriteIndex = getFrame(seqs.walkd, time() * 8)
		else
			spriteIndex = frames.standd
		end
	elseif self.dir == 'left' then
		if self.walking then
			spriteIndex = getFrame(seqs.walkl, time() * 8)
		else
			spriteIndex = frames.standl
		end
	elseif self.dir == 'right' then
		flip = true
		if self.walking then
			spriteIndex = getFrame(seqs.walkl, time() * 8)
		else
			spriteIndex = frames.standl
		end
	end

	matpush()
	mattrans(self.pos.x * 16, self.pos.y * 16, self.pos.z * 16)
	matrot(math.rad(view.angle + 90), 0, 0, 1)
	matrot(math.rad(-60), 1, 0, 0)

	if flip then
		spr(spriteIndex, 8, -24, 2, 3, nil, nil, nil, nil, -1, 1)
	else
		spr(spriteIndex, -8, -24, 2, 3)
	end

	matpop()
end

