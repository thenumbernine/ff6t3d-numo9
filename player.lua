Player = class()
Player.init=|:|do
	self.army = Army()
end
Player.getClientInput=|:|do
	local unit = self.army.units[1]
	if not unit then return end
	unit:getClientInput()

	if btnp'x' then
		self.menuOpen = not self.menuOpen
	end
end

Player.drawGUI=|:|do
	if not self.menuOpen then return end
	
	matident()
	cls(nil, true)
end
