-- skill.lua is the class, while skills.lua is the list
local class = require 'ext.class'
local vec3 = require 'vec.vec3'
local Window = require 'window'


local buildChooseListEntries = |skill, ent, job| do
	local entries = table()
	if job then
		for _,subskill in ipairs(skill.subskills) do
			if ent.skillsUnlocked[skill.name..'/'..subskill.name] then
				local canUse = true
				if skill.canUseSubSkill then
					canUse = skill:canUseSubSkill(subskill, ent)
				end
				entries:insert{
					text = subskill.name,
					subskill = subskill,
					canUse = canUse,
				}
			end
		end
	end
	return entries
end


--[[
skill:
	name = skill name,
	type = 'passive' | 'active', <- just says whether it equpis in skillCommand vs otherwise
	job = the name of the job this skill is associated with.  required for subskills.  used to select which job skills table to refer to off of each ent.

	subskills (optional) = table{
		{
			name = subskill name,
			jp = subskill jp,
			etc...
		},
		...
	},

	canUseSubSkill(self, subskill) returns true|false whether the subskill can be used (optional, dependant on subskills),

	onClick = what to do when the client clicks on this skill.
		typically calculates targetting info and passes it to the server

	getAreaGenerator(args) = called externally by client for getting highlightable tiles

	performSkill = what to do when the server performs the skill on a specific tile.
--]]
local Skill = class()

Skill.__tostring = |:| '[Skill:'..tostring(self.name)..']'
Skill.__concat = string.concat
Skill.getName = |:, args| self.name

--[[
 clientside callback from battleactionwindow's BattleSkillWindow:handleClick (clicking on the skill)
 default tells the battle to perform the skill with matching name,
 or for subskills to popup a list of learned subskills for the user to choose.

 this in turn calls (client) BattleSkillWindow:doSkill
  which in turn calls (client) BattleClient:clientBattleCurrentUnitCalcSkillRangeTiles
  which in turn calls (server) Battle:currentUnitCalcSkillRangeTiles
  which in turn calls (server) Skill:getEntTargettingInfo
  which in turn calls Skill:getTargetTiles, Skill:getAreaGenerator, Skill:getTargetColor

	which, deferred, calls Skill.performSkill
TODO rename this to 'onClientUse' or something like that?

args:
	client = client object
	ent = acting ent
	battle = the client battle object
	actionWin = the window with the list of skills that is opening this window
	cancel = on-cancel callback
	doSkill(args) = client battle doSkill callback.
		args = {skill = skill, cancel() = on cancel}
		currently forwards to BattleSkillWindow:doSkill
--]]
Skill.onClick = |:, args| do
	local client = args!.client
	local battle = args!.battle
	local ent = args!.ent
	args.skill = self

	if self.subskills then
		local entries = buildChooseListEntries(self, ent, self!.job)
		local chooseWin
		chooseWin = Window{
			client = client,
			lines = table{
				{
					text = self.name..':',
					cantSelect = true,
				}
			}:append(
				entries:mapi(|entry, entryIndex| {
					text = entry.text,
					disabled = || not entry.canUse,
					onSelect = ||do
						local entry = entries[entryIndex]

						-- we can assert this if disabled blocks it
						if not entry.canUse then return end

						local subargs = table(args):setmetatable(nil)
						local cancel = subargs.cancel
						subargs.cancel = |...| do
							chooseWin:close()
							cancel?()
						end
						subargs.subskill = entry.subskill
						subargs:doSkill()
						chooseWin:close()
					end,
				})
			),
			cancel = ||do
				args?.cancel?()
				chooseWin:close()
			end,
		}
	else
		args:doSkill()
	end
end

--[[
args:
	ent
	battle
--]]
Skill.getEntTargettingInfo = |:, args|do
	local rangeTiles = self:getTargetTiles(args)
	local areaGenerator = self:getAreaGenerator(args)
	local color = self:getTargetColor(args)

-- [[ debug validate
assert.type(rangeTiles, 'table')
local numTiles = #rangeTiles
for k,v in pairs(rangeTiles) do
	assert.type(k, 'number')
	assert.le(k, numTiles)
	assert.is(v, vec3, "tile entry is not vec3!")
end
if color ~= nil then
	assert.is(color, vec3)
end
--]]

	return rangeTiles, areaGenerator, color
end

--[[
calculated tiles that the user can select / a function that returns the range of the spell
returns the tiles that the user can target. refers to getTargetRange
returns a table of vec3 {x,y,z}'s

args:
	battle = battle client/server
	ent = ent
	skill = self
	subskill = (optional) subskill
--]]
Skill.getTargetTiles = |:, args| do
trace('Skill.getTargetTiles', args.skill?.name, args.subskill?.name)
	local ent = args!.ent
	local battle = args!.battle

	local range = self:getTargetRange(args)
	local tiles = battle:calcTargettingTiles{
		start = ent.standPos,
		horz = range[1],
		vert = range[2],
	}
	if self.rangeCasterImmune then
		tiles = tiles:filteri(|tile| tile ~= ent.standPos)
	end

assert.type(tiles, 'table')
local numTiles = #tiles
for k,v in pairs(tiles) do
	assert.type(k, 'number')
	assert.le(k, numTiles)
	assert.is(v, vec3, "tile entry is not vec3")
end

	return tiles
end

-- returns {horz, vert} the range of the spell
Skill.getTargetRange = |:, args| table(self.range or {0,0})

