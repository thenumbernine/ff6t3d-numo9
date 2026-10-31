local vec2 = require 'vec.vec2'
local matpush = require 'numo9.matstack'.push
local matpop = require 'numo9.matstack'.pop
local fork = require 'util'.fork
local sleep = require 'util'.sleep
local colors = require 'util'.colors
local dirNameForIndex = require 'util'.dirNameForIndex
local drawTextWithBorder = require 'util'.drawTextWithBorder
local Window = require 'window'
local UI = require 'ui'
local skills = require 'skills'
local Text = require 'entity.text'

-- used by army.lua
-- has to be a subclass for detection's sake
-- TODO maybe just do a popup whe its your turn, no need to keep this window around forever
local BattleWindow = Window:subclass()

BattleWindow.init = |:, args| do
	BattleWindow.super.init(self, args)
	self:refresh()
end

BattleWindow.refresh = |:|do
	local client = self.client
	local view = client.view
	local army = client.army
	local currentEnt = army.currentEnt or army.leader	-- TODO on army init this is called when currentEnt doesn't yet exist
	local stage = currentEnt.stage
	local battle = client.army?.battle
	local lines = table()

	-- TODO in the original this isn't reached, why is it now?
	if not currentEnt
	or not battle
	or battle.currentEnt ~= currentEnt
	then
		self.currentLine = 1
		self:setLines(lines)
		self.hidden = true
		return
	end
	self.hidden = false


	-- [[ if we're here then its our turn
	-- so popup an extra indicator window on the lower corner that shows the current unit and its HP and MP and other useful things
	-- like a concise stats window
	if self.conciseStatsWin then
		self.conciseStatsWin:close()
	end

	local drawJob = self.client.drawJob
	self.conciseStatsWin = Window{
		client = client,
		noInteraction = true,
		pos = UI.size - vec2(12, 4),
		lines = {
			-- remember when you had to cast 'Scan' to see this ...
			' '..currentEnt.name,
			' '..currentEnt.hp..'/'..currentEnt.hpMax,
			' '..currentEnt.mp..'/'..currentEnt.mpMax,
		},
		draw = |:| do
			Window.draw(self)
			-- add on our char here
			local job = currentEnt.job
			drawJob(
				job,
				8 * (self.pos.x),
				8 * (self.pos.y),
				nil,	-- seq
				currentEnt.palette,
				currentEnt.paletteOffset
			)
		end,
	}
	--]]


	local BattleMoveWindow = require 'window.battlemove'
	lines:insert{
		text = 'Move',
		disabled = || self.runningSkill or currentEnt.movesLeft == 0,
		onSelect = || BattleMoveWindow{
			client = client,
			ent = currentEnt,
		},
	}

	-- TODO here 'Act' or insert its sub-actions here:
	local addedSoFar = table()
	local addSkill = |skillClass| do
		if not skillClass then return end
		if addedSoFar:find(skillClass) then return end
		addedSoFar:insert(skillClass)
		lines:insert{
			text = skillClass.name,
			disabled = || self.runningSkill or currentEnt.acted,
			onSelect = || do

				-- while running a skill, disable all menus
				self.runningSkill = true
				self:refresh()

				-- somewhere (battle maybe) I'll have to pump skillInst callbacks to merge with AI...
				local skillInst = skillClass()
				skillInst:run{
					client = client,
					battle = client.army.battle,
					ent = currentEnt,

					-- subskill-selection cancel?
					-- TODO not working...
					cancel = ||do
						self.runningSkill = false
						self:refresh()
					end,

					-- comes from skill:run
					doSkill = |args|do
						-- ironically this is just forwarded anways so... its in the scope above us.
						args = table(args):setmetatable(nil)
						local cancel = args.cancel
						args.cancel = nil
						args.ent = currentEnt
						args.skill = skillInst	-- why isnt this saved?

						-- HERE clientBattleCurrentEntCalcActionRangeTiles
						-- TODO pass it subskill, prompt client to choose that from a list if its availabe.
						-- on cancel do cancel
						-- on done do done
						local rangeTiles, areaGenerator, color = skillInst:getEntTargetingInfo(args)

						-- done already?
--print('client:pickTiles...')
						client:pickTile{
							tiles = rangeTiles,
							areaGenerator = areaGenerator,
							ok = |win, tile|do
--trace('pickTile result', tile)

								-- forward all from doSkill
								args = table(args):setmetatable(nil)
								args.tile = tile

								-- TODO this was Battle:currentEntPerformAction
								-- which then called Battle:entPerformActionInMenu
								-- which then called Battle:entPerformActionNewThread
								fork(||do
									-- which then called Battle:entPerformAction .. which I renamed to Battle:performSkill
									-- which then called netcom battleCurrentEntPerformedAction

									-- have a unit act via a skill object
									-- maybe performSkil should set .acted? idk...
									local battlePerformSkillResponse = battle:performSkill(args)
--print('client turn battlePerformSkillResponse', battlePerformSkillResponse)
									if battlePerformSkillResponse == 'cancel' then
										-- while running a skill, disable all menus
										self.runningSkill = false
										self:refresh()
										return cancel?(win)
									end

									-- end turn?
									-- refresh window?
									-- idk?
									-- just close window?
									-- block thread while animations run?

									currentEnt.acted = true

									local jp = 5 * ((battle.jpGiven or 0) + 1)	-- how much jp?
									currentEnt:addJP(jp, currentEnt.job)

									-- TODO only give JP upon action completion, and only if it hits anything.
									fork(||do
										sleep(.5)

										Text{
											stage = battle.stage,
											text = '+'..jp..' JP',
											pos = currentEnt.pos,
											color = colors.yellow,
										}
									end)

									-- while running a skill, disable all menus
									self.runningSkill = false
									self:refresh()

									if not battle:entCanContinueTurn(currentEnt) then
										battle:endTurn()
										return
									end
								end)
							end,
							cancel = |...|do
								-- while running a skill, disable all menus
								self.runningSkill = false
								self:refresh()
								return cancel?(...)
							end,
						}
					end,
				}
			end,
		}
	end

	--if currentEnt:hasAttribute'Magitek' then
	-- turns out hasAttribute goes really slow...
	-- TODO just key for name?  but then can't stack attributes...
	if currentEnt.vehicle == 'magitek' then
		addSkill(skills.Magitek)
		addSkill(skills.Item)
	else
		addSkill(skills.Fight)

		for _,skillClass in ipairs(battle:entGetPotentialActions(currentEnt)) do
			addSkill(skillClass)
		end

		-- it's already added in Battle:entGetPotentialActions but meh
		addSkill(skills.Item)
	end

