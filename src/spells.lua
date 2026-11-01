--[[
this was before trasnspile-caching to save on load time
now I can use lua generated tables
--]]
local class = require 'ext.class'
local unicodeToGame = require 'util'.unicodeToGame
local sleep = require 'util'.sleep
local vec3 = require 'vec.vec3'

-- hmm spells[] is only for finding the index of a spell and then finding the equivalent battleAnims ...
-- ... so ... just do the mapping beforehand, and make it a spells[] memeber?
local battleAnims = require 'battleanims'


local Spell = class()

-- ok now Spell looks like Skill
-- at least all the targeting mechanics
-- so superclass it with Skill?

-- returns {horz, vert} the range of the spell
Spell.getTargetRange = |:, skillInst| table.union({}, self.range or {0,0})

-- returns {horz, vert} - the area of the spell
Spell.getTargetArea = |:, skillInst| table.union({}, self.area or {0,0})

Spell.getTargetTiles = |:,skillInst|do
print('Spell.getTargetTiles', self.name)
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

-- also items[] has similar
Spell.getAreaGenerator = |:,skillInst|do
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

--[[
This is the main entry point for getting the range tiles, and the area tiles...and the tile color.
honestly I should do some kind of battle-script for all the getters ... so the AI can override custom stuff easier...

same as spell right now
--]]
Spell.getEntTargetingInfo = |:, skillInst|do
	local rangeTiles = self:getTargetTiles(skillInst)
	local areaGenerator = self:getAreaGenerator(skillInst)
	return rangeTiles, areaGenerator, vec3(1,0,0)
end

--[[
This is for when the spell casts.
This will do playback, sequentually, on each entity on each tile in its area.

put the animation playback function here.
TODO put it in skill also
but for now it's only hooked up to the spells.
this is called from Battle
it blocks, so put it in a fork if you want

args:
	client
	view
	ent = entity that cast the spell
	targetPos = standPos of tile it was cast on ... "tile" in Battle/Skill functions
	targetEnt = if it was entity tracking ... "target" in Battle/Skill functions (rename one?)
	tiles = positions of all tiles in the area of where it was cast on
	hitEnts = list of entities hit on those tiles
--]]
Spell.runAnim=|:, args|do
	if not self.battleAnim then return end

	for _,hitEnt in ipairs(args.hitEnts) do
		-- do spell animation
		-- TODO how to get spell battle animation
		-- TODO link spells to their anim data beforehand?
		-- TODO extract anim data to tables beforehand?
		self.battleAnim:run(args.client, hitEnt.pos:unpack())

		-- wait half a second or so between animations per ent
		sleep(.5)
	end
end

-- traceline along some fixed distance
local beamAreaGenerator = |:,skillInst|do
	local ent = skillInst!.ent
	local startPos = ent.standPos:clone()
	return |targetPos|do
		local delta = targetPos - startPos
		delta /= delta:lInfLength()	-- max arg is +-1
		local tiles = table()
		local l = 10
		for i=1,l do
			local pos = (delta * i + startPos):floor()
			if pos ~= startPos then
				tiles:insert(pos)
			end
		end
		return tiles
	end
end

local sprayAreaGenerator = |:,skillInst|do
	local ent = skillInst!.ent
	local battle = skillInst!.battle
	local startPos = ent.standPos:clone()
	return |targetPos|do
		local delta = (targetPos - startPos):unit()
		-- range cuz it's an angle spray from the caster
		-- or do area and give its area the same range, idk, either way.
		local rangeinfo = self:getTargetRange(skillInst)
		-- tempted ot make this a skill arg, 'areaAngleRange', set to filter tiles...
		return battle:calcTargetingTiles{
			start = startPos,
			horz = rangeinfo[1],
			vert = rangeinfo[2],
		}:filteri(|tile|(
			(tile - startPos):unit():dot(delta) > math.cos(math.rad(60))
		))
	end
end

--[[
TODO
draw a beam line from the caster's position to the target position
fire:
	effect #0 is red spheres, idk play those on the caster or hitEnts?
	effect #1 is beam of red noise
	effect #2 is a mask for the noise, or subtraction against background before adding red noise
bolt: effects #1 and #2 are switched
ice: same as fire
--]]
--[[
BeamSpell.runAnim=|:,args|do
	if not self.battleAnim then return end
	-- beams are gonna hit in a straight line so ...
	for _,tile in ipairs(args.tiles) do
		local x,y,z = tile:unpack()
		self.battleAnim?:runAnimEffectAtPos(0, x,y,z,args.client)
	end
end
--]]

local spells = table.mapi(require 'ff6.spells', |spell,spellIndexPlus1| do
	local spellIndex = spellIndexPlus1-1	-- the ff6 game spell #
	setmetatable(spell, Spell)

	-- insert default range based on targeting while we're here
	for k,v in pairs(require 'dbgen'.buildRangeFromTargetingFlags(spell.targeting)) do
		spell[k] = v
	end

	spell.displayName = spell.name
	for from,to in pairs(unicodeToGame) do
		spell.displayName = spell.displayName:gsub(from, string.char(to))
	end

	-- battleAnims[] is 0-based...
	spell.battleAnim = battleAnims[spellIndex]

	-- magitek actions:
	-- (tempting to just port all spells to actions by hand....)
	if spell.name == 'Fire Beam'	-- 131
	or spell.name == 'Bolt Beam'	-- 132
	or spell.name == 'Ice Beam'		-- 133
	then
		spell.range = {3,3}
		spell.rangeExcludesCaster = true
		spell.getAreaGenerator = beamAreaGenerator
	elseif spellIndex == 134					-- 'Bio Blast' for Magitek (not 'Bio Blast' for Tools)
	or spellIndex == 136						-- Confuser
	then
		spell.rangeExcludesCaster = true
		spell.getAreaGenerator = sprayAreaGenerator
	elseif spell.name == 'Heal Force' then
		spell.range = {1, 3}
		spell.area = {0, 0}
	elseif spell.name == 'TekMissile' then
		spell.area = {1, 1}
		spell.enemiesOnly = false	-- this was 'true' from its targeting set in dbgen, disable so you can do splash damage to yourself.
	end

	return spell
end):setmetatable(nil)

local applyNamedFields = require 'util'.applyNamedFields
applyNamedFields(spells)

-- define here for scope's sake
local getSpell = |index| do
	if index == 0xff then return end
	return spells![index+1]
end
require 'dbgen'.getSpell = getSpell

return spells