--[[
returns {horz, vert} - the area of the spell
--]]
Skill.getAreaInfo = |:, args| self.area or {0,0}

--[[
assumes args.battle is the battleclient or battleserver ... so long as it has :calcTargettingTiles available

args:
	battle = battle client/server
	ent = ent

self:
	areaCasterImmune (optional) = remove the tile that the acting ent is on
	areaEnemiesOnly (optional) = only target tiles that have enemies on them
	areaAlliesOnly (optional) = only target tiles that have allies on them

returns a function that accepts a center {x,y,z} and returns a table of {x,y,z}'s
calls Skill:getAreaInfo
--]]
Skill.getAreaGenerator = |:, args| do
	local battle = args!.battle
	local ent = args!.ent

	return |pos| do
		local areainfo = self:getAreaInfo(args)
		local tiles = battle:calcTargettingTiles{
			start = pos,
			horz = areainfo[1],
			vert = areainfo[2],
		}
		if self.areaCasterImmune then
			tiles = tiles:filteri(|tile| tile ~= ent.standPos)
		end
		if self.areaEnemiesOnly then
			tiles = tiles:filteri(|tile|
				battle:entsAtStandPos(tile)
				:find(nil, |ent2| ent2.army ~= ent.army)
			)
		end
		if self.areaAlliesOnly then
			tiles = tiles:filteri(|tile|
				battle:entsAtStandPos(tile)
				:find(nil, |ent2| ent2.army == ent.army)
			)
		end
		return tiles
	end
end

--[[
args:
	battle = battle client/server
	ent = ent

returns {r,g,b} the color of the highlight tiles
--]]
Skill.getTargetColor = |:, args| do
	return vec3(1,0,0)
end

--[[
performSkill(self, args)
	performs the skill
	by default this performs the subskill if provided
	otherwise this calls actOnTile for each of the targetting tiles.
	calls 'prePerformSkill' before running through the tiles.

args:
	ent			-- ent performing the skill
	subskill	-- (optional) the subskill of the skill that the ent is performing
	tile		-- tile position at the center of the area effect
--]]
Skill.performSkill = |:, args| do
	if self.subskills then
		return args.subskill:performSkill(args)
	end

	--[[
	this makes use of:
	Skill.mp
	Skill.chargeSkill
	Skill.chargeSkillTime
	--]]

	args = table(args)
	local skill = ||do
		-- bail if we can't pay for the MP
		if not self:actSubtractMP(args) then return end

		self?:prePerformSkill(args)
		self:actPostCharge(args)
	end
	if self.chargeTime and self.chargeTime > 0 then
		args.ent.chargeSkillTime = self.chargeTime
		args.ent.chargeSkill = skill
	else
		skill()
	end
end

--[[
performs the part of the skill after the charge has expired and the mp has been subtracted (if it was required)
args:
	battle
	ent
--]]
Skill.actPostCharge = |:, args| do
	args.targetTile = args.tile
	local area = self:getAreaGenerator(args)
	local tiles = area(args.tile)
	for _,tile in ipairs(tiles) do
		args.tile = tile
		self:actOnTile(args)
	end
end

--[[
if self.mp exists then subtracts self.mp from args.ent.mp
returns false if the skill fails
if there is no self.mp then returns true
if there isn't enough mp in args.ent then returns false
--]]
Skill.actSubtractMP = |:, args| do
	if not self.mp then return true end
	local cost = args.ent:modifySpellCost(self.mp)
	if args.ent.mp < cost then return false end
	args.ent.mp = args.ent.mp - cost
	return true
end

--[[
args matches performSkill except:
	args.targetTile is the originally targetted tile
	args.tile is iterated through the Skill.getTargettingArea centered about the performSkill's args.tile
called by performSkill / calls actOnTarget
--]]
Skill.actOnTile = |:, args| do
	local ents = args.battle:entsAtStandPos(args.tile)
	for _,ent in ipairs(ents) do
		args.target = ent
		self:actOnTarget(args)
	end
end

--[[
args matches actOnTile except:
	args.target is iterate through the units on args.tile

called by actOnTile
reads hit chance % (100-based) from Skill:getHitChance
upon hit, calls Skill:actHitTarget
--]]
Skill.actOnTarget = |:, args| do
	local hitChance = self:getHitChance(args)
	if math.floor(hitChance) < math.random(100) then
		-- show a miss or something
		return
	end

	-- this was in the fft battle system ... I'm not using it I think
	self?:actHitTarget(args)
end

--[[
args match & called by Skill:actOnTarget
used for gui reporting of the hit%
and by default the true hit% value
--]]
Skill.getHitChance = |:, args| do
	return 100
end

--[[
args match & called by Skill:actOnTarget
used for gui reporting of the damage
and by default the true damage value
--]]
Skill.getDamage = |:, args| do
	return 0
end

--[[
returns a table of all units on all tiles in the target area centered at the specified tile
targetting area is calculated from the skill's getAreaGenerator
this is a helper function called by Skill:performSkill
args:
	battle = current battle server
	ent = ent performing the skill
	subskill = (optional) the subskill
	tile = position of the tile that is being targetted
--]]
Skill.getTargettedUnits = |:, args| do
	local areaGenerator = self:getAreaGenerator(args)
	local tiles = areaGenerator(args.tile)
	local units = args.battle:entsAtStandPositions(tiles)	-- battlecommon
	return units
end

return Skill
