-- title = FFTRPG
-- saveid = fftrpg
-- author = Chris Moore
-- description = idk 
-- editTilemap.draw16Sprites = true
-- editBrushmap.draw16Sprites = true
-- editTilemap.sheetBlobIndex = 8
-- editBrushmap.sheetBlobIndex = 8
-- editMesh3D.sheetBlobIndex = 8
-- editVoxelmap.sheetBlobIndex = 8

----------------------- BEGIN main.lua-----------------------
do
	-- font fixed-width
	-- TODO auto build this at cart load based on font[0] ?
	local fontWidthAddr = ramaddr'fontWidth'
	for i=0,255 do
		poke(fontWidthAddr+i,8)
	end
end

pokew(ramaddr'useHardwareLighting', 1)

local dt = 1/60
math.randomseed(tstamp())

----------------------- BEGIN ext/class.lua-----------------------
local isa=|cl,o|o.isaSet[cl]
local classmeta = {__call=|cl,...|do
	local o=setmetatable({},cl)
	return o, o?:init(...)
end}
local class
class=|...|do
	local t=table(...)
	t.super=...
	--t.supers=table{...}
	t.__index=t
	t.subclass=class
	t.isaSet=table(table{...}
		:mapi(|cl|cl.isaSet)
		:unpack()
	):setmetatable(nil)
	t.isaSet[t]=true
	t.isa=isa
	setmetatable(t,classmeta)
	return t
end

----------------------- END ext/class.lua  -----------------------
----------------------- BEGIN vec/vec2.lua-----------------------
-- ALREADY INCLUDED: --#include ext/class.lua
vec2_add=|ax,ay,bx,by|(ax+bx, ay+by)
vec2_sub=|ax,ay,bx,by|(ax-bx, ay-by)
vec2_lenSq=|x,y|x^2+y^2
vec2_len=|x,y|math.sqrt(x^2+y^2)
vec2_unit=|x,y|do
	local l = vec2_len(x,y)
	local s = 1 / math.max(1e-15, l)
	return x*s, y*s, l
end
vec2_scale=|s,x,y|(s*x, s*y)
vec2_dot=|ax,ay,bx,by| ax*bx + ay*by
-- cplx exp ... TODO replace vec2.exp with this
vec2_exp=|r,theta|(r*math.cos(theta),r*math.sin(theta))
-- cplx log
vec2_log=|x,y|do
	local logr = math.log((vec2_len(x,y)))
	return logr, math.atan2(y,x)
end

local vec2_getvalue=|x, dim|do
	if type(x) == 'number' then return x end
	if type(x) == 'table' then
		if dim==1 then
			x=x.x
		elseif dim==2 then
			x=x.y
		else
			x=nil
		end
		if type(x)~='number' then
			error("expected a table of numbers, got a table with index "..dim.." of "..type(x))
		end
		return x
	end
	error("tried to vec2_getvalue from an unknown type "..type(x))
end

local vec2
vec2=class{
	fields = table{'x', 'y'},
	init=|v,x,y|do
		if x then
			if y then
				v:set(x,y)
			else
				v:set(x,x)
			end
		else
			v:set(0,0)
		end
	end,
	clone=|v| vec2(v),
	set=|v,x,y|do
		if type(x) == 'table' then
			v.x = x.x or x[1] or error("can't read x coord")
			v.y = x.y or x[2] or error("can't read y coord")
		else
			assert(x, "can't read set input")
			v.x = x
			if y then
				v.y = y
			else
				v.y = x
			end
		end
		return v
	end,
	unpack=|v|(v.x, v.y),
	sum=|v| v.x + v.y,
	product=|v| v.x * v.y,
	clamp=|v,a,b|do
		local mins = a
		local maxs = b
		if type(a) == 'table' and a.min and a.max then
			mins = a.min
			maxs = a.max
		end
		v.x = math.clamp(v.x, vec2_getvalue(mins, 1), vec2_getvalue(maxs, 1))
		v.y = math.clamp(v.y, vec2_getvalue(mins, 2), vec2_getvalue(maxs, 2))
		return v
	end,
	map=|v,f|do
		v.x = f(v.x, 1)
		v.y = f(v.y, 2)
		return v
	end,
	floor=|v|v:map(math.floor),
	ceil=|v|v:map(math.ceil),
	l1Length=|v| math.abs(v.x) + math.abs(v.y),
	lInfLength=|v| math.max(math.abs(v.x), math.abs(v.y)),
	dot=|a,b| a.x * b.x + a.y * b.y,
	lenSq=|v| v:dot(v),
	len=|v| math.sqrt(v:lenSq()),
	distSq = |a,b| ((a.x-b.x)^2 + (a.y-b.y)^2),
	unit=|v,res|do
		local s = 1 / math.max(1e-15, v:len())
		if res then
			return res:set(v.x * s, v.y * s)
		else
			return vec2(v.x * s, v.y * s)
		end
	end,
	exp=|theta| vec2(math.cos(theta), math.sin(theta)),
	cross=|a,b| a.x * b.y - a.y * b.x,	-- or :det() maybe
	cplxmul = |a,b| vec2(a.x * b.x - a.y * b.y, a.x * b.y + a.y * b.x),
	__unm=|v| vec2(-v.x, -v.y),
	__add=|a,b| vec2(vec2_getvalue(a, 1) + vec2_getvalue(b, 1), vec2_getvalue(a, 2) + vec2_getvalue(b, 2)),
	__sub=|a,b| vec2(vec2_getvalue(a, 1) - vec2_getvalue(b, 1), vec2_getvalue(a, 2) - vec2_getvalue(b, 2)),
	__mul=|a,b| vec2(vec2_getvalue(a, 1) * vec2_getvalue(b, 1), vec2_getvalue(a, 2) * vec2_getvalue(b, 2)),
	__div=|a,b| vec2(vec2_getvalue(a, 1) / vec2_getvalue(b, 1), vec2_getvalue(a, 2) / vec2_getvalue(b, 2)),
	__eq=|a,b| a.x == b.x and a.y == b.y,
	__tostring=|v| v.x..','..v.y,
	__concat=string.concat,
}

-- TODO order this like buttons ... right down left up ... so it's related to bitflags and so it follows exp map angle ...
-- tempting to do right left down up, i.e. x+ x- y+ y-, because that extends dimensions better
-- but as it is this way, we are 1:1 with the exponential-map, so there.
local dirvecs = table{
	[0] = vec2(1,0),
	[1] = vec2(0,1),
	[2] = vec2(-1,0),
	[3] = vec2(0,-1),
}
local opposite = {[0]=2,3,0,1}	-- opposite = [x]x~2
local dirForName = {right=0, down=1, left=2, up=3}

----------------------- END vec/vec2.lua  -----------------------
----------------------- BEGIN vec/box2.lua-----------------------
-- ALREADY INCLUDED: --#include ext/class.lua
-- ALREADY INCLUDED: --#include vec/vec2.lua

box2_getminvalue=|x|do
	if x.min then return x.min end
	assert(x ~= nil, "box2_getminvalue got nil value")
	return x
end

box2_getmaxvalue=|x|do
	if x.max then return x.max end
	assert(x ~= nil, "box2_getmaxvalue got nil value")
	return x
end

box2=class{
	init=|:,a,b|do
		if type(a) == 'table' and a.min and a.max then
			self.min = vec2(a.min)
			self.max = vec2(a.max)
		else
			self.min = vec2(a)
			self.max = vec2(b)
		end
	end,
	stretch=|:,v|do
		if getmetatable(v) == box2 then
			self:stretch(v.min)
			self:stretch(v.max)
		else
			self.min.x = math.min(self.min.x, v.x)
			self.max.x = math.max(self.max.x, v.x)
			self.min.y = math.min(self.min.y, v.y)
			self.max.y = math.max(self.max.y, v.y)
		end
	end,
	size=|:|self.max-self.min,
	floor=|:|do
		self.min:floor()
		self.max:floor()
		return self
	end,
	ceil=|:|do
		self.min:ceil()
		self.max:ceil()
		return self
	end,
	clamp=|:,b|do
		self.min:clamp(b)
		self.max:clamp(b)
		return self
	end,
	contains=|:,v|do
		if getmetatable(v)==box2 then
			return self:contains(v.min) and self:contains(v.max)
		else
			if v.x < self.min.x or v.x > self.max.x then return false end
			if v.y < self.min.y or v.y > self.max.y then return false end
			return true
		end
	end,
	map=|b,c|c*b:size()+b.min,
	__add=|a,b|box2(box2_getminvalue(a)+box2_getminvalue(b),box2_getmaxvalue(a)+box2_getmaxvalue(b)),
	__sub=|a,b|box2(box2_getminvalue(a)-box2_getminvalue(b),box2_getmaxvalue(a)-box2_getmaxvalue(b)),
	__mul=|a,b|box2(box2_getminvalue(a)*box2_getminvalue(b),box2_getmaxvalue(a)*box2_getmaxvalue(b)),
	__div=|a,b|box2(box2_getminvalue(a)/box2_getminvalue(b),box2_getmaxvalue(a)/box2_getmaxvalue(b)),
	__tostring=|b|b.min..'..'..b.max,
	__concat=|a,b|tostring(a)..tostring(b),
}

----------------------- END vec/box2.lua  -----------------------
----------------------- BEGIN vec/vec3.lua-----------------------
-- ALREADY INCLUDED: --#include ext/class.lua

-- component-based
vec3_add=|ax,ay,az,bx,by,bz|(ax+bx, ay+by, az+bz)
vec3_sub=|ax,ay,az,bx,by,bz|(ax+bx, ay+by, az-bz)
vec3_neg=|x,y,z|(-x,-y,-z)
vec3_scale=|s,x,y,z|(s*x, s*y, s*z)
vec3_dot=|ax,ay,az, bx,by,bz| ax*bx + ay*by + az*bz
vec3_cross=|ax,ay,az, bx,by,bz| (
	ay*bz - az*by,
	az*bx - ax*bz,
	ax*by - ay*bx
)
vec3_len=|x,y,z|math.sqrt(x^2 + y^2 + z^2)
vec3_unit=|x,y,z|do
	local l = vec3_len(x,y,z)
	local s = 1 / math.max(1e-15, l)
	return x*s, y*s, z*s, l
end
vec3_toSpherical=|x,y,z|do
	local r = vec3_len(x,y,z)
	local theta = math.acos(z / r)
	local phi = math.atan2(y, x)
	return r,theta,phi
end
vec3_fromSpherical=|r,theta,phi|do
	local sinTheta, cosTheta = math.sin(theta), math.cos(theta)
	local sinPhi, cosPhi = math.sin(phi), math.cos(phi)
	local x = r * cosPhi * sinTheta
	local y = r * sinPhi * sinTheta
	local z = r * cosTheta
	return x, y, z
end

local vec3_getvalue=|x, dim|do
	if type(x) == 'number' then return x end
	if type(x) == 'table' then
		if dim==1 then
			x=x.x
		elseif dim==2 then
			x=x.y
		elseif dim==3 then
			x=x.z
		else
			x=nil
		end
		if type(x)~='number' then
			error("expected a table of numbers, got a table with index "..dim.." of "..type(x))
		end
		return x
	end
	error("tried to vec3_getvalue from an unknown type "..type(x))
end

