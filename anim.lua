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
