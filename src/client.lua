--[[
this is an abstract, superclass of conn-clients

it'll either be ConnClient for humans or something else / dummy / temp for temp/enemies

Client holds items and gold?

should Army holds items too?
should Units hold items too?
should everyone just have a 'holdsItems' behavior?
--]]
local class = require 'ext.class'

local Client = class()
Client.gold = 0

Client.init = |:, args|do
	args ??= {}

	-- player backpack for all controlled armies
	self.backpack = table()	-- .item and .count

	if args.items then self:addItems(args.items) end
	self.gold = args.gold

	-- master-list of all entities a client has
	-- so that we can have entities not in armies & not in stages
	self.ents = table()
end

Client.addItems = |:, items|do
	for _,item in ipairs(items) do
		self:addItem(item)
	end
end

Client.addItem = |:,item, count|do
	if not item then return end
	count ??= 1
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
Client.removeItem = |:,item|do
	if not item then return end
	local index, entry = self.backpack:findi(nil, |entry| entry.item == item)
	if not entry then return false end

	entry.count -= 1
	if entry.count == 0 then self.backpack:remove(index) end
	return true
end

return Client
