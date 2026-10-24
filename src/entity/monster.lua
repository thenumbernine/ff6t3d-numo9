local vec2 = require 'vec.vec2'
local BattleEnt = require 'entity.battle'
local sheetBlobIndexForName = require 'blobs'!.sheetBlobIndexForName
local paletteBlobIndexForName = require 'blobs'!.paletteBlobIndexForName

local Monster = BattleEnt:subclass()

Monster.wanderIdle = true

Monster.spriteScale = vec2(.75, .75)

Monster.init=|:, args, ...|do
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
	Monster.super.init(self, args, ...)

	-- for vanilla game battle scripts that reference monsters by their formation place
	self.formationPlace = args?.formationPlace
	print('!!! creating monster', self.name, 'formationPlace', self.formationPlace)

	self.battleAIAct = args?.battleAIAct
	self.battleAIReact = args?.battleAIReact

	self.defaultSpriteIndex = self.spriteIndex	-- save from MonsterStats for toggle upon dead...
	self.defaultPaletteOffset = self.paletteOffset

	-- hmm how to do this ...
	self.commonSteal = args.commonSteal
	self.rareSteal = args.rareSteal
	self.commonReceive = args.commonReceive
	self.rareReceive = args.rareReceive
	self.gold = args.gold

	self.sketches = args.sketches
	self.rages = args.rages
end

Monster.setDead = |:,dead, ...|do
	Monster.super.setDead(self, dead, ...)

	if dead then
		-- tombstone
		self.anim = nil
		self.spriteIndex = nil
		self.voxelIndex = 0x040068c2
		self.sheetIndex = sheetBlobIndexForName!.generic	-- usu this is the 10th bit of spriteIndex, but spriteIndex is also my sprite-indicator, and I want to use the voxelmap pathway....
		self.palette = paletteBlobIndexForName!.generic
		self.paletteOffset = 0
		self.billboardPitch = false
		self.billboardYaw = false
	else
		self.spriteIndex = self.defaultSpriteIndex
		self.paletteOffset = self.defaultPaletteOffset
		self.voxelIndex = nil
		self.billboardPitch = nil
		self.billboardYaw = nil
	end
end

Monster.beginBattle = |:, battle| do
	Monster.super.beginBattle(self, battle)
	-- reset our monsterTimer used in ff6/monster-battle-script.lua
	self.monsterTimer = time()
end

return Monster
