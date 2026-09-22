local Window = require 'window'

local MapOptionsWindow = Window:subclass()

MapOptionsWindow.init = |:,args|do
	local client = args!.client
	args.lines = table()
	args.lines:insert{
		text = 'Party',
		onSelect = || do
			local PartyWindow = require 'window.party'
			PartyWindow{client = client}
		end,
	}
	args.lines:insert{
		text = 'Inspect',
		onSelect = || do
			local InspectTileWindow = require 'window.inspecttile'
			InspectTileWindow{
				client = client,
				cursorPos = self.army.leader.standPos,
			}
		end,
	}
	args.lines:insert{
		text = 'Save',
		onSelect = || do
			client:save()
		end,
	}
	args.lines:insert{
		text = 'Zoom',
		onSelect = || do
			client.view.zoomed = not client.view.zoomed
		end,
	}
	args.lines:insert{
		text = 'Done',
		onSelect = || self:close(),
	}
	MapOptionsWindow.super.init(self, args)
end

return MapOptionsWindow
