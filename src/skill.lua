-- skill.lua is the class, while skills.lua is the list
local class = require 'ext.class'
local vec2 = require 'vec.vec2'
local vec3 = require 'vec.vec3'
local fork = require 'util'.fork
local Window = require 'window'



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

	canUseSubSkill(self, subskill, ent) returns true|false whether the subskill can be used (optional, dependant on subskills),

	canSeeSubSkill(self, subskill, ent) returns bool whether to show or hide this subskill (optional)

	run = what to do when the client clicks on this skill.
		typically calculates targeting info and passes it to the server

		the process of running, for an AI, will just be exec a set of steps in sequence (choose tile, act on tile).
		the process of running, for a human, is a series of steps, but some are cancellable to go back to the previous, i.e. choosing tiles, choosing targets, etc.
		so a skill object being run would need a skillInstance stack-of-functions that can be popped-upon-cancel ...
		... if `skills` table is static then maybe skillInstance should just be Skill instanciation?

	getAreaGenerator() = called externally by client for getting highlightable tiles

	performSkill = what to do when the server performs the skill on a specific tile.
--]]
local Skill = class()

Skill.__name = 'Skill'
Skill.__tostring = |:| '['..tostring(self.__name)..':'..tostring(self.name)..']'
Skill.__concat = string.concat

-- static method (`self` is the class), but then with the parent-skill-instance
-- used for selecting subskill before instanciating it.
Skill.getName = |:, parentSkillInst| self.name

--[[
I should've done this from the beginning
skill-instance means you are running a skill
--]]
Skill.init = |:, args|do
	self.ent = args!.ent
	self.client = self.ent.client
	self.battle = self.ent.army.battle
end

Skill.clone = |:|do
	local o = setmetatable({}, getmetatable(self))
	for k,v in pairs(self) do
		-- clone any vectors like tile?
		if vec2:isa(v)
		or vec3:isa(v)
		then
			v = v:clone()
		end

		o[k] = v
	end

	return o
end

--[[
clientside callback from battleactionwindow's BattleSkillWindow:handleClick (clicking on the skill)
default tells the battle to perform the skill with matching name,
or for subskills to popup a list of learned subskills for the user to choose.

 this in turn calls (client) BattleSkillWindow:doSkill
  which in turn calls (client) BattleClient:clientBattleCurrentUnitCalcSkillRangeTiles
  which in turn calls (server) Battle:currentUnitCalcSkillRangeTiles
  which in turn calls (server) Skill:getEntTargetingInfo
  which in turn calls Skill:getTargetTiles, Skill:getAreaGenerator, Skill:getTargetColor

	which, deferred, calls Skill.performSkill

previously onClick

args:
	cancel = on-cancel callback
	done = on-finished
--]]
Skill.run1 = |:, args| do
	local client = self!.client
	local battle = self!.battle
	local ent = self!.ent

	-- weird, why do I need this for subskill's callbacks ot work?
	local done = args.done
	local cancel = args.cancel

	-- if Skill has .subskills then it wont even need a run2 (but its subskills will)
	-- so I can make a separate Subskill subclass of Skill
	if self.subskills then
		local chooseWin
		local lines = table()
		lines:insert{
			text = self.name..':',
			cantSelect = true,
		}
		for _,subskillClass in ipairs(self.subskills) do
			if ent.skillsUnlocked[subskillClass.index]
			and (not self.canSeeSubSkill or self:canSeeSubSkill(subskillClass, ent))
			then
				local canUse = true
				if self.canUseSubSkill then
					canUse = self:canUseSubSkill(subskillClass, ent)
				end
				lines:insert{
					text = subskillClass?:getName(self) or subskillClass.name,
					disabled = || not canUse,
					onSelect = ||do
						-- we can assert this if disabled blocks it
						if not canUse then return end

						local subskillInst = subskillClass{ent = ent}

						self.subskill = subskillInst
						subskillInst.parent = self

						subskillInst:run2{
							done = ||do
								chooseWin:close()
								done?()
							end,
							cancel = ||do
								chooseWin:close()
								cancel?()
							end,
						}
					end,
				}
			end
		end

		chooseWin = Window{
			client = client,
			lines = lines,
			cancel = ||do
				chooseWin:close()
				cancel?()
			end,
		}
	else
		self:run2(args)
	end
