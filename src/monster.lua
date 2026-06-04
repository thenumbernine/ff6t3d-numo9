local vec2 = require 'vec.vec2'
local BattleEnt = require 'battleent'


local Monster = BattleEnt:subclass()

Monster.wanderIdle = true

Monster.spriteScale = vec2(.75, .75)

Monster.init=|:,...|do
--[[
	local smallest
	for _,speciesType in ipairs(BattleEnt.speciesType) do
		local v = -math.log(speciesType.weight)
		smallest = math.min(smallest or v, v)
	end
	local weight = 0
	for _,speciesType in ipairs(BattleEnt.speciesType) do
		weight = weight + (-math.log(speciesType.weight) - smallest)
	end
	weight = math.random() * weight
	for _,speciesType in ipairs(BattleEnt.speciesType) do
		weight = weight - (-math.log(speciesType.weight) - smallest)
		if weight < 0 then
			self.speciesType = speciesType
			break
		end
	end
	self.name = self.speciesType.name
--]]
	Monster.super.init(self, ...)
	self.army.player.gold += (math.random(11) - 1) * 10
end

return Monster
