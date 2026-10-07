-- should this be here or in src/window/
-- atm it is just ff6-vanilla-specific so
local range = require 'ext.range'
local gameState = require 'ff6.gamestate'
local Window = require 'window'
local colors = require 'util'.colors

local padright = |s,n,ch| (s..(ch or ' '):rep(n-#s))

local ChoosePartyWindow = Window:subclass()

ChoosePartyWindow.canCancel = false

--[[
args:
	numParties
	reset
	eventIndex = idk
--]]
ChoosePartyWindow.init = |:,args|do
	ChoosePartyWindow.super.init(self, {
		client = gameState.client,
	})

	self.newParties = table()
	self.newParties[0] = table()	-- unused
	for i=0,15 do
		if gameState.mapFlagGet(gameState.mapFlagIndex.charAvailFlags + i) then
			self.newParties[0]:insert(i)
		end
	end
	for j=1,args!.numParties do
		self.newParties[j] = range(4):mapi(|| 255)
	end

	self:refresh()
end

function ChoosePartyWindow:refresh()
	local client = self.client
	local drawJob = client.drawJob
	local lines = table()
	for partyIndex=0,#self.newParties do
		lines:insert{
			text = partyIndex == 0 and '== Available ==' or '== Party #'..partyIndex,
			cantSelect = true,
		}
		for indexInParty=1,#self.newParties[partyIndex] do

			local charIndex = self.newParties[partyIndex][indexInParty]
			local ch = client.ents[1+charIndex]
			local sel = self.partyIndex == partyIndex and self.indexInParty == indexInParty

			local lineArgs ={}
			lineArgs.text = (sel and '<' or ' ')
				..(ch and padright(tostring(ch.name), 10 + 6) or '')	-- 10 letter names + 2 8x8 tiles x 3 chars wide
			if sel then
				lineArgs.color = || colors.green
			end
			if ch then
				lineArgs.onDraw = |line, x, y, sel|do
					drawJob(
						ch.job,
						((self.border.min.x + 1) << 3) + (10<<3) + ((y % 3) << 4),
						y,
						sel and 'cheer' or 'stand'
					)
				end
			end
			lineArgs.onSelect = ||do
				if not self.partyIndex then
					self.partyIndex = partyIndex
					self.indexInParty = indexInParty
				else
					if self.partyIndex == partyIndex and self.indexInParty == indexInParty then
						-- double clicked the same character? meh?
					else
						local tmp = self.newParties[partyIndex][indexInParty]
						self.newParties[partyIndex][indexInParty] = self.newParties[self.partyIndex][self.indexInParty]
						self.newParties[self.partyIndex][self.indexInParty] = tmp
						self:refresh()
					end
					self.partyIndex = nil
					self.indexInParty = nil
				end
				self:refresh()
			end
			lines:insert(lineArgs)
		end
	end

	lines:insert{
		text = 'Done',
		onSelect = ||do
			local eventEnv = require 'ff6.event-env'
			for partyIndex = 0,#self.newParties do
				local newParty = self.newParties[partyIndex]
				for _,charIndex in ipairs(newParty) do
					eventEnv.charSetParty(charIndex, partyIndex)
				end
			end

			-- everything8215/ff6/src/field/event.asm's EventCmd_99 (set party menu) calls GetTopChar, which sets visible the top character
			--client.army.leader.hidden = false
			-- (but maybe this should undelete all too?)
			-- TODO ?. assignment...
			local leader = gameState.getTopChar()
			if leader then leader.hidden = false end

			--[[ wait who does this?
			-- narshe after kefka battle, without this the chars are all deleted...
			-- or maybe end-of-script should always do this?
			for _,e in ipairs(client.army.ents) do
				if e then
					e.scriptDeleted = false
				end
			end
			-- here or upon addEventThread all finishing?
			--]]

			self:close()
		end,
	}

	self:setLines(lines)
end

return ChoosePartyWindow
