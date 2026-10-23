--[[
ClientAbs = abstract-client

ClientAbs will be either ClientPlayer for humans or AIPlayer for enemies

ClientAbs holds items?

should Army holds items too?
should Units hold items too?
should everyone just have a 'holdsItems' behavior?
--]]
local class = require 'ext.class'
local equipFields = require 'util'.equipFields

local ClientAbs = class()
ClientAbs.gold = 0

ClientAbs.init = |:, args|do
	args = args or {}

	-- .ents is all ents, some outside of armies now
	self.ents = table()

	-- .army is your current army
	-- .armies[] is all your armies
	self.armies = table()

	-- client backpack for all controlled armies
	self.backpack = table()	-- .item and .count

	if args.items then self:addItems(args.items) end
	self.gold = args.gold
end

ClientAbs.addEnt = |:,ent|do
	if ent.client == self then return end

	if ent.client then
		ent.client:removeEnt(ent)
	end

	ent.client = self

	self.ents:insert(ent)
end

-- removes ent from the .ents list
ClientAbs.removeEnt = |:,ent|do
--assert(self.ents:findi(ent))
	self.ents:removeObject(ent)
	ent.client = nil
end

ClientAbs.addItems = |:, items|do
	for _,item in ipairs(items) do
		self:addItem(item)
	end
end

ClientAbs.addItem = |:,item, count|do
	if not item then return end
	count = count or 1
	if count <= 0 then return end
	local _, entry = self.backpack:findi(nil, |entry| entry.item == item)
	if entry then
		entry.count += count	-- rollover for save?  or nah let the caller decide
	else
		self.backpack:insert{item=item, count=count}
	end
end

-- removes only one from .backpack
-- returns:
--	whether there was something to be removed
ClientAbs.removeItem = |:,item|do
	if not item then return end
	local index, entry = self.backpack:findi(nil, |entry| entry.item == item)
	if not entry then return false end

	entry.count -= 1
	if entry.count == 0 then self.backpack:remove(index) end
	return true
end

-- returns count of item in backpack and in all ent's equipments
ClientAbs.countItem = |:,item|do
	if not item then return 0, 0, 0 end
	local backpackCount = select(2, self.backpack:findi(nil, |entry| entry.item == item))?.count or 0
	local equippedCount = 0
	for _,ent in ipairs(self.ents) do
		for _,equipField in ipairs(equipFields) do
			if ent[equipField] == item then equippedCount += 1 end
		end
	end
	return backpackCount + equippedCount,
		-- me not knowing where ot use this function or what to do with it so i'm cramming all use-cases into one
		backpackCount,
		equippedCount
end

ClientAbs.getItemCountStr = |:,item|do
	local _, backpackCount, equippedCount = self:countItem(item)
	return equippedCount == 0 and tostring(backpackCount) or backpackCount..'/'.. equippedCount
end

return ClientAbs