end

--[[
previously the doSkill arg of Skill:onClick, which was in src/window/battle.lua

args:
	done
	cancel
--]]
Skill.run2 = |:,args|do
	-- ironically this is just forwarded anways so... its in the scope above us.
	local cancel = args.cancel
	local done = args.done

	-- HERE clientBattleCurrentEntCalcActionRangeTiles
	-- TODO pass it subskill, prompt client to choose that from a list if its availabe.
	-- on cancel do cancel
	-- on done do done
	local rangeTiles, areaGenerator, color = self:getEntTargetingInfo()

	-- done already?
--print('client:pickTiles...')
	client:pickTile{
		tiles = assert(rangeTiles, "didn't get any rangeTiles for skill "..tostring(self.name)),
		areaGenerator = areaGenerator,
		cancel = cancel,
		ok = |win, tile|do
--trace('pickTile result', tile)
			self.tile = tile

			-- TODO this was Battle:currentEntPerformAction
			-- which then called Battle:entPerformActionInMenu
			-- which then called Battle:entPerformActionNewThread
			fork(||do
				-- which then called Skill.run3
				-- which then called netcom battleCurrentEntPerformedAction

				-- have a unit act via a skill object
				-- maybe performSkil should set .acted? idk...
				local battlePerformSkillResponse = self:run3()

--print('client turn battlePerformSkillResponse', battlePerformSkillResponse)
				if battlePerformSkillResponse == 'cancel' then
					cancel?()
				else
					done?()
				end
			end)
		end,
	}
end

--[[
handles pre-response and post-response
--]]
Skill.run3 = |:| do
--print('Skill.run3')
	local ent = self!.ent
	local tile = self!.tile:clone()
	local battle = self!.battle

	battle.entPerformSkillDepth += 1

	ent:lookAt(tile + .5)

	local reactionResponse
	for _,reactingEnt in ipairs(battle.ents) do
		if not reactingEnt.hidden
		and not reactingEnt:hasAttribute'RemovedFromBattle'
		then
			-- can people counter their own abilities?
			-- sure!
			-- but the real question is ... order precedence?
			-- how about (TODO) using CT rather than just cycling through armies/ents
			-- and then, cycle through each ent's attributes in (priority) order
			-- if it returns non-nil then we no longer process this ents attributes
			-- if it returns the string 'cancel' specifically then cancel the action
			local reactSkillInst = self:clone()
			reactSkillInst.actingEnt = ent
			reactSkillInst.ent = reactingEnt
			reactionResponse = ent:getAttributeMethodValue('performSkillPreResponse', reactSkillInst)
			if reactionResponse == 'cancel' then break end
		end
		if reactionResponse == 'cancel' then break end
	end

	-- TODO make sure the skill is counted as run even if a counter cancels it (runic, hamedo, etc)
	local menuResponse
	if reactionResponse ~= 'cancel' then
--print('calling Skill:performSkill...')
		local skillPerformSkillResponse = self:performSkill()

--print('Skill.run3 skillPerformSkillResponse', skillPerformSkillResponse)
		if skillPerformSkillResponse == 'cancel' then
			menuResponse = 'cancel'
--print('Skill.run3 setting menuRespons', menuResponse)
		end
	end

	-- if we're at the bottom of our recursion stack ...
	if battle.entPerformSkillDepth == 1 then
		-- push/pop again

		for _,reactingEnt in ipairs(battle.ents) do
			if not reactingEnt.hidden
			and not reactingEnt:hasAttribute'RemovedFromBattle'
			then
				local reactSkillInst = self:clone()
				reactSkillInst.actingEnt = ent
				reactSkillInst.ent = reactingEnt
				reactionResponse = ent:getAttributeMethodValue('performSkillPostResponse', reactSkillInst)
				if reactionResponse == 'cancel' then break end
			end
			if reactionResponse == 'cancel' then break end
		end

		-- now that the skill is done, clear any flags (i.e. 'tookdamage')
		for _,ent in ipairs(battle.ents) do
			ent.tookDamage = nil
		end
		-- TODO battleRefreshUnitWin maybe
	end

	battle.entPerformSkillDepth -= 1

	-- let the client asking to do a skill know if the menu cancelled
	-- TODO don't mix up reactionResponse == cancel with menuResponse == cancel
	-- or do? are they the same?
	if menuResponse == 'cancel' then
