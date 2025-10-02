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

local anim = {
	character = {
		seqs = {
			stand = {
				{n='standu', s='standd', w='standl'},
			},
			walk = {
				{n='walku1', s='walkd1', w='walkl1'},
				{n='standu', s='standd', w='standl'},
				{n='walku2', s='walkd2', w='walkl2'},
				{n='standu', s='standd', w='standl'},
			},
			waitForCast = {
				{w='cast1'},
				{w='cast2'},
			},
			cast = {
				{w='handsupl1'},
				{w='handsupl2'},
			},
			pain = {
				{w='pain'},
			},
			waitForAttack = {
				{w='ready'},
			},
			attack = {
				{w='swing'},
				{w='walkl1'},
			},
			handsup = {
				{n='handsupu', s='handsupd', w='handsupl1'},
			},
			hurt = {'wound'},
			dead = {'dead'},
		},
		frame0 = 'standd',
		seq0 = 'stand',
	},
}

-- 3d-sprites that point to animation-class info
--[[ TODO hmm offset or should I store u/v lookups and have animation relative?
-- if so then maybe I should store sprite tables in quadrants of the 256x256 sheets?
sprites = {
	-- sheet 0
	{name='terra', spriteOffset=0},
	{name='locke', spriteOffset=208},	-- in 8x8 tiles, 16 tiles right, 6 tiles down
	{name='cyan', spriteOffset=208*2},
	{name='shadow', spriteOffset=208*3},
	-- sheet 1
	{name='edgar', spriteOffset=1024},
	{name='sabin', spriteOffset=1024 + 208},
	{name='celes', spriteOffset=1024 + 208*2},
	{name='strago', spriteOffset=1024 + 208*3},
	-- sheet 2
	{name='relm', spriteOffset=1024*2},
	{name='setzer', spriteOffset=1024*2 + 208},
	{name='mog', spriteOffset=1024*2 + 208*2},
	{name='gau', spriteOffset=1024*2 + 208*3},
	-- sheet 3
	{name='gogo', spriteOffset=1024*3},
	{name='umaro', spriteOffset=1024*3 + 208},
	{name='soldier', spriteOffset=1024*3 + 208*2},
	{name='imp', spriteOffset=1024*3 + 208*3},
	-- sheet 4
	{name='leo', spriteOffset=1024*4},
	{name='bannon', spriteOffset=1024*4 + 208},
	{name='morphed_terra', spriteOffset=1024*4 + 208*2},
	{name='merchant', spriteOffset=1024*4 + 208*3},
	-- sheet 5
	{name='ghost', spriteOffset=1024*5},
	{name='kefka', spriteOffset=1024*5 + 208},
	-- from here on our they are atypical animations
	--{name='gesthal', spriteOffset=1024*5 + 208*2},
}

spriteNames = table.mapi(sprites, |sprite,i| (i, sprite.name)):setmetatable(nil)
--]]
