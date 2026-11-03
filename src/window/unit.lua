local vec2 = require 'vec.vec2'
local jobs = require 'jobs'
local getJobLevelForTotalJP = require 'util'.getJobLevelForTotalJP
local skillIcons = require 'util'.skillIcons
local colors = require 'util'.colors
local Window = require 'window'
local UI = require 'ui'
local Army = require 'army'
local skills = require 'skills'


local skillIconForFieldName = {
	skillCommand = skillIcons.command,
	skillPassive1 = skillIcons.reaction,
	skillPassive2 = skillIcons.passive,
	skillPassive3 = skillIcons.movement,
}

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

	lines:insert{
		text = 'Equip',
		onSelect = || do
--print('opening EquipFieldWindow with ent', ent and ent.name)
			local EquipFieldWindow = require 'window.equipfield'
			EquipFieldWindow{
				client = client,
				ent = ent,
				statWin = self.statWin,
			}
		end,
	}

	lines:insert{
		text = 'Skills',
		onSelect = ||do
			local skillFieldWin = Window{
				client = client,
			}

			local refreshSkillFieldWin
			refreshSkillFieldWin = || do
				skillFieldWin:setLines(
					table{
						{
							text = skillIcons.command
								..': '
								--..(skillIcons[ent.job?.primarySkill?.type] or ' ')
								..(ent.job?.primarySkill?:getName() or '')
							,
							cantSelect = true,
							disabled = ||true,
						},
					}:append(
						ent.skillFields:mapi(|skillField| do
							local skill = ent[skillField]
							return {
								text = skillIconForFieldName[skillField]
									..': '
									--..(skillIcons[skill?.type] or ' ')
									..(skill and skill.name or '-'),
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
														if ent.skillsUnlocked[skill.index] then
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
							}
						end)
					)
				)

			end
			refreshSkillFieldWin()
		end,
	}

	lines:insert{
		text = 'Learn',
		onSelect = ||do
			local first = true
			local jobWin
			jobWin = Window{
				client = client,
				pos = vec2(
					self.border.min.x + 1,
					1
				),
				refresh = ||do
					jobWin:setLines(table.mapi(jobs, |job, i, t|  do
						-- init cursor on current job
						if first and job == ent.job then self.currentLine = #t+1 end

						local jobInfo = ent.jobInfo[job.name]
						if jobInfo and jobInfo.unlocked then
							local jobLevel = getJobLevelForTotalJP(jobInfo.jpTotal)

							-- decide job status & color (and star in the name?)
							local complete
							local color
							-- job still locked by prerequisites? show it grey
							if not jobInfo.unlocked then
								color = colors.grey
							else
								-- if any job in it is not ulnocked and costs less jp than the job has then show the job green...
								local skillsLeft
								for _,skill in ipairs(skills) do
									if skill.job == job then	-- hmmmm why don't I have this order reversed, job.skills[] instead of skills[].job?
										if not ent.skillsUnlocked[skill.index] then
											if jobInfo.jp >= (skill.price or 0) then
												-- can buy a skill in it? show it green
												color = colors.green
												goto gotColor
											else
												skillsLeft = true
											end
										end
										if skill.subskills then
											for _,subskill in ipairs(skill.subskills) do
												if not ent.skillsUnlocked[subskill.index] then
													if jobInfo.jp >= (subskill.price or 0) then
														-- can buy a skill in it? show it green
														color = colors.green
														goto gotColor
													else
														skillsLeft = true
													end
												end
											end
										end
									end
								end

								-- still skills remaining to buy that you don't have JP yet for? show white
								if skillsLeft then
									color = colors.white
								else
									-- bought all jobs? show ... yellow? and with a star in the name too?
									complete = true
									color = colors.yellow
								end
::gotColor::
							end

							return {
								-- TODO star if all skills are learned
								text = padright(
									(complete and '*' or '')
									..'(Lvl.'..jobLevel..') '..jobInfo.jp..': '..job.name,
									10 + 6 + 6 + 4
								),	-- 10 letter names + 2 8x8 tiles x 3 chars wide ... plus 6 for the jp #
								onDraw = |:, x, y, sel|do
									drawJob(
										ent,
										job,
										((jobWin.border.min.x + 1) << 3) + (24<<3) + ((y % 3) << 4),
										y,
										sel and 'cheer' or 'stand'
									)
								end,
								disabled = || not jobInfo.unlocked,	-- can you unlock job skills on a job that's not unlocked?
								color = || color,
								onSelect = ||do
									-- open skills window

									local skillWin
									skillWin = Window{
										client = client,
										refresh = ||do
											local lines = table()
											for _,skill in ipairs(skills) do
												if skill.job == job then
													local addSkill=|skill|do
														local price = skill.price or 0
														lines:insert{
															text = price..': '
																..(skillIcons[skill.type] or ' ')
																..skill.name,
															-- if it's already learned then disable it
															disabled = || ent.skillsUnlocked[skill.index],
															color = |:,disabled|do
																if disabled then return colors.grey end
																if jobInfo.jp >= price then return colors.green end
																return colors.white
															end,
															cantSelect = ent.skillsUnlocked[skill.index],
															onSelect = ||do
																-- see if we have the jp, if so then subtract and unlock
																if jobInfo.jp >= price then
																	jobInfo.jp -= price
																	ent.skillsUnlocked[skill.index] = true

																	jobWin:refresh()	-- since it has jp on it
																	skillWin:refresh()	-- since it has jp on it
																	self:refresh()
																end
															end,
														}
													end
													addSkill(skill)
													if skill.subskills then
														for _,subskill in ipairs(skill.subskills) do
															addSkill(subskill)
														end
													end
												end
											end

											skillWin:setLines(lines)
										end,
									}
									skillWin:refresh()
								end,
							}, #t+1
						end
					end))
					first = nil
				end,
			}
			jobWin:refresh()
		end,
	}

	lines:insert{
		text = 'Job : '..(ent and ent.job and ent.job.name or '-'),
		onSelect = || do
			-- TODO "ChooseJobWindow"
			local jobWin

			local currentLine
			local lines = table.mapi(jobs, |job, i, t|  do
				if job == ent.job then currentLine = #t+1 end
				local jobInfo = ent.jobInfo[job.name]
				if jobInfo and jobInfo.unlocked then
					local jobLevel = getJobLevelForTotalJP(jobInfo.jpTotal)
					return {
						text = padright('(Lvl.'..jobLevel..') '..job.name, 10 + 6 + 4),	-- 10 letter names + 2 8x8 tiles x 3 chars wide
						onDraw = |:, x, y, sel|do
							drawJob(
								ent,
								job,
								((jobWin.border.min.x + 1) << 3) + (18<<3) + ((y % 3) << 4),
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
				statWin = self.statWin,
				armyWin = self.armyWin,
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

	--[[ not needed if I am allowing the party-exchange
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
			end,
		}
	end
	--]]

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
				local gameState = require 'ff6.gamestate'
				gameState.refreshViewForVehicle()
				self:refresh()
			end,
		}
	end
	self:setLines(lines)
end

return UnitWindow
