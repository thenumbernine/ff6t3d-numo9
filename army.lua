Army = class()
Army.gold = 0
Army.init = |:,args|do
	args ??= {}
	self.items = table()
	self.ents = table()

	self.client = args.client
	
	--local _ = self.client?.armies:insert(self)
	if self.client then
		self.client.armies:insert(self)
	end
	
	self.affiliation = args.affiliation
	self.gold = args.gold
	if args.items then self:addItems(args.items) end
end

Army.addEnt = |:,ent|do
	if ent.army then
		ent.army:removeEnt(ent)
	end
	for _,field in ipairs(ent.equipFields) do
		if ent[field] then
			self:addItem(ent[field])
		end
	end
	ent.army = self
	self.ents:insert(ent)
	if not self.leader then
		self.leader = ent
	end
end

-- removes ent from the army ents list
-- doesn't give the items back.  you have to yourself.
Army.removeEnt = |:,ent|do
	assert(self.ents:find(ent))
	self.ents:removeObject(ent)
	if ent == self.leader then
		self.leader = self.ents[1]
		if not self.leader then
			-- TODO should I delete here? 
			-- nah cuz army might have items that the client wants
		
			-- should all armies have player? human conn vs ai conn?
		end
	end
end

Army.deleteAll = |:|do
	assert(not self.battle, "i don't have deleting armies mid-battle done yet")
	for i = #self.ents,1,-1 do
		self.ents[i]:delete()
	end
end
Army.addItems = |:, items|do
	for _,item in ipairs(items) do
		self:addItem(item)
	end
end
Army.addItem = |:,item|do
	self.items:insert(item)
end

-- removes only one from .items
-- returns:
--	whether there was something to be removed
Army.removeItem = |:,item|do
	for i=#self.items,1,-1 do
		if self.items[i] == item then
			self.items:remove(i)
			return true
		end
	end
	return false
end

--[[
TODO rename to 'mergeArmy' or something
--]]
Army.addArmy = |:,army|do
	assert.ne(army, self)
	for _,ent in ipairs(army.ents) do
		self:addEnt(ent)
	end
	for i = #army.items,1,-1 do
		local item = army.items[i]
		self:addItem(item)
		army.items:remove(i)
	end

	-- last remove the other army from any clients it might have
	local otherClient = army.client
	if otherClient then
		if not otherClient.armies:removeObject(army) then
			trace'!!! DANGER, added an army, it had a client, tried to remove it from its clients list, it wasnt in its clients list ...'
		end
	end
end
Army.beginBattle = |:,battle|do
	self.battle = battle

	local client = self.client
	if client then
		-- remove all previous windows
		for _,k in ipairs(table.keys(client.winstack)) do
			client.winstack[k] = nil
		end

		self.battleWin = Client.BattleWindow{client = client}
	end
end
Army.endBattle = |:|do
	self.battle = nil

	local client = self.client
	if client then
		self!.battleWin:close()
		self.battleWin = nil
	end
end
Army.hasLost = |:|do
	for _,ent in ipairs(self.ents) do
		if not ent:countsTowardsLose() then
			return false
		end
	end
	return true
end

Army.isFriends = |:, otherArmy| do
	-- no affiliation == everyone is your enemy ... right?
	if not self.affiliation then return false end
	if self.affiliation ~= otherArmy?.affiliation then return false end
	return true
end