-- tempting to template/generate this code ....
local vec3
vec3=class{
	fields = table{'x', 'y', 'z'},
	init=|v,x,y,z|do
		if x then
			v:set(x,y,z)
		else
			v:set(0,0,0)
		end
	end,
	__unm=|v| vec3(-v.x, -v.y, -v.z),
	__add=|a,b| vec3(vec3_getvalue(a, 1) + vec3_getvalue(b, 1), vec3_getvalue(a, 2) + vec3_getvalue(b, 2), vec3_getvalue(a, 3) + vec3_getvalue(b, 3)),
	__sub=|a,b| vec3(vec3_getvalue(a, 1) - vec3_getvalue(b, 1), vec3_getvalue(a, 2) - vec3_getvalue(b, 2), vec3_getvalue(a, 3) - vec3_getvalue(b, 3)),
	__mul=|a,b| vec3(vec3_getvalue(a, 1) * vec3_getvalue(b, 1), vec3_getvalue(a, 2) * vec3_getvalue(b, 2), vec3_getvalue(a, 3) * vec3_getvalue(b, 3)),
	__div=|a,b| vec3(vec3_getvalue(a, 1) / vec3_getvalue(b, 1), vec3_getvalue(a, 2) / vec3_getvalue(b, 2), vec3_getvalue(a, 3) / vec3_getvalue(b, 3)),
	__eq=|a,b| a.x == b.x and a.y == b.y and a.z == b.z,
	__tostring=|v| v.x..','..v.y..','..v.z,
	__concat=string.concat,
	clone=|v| vec3(v),
	set=|v,x,y,z|do
		if type(x) == 'table' then
			v.x = x.x or x[1] or error("can't read x coord")
			v.y = x.y or x[2] or error("can't read y coord")
			v.z = x.z or x[3] or error("can't read z coord")
		else
			assert(x, "can't read set input")
			v.x = x
			if y then
				v.y = y
				v.z = z or 0
			else
				v.y = x
				v.z = x
			end
		end
		return v
	end,
	unpack=|v| (v.x, v.y, v.z),
	sum=|v| v.x + v.y + v.z,
	product=|v| v.x * v.y * v.z,
	clamp=|v,a,b|do
		local mins = a
		local maxs = b
		if type(a) == 'table' and a.min and a.max then
			mins = a.min
			maxs = a.max
		end
		v.x = math.clamp(v.x, vec3_getvalue(mins, 1), vec3_getvalue(maxs, 1))
		v.y = math.clamp(v.y, vec3_getvalue(mins, 2), vec3_getvalue(maxs, 2))
		v.z = math.clamp(v.z, vec3_getvalue(mins, 3), vec3_getvalue(maxs, 3))
		return v
	end,
	map=|v,f|do
		v.x = f(v.x, 1)
		v.y = f(v.y, 2)
		v.z = f(v.z, 3)
		return v
	end,
	floor=|v|v:map(math.floor),
	ceil=|v|v:map(math.ceil),
	l1Length=|v| math.abs(v.x) + math.abs(v.y) + math.abs(v.z),
	lInfLength=|v| math.max(math.abs(v.x), math.abs(v.y), math.abs(v.z)),
	dot=|a,b| a.x * b.x + a.y * b.y + a.z * b.z,
	cross=|a,b| vec3(vec3_cross(a.x, a.y, a.z, b.x, b.y, b.z)),
	lenSq=|v| v:dot(v),
	len=|v| math.sqrt(v:lenSq()),
	distSq = |a,b| ((a.x-b.x)^2 + (a.y-b.y)^2 + (a.z-b.z)^2),
	unit=|v,res|do
		local s = 1 / math.max(1e-15, v:len())
		return res
			and res:set(v.x * s, v.y * s, v.z * s)
			or vec3(v.x * s, v.y * s, v.z * s)
	end,
	toSpherical=|v,res|res
		and res:set(vec3_toSpherical(v:unpack()))
		or vec3(vec3_toSpherical(v:unpack())),
	fromSpherical=|v,res|res
		and res:set(vec3_fromSpherical(v:unpack()))
		or vec3(vec3_fromSpherical(v:unpack())),
}

----------------------- END vec/vec3.lua  -----------------------
----------------------- BEGIN vec/box3.lua-----------------------
-- ALREADY INCLUDED: --#include ext/class.lua
-- ALREADY INCLUDED: --#include vec/vec3.lua

box3_getminvalue=|x|do
	if x.min then return x.min end
	assert(x ~= nil, "box3_getminvalue got nil value")
	return x
end

box3_getmaxvalue=|x|do
	if x.max then return x.max end
	assert(x ~= nil, "box3_getmaxvalue got nil value")
	return x
end

box3=class{
	init=|:,a,b|do
		if type(a) == 'table' and a.min and a.max then
			self.min = vec3(a.min)
			self.max = vec3(a.max)
		else
			self.min = vec3(a)
			self.max = vec3(b)
		end
	end,
	stretch=|:,v|do
		if getmetatable(v) == box3 then
			self:stretch(v.min)
			self:stretch(v.max)
		else
			self.min.x = math.min(self.min.x, v.x)
			self.max.x = math.max(self.max.x, v.x)
			self.min.y = math.min(self.min.y, v.y)
			self.max.y = math.max(self.max.y, v.y)
			self.min.z = math.min(self.min.z, v.z)
			self.max.z = math.max(self.max.z, v.z)
		end
	end,
	size=|:|self.max-self.min,
	floor=|:|do
		self.min:floor()
		self.max:floor()
		return self
	end,
	ceil=|:|do
		self.min:ceil()
		self.max:ceil()
		return self
	end,
	clamp=|:,b|do
		self.min:clamp(b)
		self.max:clamp(b)
		return self
	end,
	contains=|:,v|do
		if getmetatable(v)==box3 then
			return self:contains(v.min) and self:contains(v.max)
		else
			if v.x < self.min.x or v.x > self.max.x then return false end
			if v.y < self.min.y or v.y > self.max.y then return false end
			if v.z < self.min.z or v.z > self.max.z then return false end
			return true
		end
	end,
	map=|b,c|c*b:size()+b.min,
	__add=|a,b|box3(box3_getminvalue(a)+box3_getminvalue(b),box3_getmaxvalue(a)+box3_getmaxvalue(b)),
	__sub=|a,b|box3(box3_getminvalue(a)-box3_getminvalue(b),box3_getmaxvalue(a)-box3_getmaxvalue(b)),
	__mul=|a,b|box3(box3_getminvalue(a)*box3_getminvalue(b),box3_getmaxvalue(a)*box3_getmaxvalue(b)),
	__div=|a,b|box3(box3_getminvalue(a)/box3_getminvalue(b),box3_getmaxvalue(a)/box3_getmaxvalue(b)),
	__tostring=|b|b.min..'..'..b.max,
	__concat=|a,b|tostring(a)..tostring(b),
}

----------------------- END vec/box3.lua  -----------------------
----------------------- BEGIN numo9/matstack.lua-----------------------
assert.eq(ramsize'mvMat', 16*4, "expected mvmat to be 32bit")	-- need to assert this for my peek/poke push/pop. need to peek/poke vs writing to app.ram directly so it is net-reflected.
local matAddr = ramaddr'mvMat'
local matstack=table()
local matpush=||do
	local t={}
	for i=0,15 do
		t[i+1] = peekf(matAddr + (i<<2))
	end
	matstack:insert(t)
end
local matpop=||do
	local t = matstack:remove(1)
	if not t then return end
	for i=0,15 do
		pokef(matAddr + (i<<2), t[i+1])
	end
end

----------------------- END numo9/matstack.lua  -----------------------
----------------------- BEGIN numo9/screen.lua-----------------------
getScreenSize=|| (tonumber(peekw(ramaddr'screenWidth')), tonumber(peekw(ramaddr'screenHeight')))

getAspectRatio=||do
	local w, h = getScreenSize()
	return w / h
end

----------------------- END numo9/screen.lua  -----------------------
----------------------- BEGIN anim.lua-----------------------
local frameNames = table{
	'walkd1',
	'standd',
	'walkd2',
	'walku1',
	'standu',
	'walku2',
	'walkl1',
	'standl',
	'walkl2',
	'wound',

	'ready',
	'pain',
	'stand',
	'swing',
	'handsupl1',
	'handsupl2',
	'cast1',
	'cast2',
	'dead',
	'eyesclosed',

	'winkd',
	'winkl',
	'handsupd',
	'handsupu',
	'growl',
	'saluted1',
	'saluted2',
	'saluteu1',
	'saluteu2',
	'laugh1',

	'laugh2',
	'startled',
	'sadd',
	'sadu',
	'sadl',
	'peeved',
	'finger1',
	'finger2',
	--'jikuu',	-- wait does "jikuu" mean "joke" ?
	'tent',

	'dead2',
}
local frames = frameNames:mapi(|name,iPlus1| ((iPlus1-1)<<1, name))
local seqs = {
	walku = {frames.standu, frames.walku1, frames.standu, frames.walku2},
	walkd = {frames.standd, frames.walkd1, frames.standd, frames.walkd2},
	walkl = {frames.standl, frames.walkl1, frames.standl, frames.walkl2},
}