--[[ TODO pick up ... move-find ... always enabled?
-- (note to self, this is done in entity/battle.lua)
	local getEnt
	for _,ent in ipairs(stage:entsAtPos(currentEnt.standPos:unpack())) do
		if not e.removeMe
		and ent.touch
		then
			getEnt = true
			break
		end
	end
	if getEnt then
		lines:insert{
			text = 'Pick Up',
			onSelect = ||do
				for _,ent in ipairs(stage:entsAtPos(currentEnt.standPos:unpack())) do
					if not ent.removeMe
					and ent.touch
					then
						currentEnt.movesLeft = 0
						ent:touch(currentEnt)
					end
				end
			end,
		}
	end
--]]
	lines:insert{
		text = 'Done',
		disabled = || self.runningSkill,
		onSelect = || do
			fork(||do
				Window{
					client = client,
					lines = {'Choose Direction'},
					update = |win|do
						--[[ THIS DOESNT WORK BECAUSE MY BUTTON DIR ORDER IS RIGHT DOWN LEFT UP
						-- TO COINCIDE WITH ROTATIONS OF A Y-DOWN COORDINATE SYSTEM
						-- I AM ALREADY STICKING WITH THAT Y-DOWN CONVENTION
						for dirIndex=0,3 do
							if client:btnp(dirIndex) then
								currentEnt.dirIndex = (dirIndex + math.round(view.destAngle / 90) - 1) & 3
							end
						end
						--]]
						-- [[
						for dirIndex=0,3 do
							if client:btnp(dirNameForIndex[dirIndex]) then
								currentEnt.dirIndex = (dirIndex + math.round(view.destAngle / 90) - 1) & 3
							end
						end
						--]]

						if client:btnp'b' then
							-- on cancel, just leave?
							-- or should this be 'cancel' the done and go back to turn choice?
							win:close()
						end
						if client:btnp'a' then
							win:close()
						end
					end,
					draw3D = |win| do
						-- why isn't this working.
						-- TODO LIGHTING IS DISABLED, SO WHY IS THE LIGHTMAP DISPLAYING DURING THIS DRAW OPERATION?
						-- this is affecting the lightmap for some reason
						-- maybe lightmap rendering isnt using model matrix?
						matpush()
						mattrans(currentEnt.pos:unpack())
						matscale(view.spriteZoomScale, view.spriteZoomScale, view.spriteZoomScale)

						matrot(math.rad(90 * currentEnt.dirIndex), 0, 0, 1)
						mattrans(0, -.25, 2)
						matscale(1/8, 1/8, 1/8)
						--text('\xe0', colors.white)
						drawTextWithBorder'\xe0'
						--rect(0, 0, 8, 8, colors.white)
						matpop()
					end,
				}:doModal()

				client.army.battle:endTurn()
			end)
		end,
	}
	lines:insert{
		text = 'Party',
		disabled = || self.runningSkill,
		onSelect = || do
			local PartyWindow = require 'window.party'
			PartyWindow{client = client}
		end,
	}
	lines:insert{
		text = 'Inspect',
		disabled = || self.runningSkill,
		onSelect = || do
			local InspectTileWindow = require 'window.inspecttile'
			InspectTileWindow{
				client = client,
				cursorPos = self.army.leader.standPos,
			}
		end,
	}
	lines:insert{
		text = 'Zoom',
		onSelect = || do
			view.zoomed = not view.zoomed
		end,
	}
	self:setLines(lines)
end

-- don't allow cancel
BattleWindow.cancel = |:|do end

-- on close also close
BattleWindow.close = |:,...|do
	if self.conciseStatsWin then
		self.conciseStatsWin:close()
	end
	return BattleWindow.super.close(self, ...)
end

return BattleWindow
