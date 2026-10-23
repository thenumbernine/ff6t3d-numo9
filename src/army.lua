local class = require 'ext.class'
local vec3 = require 'vec.vec3'

local Army = class()

Army.init = |:,args|do
	args = args or {}

	-- list of ents in this army
	-- I will allow padding with 'false' for empty spaces i.e. FF6 party char==255
	self.ents = table()

	-- ok winstack is for clients, but I'm going to make it per-client per-army,
	-- so this will only exist in armies that are used by clients.
	self.winstack = table()

	-- army.hidden means that cycling parties doesn't stop on it
	-- (it doesn't hide the ents, you gotta .hidden or move them to a hidden stage yourself)
	self.hidden = args.hidden

	-- if we don't allow splitting parties
	self.noSplitting = args.noSplitting

	self.client = args.client or self.client
	if self.client then
		self.client.armies:insert(self)
	end
	assert.index(self, 'client', "armies need .client for items and gold")

	-- TODO move this to client too
	-- "alignment" ? or is that mean something from its D&D term?
	self.affiliation = args.affiliation

	if args.ents then
		for _,ent in ipairs(args.ents) do
			if ent == false then
				table.insert(self.ents, ent)	-- allow padding
			else
				self:addEnt(ent)
			end
		end
	end
end

Army.addEnt = |:,ent|do
assert.index(self, 'client')
	if ent.army == self then return end

	-- ... or should I just assert ent.client == army.client?
	self.client:addEnt(ent)

	if ent.army then
		ent.army:removeEnt(ent)
	end
	--[[ wait, not needed, right? this doubles up items...
	for _,field in ipairs(ent.equipFields) do
		if ent[field] then
			self.client:addItem(ent[field])
		end
	end
	--]]

	ent.army = self

	-- overwrite padding or insert last
	for i=1,#self.ents+1 do
		if not self.ents[i] then
			self.ents[i] = ent
			break
		end
		assert.le(i, #self.ents)	-- error if we didnt find a spot
	end

	self.leader = self:getLeader()
end

-- removes ent from the .ents list
-- doesn't give the items back.  you have to yourself.
Army.removeEnt = |:,ent|do
--assert(self.ents:findi(ent))

	-- remove, which invalidates order
	-- (I could replace with padding...)
	self.ents:removeObject(ent)

	if ent == self.leader then
		self.leader = self:getLeader()
		if not self.leader then
			-- TODO should I delete here?
			-- nah cuz army might have items that the client wants

			-- should all armies have client? human conn vs ai conn?
		end
	end
	ent.army = nil
end

Army.deleteAll = |:|do
	assert(not self.battle, "i don't have deleting armies mid-battle done yet")
	for i = #self.ents,1,-1 do
		local ent = self.ents[i]
		if ent then
			ent:delete()
		end
	end
end

Army.getLeader = |:|do
	for _,e in ipairs(self.ents) do
		if e then return e end
	end
end

Army.mergeArmy = |:,army|do
	assert.ne(army, self)
	for _,ent in ipairs(army.ents) do
		if ent then
			self:addEnt(ent)
		end
	end

	-- last remove the other army from any clients it might have
	local otherClient = army.client
	if otherClient then
		if not otherClient.armies:removeObject(army) then
			trace'!!! DANGER, added an army, it had a client, tried to remove it from its clients list, it wasnt in its clients list ...'
		end
	end
end

Army.closeAllWindows = |:|do
	-- remove all previous windows
	for _,k in ipairs(table.keys(self!.winstack)) do
		self.winstack[k] = nil
	end
end

Army.beginBattle = |:,battle|do
	assert(not self.battle, "army in one battle, can't join another")
	self.battle = battle

	self.pushWinStack = self!.winstack
	self.winstack = table()

	local client = self.client
	local Client = require 'client'
	if Client:isa(client) then
		local BattleWindow = require 'window.battle'
		self.battleWin = BattleWindow{client = client}
	end
end
Army.endBattle = |:|do
	self.battle = nil

	self.currentEnt = nil

	local client = self.client
	local Client = require 'client'
	if Client:isa(client) then
		self.battleWin?:close()
		self.battleWin = nil
	end

	self.winstack = self!.pushWinStack
	self.pushWinStack = nil
end
Army.hasLost = |:|do
	for _,ent in ipairs(self.ents) do
		if ent and not ent:countsTowardsLose() then
			return false
		end
	end
	return true
end

Army.getAffiliation = |:|
	self.affiliation
	or (self.client and self.client.affiliation)

Army.isFriends = |:, otherArmy| do
	if otherArmy == self then return true end
	-- no affiliation == everyone is your enemy ... ?
	if not self.affiliation then return false end
	if not otherArmy then return false end
	return self:getAffiliation() == otherArmy:getAffiliation()
end

Army.moveToStage = |:, destStage, destStandPos| do
--trace('Army.moveToStage', destStandPos)
	for _,ent in ipairs(self.ents) do
		if ent then
			ent:moveToStage(destStage, destStandPos)
		end
	end

	local client = self.client
	local view = client and client.view
	local clientEnt = self.currentEnt or self.leader
	if view and clientEnt then
		view.destCenter:set(clientEnt.pos)
		view.center:set(view.destCenter)
	end

	local Client = require 'client'
	if Client:isa(client)
	and client.army == self
	then
		client:refreshStage(destStage)
	end
end

-- weird one but useful with Stage and Entrance
Army.turnView = |:, turnDirIndex| do
trace('turning', turnDirIndex)
	for _,ent in ipairs(self.ents) do
		if ent then
			ent.dirIndex += turnDirIndex
			ent.dirIndex %= 4
		end
	end
	local view = self.client and self.client.view
	if view then
		view.angle += 90 * turnDirIndex
		view.angle %= 360
		view.destAngle += 90 * turnDirIndex
		view.destAngle %= 360
	end
end

-- modifier function like I am doing for stats in BattleEnt....
Army.getEncounterRate = |:|do
	local rate = {value=1}
	for _,ent in ipairs(self.ents) do
		if ent then
			ent:getEncounterRate(rate)
		end
	end
	return rate.value
end

return Army