local getFrame = |s, t| s[math.floor(t % #s)+1]

----------------------- END anim.lua  -----------------------

--mode(42)	-- 16:9 480x270x8bpp-indexed
mode(255)	-- native-resolution mode
--local screenSize = vec2(480, 270)

colors = {
	clear = 0,
	black = 1,
	white = 0xe8,
	blue = 0x3c,
}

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


setFieldsByRange=|obj,fields|do
	for _,field in ipairs(fields) do
		local range = obj[field..'Range']
		if range then
			local lo, hi = range:unpack()
			assert(hi >= lo, "item "..obj.name.." field "..field.." has interval "..tostring(hi)..","..tostring(lo))
			obj[field] = math.random() * (hi - lo) + lo
		end
	end
end

con={
	locate=|x,y|do
		con.x=x
		con.y=y
	end,
	write=function(s)
		text(s,(con.x-1)<<3,(con.y-1)<<3, colors.white, colors.clear)
		con.x+=#s
	end,
}

----------------------- BEGIN log.lua-----------------------
Log=class{
	index=0,
	lines=table(),
	size=4,
	__call=|:,s|do
		local lines = string.split(s, '\n')
		for _,line in ipairs(lines) do
			line=self.index..'> '..line
			while #line>ui.size.x do
				self.lines:insert(line:sub(1,ui.size.x))
				line = line:sub(ui.size.x+1)
				self.index+=1
			end
			self.lines:insert(line)
			self.index+=1
		end
		while #self.lines > self.size do
			self.lines:remove(1)
		end
	end,
	render=|:|do
		for i=1,self.size do
			local line = self.lines[i]
			con.locate(1, ui.size.y+i)
			if line then
				con.write(line)
			end
		end
	end,
}
log=Log()

----------------------- END log.lua  -----------------------
----------------------- BEGIN stage.lua-----------------------
blockTypes = {
	[0xffffffff] = {},
	wall = {
		solid = true,
	},
}

Stage = class()

function Stage:init(args)
	args ??= {}
	self.index = args.index or 0	-- voxelmap id
	local addr = blobaddr('voxelmap', self.index)
	self.size = vec3(peekl(addr),peekl(addr+4),peekl(addr+8))
	self.bbox = box3(vec3(0,0,0), self.size-1)	-- TODO this is only for floor()'d coordinates, not float ones
end

function Stage:getBlock(pos)
	return vget(self.index, pos.x, pos.y, pos.z)
end

function Stage:getBlockType(pos)
	return blockTypes[self:getBlock(pos)] or blockTypes.wall
end

Stage.floodFillTiles=|:, pos, bbox|do
	bbox = box3(bbox):clamp(self.bbox)
	pos = pos:clone()
	local positions = table{pos}
	local allpositionset = table()
	allpositionset[tostring(pos)] = true
	while #positions > 0 do
		local srcpos = positions:remove(1)
		-- TODO here include jumping (climbing) etc movements
		for dirIndex=0,3 do
			local newpos = srcpos + dirForIndex[dirIndex]
			if bbox:contains(newpos) then
				if self:canStand(newpos) then
					if not allpositionset[tostring(newpos)]
					then
						positions:insert(newpos)
						allpositionset[tostring(newpos)] = true
					end
				end
			end
		end
	end
	return allpositionset:keys():map(|v|
		vec3(table.unpack(string.split(v, ','):map(|x| tonumber(x))))
	)
end

-- TODO should I allow tiles above the top to be walkable?
Stage.canStand=|:, pos| do
	if not self.bbox:contains(pos) then return false end
	local blockType = self:getBlockType(pos)
	if blockType and blockType.solid then return false end	-- blocked
	local posBeneath = pos - vec3(0,0,1)
	if not self.bbox:contains(posBeneath) then
		-- treat oob beneath as solid
		return true
	end
	local blockBeneath = self:getBlockType(posBeneath)
	return blockBeneath and blockBeneath.solid
end

-- TODO also build walk map
Stage.buildCanStand=|:|do
	self.standPos = table()
	for k=0,self.size.z-1 do
		for j=0,self.size.y-1 do
			for i=0,self.size.x-1 do
				local pos = vec3(i,j,k)
				if self:canStand(pos) then
					self.standPos:insert(pos)
				end
			end
		end
	end
trace('got', #self.standPos, 'standPos')
end

stage = Stage{index=1}
stage:buildCanStand()

----------------------- END stage.lua  -----------------------
----------------------- BEGIN battle.lua-----------------------
Battle=class{
	radius=4,
	init=|:,args|do
		if args.bbox then
			self.bbox = box3(args.bbox)
		else
			self.pos=args.pos:clone()
			self.bbox=box3(
				self.pos - self.radius,
				self.pos + self.radius
			):clamp(stage.bbox)
		end
		self.armies = table(assert(args.armies))
		self.ents = table()
		for _,army in ipairs(self.armies) do
			for _,ent in ipairs(army.ents) do
				self.ents:insert(ent)
			end
		end
		self.index = 1
		for _,army in ipairs(self.armies) do
			army:beginBattle(self)
		end
		battles:insert(self)
		for i,ent in ipairs(self.ents) do
			ent:beginBattle(self)
			local s = table{'name='..ent.name, 'affil='..tostring(ent.army.affiliation)}
			for _,field in ipairs(Entity.statFields) do
				s:insert(field..'='..ent:stat(field))
			end
			log('Entity '..i..': '..s:concat', ')
		end
		log'starting battle...'
	end,
	update=|:|do
		while not self.done do
			self:getCurrentEnt()
			if not self.currentEnt or self.currentEnt.client then break end
			if self.currentEnt and not self.currentEnt.client then
				while self.currentEnt do
					self.currentEnt:update()
				end
			end
		end
	end,
	removeEnt=|:,ent|do
		self.ents:removeObject(ent)
		if self.currentEnt == ent then
			self.index = self.index - 1
			self:endTurn()
		end
	end,
	getCurrentEnt=|:|do
		if not self.currentEnt then
			while true do
				local ent = self.ents[((self.index - 1) % #self.ents) + 1]
				self.index = (self.index % #self.ents) + 1
				ent.ct = math.min(ent.ct + ent:stat'speed', 100)
				if ent.ct == 100 then
					self.currentEnt = ent
					ent:beginTurn()
					break
				end
			end
		end
	end,
	enemiesOf=|:,ent|do
		local enemies = table()
		for _,army in ipairs(self.armies) do
			if army ~= ent.army then
				for _,enemy in ipairs(army.ents) do
					enemies:insert(enemy)
				end
			end
		end
		return enemies
	end,
	endTurn=|:|do
		self.currentEnt = nil
		local armiesForAffiliation = table()
		for _,army in ipairs(self.armies) do
			local affiliation = army.affiliation or 'nil'
			for _,ent in ipairs(army.ents) do
				if not ent.dead then
					local armies = armiesForAffiliation[affiliation]
					if not armies then
						armies = table()
						armiesForAffiliation[affiliation] = armies
					end
					armies:insert(army)
					break
				end
			end
		end
		local affiliationsAlive = armiesForAffiliation:keys()
		if #affiliationsAlive > 1 then return end
		log'ending battle'
		self.currentEnt = nil
		self.done = true
		for _,ent in ipairs(self.ents) do
			ent:endBattle()
		end
		for _,army in ipairs(self.armies) do
			army:endBattle(self)
		end
		battles:removeObject(self)
		if #affiliationsAlive == 1 then
			for _,affiliation in ipairs(affiliationsAlive) do
				for _,army in ipairs(armiesForAffiliation[affiliation]) do
					for _,ent in ipairs(army.ents) do
						if ent.dead then ent:setDead(false) end
					end
				end
			end
		end
	end,
}

----------------------- END battle.lua  -----------------------
----------------------- BEGIN entity.lua-----------------------

-- TODO might have to switch this to a bbox touching routine
entsAtPos=|pos|do
	local t = table()
	for _,e in ipairs(ents) do
		if vec3(e.pos):floor() == vec3(pos):floor() then
			t:insert(e)
		end
	end
	return t
end

entsAtPositions=|positions|do
	local es = table()
	for _,pos in ipairs(positions) do
		es:append(entsAtPos(pos))
	end
	return es
end

entsWithinRadius=|pos, radius|do
	assert(pos)
	assert(radius)
	local mins = (pos - radius):clamp(stage.bbox)
	local maxs = (pos + radius):clamp(stage.bbox)

	local closeEnts = table()
	for x=mins.x,maxs.x do
		for y=mins.y,maxs.y do
			for z=mins.z,maxs.z do
				closeEnts:append(entsAtPos(vec3(x,y,z)))
			end
		end
	end
	return closeEnts
end

pathSearchToPoint=|args|do
trace'pathSearchToPoint'	
	local bbox = args!.bbox
	local start = args!.src:clone():floor()
	local dest = args!.dst:clone():floor()
	local entBlocking = args.entBlocking
	--assert(bbox:contains(start))		-- TODO error here
	if not bbox:contains(start) then
		error("bbox "..bbox.." failed to contain start "..start)
	end
	--assert(bbox:contains(dest))
	if not bbox:contains(dest) then
		error("bbox "..bbox.." failed to contain dest "..dest)
	end
	local states = table{
		{pos = start:clone()}
	}
	local allpositions = table()
	allpositions[tostring(start)] = true
	local bestState
	local bestDist
	repeat
		local laststate = states:remove(1)
		for dirIndex=0,3 do
			local newstate = {
				pos = laststate.pos + dirForIndex[dirIndex],
				laststate = laststate,
				dirIndex = dirIndex,
			}
			local dist = (newstate.pos - dest):l1Length()
			if not bestDist or dist < bestDist then
				bestDist = dist
				bestState = newstate
				if bestDist == 0 then break end
			end
--trace('adding newstate', newstate.pos, 'bestDist', bestDist)
			if bbox:contains(newstate.pos)
			and stage.bbox:contains(newstate.pos)
			then
				local blockType = stage:getBlockType(newstate.pos)
				if not (blockType and blockType.solid) then
					local blocked
					for _,ent in ipairs(entsAtPos(newstate.pos)) do
						if entBlocking(ent) then
							blocked = true
							break
						end
					end
					if not blocked
					and not allpositions[tostring(newstate.pos)]
					then
						states:insert(newstate)
						allpositions[tostring(newstate.pos)] = true
					end
				end
			end
		end
	until bestDist == 0 or #states == 0
	local path
	if bestState then
		path = table()
		local state = bestState
		while state do
			path:insert(1, state)
			state = state.laststate
		end
		for i=1,#path-1 do
			path[i].dirIndex = path[i+1].dirIndex
		end
		path[#path].dirIndex = nil
		path:remove()
	end
	return path, bestDist
end


Entity=class{
	name='Entity',
	ct=0,
	level=1,
	exp=0,
	hpMax=50,
	move=3.5,
	speed=7,
	attack=10,
	defense=10,
	hitChance=75,
	evade=5,
	walkSpeed = 5,
	speedLevelUpRange=vec2(0, .1),
	attackLevelUpRange=vec2(0, 1),
	defenseLevelUpRange=vec2(0, 1),
	hitChanceLevelUpRange=vec2(0, 1),
	evadeLevelUpRange=vec2(0,1),
	solid=true,
	attackable=true,
	zOrder=0,
	spriteSize = vec2(2, 3),
	statFields={
		'level',
		'exp',
		'hpMax',
		'move',
		'speed',
		'attack',
		'defense',
		'hitChance',
		'evade',
	},
	equipFields={
		'weapon',
		'shield',
		'armor',
		'helmet',
	},
	init=|:,args|do
		assert.index(args, 'pos')
		self.dirIndex = args.dirIndex or dirIndexForName.down
		self.walking = false
		self.pos = vec3()
		self.vel = vec3()	-- so far only used for jumping/falling
		self.lastpos = vec3()
		self:setPos(args!.pos)
		setFieldsByRange(self,self.statFields)
		ents:insert(self)
		args!.army:addEnt(self)
		self.hp = self:stat'hpMax'

		-- set for fixed image, no char animations
		self.spriteIndex = args.spriteIndex

		-- for animated characters ...
		-- value is 0-31 (irl the first 0-21 have full animations)
		-- TODO to access the other 22-31, maybe just make this a summed offset, no mul-by-40 bit-manip-for-row ...
		-- offset into our 16x24 sprites that span our spritesheets in 16x10
		-- exclusive with spriteIndex
		self.spriteChar = args.spriteChar or 0
	end,
	delete=|:|do
		if self.army then self.army:removeEnt(self) end
		ents:removeObject(self)
		for _,battle in ipairs(battles) do
			battle:removeEnt(self)
		end
	end,
	addExp=|:,exp|do
		assert(exp)
		exp = math.floor(exp)
		log(self.name..' got '..exp..' experience')
		self.exp = self.exp + exp
		local oldLevel = self.level
		self.level = 10 * math.log(self.exp + 1) / math.log(1.1) + 1
		if math.floor(self.level) > math.floor(oldLevel) then
			for level = math.floor(oldLevel) + 1, math.floor(self.level) do
				for _,field in ipairs(self.equipFields) do
					local range = self[field..'LevelUpRange']
					if range then
						local lo, hi = range:unpack()
						assert.ge(hi, lo, "item "..obj.name.." field "..field.." has bad interval")
						self[field] = math.random() * (hi - lo) + lo
					end
				end
			end
			log(self.name..' is now at level '..math.floor(self.level))
		end
	end,
	setPos=|:,pos|do
		assert(pos)
		self.lastpos:set(self.pos)
		self.pos:set(pos)
	end,
	update=|:|do
		if self.dead then
			if self.battle and self.battle.currentEnt == self then
				self:endTurn()
			end
			return
		end
	end,
	setDead=|:,dead|do
		self.dead = dead
		self.attackable = not dead
		self:setSolid(not dead)
	end,
	setSolid=|:,solid|do
		self.solid = solid
		if not self.solid then
			self.zOrder = -1
		else
			self.zOrder = nil
		end
	end,
	walk=|:,dirIndex|do
		if self.dead then return end
		if self.battle then
			if self.battle.currentEnt ~= self then
				return
			else
				if self.movesLeft <= 0 then
					return
				end
			end
		end
		local newpos = self.pos:clone():floor() + dirForIndex![dirIndex]
		if self.battle then
			newpos:clamp(self.battle.bbox)
		else
			for _,battle in ipairs(battles) do
				if battle.bbox:contains(newpos) then
					return
				end
			end
		end
		newpos:clamp(stage.bbox)

		local blockType = stage:getBlockType(newpos)
		if not blockType or blockType.solid then return end

		for _,ent in ipairs(entsAtPos(newpos)) do
			if ent.army.affiliation ~= self.army.affiliation
			and ent.solid
			then
				return
			end
		end
		self:setPos(newpos + vec3(.5, .5, 0))
		if self.battle then
			assert.eq(self.battle.currentEnt, self)
			self.movesLeft = self.movesLeft - 1
		end
		return true
	end,
	beginBattle=|:,battle|do
		self.battle = battle
		self.ct = 0
		self.hp = self:stat'hpMax'
		self.movesLeft = 0
		self.pos = self.pos:floor() + vec3(.5, .5, 0)
	end,
	endBattle=|:|do
		self.battle = nil
	end,
	beginTurn=|:|do
		self.ct = 100
		self.walking = false
		self.movesLeft = self:stat'move'
		self.turnStartPos = self.pos:clone():floor()
		self.acted = false
		self.army.currentEnt = self
	end,
	endTurn=|:|do
		assert.index(self, 'battle')
		assert.eq(self.battle.currentEnt, self)
		self.army.currentEnt = nil
		self.ct = 0
		if self.movesLeft == self:stat'move' then
			self.ct = self.ct + 20
		end
		if not self.acted then
			self.ct = self.ct + 20
		end
		self.battle:endTurn()
	end,
	stat=|:,field|do
		assert(table.find(self.statFields,field))
		local value = self[field]
		assert.type(value, 'number', 'stat')
		local equipSources = table()
		if self.job then equipSources:insert(self.job) end
		for _,equipField in ipairs(self.equipFields) do
			local equip = self[equipField]
			if equip then equipSources:insert(equip) end
		end
		for _,src in ipairs(equipSources) do
			local equipValue = src[field]
			if equipValue then
				assert.type(equipValue, 'number', "equipment "..equipValue.." stat "..field)
				value = value + equipValue
			end
		end
		return math.floor(value)
	end,
	attackDir=|:,dirIndex|do
		self.acted = true
		if self.movesLeft ~= self:stat'move' then self.movesLeft = 0 end
		assert.index(self, 'battle')
		assert.eq(self.battle.currentEnt, self)
		local newpos = self.pos + dirForIndex![dirIndex]
		newpos:clamp(self.battle.bbox)
		for _,other in ipairs(entsAtPos(newpos)) do
			if other.attackable then
				self:attackTarget(other)
			end
		end
	end,
	attackTarget=|:,target|do
		local hitChance = math.clamp(self:stat'hitChance' - target:stat'evade', 5, 100)
		log(self.name..' attacks '..target.name..' with a '..hitChance..'% chance to hit')
		if math.random(100) > hitChance then
			log'...miss'
			return
		end
		local defense = target:stat'defense' - .5 * self:stat'attack'
		defense = 1 - math.clamp(defense, 0, 95) / 100
		local dmg = math.ceil(self:stat'attack' * defense)
		target:takeDamage(dmg, self)
	end,
	getExpGiven=|:|do
		return self.level
	end,
	takeDamage=|:,dmg,inflicter|do
		self.hp = math.max(self.hp - dmg, 0)
		log(self.name..' receives '..dmg..' dmg and is at '..self.hp..' hp')
		if self.hp == 0 then
			log(self.name..' is dead')
			inflicter:addExp(self:getExpGiven())
			self:die()
		end
	end,
	die=|:|do
		self:setDead(true)
	end,
	draw=|:,client|do
		local view = client.view

		local x,y,z = self.pos:unpack()

		matpush()
		mattrans(x * 16, y * 16, z * 16)

		-- draw blinking square under battle active entity
		if self.battle and self.battle.currentEnt == self
		and (time() * 10) % 2 < 1 then
			--matpush()
			mattrans(-8, -8, 1)
			rect(0, 0, 16, 16, colors.white)
			--matpop()
mattrans(8, 8, -1)
-- TODO why is matpush/matpop not working?		
		end

		local spriteIndex = self.spriteIndex
		local flip = false
		if not spriteIndex then
			if self.dead then
				-- TODO >>1 the frames?
				-- or keep it, and make 'spriteChar' an arbitrary offset?
				spriteIndex = (7 | 2 << 4) <<1
			else
				local dirIndex = (self.dirIndex - math.round(view.angle / 90) + 1) & 3
				if dirIndex == dirIndexForName.up then
					if self.walking then
						spriteIndex = getFrame(seqs.walku, time() * 8)
					else
						spriteIndex = frames.standu
					end
				elseif dirIndex == dirIndexForName.down then
					if self.walking then
						spriteIndex = getFrame(seqs.walkd, time() * 8)
					else
						spriteIndex = frames.standd
					end
				elseif dirIndex == dirIndexForName.left then
					if self.walking then
						spriteIndex = getFrame(seqs.walkl, time() * 8)
					else
						spriteIndex = frames.standl
					end
				elseif dirIndex == dirIndexForName.right then
					flip = true
					if self.walking then
						spriteIndex = getFrame(seqs.walkl, time() * 8)
					else
						spriteIndex = frames.standl
					end
				end
			end

			-- TODO store spriteIndex as [0,39] index into char, and offset accordingly (4 chars per sheet)
			-- and then have a separate one for still images ...

			local sheet = self.spriteChar >> 2
			spriteIndex >>= 1
			spriteIndex += (self.spriteChar & 3) * 40
			local col = spriteIndex & 0xF
			local row = spriteIndex >> 4
			spriteIndex = col << 1 | (3 * row) << 5 | sheet << 10
		end

		matrot(math.rad(view.angle + 90), 0, 0, 1)
		matrot(math.rad(-60), 1, 0, 0)

		local sw, sh = self.spriteSize:unpack()
		-- left should be left
		-- but because i flipped the coordinate system from left-hand to right-hand
		-- now everything is mirrored
		-- so to get left, we have to apply mirror to what is normal left
		if not flip then
			spr(spriteIndex, 4 * sw, -8 * sh, sw, sh, nil, nil, nil, nil, -1, 1)
		else
			spr(spriteIndex, -4 * sw, -8 * sh, sw, sh)
		end

		matpop()
	end,
}

----------------------- END entity.lua  -----------------------
----------------------- BEGIN army.lua-----------------------
Army=class{
	gold=0,
	init=|:,args|do
		if args then
			self.affiliation = args.affiliation
		end
		self.ents = table()
		self.items = table()
	end,
	addEnt=|:,ent|do
		if ent.army then
			ent.army:removeEnt(ent)
		end
		for _,field in ipairs(ent.equipFields) do
			if ent[field] then
				self:addItem(ent[field])
			end
		end
		ent.army = self
		self.ents:insert(ent)
		if not self.leader then
			self.leader = ent
		end
	end,
	removeEnt=|:,ent|do
		assert(self.ents:find(ent))
		self.ents:removeObject(ent)
		for _,field in ipairs(ent.equipFields) do
			local item = ent[field]
			if item then self:removeItem(item) end
		end
		if ent == self.leader then
			self.leader = self.ents[1]
		end
	end,
	deleteAll=|:|do
		assert(not self.battle, "i don't have deleting armies mid-battle done yet")
		for i=#self.ents,1,-1 do
			self.ents[i]:delete()
		end
	end,
	addItem=|:,item|do
		self.items:insert(item)
	end,
	removeItem=|:,item|do
		for _,ent in ipairs(self.ents) do
			for _,field in ipairs(ent.equipFields) do
				if ent[field] == item then
					ent[field] = nil
				end
			end
		end
		self.items:removeObject(item)
	end,
	addArmy=|:,army|do
		assert(army ~= self)
		for _,ent in ipairs(army.ents) do
			self:addEnt(ent)
		end
		for i=#army.items,1,-1 do
			local item = army.items[i]
			self:addItem(item)
			army.items:remove(i)
		end
	end,
	beginBattle=|:,battle|do
		self.battle = battle
	end,
	endBattle=|:|do
		self.battle = nil
	end,
}

ClientArmy=Army:subclass{
	init=|:,client|do
		ClientArmy.super.init(self)
		self.client = client
	end,
	addEnt=|:,ent|do
		ClientArmy.super.addEnt(self, ent)
		ent.client = self.client
	end,
	removeEnt=|:,ent|do
		ClientArmy.super.removeEnt(self, ent)
		ent.client = nil
	end,
	beginBattle=|:,battle|do
		ClientArmy.super.beginBattle(self, battle)
		self.client:removeToState(Client.mainCmdState)
		self.client:pushState(Client.battleCmdState)
	end,
	endBattle=|:,battle|do
		ClientArmy.super.endBattle(self, battle)
		assert(self.client.cmdstate == Client.battleCmdState, "expected client cmdstate to be battleCmdState")
		self.client:popState()
	end,
}

----------------------- END army.lua  -----------------------
----------------------- BEGIN unit.lua-----------------------
local sizes=table{
	'tiny',
	'small',
	'medium',
	'large',
	'giant',
	'super',
}

local elements=string.split(string.trim[[
water
frost
fire
earth
]], '\n')

local modifiers=string.split(string.trim[[
mud
great
humanoid
beast
arachnid
demon
undead
bone
magic
were
sea
]], '\n')

Unit=Entity:subclass()
Unit.canBattle=true
Unit.name='Unit'
Unit.baseTypes=table{
	{name='Spider', bodyType='arachnid', size='tiny', weight=.1},
	{name='Snake', bodyType='reptile', size='small', weight=.5},
	{name='Lobster', bodyType='crustacean', size='tiny', weight=1},
	{name='Cat', bodyType='beast', size='small', weight=10},
	{name='Blob', bodyType='gelatinous', size='small', weight=10},
	{name='Imp', bodyType='humaniod', size='medium', weight=50},
	{name='Wolf', bodyType='beast', size='medium', weight=85},
	{name='Goblin', bodyType='humaniod', size='medium', weight=120},
	{name='Dwarf', bodyType='humaniod', size='medium', weight=150},
	{name='Human', bodyType='humaniod', size='medium', weight=150},
	{name='Elf', bodyType='humaniod', size='medium', weight=140},
	{name='Zombie', bodyType='humaniod', size='medium', weight=150},
	{name='Troll', bodyType='humanoid', size='medium', weight=250},
	{name='Gargoyle', bodyType='bird', size='large', weight=10000},
	{name='Golem', bodyType='humanoid', size='large', weight=300},
	{name='Ogre', bodyType='humanoid', size='large', weight=300},
	{name='Bull', bodyType='beast', size='large', weight=1000},
	{name='Lion', bodyType='beast', size='large', weight=550},
	{name='Liger', bodyType='beast', size='giant', weight=1800},
	{name='Giant', bodyType='humanoid', size='giant', weight=1500},
	{name='Dragon', bodyType='reptile', size='super', weight=7500},
	{name='T-rex', bodyType='reptile', size='super', weight=15000},
}
for i=1,#Unit.baseTypes do
	local baseType=Unit.baseTypes[i]
	for _,stat in ipairs(Unit.statFields) do
		if stat~='level'
		and stat~='exp'
		then
			baseType[stat..'Range']=vec2(
				-math.random() * Unit[stat] * .1,
				math.random() * Unit[stat] * .1
			)
		end
	end
	for _,baseField in ipairs(Unit.statFields) do
		local rangeField=baseField..'Range'
		if baseType[rangeField] then
			local min=1 - (Unit[baseField] or 0)
			if baseType[rangeField].x < min then baseType[rangeField].x = min end
		end
	end
	for _,baseField in ipairs(Unit.statFields) do
		local field = baseField..'Range'
		if baseType[field] then
			if baseType[field].y < baseType[field].x then
				baseType[field].y = baseType[field].x
			end
		end
	end
	Unit.baseTypes[i] = baseType
	Unit.baseTypes[baseType.name] = baseType
end
Unit.init=|:,args|do
	if self.baseType then
		for _,baseField in ipairs(self.statFields) do
			local field = baseField..'Range'
			if self[field] or self.baseType[field] then
				self[field] = (self[baseField] or vec2()) + (self.baseType[field] or vec2())
			end
		end
	end
	Unit.super.init(self, args)
end
Unit.update=|:|do
	Unit.super.update(self)
	if self.dead then return end
	if not self.client then
		if self.battle then
			if self.battle.currentEnt == self then
				local pathsForEnemies = table()
				for _,enemy in ipairs(self.battle:enemiesOf(self)) do
					if not enemy.dead
					and enemy.army.affiliation ~= self.army.affiliation
					then
						local path, dist = pathSearchToPoint{
							src = self.pos:clone():floor(),
							dst = enemy.pos:clone():floor(),
							bbox = self.battle.bbox,
							entBlocking = |ent|ent.solid and ent.army.affiliation ~= self.army.affiliation,
						}
						pathsForEnemies:insert{
							enemy = enemy,
							path = path,
						}
					end
				end
				if #pathsForEnemies == 0 then
trace'no paths found - ending turn'					
					self:endTurn()
					return
				end
				pathsForEnemies:sort(|a,b| #a.path < #b.path)
				local path = pathsForEnemies[1].path
				if path then
					-- TODO coroutine or something here?
					while #path > 1 do
						self:walk(path:remove(1).dirIndex)
					end
					if #path == 1 then
						self:attackDir(path:remove(1).dirIndex)
					end
					if self.acted or self.movesLeft == 0 or #path == 0 then
						self:endTurn()
					end
				else
					log("*** failed to find path ***")
					self:endTurn()
				end
			end
		else
			if self.wanderIdle 
			and time() > (self.nextMoveTime or 0)
			then
				self:walk(math.random(0,3))
				self.nextMoveTime = time() + 1 + math.random()
			end
		end
	else
		if not self.battle then
			local leader = self.army.leader
			if leader ~= self then
				local i = self.army.ents:find(self)
				assert.gt(i, 1)
				local followme = assert(self.army.ents[i-1])
				--[[ pathfinding is slow
				local followBox = box3(self.pos)
				followBox:stretch(followme.pos)
				followBox.min = followBox.min - 5
				followBox.max = followBox.max + 5

				local path, dist = pathSearchToPoint{
					src = self.pos,
					dst = followme.pos,
					bbox = followBox,
					entBlocking = |ent|ent.solid and ent.army.affiliation ~= self.army.affiliation,
				}
				if #path > 1 then
					self:walk(path:remove(1).dirIndex)
				end
				--]]
				-- [[ just follow a history buffer or something
				self:setPos(followme.pos - dirForIndex[followme.dirIndex])
				self.dirIndex = followme.dirIndex
				--]]
			else	-- only for leader
				-- TODO bbox + touch
				local getEnts = entsAtPos(self.pos)
				if getEnts then
					for _,ent in ipairs(getEnts) do
						if ent.get then
							ent:get(self)
						end
					end
				end
			end
		end
		self:checkBattle()
	end
end
Unit.checkBattle=|:|do
	if self.battle then return end
	local searchRadius = 3
	local closeEnts = entsAtPositions(
		stage:floodFillTiles(
			self.pos,
			box3(
				self.pos - searchRadius,
				self.pos + searchRadius
			)
		)
	)
	closeEnts = closeEnts:filter(|ent|
		ent.canBattle
			and not ent.dead
			and ent.army.affiliation ~= self.army.affiliation
	)
	if #closeEnts > 0 then
		local battleBox = box3(
			(self.pos - Battle.radius):floor(),
			(self.pos + Battle.radius):floor()
		)
		local armies = table()
		local battlePositions
		while true do
			battlePositions = stage:floodFillTiles(self.pos, battleBox)
			local battleEnts = entsAtPositions(battlePositions):filter(|ent|ent.canBattle and not ent.dead)
			local stretchedBBox
			armies = table()
			for _,ent in ipairs(battleEnts) do
				armies:insertUnique(ent.army)
				if not stretchedBBox then
					stretchedBBox = box3(ent.pos, ent.pos)
				else
					stretchedBBox:stretch(ent.pos)
				end
			end
			local size = stretchedBBox:size()
			for _,i in ipairs(vec3.fields) do
				local width = 2 * Battle.radius + 1
				if size[i] < width then
					local diff = width - size[i]
					size[i] = width
					stretchedBBox.min[i] = stretchedBBox.min[i] - math.floor(diff / 2)
					stretchedBBox.max[i] = stretchedBBox.max[i] + math.ceil(diff / 2)
				end
			end
			stretchedBBox.min:floor()
			stretchedBBox.max:floor()
			if not battleBox:contains(stretchedBBox) then
				battleBox:stretch(stretchedBBox)
			else
				break
			end
		end
		Battle{armies=armies, bbox=battleBox}
	end
end
Unit.die=|:|do
	Unit.super.die(self)
	local lastToDie = true
	for _,ent in ipairs(self.army.ents) do
		if ent ~= self and not ent.dead then
			lastToDie = false
			break
		end
	end
	local t = Treasure{
		pos = self.pos,
		army = Army(),
	}
	if lastToDie then
		t.army.gold = self.army.gold
		self.army.gold = 0
	end
	for _,equip in ipairs(self.equipFields) do
		local item = self[equip]
		if item then
			self.army:removeItem(item)
			t.army:addItem(item)
		end
	end
	if lastToDie then
		for i=#self.army.items,1,-1 do
			local item = self.army.items[i]
			self.army:removeItem(item)
			t.army:addItem(item)
		end
	end
end

----------------------- END unit.lua  -----------------------
----------------------- BEGIN player.lua-----------------------
Player = Unit:subclass()
Player.name = 'Player'
Player.baseType = Unit.baseTypes.Human

----------------------- END player.lua  -----------------------
----------------------- BEGIN treasure.lua-----------------------
Treasure = Entity:subclass()
Treasure.name = 'Treasure'
Treasure.solid = false
Treasure.attackable = false
Treasure.zOrder = -.5

Treasure.spriteIndex = 2 | (8 << 10) 
Treasure.spriteSize = vec2(2, 2)

Treasure.init=|:,args|do
	Treasure.super.init(self, args)
	if args.gold then
		self.army.gold = self.army.gold + tonumber(args.gold)
	end
	self.pickupRandom = args.pickupRandom
end

Treasure.get=|:,who|do
	if self.pickupRandom then
		for i=1,math.random(3) do
			local item = items[math.random(#items)]
			self.army:addItem(item(who.level))
		end
	end
	local gottext = table()
	if #self.army.items > 0 then
		gottext:insert(self.army.items:map(|item|item.name):concat', ')
	end
	if self.army.gold > 0 then
		gottext:insert(self.army.gold..' gold')
	end
	if #gottext > 0 then
		log(who.name..' got '..gottext:concat', ')
	end
	for _,item in ipairs(self.army.items) do
		who.army:addItem(item)
	end
	who.army.gold = who.army.gold + self.army.gold
	self.army:deleteAll()
end

----------------------- END treasure.lua  -----------------------
----------------------- BEGIN items.lua-----------------------
local Item = class()
Item.__lt=|a,b|((items:find(getmetatable(a)) or 0)<(items:find(getmetatable(b)) or 0))

local Potion=Item:subclass()
Potion.name='Potion'
Potion.healRange = vec2(20,30)
Potion.init=|:,...|do
	if Potion.super.init then Potion.super.init(self, ...) end
	setFieldsByRange(self, {'heal'})
	self.heal = math.floor(self.heal)
	self.name = self.name .. '(+'..self.heal..')'
end

-- TODO should 'use' let the player pick?
-- or should 'use' just give to the entity using it?
Potion.use=|:,who|do
	who.hp = math.min(who.hp + self.heal, who:stat'hpMax')
end

local Equipment = Item:subclass{
	init=|:,maxLevel|do
		assert(self.baseTypes, "tried to instanciate an equipment of type "..self.name.." with no basetypes")
		local baseTypeOptions = table(self.baseTypes)
		local modifierOptions = table(self.modifiers)
		if maxLevel then
			local filter = |baseType|do
				return not baseType.dropLevel or baseType.dropLevel <= maxLevel
			end
			baseTypeOptions = baseTypeOptions:filter(filter)
			modifierOptions = modifierOptions:filter(filter)
		end
		local baseType = baseTypeOptions[math.random(#baseTypeOptions)]
		local modifier = modifierOptions[math.random(#modifierOptions)]
		self.name = modifier.name
		if self.name ~= '' then self.name = self.name..' ' end
		self.name = self.name..baseType.name
		for _,baseField in ipairs(Entity.statFields) do
			if table.find(self.modifierFields, baseField) then
				local field = baseField..'Range'
				local range = vec2()

				if self[field] then range += self[field] end
				if baseType[field] then range += baseType[field] end
				if modifier[field] then range += modifier[field] end
				self[field] = range
			end
		end
		setFieldsByRange(self,Entity.statFields)
	end,
}

local weaponBaseTypes = {
	{name='Derp', attackRange=5, hitChanceRange=5, dropLevel=0},
	{name='Dagger', attackRange=10, hitChanceRange=10, dropLevel=1},
	{name='Sword', attackRange=15, hitChanceRange=15, dropLevel=2},
	{name='Flail', attackRange=20, hitChanceRange=20, dropLevel=3},
	{name='Axe', attackRange=25, hitChanceRange=25, dropLevel=4},
	{name='Boomerang', attackRange=30, hitChanceRange=30, dropLevel=5},
	{name='Bow', attackRange=35, hitChanceRange=35, dropLevel=6},
	{name='Star', attackRange=40, hitChanceRange=40, dropLevel=7},
	{name='Bow', attackRange=45, hitChanceRange=45, dropLevel=8},
}
for _,weapon in ipairs(weaponBaseTypes) do
	weapon.attackRange = vec2(math.floor(weapon.attackRange * .75), weapon.attackRange)
	weapon.hitChanceRange = vec2(math.floor(weapon.hitChanceRange * .75), weapon.hitChanceRange)
end

local weaponModifiers = {
	{name="Plain ol'"},
	{name='Short', attackRange=vec2(0,5), hitChanceRange=vec2(0,10), dropLevel=0},
	{name='Long', attackRange=vec2(3,8), hitChanceRange=vec2(5,15), dropLevel=5},
	{name='Heavy', attackRange=vec2(3,8), hitChanceRange=vec2(5,15), dropLevel=10},
	{name='Bastard', attackRange=vec2(0,10), hitChanceRange=vec2(10,20), dropLevel=15},
	{name='Demon', attackRange=vec2(20,20), hitChanceRange=vec2(30,35), dropLevel=20},
	{name='Were', attackRange=vec2(20,25), hitChanceRange=vec2(35,45), dropLevel=25},
	{name='Rune', attackRange=vec2(30,35), hitChanceRange=vec2(40,50), dropLevel=30},
	{name='Dragon', attackRange=vec2(30,40), hitChanceRange=vec2(40,50), dropLevel=35},
	{name='Quick', attackRange=vec2(40,45), hitChanceRange=vec2(90,100), dropLevel=40},
}

local defenseModifiers = {
	{name="Cloth", defenseRange=vec2(1,2), hpMaxRange=vec2(1,2), evadeRange=vec2(1,2), dropLevel=0},
	{name="Leather", defenseRange=vec2(2,3), hpMaxRange=vec2(2,3), evadeRange=vec2(2,3), dropLevel=5},
	{name="Wooden", defenseRange=vec2(3,4), hpMaxRange=vec2(3,4), evadeRange=vec2(3,4), dropLevel=10},
	{name="Chain", defenseRange=vec2(3,4), hpMaxRange=vec2(3,4), evadeRange=vec2(3,4), dropLevel=15},
	{name="Plate", defenseRange=vec2(4,6), hpMaxRange=vec2(4,6), evadeRange=vec2(4,6), dropLevel=20},
	{name="Copper", defenseRange=vec2(5,7), hpMaxRange=vec2(5,7), evadeRange=vec2(5,7), dropLevel=25},
	{name="Iron", defenseRange=vec2(7,10), hpMaxRange=vec2(7,10), evadeRange=vec2(7,10), dropLevel=30},
	{name="Bronze", defenseRange=vec2(9,13), hpMaxRange=vec2(9,13), evadeRange=vec2(9,13), dropLevel=35},
	{name="Steel", defenseRange=vec2(12,16), hpMaxRange=vec2(12,16), evadeRange=vec2(12,16), dropLevel=40},
	{name="Silver", defenseRange=vec2(15,21), hpMaxRange=vec2(15,21), evadeRange=vec2(15,21), dropLevel=45},
	{name="Gold", defenseRange=vec2(21,28), hpMaxRange=vec2(21,28), evadeRange=vec2(21,28), dropLevel=50},
	{name="Crystal", defenseRange=vec2(27,37), hpMaxRange=vec2(27,37), evadeRange=vec2(27,37), dropLevel=55},
	{name="Opal", defenseRange=vec2(36,48), hpMaxRange=vec2(36,48), evadeRange=vec2(36,48), dropLevel=60},
	{name="Platinum", defenseRange=vec2(48,64), hpMaxRange=vec2(48,64), evadeRange=vec2(48,64), dropLevel=65},
	{name="Plutonium", defenseRange=vec2(63,84), hpMaxRange=vec2(63,84), evadeRange=vec2(63,84), dropLevel=70},
	{name="Adamantium", defenseRange=vec2(82,110), hpMaxRange=vec2(82,110), evadeRange=vec2(82,110), dropLevel=75},
	{name="Potassium", defenseRange=vec2(108,145), hpMaxRange=vec2(108,145), evadeRange=vec2(108,145), dropLevel=80},
	{name="Osmium", defenseRange=vec2(143,191), hpMaxRange=vec2(143,191), evadeRange=vec2(143,191), dropLevel=85},
	{name="Holmium", defenseRange=vec2(189,252), hpMaxRange=vec2(189,252), evadeRange=vec2(189,252), dropLevel=90},
	{name="Mithril", defenseRange=vec2(249,332), hpMaxRange=vec2(249,332), evadeRange=vec2(249,332), dropLevel=95},
	{name="Aegis", defenseRange=vec2(327,437), hpMaxRange=vec2(327,437), evadeRange=vec2(327,437), dropLevel=100},
	{name="Genji", defenseRange=vec2(432,576), hpMaxRange=vec2(432,576), evadeRange=vec2(432,576), dropLevel=105},
	{name="Pro", defenseRange=vec2(569,759), hpMaxRange=vec2(569,759), evadeRange=vec2(569,759), dropLevel=110},
	{name="Diamond", defenseRange=vec2(750,1000), hpMaxRange=vec2(750,1000), evadeRange=vec2(750,1000), dropLevel=115},
}

local Weapon = Equipment:subclass()
Weapon.name = 'Weapon'
Weapon.equip = 'weapon'
Weapon.baseTypes = weaponBaseTypes
Weapon.modifiers = weaponModifiers
Weapon.modifierFields = {'attack','hitChance'}

local Armor = Equipment:subclass()
Armor.name = 'Armor'
Armor.equip = 'armor'
Armor.baseTypes = {
	{name='Armor'},
}
Armor.modifiers = defenseModifiers
Armor.modifierFields = {'defense','hpMax'}

local Helmet = Equipment:subclass()
Helmet.name = 'Helmet'
Helmet.equip = 'helmet'
Helmet.baseTypes = {
	{name='Helmet'},
}
Helmet.modifiers = defenseModifiers
Helmet.modifierFields = {'defense'}

local Shield = Equipment:subclass()
Shield.name = 'Shield'
Shield.equip = 'shield'
Shield.baseTypes = {
	{name='Buckler'},
	{name='Shield', evadeRange=vec2(5,10)},
}
Shield.modifiers = defenseModifiers
Shield.modifierFields = {'defense','evade'}

items = table{
	Potion,
	Weapon,
	Armor,
	Helmet,
	Shield,
}

for _,item in ipairs(items) do
	items[assert(item.name)] = item
end

----------------------- END items.lua  -----------------------
----------------------- BEGIN monster.lua-----------------------
Monster = Unit:subclass()
Monster.wanderIdle = true
Monster.init=|:,...|do
	local smallest
	for _,baseType in ipairs(Unit.baseTypes) do
		local v = -math.log(baseType.weight)
		smallest = math.min(smallest or v, v)
	end
	local weight = 0
	for _,baseType in ipairs(Unit.baseTypes) do
		weight = weight + (-math.log(baseType.weight) - smallest)
	end
	weight = math.random() * weight
	for _,baseType in ipairs(Unit.baseTypes) do
		weight = weight - (-math.log(baseType.weight) - smallest)
		if weight < 0 then
			self.baseType = baseType
			break
		end
	end
	self.name = self.baseType.name
	Monster.super.init(self, ...)
	self.army.gold = self.army.gold + (math.random(11) - 1) * 10
end

----------------------- END monster.lua  -----------------------
----------------------- BEGIN ui.lua-----------------------
-- divide 8 cuz font size is 8
UI=class()
UI.size = vec2(60, 34)	-- TODO use aspect ratio? meh
UI.bbox=box2(1, UISize)
--	center=(UISize/2):ceil(),
-- used for both game and ui
UI.drawWindow=|:,b|do
	local mins = b.min
	local maxs = b.max
	drawbrush(
		1,								-- brush #
		8*(mins.x-.5), 8*(mins.y-.5),	-- screen pos
		math.max(2, maxs.x - mins.x),	-- tiles wide
		math.max(2, maxs.y - mins.y),	-- tiles high
		nil,							-- orientation
		nil,							-- draw16x16
		8)								-- sheetBlobIndex
end

ui=UI()

----------------------- END ui.lua  -----------------------
----------------------- BEGIN view.lua-----------------------
View=class()

View.init=|:|do
	self.zNear = 1
	self.zFar = 1000
	self.dist = 5
	self.alt = 7
	self.tiltUpAngle = 45
	self.angle = 90
	self.destAngle = self.angle
	self.center = vec3()
end

View.setup=|:|do
	local deltaAngle = self.destAngle - self.angle
	if math.abs(deltaAngle) > 1 then
		self.angle += deltaAngle * .1
	else
		self.destAngle %= 360
		self.angle = self.destAngle
	end

	local screenWidth, screenHeight = getScreenSize()
	local ar = screenWidth / screenHeight

	local fwdx = math.cos(math.rad(self.angle))
	local fwdy = math.sin(math.rad(self.angle))
	local viewX = self.center.x - self.dist * fwdx
	local viewY = self.center.y - self.dist * fwdy
	local viewZ = self.center.z + self.alt
	matfrustum(
		-ar * self.zNear,
		ar * self.zNear,
		-self.zNear,
		self.zNear,
		self.zNear,
		self.zFar
	)
	matscale(-1, 1, 1)	-- go from lhs to rhs coord system
	matlookat(
		viewX, viewY, viewZ,
		viewX + fwdx * math.sin(math.rad(self.tiltUpAngle)),
		viewY + fwdy * math.sin(math.rad(self.tiltUpAngle)),
		viewZ - math.cos(math.rad(self.tiltUpAngle)),	-- TODO pick a 60' slope to match above
		0, 0, 1
	)
	matscale(1/16, 1/16, 1/16)
end

-- used for drawing borders around battles etc
View.drawBorder=|:,b|do
	matpush()
	mattrans(0,0,1)
	rectb(
		16 * b.min.x,
		16 * b.min.y,
		16 * (b.max.x - b.min.x + 1),
		16 * (b.max.y - b.min.y + 1),
		colors.white
	)
	matpop()
end

----------------------- END view.lua  -----------------------
----------------------- BEGIN client.lua-----------------------
Client = class()
Client.maxArmySize=4

WindowLine=class{
	text='',
	init=|:,args|do
		if type(args) == 'string' then args = {text=args} end
		self.text = args.text
		self.cantSelect = args.cantSelect
		self.onSelect = args.onSelect
	end,
}

Window=class{
	init=|:,args|do
		self.fixed = args.fixed
		self.currentLine = 1
		self.firstLine = 1
		self.pos = (args.pos or vec2(1,1)):clone()
		self.size = (args.size or vec2(1,1)):clone()
		self:refreshBorder()
		self:setLines(args.lines or {})
	end,
	setPos=|:,pos|do
		self.pos:set(assert(pos))
		self:refreshBorder()
	end,
	refreshBorder=|:|do
		self.border = box2(self.pos, self.pos + self.size - 1)
	end,
	setLines=|:,lines|do
		self.lines = table.map(lines, |line|((WindowLine(line))))
		self.textWidth = 0
		self.selectableLines = table()
		for index,line in ipairs(self.lines) do
			self.textWidth = math.max(self.textWidth, #line.text)
			line.row = index
			if not line.cantSelect then
				self.selectableLines:insert(line)
			end
		end
		if not self.fixed then
			self.size = (vec2(self.textWidth + 1, #self.lines) + 2):clamp(ui.bbox)
			self:refreshBorder()
		end
	end,
	moveCursor=|:,ch|do
		if #self.selectableLines == 0 then
			self.currentLine = 1
		else
			if ch == 'down' then
				self.currentLine = self.currentLine % #self.selectableLines + 1
			elseif ch == 'up' then
				self.currentLine = (self.currentLine - 2) % #self.selectableLines + 1
			end
			local row = self.selectableLines[self.currentLine].row
			if row < self.firstLine then
				self.firstLine = row
			elseif row > self.firstLine + (self.size.y - 3) then
				self.firstLine = row - (self.size.y - 3)
			end
		end
	end,
	chooseCursor=|:|do
		if #self.selectableLines > 0 then
			self.currentLine = (self.currentLine - 1) % #self.selectableLines + 1
			local line = self.selectableLines[self.currentLine]
			if line.onSelect then line.onSelect() end
		end
	end,
	draw=|:|do
		ui:drawWindow(self.border)
		local box = box2(self.border.min+1, self.border.max-1)
		local cursor = box.min:clone()
		local i = self.firstLine
		while cursor.y < self.border.max.y
		and i <= #self.lines
		do
			local line = self.lines[i]
			con.locate(cursor:unpack())
			if not self.noInteraction
			and line == self.selectableLines[self.currentLine]
			then
				con.write'>'
			else
				con.write' '
			end
			con.write(line.text)
			cursor.y += 1
			i += 1
		end
	end,
}

DoneWindow=Window:subclass{
	refresh=|:,text|do
		self:setLines{text}
	end,
}

QuitWindow=Window:subclass{
	init=|:,args|do
		local client = args!.client
		QuitWindow.super.init(self, args)
		self:setLines{
			{text='Quit?', cantSelect=true},
			{text='-----', cantSelect=true},
			{text='Yes', onSelect=||do
				-- TODO exit to title or something
			end},
			{text='No', onSelect=||client:popState()},
		}
	end,
}

ClientBaseWindow=Window:subclass{
	init=|:,args|do
		ClientBaseWindow.super.init(self, args)
		self.client = args!.client
		self.army = self.client.army
	end,
}

MoveFinishedWindow=ClientBaseWindow:subclass{
	refresh=|:|do
		local lines = table()
		local solidfound
		for _,e in ipairs(entsAtPos(self.client.army!.currentEnt.pos)) do
			if e ~= self.client.army!.currentEnt and e.solid then
				solidfound = true
				break
			end
		end
		if not solidfound then
			lines:insert{
				text = 'Ok',
				onSelect = ||do
					self.client.army!.currentEnt.movesLeft = 0
					self.client:popState()
					self.client:popState()
				end,
			}
		end
		lines:insert{
			text='Cancel',
			onSelect=||do
				local currentEnt=self.client.army!.currentEnt
				currentEnt:setPos(currentEnt.turnStartPos + vec3(.5, .5, 0))
				currentEnt.movesLeft = currentEnt:stat'move'
				self.client:popState()
				self.client:popState()
			end,
		}
		self:setLines(lines)
	end,
}

MapOptionsWindow=ClientBaseWindow:subclass{
	init=|:,args|do
		MapOptionsWindow.super.init(self, args)
		self:refresh()
	end,
	refresh=|:|do
		local lines = table()
		lines:insert{
			text = 'Status',
			onSelect = ||self.client:pushState(Client.armyCmdState),
		}
		lines:insert{
			text = 'Inspect',
			onSelect = ||self.client:pushState(Client.inspectCmdState),
		}
		if #self.client.army.ents < Client.maxArmySize then
			lines:insert{
				text = 'Recruit',
				onSelect = ||do
					if #self.client.army.ents < Client.maxArmySize then
						self.client:pushState(Client.recruitCmdState)
					end
				end,
			}
		end
		--[[ TODO quit-to-title
		lines:insert{
			text = 'Quit',
			onSelect = ||self.client:pushState(Client.quitCmdState),
		}
		--]]
		lines:insert{
			text = 'Done',
			onSelect = ||self.client:popState(),
		}
		self:setLines(lines)
	end,
}

refreshWinPlayers=|client|do
	local player = client.army.ents[client.armyWin.currentLine]
	for _,field in ipairs{'statWin','equipWin','itemWin'} do
		local win = client[field]
		win.player = player
	end
end

ArmyWindow=ClientBaseWindow:subclass{
	refresh=|:|do
		local lines = table()
		for _,ent in ipairs(self.army.ents) do
			lines:insert(ent.name)
		end
		self:setLines(lines)
	end,
	moveCursor=|:,ch|do
		ArmyWindow.super.moveCursor(self, ch)
		refreshWinPlayers(self.client)
		self.client.statWin:refresh()
	end,
}

local shorthandStat={
	level='Lv. ',
	exp='Exp.',
	hpMax='HP  ',
	speed='Spd.',
	attack='Atk.',
	defense='Def.',
	hitChance='Hit%',
	evade='Ev.%',
}
StatWindow=ClientBaseWindow:subclass{
	noInteraction=true,
	refresh=|:,field,equip|do
		local recordStats=|dest|do
			local stats=table()
			for _,field in ipairs(self.player.statFields) do
				stats[field]=self.player:stat(field)
			end
			return stats
		end
		local currentStats=recordStats()
		local equipStats
		if field then
			local lastEquip=self.player[field]
			self.player[field]=equip
			equipStats=recordStats()
			self.player[field]=lastEquip
		end
		local lines=table()
		for _,field in ipairs(self.player.statFields) do
			local fieldName=shorthandStat[field]or field
			local value=currentStats[field]
			if equipStats and equipStats[field] then
				local dif=equipStats[field] - currentStats[field]
				if dif ~= 0 then
					local sign=dif>0 and'+'or''
					value='('..sign..dif..')'
				end
			end
			if self.client.army.battle and field == 'hpMax' then
				value=self.player.hp..'/'..value
			end
			local s=fieldName..' '..value
			lines:insert(s)
		end
		lines:insert('gold '..self.client.army.gold)

		self:setLines(lines)
	end,
}

local shorthandFields={
	weapon='\132',
	shield='\141',
	armor='\143',
	helmet='\142',
}
EquipWindow=ClientBaseWindow:subclass{
	refresh=|:|do
		local lines=table()
		local width=0
		for _,field in ipairs(self.player.equipFields) do
			local fieldName=shorthandFields[field]or field
			width=math.max(width, #fieldName)
		end
		for _,field in ipairs(self.player.equipFields) do
			local fieldName=shorthandFields[field]or field
			local s=(' '):rep(width - #fieldName)..fieldName..': '
			local equip=self.player[field]
			if equip then
				s..=equip.name
			else
				s..='[Empty]'
			end
			lines:insert(s)
		end
		self:setLines(lines)
	end,
}

local refreshEquipStatWin=|client|do
	local item=client.itemWin.items[client.itemWin.currentLine]
	if item then
		local field=client.itemWin.player.equipFields![client.equipWin.currentLine]
		if field then
			client.statWin:refresh(field, item)
		end
	end
end

ItemWindow=ClientBaseWindow:subclass{
	moveCursor=|:,ch|do
		ItemWindow.super.moveCursor(self, ch)
		if self.client.cmdstate==Client.chooseEquipCmdState then
			refreshEquipStatWin(self.client)
		end
	end,
	chooseCursor=|:|do
		local client = self.client
		ItemWindow.super.chooseCursor(self)
		if client.cmdstate==Client.chooseEquipCmdState then
			local player=client.equipWin.player
			local field=player.equipFields![client.equipWin.currentLine]
			local equip=client.itemWin.items[client.itemWin.currentLine]
			if player[field] == equip then
				player[field]=nil
			else
				player[field]=equip
			end
			client.equipWin:setPos(vec2(client.statWin.border.max.x+1, client.statWin.border.min.y))
			client.equipWin:refresh()
			client.itemWin:refresh(|item|do
				if item.equip ~= field then return false end
				for _,p2 in ipairs(client.army.ents) do
					if p2 ~= player then
						for _,f2 in ipairs(p2.equipFields) do
							if p2[f2] == item then return false end
						end
					end
				end
				return true
			end)
			--client.itemWin:setPos(vec2(client.equipWin.border.max.x+1, client.equipWin.border.min.y))
			client.itemWin:setPos(vec2(client.equipWin.border.min.x, client.equipWin.border.max.y+1))
			refreshEquipStatWin(client)
		end
	end,
	refresh=|:,filter|do
		local lines=table()
		self.items=table()
		for _,item in ipairs(self.client.army.items) do
			local good=true
			if filter then good=filter(item) end
			if good then
				self.items:insert(item)
				lines:insert(item.name)
			end
		end
		for _,player in ipairs(self.client.army.ents) do
			for _,field in ipairs(player.equipFields) do
				if player[field] then
					local index=self.items:find(player[field])
					if index then lines[index]=lines[index] .. ' (E)' end
				end
			end
		end
		self:setLines(lines)
	end,
}

PlayerWindow=ClientBaseWindow:subclass{
	init=|:,args|do
		PlayerWindow.super.init(self, args)
		self:setLines{
			{
				text='Equip',
				onSelect=||self.client:pushState(Client.equipCmdState),
			},
			{
				text='Use',
				onSelect=||self.client:pushState(Client.itemCmdState),
			},
			{
				text='Drop',
				onSelect=||self.client:pushState(Client.dropItemCmdState),
			},
		}
	end,
}

BattleWindow=ClientBaseWindow:subclass{
	refresh=|:|do
		local client=self.client
		local currentEnt=client.army.currentEnt
		local lines=table()

-- TODO in the original this isn't reached, why is it now?
if not currentEnt then
	self:setLines(lines)
	return
end

		if currentEnt.movesLeft > 0 then
			lines:insert{
				text='Move',
				onSelect=||client:pushState(Client.battleMoveCmdState),
			}
		end
		if not currentEnt.acted then
			lines:insert{
				text='Attack',
				onSelect=||client:pushState(Client.attackCmdState),
			}
			if #client.army.items > 0 then
				lines:insert{
					text='Use',
					onSelect=||client:pushState(Client.itemCmdState),
				}
			end
		end
		local getEnt
		for _,ent in ipairs(entsAtPos(currentEnt.pos)) do
			if ent.get then
				getEnt=true
				break
			end
		end
		if getEnt then
			lines:insert{
				text='Get',
				onSelect=||do
					for _,ent in ipairs(entsAtPos(currentEnt.pos)) do
						if ent.get then
							currentEnt.movesLeft=0
							ent:get(currentEnt)
						end
					end
				end,
			}
		end
		lines:insert{
			text='End Turn',
			onSelect=||currentEnt:endTurn(),
		}
		lines:insert{
			text='Party',
			onSelect=||client:pushState(Client.armyCmdState),
		}
		lines:insert{
			text='Inspect',
			onSelect=||self.client:pushState(Client.inspectCmdState),
		}
		--[[ TODO quit-to-title
		lines:insert{
			text = 'Quit',
			onSelect = ||client:pushState(Client.quitCmdState),
		}
		--]]
		self:setLines(lines)
	end,
}


local cmdPopState={
	name='Done',
	exec=|client,cmd,ch|client:popState(),
}

local makeCmdPushState=|name,state,disabled|do
	assert(state)
	return {
		name=name,
		exec=|:,cmd,ch|self:pushState(state),
		disabled=disabled,
	}
end

local makeCmdWindowMoveCursor=|winField|do
	return {
		name='Scroll',
		exec=|client,cmd,ch|do
			local win=assert(client[winField])
			win:moveCursor(ch)
		end,
	}
end

local makeCmdWindowChooseCursor=|winField|do
	return {
		name='Choose',
		exec=|client,cmd,ch|do
			local win=assert(client[winField])
			win:chooseCursor()
		end,
	}
end

local cmdMove={
	name='Move',
	exec=|client,cmd,ch|do
		local dirIndex = (dirIndexForName[ch]  + math.round(client.view.destAngle / 90) - 1) & 3
		if not client.army.battle then
			client.army.leader:walk(dirIndex)
		else
			client.army!.currentEnt:walk(dirIndex)
		end
	end,
}

local refreshStatusToInspect=|client|do
	local ents=entsAtPos(client.inspectPos)
	if #ents>0 then
		local ent=ents[tstamp()%#ents+1]
		client.statWin.player=ent
		client.statWin:refresh()
	else
		client.statWin:setLines{'>Close'}
	end
end

local cmdInspectMove={
	name='Move',
	exec=|client,cmd,ch|do
		local view = client.view
		local dirIndex = (dirIndexForName[ch] + math.round(view.destAngle / 90) - 1) & 3
		client.inspectPos += dirForIndex[dirIndex]
		-- move down until solid
		while true do
			local blockType = stage:getBlockType(client.inspectPos)
			if blockType and not blockType.solid then
				client.inspectPos.z -= 1
			else
				break
			end
		end
		-- if inspect tile is solid then move it up until it's not ...
		while true do
			local blockType = stage:getBlockType(client.inspectPos)
			if blockType and blockType.solid then
				client.inspectPos.z += 1
			else
				break
			end
		end
		refreshStatusToInspect(client)
	end,
}


Client.inspectCmdState={
	cmds={
		up=cmdInspectMove,
		down=cmdInspectMove,
		left=cmdInspectMove,
		right=cmdInspectMove,
		ok=cmdPopState,
	},
	enter=|client, state|do
		client.inspectPos = client.army.leader.pos:clone():floor()
		client.statWin:setPos(vec2(1,1))
		refreshStatusToInspect(client)
	end,
	draw3D=|client, state|do
		if (time() * 10) % 2 < 1 then
			local x,y,z = client.inspectPos:unpack()
			matpush()
			mattrans(x * 16, y * 16, z * 16 + 1)
			rect(0, 0, 16, 16, colors.white)
			matpop()
		end
	end,
	draw=|client, state|do
		client.statWin:draw()
	end,
}

Client.chooseEquipCmdState={
	cmds={
		left=cmdPopState,
		up=makeCmdWindowMoveCursor'itemWin',
		down=makeCmdWindowMoveCursor'itemWin',
		ok=makeCmdWindowChooseCursor'itemWin',
	},
	enter=|client, state|do
		local player=client.equipWin.player
		local field=player.equipFields![client.equipWin.currentLine]
		client.itemWin:refresh(|item|do
			if item.equip ~= field then return false end
			for _,p2 in ipairs(client.army.ents) do
				if p2 ~= player then
					for _,f2 in ipairs(p2.equipFields) do
						if p2[f2] == item then return false end
					end
				end
			end
			return true
		end)
		client.itemWin.currentLine=1
		if player[field] then
			client.itemWin.items:find(player[field])
		end
		refreshEquipStatWin(client)
		client.itemWin:setPos(vec2(client.equipWin.border.min.x, client.equipWin.border.max.y+1))
	end,
	draw=|client, state|do
		client.itemWin:draw()
	end,
}

Client.equipCmdState={
	cmds={
		left=cmdPopState,
		up=makeCmdWindowMoveCursor'equipWin',
		down=makeCmdWindowMoveCursor'equipWin',
		right=makeCmdPushState('Choose', Client.chooseEquipCmdState),
		ok=makeCmdPushState('Choose', Client.chooseEquipCmdState),
		menu=cmdPopState,
	},
	enter=|client, state|do
		client.statWin:refresh()
		client.equipWin:setPos(vec2(client.statWin.border.max.x+1, client.statWin.border.min.y))
		client.equipWin:refresh()
	end,
	draw=|client, state|do
		client.statWin:draw()
		client.equipWin:draw()
	end,
}

Client.itemCmdState={
	cmds={
		up=makeCmdWindowMoveCursor'itemWin',
		down=makeCmdWindowMoveCursor'itemWin',
		left=cmdPopState,
		ok={
			name = 'Use',
			exec=|client,cmd,ch|do
				local player = client.itemWin.player
				if #client.itemWin.items == 0 then return end
				client.itemWin.currentLine = (client.itemWin.currentLine - 1) % #client.itemWin.items + 1
				local item=client.itemWin.items[client.itemWin.currentLine]
				if item.use then
					-- TODO action or something
					item:use(client.army.currentEnt)
					player.army:removeItem(item)
					client.itemWin:refresh()
				end
			end,
		},
	},
	enter=|client,state|do
		client.itemWin:setPos(vec2(1,1))
		client.itemWin:refresh()
	end,
	draw=|client,state|do
		client.itemWin:draw()
	end,
}

Client.dropItemCmdState={
	cmds={
		up=makeCmdWindowMoveCursor'itemWin',
		down=makeCmdWindowMoveCursor'itemWin',
		left=cmdPopState,
		ok={
			name='Drop',
			exec=|client, cmd, ch|do
				if #client.army.items == 0 then return end
				client.itemWin.currentLine=(client.itemWin.currentLine - 1) % #client.army.items + 1
				local item=client.itemWin.items[client.itemWin.currentLine]
				client.army:removeItem(item)
				if #client.army.items > 0 then
					client.itemWin.currentLine=(client.itemWin.currentLine - 1) % #client.army.items + 1
				end
				client.itemWin:refresh()
			end,
		},
	},
	enter=|client,state|do
		client.itemWin:setPos(vec2(1,1))
		client.itemWin:refresh()
	end,
	draw=|client,state|do
		client.itemWin:draw()
	end,
}

Client.playerCmdState={
	cmds={
		left=cmdPopState,
		up=makeCmdWindowMoveCursor'playerWin',
		down=makeCmdWindowMoveCursor'playerWin',
		right=makeCmdWindowChooseCursor'playerWin',
		ok=makeCmdWindowChooseCursor'playerWin',
	},
	enter=|client,state|do
		client.playerWin:setPos(vec2(client.statWin.border.max.x+3, client.statWin.border.min.y+1))
	end,
	draw=|client,state|do
		client.playerWin:draw()
	end,
}

Client.armyCmdState={
	cmds={
		left=cmdPopState,
		up=makeCmdWindowMoveCursor'armyWin',
		down=makeCmdWindowMoveCursor'armyWin',
		right=makeCmdPushState('Player', Client.playerCmdState),
		ok=makeCmdPushState('Player', Client.playerCmdState),
	},
	enter=|client, state|do
		refreshWinPlayers(client)
		client.statWin:refresh()
		client.armyWin:setPos(vec2(client.statWin.border.max.x+1, client.statWin.border.min.y))
		client.armyWin:refresh()
		game.paused=true
	end,
	draw=|client, state|do
		game.paused=false
		client.statWin:draw()
		client.armyWin:draw()
	end,
}

local cmdRecruit={
	name='Recruit',
	exec=|client, cmd, ch|do
		if #client.army.ents >= Client.maxArmySize then
			log("party is full")
		else
			local view = client.view
			local dirIndex = (dirIndexForName[ch] + math.round(view.destAngle / 90) - 1) & 3
			local pos = client.army.leader.pos + dirForIndex[dirIndex]
			if stage.bbox:contains(pos) then
				local armies=table()
				for _,ent in ipairs(entsAtPos(pos)) do
					if ent.army ~= client.army
					and ent.army.affiliation == client.army.affiliation
					then
						armies:insertUnique(ent.army)
					end
				end

				-- TODO what was this supposed to do, because I'm glad it's not doing anything...
				if #armies then
					for _,army in ipairs(armies) do
						client.army:addArmy(army)
					end
				end
			end
		end
		client:popState()
	end,
}

Client.recruitCmdState={
	cmds={
		up=cmdRecruit,
		down=cmdRecruit,
		left=cmdRecruit,
		right=cmdRecruit,
		ok=cmdPopState,
	},
	enter=|client, state|do
		client.doneWin:refresh'Cancel'
		client.doneWin:setPos(vec2(1,1))
	end,
	draw=|client, state|do
		client.doneWin:draw()
	end,
}

Client.mapOptionsCmdState={
	cmds={
		left=cmdPopState,
		up=makeCmdWindowMoveCursor'mapOptionsWin',
		down=makeCmdWindowMoveCursor'mapOptionsWin',
		right=makeCmdWindowChooseCursor'mapOptionsWin',
		ok=makeCmdWindowChooseCursor'mapOptionsWin',
	},
	enter=|client, state|do
		client.mapOptionsWin:setPos(vec2(1,1))
		client.mapOptionsWin:refresh()
	end,
	draw=|client, state|do
		client.mapOptionsWin:refresh()
		client.mapOptionsWin:draw()
	end,
}

Client.mainCmdState={
	--[[ handle button-press only ...
	cmds={
		up=cmdMove,
		down=cmdMove,
		left=cmdMove,
		right=cmdMove,
		ok=makeCmdPushState('Party', Client.mapOptionsCmdState),
	},
	--]]
	-- [[ handle button-down ...
	update=|client, state|do
		-- don't do walk when in battle ... or assert false?
		local army = client.army
		if army.battle then return end
		local ent = army.leader

		local walkSpeed = ent.walkSpeed * dt
		ent.walking = false
		local view = client.view
		local newpos = ent.pos:clone()
		if btn'up' then
			ent.dirIndex = (dirIndexForName.up + math.round(view.destAngle / 90) - 1) & 3
			newpos += walkSpeed * dirForIndex[ent.dirIndex]
			ent.walking = true
		end
		if btn'down' then
			ent.dirIndex = (dirIndexForName.down + math.round(view.destAngle / 90) - 1) & 3
			newpos += walkSpeed * dirForIndex[ent.dirIndex]
			ent.walking = true
		end
		if btn'left' then
			ent.dirIndex = (dirIndexForName.left + math.round(view.destAngle / 90) - 1) & 3
			newpos += walkSpeed * dirForIndex[ent.dirIndex]
			ent.walking = true
		end
		if btn'right' then
			ent.dirIndex = (dirIndexForName.right + math.round(view.destAngle / 90) - 1) & 3
			newpos += walkSpeed * dirForIndex[ent.dirIndex]
			ent.walking = true
		end
		if ent.walking then
			local blockType = stage:getBlockType(newpos)
			if blockType and not blockType.solid then
				ent.pos:set(newpos)
			end
		end
		if btnp'x' then	-- aka cmd 'menu'
			local cmd = makeCmdPushState('Party', Client.mapOptionsCmdState)
			flip()	-- wait one frame for btnp to stop
			cmd.exec(client, cmd, 'menu')
		end
		
		if ent.onground and btnp'b' then
			ent.jumpTime = time()
		end

		if ent.jumpTime then
			local jumpDuration = .0334
			local jumpAccel = 10 * dt
			if time() < ent.jumpTime + jumpDuration and btn'b' then
				ent.vel.z += jumpAccel
			else
				ent.jumpTime = nil
			end
		end
	
		-- ok here's me doing falling, just for the client
		-- TODO this somewhere else and maybe for more things
		local grav = -2 * dt
		ent.vel.z += grav
		ent.onground = false
		ent.pos.z += ent.vel.z
		if ent.pos.z < 0 then
			ent.pos.z = 0
			ent.vel.z = 0
			ent.onground = true
		else
			-- TODO ... do we bother tri collide with the voxel mesh?
			-- or store a single slope plane?
			-- should I save the solid-side info in the mesh3d?
			local blockType = stage:getBlockType(ent.pos)
			if blockType and blockType.solid then
				ent.pos.z = math.ceil(ent.pos.z)
				ent.vel.z = 0
				ent.onground = true
			end
		end
	end,
	--]]
}

local cmdAttack={
	name='Attack',
	exec=|client, cmd, ch|do
		local dirIndex = (dirIndexForName[ch]  + math.round(client.view.destAngle / 90) - 1) & 3
		client.army!.currentEnt:attackDir(dirIndex)
		client:popState()
	end,
}

Client.attackCmdState={
	cmds={
		up=cmdAttack,
		down=cmdAttack,
		left=cmdAttack,
		right=cmdAttack,
		ok=cmdPopState,
	},
	enter=|client, state|do
		client.doneWin:refresh'Cancel'
		client.doneWin:setPos(vec2(1,1))
	end,
	draw=|client, state|do
		client.doneWin:draw()
	end,
}

Client.battleMoveCmdFinishedState={
	cmds={
		up=makeCmdWindowMoveCursor'moveFinishedWin',
		down=makeCmdWindowMoveCursor'moveFinishedWin',
		ok=makeCmdWindowChooseCursor'moveFinishedWin',
	},
	draw=|client, state|do
		client.moveFinishedWin:refresh()
		client.moveFinishedWin:draw()
	end,
}

local cmdMoveDone={
	name='Done',
	exec=|client, cmd, ch|do
		client:pushState(Client.battleMoveCmdFinishedState)
	end,
}

Client.battleMoveCmdState={
	cmds={
		up=cmdMove,
		down=cmdMove,
		left=cmdMove,
		right=cmdMove,
		ok=cmdMoveDone,
	},
	enter=|client, state|do
		client.doneWin:refresh'Done'
		client.doneWin:setPos(vec2(1,1))
	end,
	draw=|client, state|do
		client.doneWin:draw()
	end,
}

Client.battleCmdState={
	cmds={
		up=makeCmdWindowMoveCursor'battleWin',
		down=makeCmdWindowMoveCursor'battleWin',
		ok=makeCmdWindowChooseCursor'battleWin',
	},
	enter=|client, state|do
		client.battleWin:setPos(vec2(1,1))
	end,
	draw=|client, state|do
		client.battleWin:refresh()
		client.battleWin:draw()
	end,
}

Client.quitCmdState={
	cmds={
		left=cmdPopState,
		up=makeCmdWindowMoveCursor'quitWin',
		down=makeCmdWindowMoveCursor'quitWin',
		ok=makeCmdWindowChooseCursor'quitWin',
	},
	draw=|client,state| client.quitWin:draw(),
}

Client.setState=|:,state|do
	if self.cmdstate and self.cmdstate.exit then
		self.cmdstate.exit(self, self.cmdstate)
	end
	self.cmdstate=state
	if self.cmdstate and self.cmdstate.enter then
		self.cmdstate.enter(self, self.cmdstate)
	end
end

Client.removeToState=|:,state|do
	assert(state)
	if state == self.cmdstate then return end
	local i=assert(self.cmdstack:find(state))
	for i=i,#self.cmdstack do
		self.cmdstack[i]=nil
	end
	self.cmdstate=state
end

Client.pushState=|:,state|do
	assert(state)
	self.cmdstack:insert(self.cmdstate)
	self:setState(state)
end

Client.popState=|:|do
	self:setState(self.cmdstack:remove())
end

Client.processCmdState=|:,state|do
	local ch
	if btnp'up' then
		ch='up'
	elseif btnp'down' then
		ch='down'
	elseif btnp'left' then
		ch='left'
	elseif btnp'right' then
		ch='right'
--	elseif btnp'a' then
--		ch='idk'
	elseif btnp'b' then
		ch='ok'
	elseif btnp'x' then
		ch='menu' -- equipCmdState has 'menu'
	else
		return
	end
	if self.dead then
		if self.cmdstate ~= Client.quitCmdState then
			self:pushState(Client.quitCmdState)
		end
	end
	if self.dead and self.cmdstate ~= Client.quitCmdState then return end
	if state and state.cmds then
		local cmd = state.cmds[ch]
		if cmd then
			if not (cmd.disabled and cmd.disabled(self, cmd)) then
				cmd.exec(self, cmd, ch)
			end
		end
	end
end

Client.init=|:|do
	self.view = View()
	self.army = ClientArmy(self)
	self.cmdstack = table()
	self.armyWin = ArmyWindow{client=self}
	self.statWin = StatWindow{client=self}
	self.equipWin = EquipWindow{client=self}
	self.itemWin = ItemWindow{client=self}
	self.quitWin = QuitWindow{client=self}
	self.playerWin = PlayerWindow{client=self}
	self.battleWin = BattleWindow{client=self}
	self.doneWin = DoneWindow{client=self}
	self.mapOptionsWin = MapOptionsWindow{client=self}
	self.moveFinishedWin = MoveFinishedWindow{client=self}
	self:setState(Client.mainCmdState)
end

Client.update=|:|do
	if btn'y' then
		if btnp'left' then
			self.view.destAngle += 90
		elseif btnp'right' then
			self.view.destAngle -= 90
		end
	else
		if self.cmdstate and self.cmdstate.update then
			self.cmdstate.update(self, self.cmdstate)
		end
		self:processCmdState(self.cmdstate)
	end
end

Client.render=|:|do
	local view = self.view

	cls(colors.black)
	matident()

	-- TODO change input to 3D
	do
		local src
		if self.army.currentEnt then
			src = self.army.currentEnt.pos
		else
			src = self.army.leader.pos
		end
		view.center:set(src:unpack())
	end
	view:setup()

	--[[ floor?
	map(0, 0, 32, 32, 0, 0, 0, true, 8)
	--]]
	-- [[
	matpush()
	matscale(16, 16, 16)
	voxelmap(stage.index, 8)
	matpop()
	--]]

	for _,ent in ipairs(ents) do
		ent:draw(self)
	end

	for _,battle in ipairs(battles) do
		view:drawBorder(battle.bbox)
	end

	if self.cmdstate and self.cmdstate.draw3D then
		self.cmdstate.draw3D(self, self.cmdstate)
	end

	matident()

	local aspectRatio = getAspectRatio()
	UI.size.y = UI.size.x / aspectRatio
	UI.bbox.max:set(UI.size)

	matortho(0, UI.size.x * 8, 0, UI.size.y * 8)
	cls(nil, true)

	local y = 1
	local printright=|s|do
		if s then
			con.locate(ui.size.x+2,y)
			con.write(s)
		end
		y += 1
	end

	if self.army.battle then
		printright'Battle:'
		printright'-------'
		for _,ent in ipairs(self.army.ents) do
			printright('hp '..ent.hp..'/'..ent:stat'hpMax')
			printright('move '..ent.movesLeft..'/'..ent:stat'move')
			printright('ct '..ent.ct..'/100')
			printright()
		end
	end

	printright'Commands:'
	printright'---------'

	if self.cmdstate and self.cmdstate.cmds then
		for k,cmd in pairs(self.cmdstate.cmds) do
			if not (cmd.disabled and cmd.disabled(self, cmd)) then
				printright(k..' = '..cmd.name)
			end
		end
	end

	for _,state in ipairs(self.cmdstack) do
		if state and state.draw then
			state.draw(self, state)
		end
	end
	if self.cmdstate and self.cmdstate.draw then
		self.cmdstate.draw(self, self.cmdstate)
	end

	log:render()
end

----------------------- END client.lua  -----------------------

game = {
	time = 0,
	done = false,
	paused = false,
}

ents = table()
battles = table()

local findPos=||do
	for try=1,100 do
		local pos = stage.standPos:pickRandom()
		if #entsAtPos(pos) == 0 then return pos + vec3(.5, .5, 0) end
	end
error'failed to find a place to stand'
end

--[[
for i=1,10 do
	local e = Monster{
		pos = findPos(),
		army = Army{affiliation='evil'..math.random(4)},
	}
end
--]]

-- TODO enumerate stand-able-surfaces, or flood-fill by movement ...
for i=1,10 do
	local e = Treasure{
		pos = findPos(),
		gold = math.random(100) + 10,
		army = Army(),
		pickupRandom = true,
	}
end

for i=1,20 do
	local e = Player{
		pos = findPos(),
		gold = math.random(10),
		spriteChar = math.random(0, 21),
		army = Army{
			affiliation='good',	-- TODO more affiliations than this, like teams
		},
	}
end


clients={}	-- key = connID
onconnect=|connID|do
	local client = Client()
	clients[connID] = client

	client.army.affiliation = 'good'

	Player{
		pos = findPos(),
		army = client.army,
		spriteChar = math.random(0, 21),
	}
end

--[[
client vs server separation:
draw() is run serverside, per-connection.
--]]
draw=|connID, ...|do
	local client = clients[connID]
	if not client then
		trace'I LOST THE PLAYER'
		return
	end

	-- can the connPlayers change mid game?  I think ...
	if not client.n9playerIndexes then
		client.n9playerIndexes = table()
		for i=1,select('#', ...) do
			client.n9playerIndexes[i] = select(i, ...)
		end
	end

	client:update()
	client:render()
end

update=||do
	game.time = game.time + 1
	if not game.paused then
		for _,ent in ipairs(ents) do
			ent:update()
		end

		for _,battle in ipairs(battles) do
			battle:update()
		end
	end
end

local _9patch = |x,y,w,h, ul, u, c|
	-- corners
	x == 0 and y == 0 and ul
	or x == w-1 and y == 0 and ul | (2 << 13)
	or x == w-1 and y == h-1 and ul | (4 << 13)
	or x == 0 and y == h-1 and ul | (6 << 13)
	-- edges
	or y == 0 and u
	or x == w-1 and u | (2 << 13)
	or y == h-1 and u | (4 << 13)
	or x == 0 and u | (6 << 13)
	-- center
	or c

numo9_brushes = {
	|x,y,w,h| _9patch(x,y,w,h, 384, 385, 386),	-- for sheet 8...
}

----------------------- END main.lua  -----------------------
