-- item.lua is the class file, items.lua is the list
local class = require 'ext.class'

local Item = class()
-- Item.__lt defined in items.lua ...

-- also spells[] has similar
-- returns {horz, vert} the range of the spell
Item.getTargetRange = |:, args| table.union({}, self.range or {0,0})

-- also spells[] has similar
-- returns {horz, vert} - the area of the spell
Item.getTargetArea = |:, args| table.union({}, self.area or {0,0})

-- also spells[] has similar
Item.getAreaGenerator = |:,args|do
	local ent = args!.ent
	local battle = args!.battle
	return |targetPos|do
		local areainfo = self:getTargetArea(args)
		return battle:calcTargetingTiles{
			start = targetPos,
			horz = areainfo[1],
			vert = areainfo[2],
		}
	end
end

Item.getEntTargetingInfo = |:,args|do
	local rangeTiles = self:getTargetTiles(args)
	local areaGenerator = self:getAreaGenerator(args)
	return rangeTiles, areaGenerator, vec3(1,0,0)
end

return Item
