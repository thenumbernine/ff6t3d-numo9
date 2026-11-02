local Window  = require 'window'

--[[
window.army pertains to the army of the client that opened the window
(that way I can put all the battle windows per-army)
I should store a separate variable for whatever army this ArmyWindow pertains to ...
how about .currentArmy ?
--]]
local ArmyWindow = Window:subclass()

ArmyWindow.init = |:, args| do
	ArmyWindow.super.init(self, args)
	local client = self.client

	-- which army the ArmyWindow is for
	self.currentArmy = args!.currentArmy

	self.partyWin = args!.partyWin

	self.cursorEnt = self.army.ents[1]
	self:refresh()
end

ArmyWindow.refreshStatWin = |:|do
	local ent = self.cursorEnt
	if ent then
		if self.statWin then
			self.statWin.ent = ent
			self.statWin:refresh()
		else
			local StatWindow = require 'window.stat'
			self.statWin = StatWindow{
				client = client,
				ent = ent,
			}
			self.winstack:removeObject(self.statWin)
			self.winstack:insert(#self.winstack, self.statWin)
		end
	else
		if self.statWin then
			self.statWin:close()
			self.statWin = nil
		end
	end
end

ArmyWindow.refresh = |:|do
	local client = self.client
	local drawJob = self.client.drawJob
	local army = self.currentArmy
	-- hmm TODO how to insert a preview sprite next to each character's name ...
	-- with a few blank unselectable lines?
	local lines = table()
	-- TODO is partyWin.currentArmy the same as self.currentArmy ?
	if army ~= client.army then
		lines:insert{
			text = 'Switch',
			onSelect = ||do
				client.army = army
				--[[ winstack per client, just refresh the menu
				-- winstack per army, don't close anything
				-- or TODO close out current window at least and just go back to main menu?
				self.partyWin.currentLine = 1
				self.partyWin:refresh()
				self.currentLine = 1
				self:refresh()
				--]]
			end,
		}
	end
	-- TODO how about a window for alll armies, not just current army?
	for indexInArmy,ent in ipairs(army.ents) do
		local sel = self.indexInArmy == indexInArmy
		lines:insert{
			text = (sel and '<' or ' ') .. (ent and ent.name or ''),
			onMove = ||do
--print('armyWin onMove ent', ent?.name)
				self.cursorEnt = ent
				self:refreshStatWin()
			end,
			onSelect = ||do
				if not self.indexInArmy then
					self.indexInArmy = indexInArmy
				else
					if self.indexInArmy == indexInArmy then
						if ent then
--print('opening UnitWindow with ent', ent and ent.name)
							local UnitWindow = require 'window.unit'
							UnitWindow{
								client = client,
								ent = ent,
								armyWin = self,
								partyWin = self.partyWin,
								statWin = self.statWin,
								pos = self.border.min + 1,
							}
						end
					else
						army.ents[self.indexInArmy], army.ents[indexInArmy]
						= army.ents[indexInArmy], army.ents[self.indexInArmy]
						army.leader = army:getLeader()
					end
					self.indexInArmy = nil
				end
				self:refresh()
			end,
			onDraw = ent and |line, x, y, sel|do
				drawJob(
					ent,
					ent.job,
					self.border.min.x << 3,
					y + 8,
					sel and 'cheer' or 'stand',
					ent.palette,
					ent.paletteOffset
				)
			end,
		}

		-- insert a blank row after our current row
		-- use its onDraw for drawing sprite
		-- honestly maybe I should put onDraw on the current line for the party member
		lines:insert{
			text = ent and (' Level: '..tostring(ent.level)) or '',
			cantSelect = true,
		}
		lines:insert{
			text = ent and (' HP: '..tostring(ent.hp)..'/'..tostring(ent.hpMax)) or '',
			cantSelect = true,
		}
		lines:insert{
			text = ent and (' MP: '..tostring(ent.mp)..'/'..tostring(ent.mpMax)) or '',
			cantSelect = true,
		}
	end
	self:setLines(lines)

	self:refreshStatWin()
end

ArmyWindow.close = |:|do
	self.statWin?:close()
	ArmyWindow.super.close(self)
end

return ArmyWindow
