local vec2 = require 'vec.vec2'
local matpush = require 'numo9.matstack'.push
local matpop = require 'numo9.matstack'.pop
local fork = require 'util'.fork
local colors = require 'util'.colors
local dirNameForIndex = require 'util'.dirNameForIndex
local drawTextWithBorder = require 'util'.drawTextWithBorder
local Window = require 'window'
local UI = require 'ui'
local skills = require 'skills'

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

	local drawJob = client.drawJob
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
				currentEnt,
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

	if self.upcomingWindow then
		self.upcomingWindow:close()
	end

	local maxUpcomingEvents = 8
	local defs = require 'defs'
	local animGetFrame = require 'anim'.animGetFrame
	-- hmm the battle tick loop is actually complicated ...
	-- maybe I should be doing this there, or at least asking the Battle object to do it for us (with shared code)
	local battleEntInfo = battle.ents:mapi(|ent,_,t|do
		return {
			ent = ent,
			chargeTime = ent.chargeTime,
			chargeAction = ent.chargeAction and {
				time = ent.chargeAction.time,
			}
		}, ent
	end)
	self.upcomingEvents = table.mapi(battle.turnReadyEnts, |ent|do
		return{
			ent = ent,
		}
	end)
	if #self.upcomingEvents < maxUpcomingEvents then
		for battleTick=1,1000 do
			for _,ent in ipairs(battle.ents) do
				-- tick attrs and see if any resolve too?
				if not (
					ent:getAttributeField'stopChargeTimer'
					or ent.hidden
					or ent:hasAttribute'RemovedFromBattle'
				) then
					-- TODO this is gonna be state-based, and that will change over the time ...
					local deltaCharge = ent:getDeltaCharge()

					local entInfo = battleEntInfo![ent]

					-- are we in a charging action?
					if entInfo.chargeAction then
						entInfo.chargeAction.time -= deltaCharge
						if entInfo.chargeAction.time <= 0 then
							self.upcomingEvents:insert{
								ent = ent,
								chargeAction = entInfo.chargeAction,
							}
							entInfo.chargeAction = nil
							if #self.upcomingEvents > maxUpcomingEvents then goto done end
						end
					end

					entInfo.chargeTime += deltaCharge
					if entInfo.chargeTime >= defs.battleChargeTimeMax then
						entInfo.chargeTime = 0
						self.upcomingEvents:insert{
							ent = ent,
						}
						if #self.upcomingEvents > maxUpcomingEvents then goto done end
					end
				end
			end
		end
::done::
	end
	self.upcomingWindow = Window{
		client = client,
		noInteraction = true,
		fixed = true,	-- fixed size = no recompute based on lines
		pos = vec2(UI.size.x - 2 * maxUpcomingEvents - 1, 1),
		size = vec2(2 * maxUpcomingEvents + 2, 6),
		draw = |win| do
			-- for all upcoming turns and actions, draw an icon
			Window.draw(win)
			for i,event in ipairs(self.upcomingEvents) do
				local ent = event.ent
				-- add on our char here
				local x = 8 * (win.pos.x + (i-1) * 2)
				local y = 8 * (win.pos.y + .5)

				-- knockoff of Entity draw
				-- voxelIndex for drawing tombstones on monsters (in src/entity/monster.lua)
				if ent.voxelIndex then
					matpush()
					mattrans(x+8, y+8, -32)
					-- TODO hmm it's not drawing...
					matscale(16, 16, 16)
					poke(ramaddr'paletteBlobIndex', ent.palette or 0)
					drawvoxel(ent.voxelIndex, ent.sheetIndex or 0, ent.paletteOffset or 0)
					poke(ramaddr'paletteBlobIndex', 0)
					matpop()
				else
					local sx, sy

					local spriteIndex = ent.spriteIndex
					local spriteWidth = ent.spriteWidth or 2
					local spriteHeight = ent.spriteHeight or 3
					local hflip
					local frame
					if ent.anim then
						frame, hflip = animGetFrame(
							ent.anim,
							ent.seq or 'stand',
							nil,
							90
						)
					end
					if frame then
						spriteIndex = frame.spriteIndex
						spriteWidth = frame.spriteWidth
						spriteHeight = frame.spriteHeight
						-- assume it's a character?
						sx, sy = 1, 1
					else
						-- default, no anim, means monster, scale down by 1/2 or so?
						sx, sy = .5, .5
						-- center 'x'
						--x -= (spriteWidth - 2) * 4
					end
					if ent.hflip then hflip = not hflip end
					if spriteIndex then
						poke(ramaddr'paletteBlobIndex', ent.palette)
						spr(
							spriteIndex,
							x, y,
							spriteWidth,		-- w
							spriteHeight,		-- h
							hflip and 1 or 0,	-- orientation
							sx, sy,				-- scaleX, scaleY
							ent.paletteOffset	-- paletteOffset
						)
						poke(ramaddr'paletteBlobIndex', 0)
					else
						text(
							'?',
							x, y,
							colors.white,
							colors.clear,
							3,	-- scaleX
							3	-- scaleY
						)
					end
				end
			end
		end,
	}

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
				local skillInst = skillClass{ent = currentEnt}
				local doneRunningSkill = ||do
					self.runningSkill = false
					self:refresh()
				end
				skillInst:run1{
					-- subskill-selection cancel?
					-- TODO not working...
					cancel = doneRunningSkill,

					done = ||do
						-- end turn?
						-- refresh window?
						-- idk?
						-- just close window?
						-- block thread while animations run?

						currentEnt.acted = true

						-- while running a skill, disable all menus
						doneRunningSkill()

						if not battle:entCanContinueTurn(currentEnt) then
							battle:endTurn()
						end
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
	else
		addSkill(skills.Fight)
		for _,skillClass in ipairs(battle:entGetPotentialActions(currentEnt)) do
			addSkill(skillClass)
		end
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
	self.conciseStatsWin?:close()
	self.upcomingWindow?:close()
	return BattleWindow.super.close(self, ...)
end

return BattleWindow
