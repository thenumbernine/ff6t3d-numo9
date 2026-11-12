local vec3 = require 'vec.vec3'

local dt = 1/60

local applyNamedFields = |t| do
	for _,x in ipairs(t) do
		if not x.name then
			error("no name for key", _)
		end
		--[[ this will fail with charstats and spells ...
		-- hmm but my monster battle script does lookup by spell name,
		-- but that means bio blast is ambiguous...
		if t[x!.name] then
			error("duplicate name for "..x.name)
		end
		--]]
		t[x!.name] = x
	end
end


--[[
this is y-flipped from vec2.dirForName
0 = right
1 = up
2 = left
3 = down
--]]
local dirNameForIndex = table{
	[0] = 'right',
	'up',
	'left',
	'down',
}

local dirIndexForName = dirNameForIndex:map(|name,dirIndex| (dirIndex,name))

local dirForName = {
	right = vec3(1,0,0),
	up = vec3(0,1,0),
	left = vec3(-1,0,0),
	down = vec3(0,-1,0),
}

local dirForIndex = dirNameForIndex:map(|name,dirIndex| (dirForName[name], dirIndex))


-- this used to be BattleEnt, but is read by Attribute, so I want to prevent circular dependency
local equipFields = table{
	'equipLHand',
	'equipRHand',
	'equipHead',
	'equipBody',
	'equipRelic1',
	'equipRelic2',
	'equipEsper',
}

local Threads = require 'ext.threads'
local threads = Threads()
local fork = |...| threads:add(...)

local sleep = |dt| do
	local endTime = time() + dt
	repeat yield() until time() >= endTime
end

-- set keys here to kill any thread early
local killed = setmetatable({}, {__mode = 'k'})

local join = |...| do
	-- hmm, busy wait isn't the best...
	-- if you can control all resume operations then we could store this in a table associated with the thread
	-- and, upon a resume that finishes, we can lookup who is supposed to join that thread and run them...
	local threads = setmetatable({...}, table)
	while #threads > 0 do
		for i=#threads,1,-1 do
			local th = threads[i]
			assert.type(th, 'thread')
			-- wait until thread is done
			-- I could just do threads:findi() here
			-- killed is faster?
			-- I could make 'threads' a key-based table?
			-- ... two birds with one stone...
			-- ... iteration validation?
			-- but as it is, killed[] and join() work irregardless of where the thread is being resume()'s
			-- if I used that table then that constraint would be added: join() would be a function of the thread-pool.
			if killed[th]
			or coroutine.status(th) == 'dead'
			then
				threads:remove(i)
			end
		end
		yield()
	end
end


local colors = {
	clear = 0,
	black = 1,
	white = 0xe8,
	darkgrey = 0x38,
	grey = 0xd0,
	green = 0xe1,
	yellow = 0xe4,
	red = 0x2d,
	blue = 0x3c,
	lightGreen = 0xd4,
	lightBlue = 0xd5,
	lightPurple = 0xb2,
}
colors.restoresHP = colors.lightGreen
colors.restoresMP = colors.lightBlue
colors.damageHP = colors.white
colors.damageMP = colors.lightPurple


-- used for drawing text in 3D env
-- aligns to view, pushes lighting state
-- will permute the matrix, better push/pop in the caller
local borderOffsets = {{-1, -1}, {-1, 1}, {1, -1}, {1, 1}}
local drawTextWithBorder = |str, color, borderColor, scaleX, scaleY| do
	color = color or colors.white
	borderColor = borderColor or colors.black

	local pushHD2DFlags = peek(ramaddr'HD2DFlags')
	poke(ramaddr'HD2DFlags', 0)

	for _,ofs in ipairs(borderOffsets) do
		text(str, ofs[1], ofs[2], borderColor, colors.clear, scaleX, scaleY)
	end
	mattrans(0, 0, .01)

	local width = text(str, 0, 0, color, colors.clear, scaleX, scaleY)

	poke(ramaddr'HD2DFlags', pushHD2DFlags)

	return width
end

-- returns r,g,b,a in range [0,31]
rgba_5551_to_4ch = |x|(
	x & 0x1f,
	(x >> 5) & 0x1f,
	(x >> 10) & 0x1f,
	(x & 0x8000 == 0 and 0 or 31)
)

-- accepts r,g,b in range [0,31] and a as zero or nonzero
rgba_4ch_to_5551 = |r,g,b,a|(
	(0x001f & r)
	| (0x03e0 & (g << 5))
	| (0x7c00 & (b << 10))
	| (a == 0 and 0 or 0x8000)
)

local getJobLevelForTotalJP = |jp|
	jp >= 2100 and 8
	or jp >= 1550 and 7
	or jp >= 1150 and 6
	or jp >= 800 and 5
	or jp >= 550 and 4
	or jp >= 350 and 3
	or jp >= 200 and 2
	or jp >= 100 and 1
	or 0

-- also in ff6/util.lua
-- converts vanilla game font chars to unicode
local unicodeToGame = {
	['🔪'] = 131,	-- knives
	['🗡️'] = 132,	-- swords
	['⚔️'] = 133,	-- spears (oops did i mix this and next one up?)
	['🔱'] = 134,	-- samurai swords
	['🪄'] = 135,	-- rods (hmm)
	['🖌️'] = 136,	-- brushes
	['𖣘'] = 137,	-- stars
	['♦'] = 138,	-- whatever diamonds were
	['🃏'] = 139,	-- setzer's stuff
	['🐾'] = 140,	-- claws
	['🛡️'] = 141,	-- shields
	['🪖'] = 142,	-- helmets
	['🧥'] = 143,	-- armor
	['🏹'] = 144,	-- tools
	['📏'] = 145,	-- edges
	['💍'] = 146,	-- relics
	['⚪'] = 147,	-- white magic
	['🔴'] = 148,	-- black magic
	['🔵'] = 149,	-- grey magic
}

local skillIcons = {
	command = string.char(185),
	reaction = string.char(186),
	support = string.char(187),
	movement = string.char(188),
}

return {
	dt = dt,
	applyNamedFields = applyNamedFields,
	dirNameForIndex = dirNameForIndex,
	dirIndexForName = dirIndexForName,
	dirForName = dirForName,
	dirForIndex = dirForIndex,
	equipFields = equipFields,
	threads = threads,
	fork = fork,
	sleep = sleep,
	join = join,
	killed = killed,
	colors = colors,
	drawTextWithBorder = drawTextWithBorder,
	rgba_5551_to_4ch = rgba_5551_to_4ch,
	rgba_4ch_to_5551 = rgba_4ch_to_5551,
	getJobLevelForTotalJP = getJobLevelForTotalJP,
	unicodeToGame = unicodeToGame,
	skillIcons = skillIcons,
}
