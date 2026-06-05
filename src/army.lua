local class = require 'ext.class'
local vec3 = require 'vec.vec3'

local Army = class()

Army.init = |:,args|do
	args ??= {}
	self.ents = table()

	self.client = args.client

	if self.client then
		self.client.armies:insert(self)
		-- client always has a player, so set that here
		self.player = self.client.player
	end
	self.player = args.player or self.player
	assert.index(self, 'player', "armies need players for items and gold")

	-- TODO move this to player too
	self.affiliation = args.affiliation

	if args.ents then
		for _,ent in ipairs(args.ents) do
			self:addEnt(ent)
		end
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

Army.mergeArmy = |:,army|do
	assert.ne(army, self)
	for _,ent in ipairs(army.ents) do
		self:addEnt(ent)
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

		local Client = require 'client'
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

Army.moveToStage = |:, destStage, destStandPos| do
trace('Army.moveToStage', destStandPos)
	for _,ent in ipairs(self.ents) do
		ent.stage.ents:removeObject(ent)
		destStage.ents:insertUnique(ent)
		ent.stage = destStage
		-- might complain if it's a bad tile so...
		ent.standPos:set(destStandPos:unpack())
		ent.pos:set((destStandPos + vec3(.5, .5, 1)):unpack())
		ent:setStandPos(destStandPos:unpack())
		ent.followBuffer = table()
trace('relocated ent to stage', destStage.index, 'standPos', ent.standPos)
	end

	local client = self.client
	local view = client?.view
	local clientEnt = self.currentEnt or self.leader
	if view and clientEnt then
		view.destCenter:set(clientEnt.pos)
		view.center:set(view.destCenter)
	end

	if client
	and client.army == self
	then
		client:refreshStage(destStage)
	end
end

-- weird one but useful with Stage and Entrance
Army.turnView = |:, turnDirIndex| do
trace('turning', turnDirIndex)
	for _,ent in ipairs(self.ents) do
		ent.dirIndex += turnDirIndex
		ent.dirIndex %= 4
	end
	local view = self?.client?.view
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
		ent:getEncounterRate(rate)
	end
	return rate.value
end

return Army
