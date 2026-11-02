local Window = require 'window'

local PartyWindow = Window:subclass()

PartyWindow.init = |:, args| do
	PartyWindow.super.init(self, args)
	self:refresh()
end

PartyWindow.refresh = |:|do
	local client = self.client
	local drawJob = client.drawJob
	local lines = table()
	local armyIndex = client.armies:find(client.army)
	if not armyIndex then
		error("ut oh, client.army isn't in client.armies")
		return
	end
	for armyIndexOffset=0,#client.armies-1 do
		local army = client.armies![((armyIndexOffset + armyIndex - 1) % #client.armies) + 1]
		if not army.hidden then
			local padding = (' '):rep(9)
			lines:insert{
				text = padding..table(army.ents):sub(1,2):mapi(|e| e and e.name or ''):concat' ',
				onMove = ||do
					self.currentArmy = army
				end,
				onSelect = ||do
					local ArmyWindow = require 'window.army'
					ArmyWindow{
						client = client,
						currentArmy = army,
						partyWin = self,
					}
				end,
				onDraw = |line, x, y, sel|do
					for i,ent in ipairs(army.ents) do
						if ent then
							drawJob(
								ent,
								ent.job,
								((self.border.min.x - 2) << 3) + (i << 4) + ((armyIndexOffset & 1) << 3) + 8,
								y,
								sel and 'cheer' or 'stand',
								ent.palette,
								ent.paletteOffset
							)
						end
					end
				end,
			}
			lines:insert{
				text = padding..' '..table(army.ents):sub(3):mapi(|e| e and e.name or ''):concat' ',
				cantSelect = true,
			}
		end
	end
	self:setLines(lines)
end

return PartyWindow
