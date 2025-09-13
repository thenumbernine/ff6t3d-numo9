Client = class()
Client.init=|:|do
	self.army = Army()
end
Client.getClientInput=|:|do
	local ent = self.army.ents[1]
	if not ent then return end

	local n9playerIndex = self.n9playerIndexes[1]
	if not n9playerIndex then return end

	local speed = 5
	ent.walking = false
	if btn('up', n9playerIndex)  then
		ent.pos.y -= speed * dt
		ent.walking = true
		ent.dir = 'up'
	end
	if btn('down', n9playerIndex) then
		ent.pos.y += speed * dt
		ent.walking = true
		ent.dir = 'down'
	end
	if btn('left', n9playerIndex)  then
		ent.pos.x -= speed * dt
		ent.walking = true
		ent.dir = 'left'
	end
	if btn('right', n9playerIndex)  then
		ent.pos.x += speed * dt
		ent.walking = true
		ent.dir = 'right'
	end

	if btnp('x', n9playerIndex) then
		self.menuOpen = not self.menuOpen
	end
end

Client.drawGUI=|:|do
	if not self.menuOpen then return end
	
	drawbrush(
		1,
		0, 0,
		20, 20,
		nil, 
		nil,
		8
	)
	-- text of dif stuff in menu here

	-- hmm what in the init menu ...
	-- stats
	-- equip
	-- items
	-- ... etc?
end
