local _ENV = setmetatable({}, {__index=_G})
setfenv(1, _ENV)

local vec3 = require 'vec.vec3'

dt = 1/60

applyNamedFields = |t| do
	for _,x in ipairs(t) do
		t[x!.name] = x
	end
end


dirNameForIndex = table{
	[0] = 'right',
	'up',
	'left',
	'down',
}

dirIndexForName = dirNameForIndex:map(|name,dirIndex| (dirIndex,name))

dirForName = {
	right = vec3(1,0,0),
	up = vec3(0,1,0),
	left = vec3(-1,0,0),
	down = vec3(0,-1,0),
}

dirForIndex = dirNameForIndex:map(|name,dirIndex| (dirForName[name], dirIndex))


-- this used to be BattleEnt, but is read by Attribute, so I want to prevent circular dependency
equipFields = table{
	'equipLHand',
	'equipRHand',
	'equipHead',
	'equipBody',
	'equipRelic1',
	'equipRelic2',
	'equipEsper',
}


local Threads = require 'ext.threads'
threads = Threads()
fork = |...| threads:add(...)

sleep = |dt| do
	local endTime = time() + dt
	repeat yield() until time() >= endTime
end

join = |...| do
	local threads = setmetatable({...}, table)
	while #threads > 0 do
		for i=#threads,1,-1 do
			local status = coroutine.status(threads[i])
			-- wait until thread is done
			if status == 'dead' then
				threads:remove(i)
			end
		end
		yield()
	end
end


colors = {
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
colors.healsHP = colors.lightGreen
colors.healsMP = colors.lightBlue
colors.damageHP = colors.white
colors.damageMP = colors.lightPurple

setmetatable(_ENV, nil)
return _ENV