--print('Skill.run3 returning menuResponse', menuResponse)
		return menuResponse
	end
end



-- returns {horz, vert} the range of the spell
Skill.getTargetRange = |:| table.union({}, self.range or {0,0})

-- returns {horz, vert} - the area of the spell
Skill.getTargetArea = |:| table.union({}, self.area or {0,0})

--[[
calculated tiles that the user can select / a function that returns the range of the spell
returns the tiles that the user can target. refers to getTargetRange
returns a table of vec3 {x,y,z}'s
--]]
Skill.getTargetTiles = |:| do
print('Skill.getTargetTiles', self.name)
	local rangeinfo = self:getTargetRange()

	local tiles = self.battle:calcTargetingTiles{
		start = self.ent.standPos,
		horz = rangeinfo[1],
		vert = rangeinfo[2],
	}
	if self.rangeExcludesCaster then
		for i=#tiles,1,-1 do
			if tile == self.ent.standPos then
				tiles:remove(i)
			end
		end
	end

	return tiles
end

--[[
who uses this?
I think this overlaps with Battle:calcTargetingTiles....

self:
	areaCasterImmune (optional) = remove the tile that the acting ent is on
	areaEnemiesOnly (optional) = only target tiles that have enemies on them
	areaAlliesOnly (optional) = only target tiles that have allies on them

returns a function that accepts a center {x,y,z} and returns a table of {x,y,z}'s
calls Skill:getTargetArea
--]]
Skill.getAreaGenerator = |:| do
	local battle = self!.battle
	local ent = self!.ent

	return |pos| do
		local areainfo = self:getTargetArea()

		local tiles = battle:calcTargetingTiles{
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
				:findi(nil, |ent2| ent2.army ~= ent.army)
			)
		end
		if self.areaAlliesOnly then
			tiles = tiles:filteri(|tile|
				battle:entsAtStandPos(tile)
				:findi(nil, |ent2| ent2.army == ent.army)
			)
		end
		return tiles
	end
end

--[[
returns {r,g,b} the color of the highlight tiles
--]]
Skill.getTargetColor = |:| vec3(1,0,0)

Skill.getEntTargetingInfo = |:|do
	local rangeTiles = self:getTargetTiles()
	local areaGenerator = self:getAreaGenerator()
	local color = self:getTargetColor()

	return rangeTiles, areaGenerator, color
end

--[[
TODO I don't think anyone uses this ... but it should ... or I should fully redo skills...

performSkill(self)
	performs the skill
	by default this performs the subskill if provided
	otherwise this calls actOnTile for each of the targeting tiles.
	calls 'prePerformSkill' before running through the tiles.
--]]
Skill.performSkill = |:| do
	--[[
	this makes use of:
	Skill.mp
	Skill.chargeSkill
	Skill.chargeSkillTime
	--]]

	local skill = ||do
		local args = {
			skill = self,
			ent = self.ent,
			battle = self.battle,
			client = self.client,
			tile = self.tile,
		}

		-- bail if we can't pay for the MP
		if not self:actSubtractMP(args) then return end

		self?:prePerformSkill(args)

		self:actPostCharge(args)
	end

	if self.chargeTime and self.chargeTime > 0 then
		self.ent.chargeSkillTime = self.chargeTime
		self.ent.chargeSkill = skill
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
	local area = self:getAreaGenerator()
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
	args.tile is iterated through the Skill.getTargetingArea centered about the performSkill's args.tile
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
targeting area is calculated from the skill's getAreaGenerator
this is a helper function called by Skill:performSkill
--]]
Skill.getTargetedEnts = |:| do
	local areaGenerator = self:getAreaGenerator()
	local tiles = areaGenerator(self.tile)
	local ents = self.battle:entsAtStandPositions(tiles)	-- battlecommon
	return ents
end

return Skill
