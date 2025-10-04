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
Army.removeEnt = |:,ent|do
	assert(self.ents:find(ent))
	self.ents:removeObject(ent)
	for _,field in ipairs(ent.equipFields) do
		local item = ent[field]
		if item then self:removeItem(item) end
	end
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
Army.removeItem = |:,item|do
	for _,ent in ipairs(self.ents) do
		for _,field in ipairs(ent.equipFields) do
			if ent[field] == item then
				ent[field] = nil
			end
		end
	end
	self.items:removeObject(item)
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


ClientArmy = Army:subclass()
ClientArmy.init = |:,client|do
	ClientArmy.super.init(self)
	self.client = client
end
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
	self.client:removeToState(|state| Client.MainCmdState:isa(state))
	self.client:pushState(BattleCmdState{client = self.client})
end
ClientArmy.endBattle = |:,battle|do
	ClientArmy.super.endBattle(self, battle)
	assert.is(self.client:getState(), BattleCmdState, "expected client cmdstate to be BattleCmdState")
	self.client:popState()
end
