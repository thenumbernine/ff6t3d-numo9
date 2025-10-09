Army = class()
Army.gold = 0
Army.init = |:,args|do
	self.items = table()
	self.ents = table()
	if args then
		self.affiliation = args.affiliation
		self.gold = args.gold
		if args.items then self:addItems(args.items) end
	end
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

Army.addArmy = |:,army|do
	assert(army ~= self)
	for _,ent in ipairs(army.ents) do
		self:addEnt(ent)
	end
	for i = #army.items,1,-1 do
		local item = army.items[i]
		self:addItem(item)
		army.items:remove(i)
	end
end
Army.beginBattle = |:,battle|do
	self.battle = battle
end
Army.endBattle = |:|do
	self.battle = nil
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




ClientArmy = Army:subclass()
ClientArmy.affiliation = 'good'
ClientArmy.init = |:,client|do
	ClientArmy.super.init(self)
	self.client = client
end
-- TODO just use ent.army.client...
ClientArmy.addEnt = |:,ent|do
	ClientArmy.super.addEnt(self, ent)
	ent.client = self.client
end
ClientArmy.removeEnt = |:,ent|do
	ClientArmy.super.removeEnt(self, ent)
	ent.client = nil
end
ClientArmy.beginBattle = |:,battle|do
	ClientArmy.super.beginBattle(self, battle)
	local client = self.client

	-- remove all previous windows
	for _,k in ipairs(table.keys(client.winstack)) do
		client.winstack[k] = nil
	end

	self.battleWin = Client.BattleWindow{client = client}
end
ClientArmy.endBattle = |:,battle|do
	ClientArmy.super.endBattle(self, battle)
	self!.battleWin:remove()
	self.battleWin = nil
end
