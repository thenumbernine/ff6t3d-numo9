--[[
Player will be either ClientPlayer for humans or AIPlayer for enemies

Player holds items?

Army holds items too?

Units hold items too?
--]]

Player = class()
Player.gold = 0

Player.init = |:, args|do
	args ??= {}

	-- player backpack for all controlled armies
	self.items = table()
	self.client = args.client

	if args.items then self:addItems(args.items) end
	self.gold = args.gold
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


