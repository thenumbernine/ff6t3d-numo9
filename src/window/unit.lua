local vec2 = require 'vec.vec2'
local jobs = require 'jobs'
local Window = require 'window'
local UI = require 'ui'
local Army = require 'army'
local skills = require 'skills'

local padright = |s,n,ch| (s..(ch or ' '):rep(n-#s))

local UnitWindow = Window:subclass()

UnitWindow.init = |:,args|do
	UnitWindow.super.init(self, args)
	-- Window.init saves .ent, idk why ...
	self.armyWin = args.armyWin
	self.partyWin = args.partyWin
	self.statWin = args.statWin
	self:refresh()
end

UnitWindow.refresh = |:|do
	local client = self.client
	local drawJob = self.client.drawJob
	local ent = self!.ent
	local entArmy = ent!.army
	local lines = table()
	if #entArmy.ents > 1 then
		lines:insert{
			text = 'Lead',
			onSelect = ||do
				entArmy.ents:removeObject(ent)
				entArmy.ents:insert(1, ent)
				entArmy.leader = entArmy.ents[1]
				self.armyWin.currentLine = 1
				self.armyWin:refresh()
				self.partyWin:refresh()
				self:refresh()

				-- [[ now change gamestate
				xpcall(||do
					local gameState = require 'ff6.gamestate'
					local partyIndex = client.armies:find(entArmy)
					if partyIndex < 1 or partyIndex > 3 then
						-- this will still work fine as long as you're not playing an autogen ff6 map...
						error('!!! changing leader of a party outside the gamestate...')
					end
					-- warn if we have more than 4 chars in our party?
					assert.le(#entArmy.ents, 4, "!!! changing leader of party too big for gamestate...")
					for entArmyIndex=1,4 do
						local oent = entArmy.ents[entArmyIndex]
						if not oent then
							gameState.partyCharIndexes![partyIndex][entArmyIndex] = 255
						else
							local charIndex = gameState.characters:findi(oent)	-- 1-based
							assert(charIndex, "found a ent in army that wasn't a character...")
							gameState.partyCharIndexes![partyIndex][entArmyIndex] = charIndex-1
						end
					end
				end, |err|print(err..'\n'..traceback()))
				--]]
			end,
		}
	end
	lines:insert{
		text = 'Job : '..(ent?.job?.name ?? '-'),
		onSelect = || do
			-- TODO "ChooseJobWindow"
			local jobWin

			local currentLine
			local lines = table.mapi(jobs, |job, i, t|  do
				if job == ent.job then currentLine = #t+1 end
				local jobInfo = ent.jobInfo[job.name]
				if jobInfo and jobInfo.unlocked then
					return {
						text = padright(tostring(job.name), 10 + 6),	-- 10 letter names + 2 8x8 tiles x 3 chars wide
						onDraw = |:, x, y, sel|do
							drawJob(
								job,
								((jobWin.border.min.x + 1) << 3) + (10<<3) + ((y % 3) << 4),
								y,
								sel and 'cheer' or 'stand'
							)
						end,
						onSelect = ||do
							ent:setJob(job)
							jobWin:close()
							self:refresh()
						end,
					}, #t+1
				end
			end)

			jobWin = Window{
				client = client,
				currentLine = currentLine,
				lines = lines,
				pos = vec2(
					self.border.min.x + 1,
					1
				),
			}
		end,
	}
	lines:insert{
		text = 'Skills',
		onSelect = ||do
			local skillFieldWin = Window{
				client = client,
			}

			local skillFieldIcons = {
				skillCommand = 'Cmd',
				skillPassive1 = '1',
				skillPassive2 = '2',
				skillPassive3 = '3',
			}

			local refreshSkillFieldWin
			refreshSkillFieldWin = || do
				local lines = ent.skillFields:mapi(|skillField| {
					text = skillFieldIcons[skillField]..': '..(ent[skillField]?.name ?? '-'),
					onSelect = || do
						local nullSkill = {name = '-None-'}
						local skillList = table{nullSkill}

						for _,job in ipairs(jobs) do
							local jobInfo = ent.jobInfo[job.name]
							if jobInfo and jobInfo.unlocked then
								for _,skill in ipairs(job.skills) do

									-- see if we have it equipped anywhere.  if so, hide it.
									local alreadyEquipped
									for _,otherSkillField in ipairs(ent.skillFields) do
										if ent[otherSkillField] == skill then
											alreadyEquipped = true
											break
										end
									end
									if not alreadyEquipped then
										if ent:canSetSkill(skillField, skill) then

											-- only don't put the primary if it's of our current job cuz its already automatically set?
											--if skill ~= job.primarySkill
											-- skill equipment restrictions?
											-- or 'canSetSkill' maybe, like 'canEquip'?
											--and skillField:sub(6) == skill.type
											--then
											if ent.skillsUnlocked[skill.name] then
												skillList:insert(skill)
											end
											--[[ subskills is a FFT thing
											if skill.subskills then
												for _,subskill in ipairs(skill.subskills) do
													skillList:insert(subskill)
												end
											end
											--]]
										end
									end
								end
							end
						end

						local skillListWin
						skillListWin = Window{
							client = client,
							lines = skillList:mapi(|skill| do
								return {
									text = skill.name,
									onSelect = ||do
										ent:setSkill(skillField, skill ~= nullSkill and skill or nil)
										skillListWin:close()
										refreshSkillFieldWin()
									end,
								}
							end),
						}
					end,
				})

				skillFieldWin:setLines(lines)
			end
			refreshSkillFieldWin()
		end,
	}
	lines:insert{
		text = 'Equip',
		onSelect = || do
			local EquipFieldWindow = require 'window.equipfield'
			EquipFieldWindow{
				client = client,
				ent = ent,
				statWin = self.statWin,
			}
		end,
	}
	local UseItemWindow = require 'window.useitem'
	lines:insert{
		-- TODO instead of use -> client -> item
		-- how about the old fashioned item -> client (to use on)
		text = 'Use Item',
		onSelect = ||
			UseItemWindow{
				client = client,
				ent = ent,
				pos = vec2(math.floor(UI.size.x / 2), 1),
			},
	}
	lines:insert{
		-- TODO move this into the item menu? or nah not at all?
		text = 'Drop Item',
		onSelect = || do
			local DropItemWindow = require 'window.dropitem'
			DropItemWindow{
				ent = ent,
				client = client,
				pos = vec2(math.floor(UI.size.x / 2), 1),
			}
		end,
	}
	if not client.army.noSplitting
	and #client.army.ents > 1
	then
		lines:insert{
			text = 'New Party',
			onSelect = || do
				local newArmy = Army{
					client = client,
					-- don't need affiliations if you use client objects ...
					affiliation = client.army.affiliation,
					client = ClientAbs(),	-- temp
				}

				newArmy:addEnt(ent)
				self.armyWin.currentLine = 1
				self.armyWin:refresh()
				self.partyWin:refresh()
				self:close()
			end,
		}
		-- TODO drop unit option?
	end
	-- TODO keep the vehicle as an entity at this tile?
	-- in fact, store the vehicle as its own Entity ...
	if ent.vehicle or ent.eventVehicle then
		lines:insert{
			text = 'Dismount',
			onSelect = ||do
				ent.vehicle = nil
				ent.eventVehicle = nil
				self:refresh()
			end,
		}
	end
	self:setLines(lines)
end

return UnitWindow
