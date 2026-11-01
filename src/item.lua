-- item.lua is the class file, items.lua is the list
local class = require 'ext.class'
local vec3 = require 'vec.vec3'

local Item = class()
-- Item.__lt defined in items.lua ...

-- also spells[] has similar
-- returns {horz, vert} the range of the spell
Item.getTargetRange = |:, skillInst| table.union({}, self.range or {0,0})

-- also spells[] has similar
-- returns {horz, vert} - the area of the spell
Item.getTargetArea = |:, skillInst| table.union({}, self.area or {0,0})

-- also spells[] has similar
Item.getAreaGenerator = |:,skillInst|do
	local ent = skillInst!.ent
	local battle = skillInst!.battle
	return |targetPos|do
		local areainfo = self:getTargetArea(skillInst)
		return battle:calcTargetingTiles{
			start = targetPos,
			horz = areainfo[1],
			vert = areainfo[2],
		}
	end
end

Item.getTargetTiles = |:,skillInst|do
print('Item .getTargetTiles', self.name)
	local ent = skillInst!.ent
	local battle = skillInst!.battle

	local rangeinfo = self:getTargetRange(skillInst)
	local tiles = battle:calcTargetingTiles{
		start = ent.standPos,
		horz = rangeinfo[1],
		vert = rangeinfo[2],
	}
	if self.rangeExcludesCaster then
		tiles = tiles:filteri(|tile| tile ~= ent.standPos)
	end

	return tiles
end


Item.getEntTargetingInfo = |:,skillInst|do
	local rangeTiles = self:getTargetTiles(skillInst)
	local areaGenerator = self:getAreaGenerator(skillInst)
	return rangeTiles, areaGenerator, vec3(1,0,0)
end

return Item
