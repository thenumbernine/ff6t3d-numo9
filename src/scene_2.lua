local vec3 = require 'vec.vec3'
local jobs = require 'jobs'
local loadStage = require 'stages'.loadStage
local stageIndexForName = require 'stages'.stageIndexForName
local BattleEnt = require 'entity.battle'
local PointLight = require 'entity.pointlight'


local scene_2 = {}

scene_2.start = |:|do
	-- TODO instead of a global, have main collect stages , create and destroy as clients request them.
	self.stage = loadStage(stageIndexForName!["Figaro Castle Library"])		-- figaro castle library

	-- insert some lights
	local dist = .5	-- dist from wall
	for _,pos in ipairs{
		{2+dist, 10.5, 3.5},
		{2+dist, 20.5, 4.5},
		{3.5, 22-dist, 4.5},
		{13.5, 22-dist, 4.5},
		{15-dist, 20.5, 4.5},
		{15-dist, 9.5, 3.5},
		{13.5, 8+dist, 3.5},
		{10.5, 8+dist, 3.5},
		{6.5, 8+dist, 3.5},
		{3.5, 5+dist, 3.5},
		{7+dist, 3.5, 3.5},
		{10-dist, 3.5, 3.5},
	} do
		PointLight{
			stage = self.stage,
			pos = pos,
			ambient = {0, 0, 0}, --{1, .7, .2},
			diffuse = {1, .7, .5},
			diffuseNoise = {.5, 1},	-- noise range.
			specular = {1, 1, 1, 5},
			distAtten = {.7, 0, .05},
		}
	end
end

scene_2.startClient = |:, client| do
	-- give client background, voxel flags, etc
	client:refreshStage(self.stage)

	local clientEnt = BattleEnt{
		stage = self.stage,
		standPos = vec3(8, 4, 0),
		dirIndex = 1,	-- E N W S, so 1=N
		army = client.army,
		anim = require 'anims'!.sabin,
		job = jobs.Monk,
	}
	assert.eq(clientEnt, client.army.leader)

client:skipWithX{||do
	-- horizontal camera
	-- TODO stop it with matlookat ?
--	client.view.alt = 3
--	client.view.tiltUpAngle = 90

	-- you can't dither voxelmaps (right?)
	-- unless I move dither into a uniform (tempting)
	-- but you can subtract-blend across greyscale solid sheets
-- TODO
--	fadein(3)
-- TODO prevent camera rotations by client

	client:dialog"Wow!!"

-- walk to shelf 1 side 1
	clientEnt:walkTo(7,16,2, 'N')
	client.view.destAngle = 180	-- TODO stop it with dirIndex?
	client:dialog"This ancient text says that the world is built on the back of a giant serpent Satan with his seven heads."
	clientEnt:walkTo(6,16,2, 'N')
	client:dialog"And this ancient text says that the world is built on the back of a giant serpent Ananta-Shesha with seven heads."
	clientEnt:walkTo(5,16,2, 'N')
	client:dialog"And this ancient text says that the world is built on the back of a giant serpent Jormungandr."	-- Jörmungandr ... unicode
	clientEnt:walkTo(4,16,2, 'N')
	client:dialog"And here and here and here are carvings of seven-headed-serpents that go back millenia."

	clientEnt:look'E'					-- look at camera ... look dir = cam dir ...
	client:dialog"Could it be true?"
	clientEnt:runAnim'blink'
	client:dialog"Are the seven continents of the world also the seven heads of Satan the seven-headed serpent?"
	clientEnt:runAnim'blink'
	clientEnt:runAnim'blink'

-- shelf 2 (shelf 1 side 2 is in comments...)
--	client:turnCamera'S'
--	clientEnt:walkTo(4,18,2, 'S')
	clientEnt:walkTo(4,20,2, 'N')
	client:dialog"This text says Satan was a fallen-angel, of light."
	--clientEnt:walkTo(5,18,2, 'S')
	clientEnt:walkTo(5,20,2, 'N')
	client:dialog"This text says Yahweh's throne has 'seraphim angels' in His presence constantly."
	--clientEnt:walkTo(6,18,2, 'S')
	clientEnt:walkTo(6,20,2, 'N')
	client:dialog"The root word 'seraph' was used for 'burning' and for 'serpent', because the serpents bites felt like fire."
	--clientEnt:walkTo(7,18,2, 'S')
	clientEnt:walkTo(7,20,2, 'N')
	client:dialog"The orthodox then solidified the definition of 'seraphim' as a burning-angel."
	clientEnt:look'E'
	client:dialog"The apocrypha and Muslims then solidified it further by claiming all angels were made of fire."
	clientEnt:runAnim'blink'
--	client:turnCamera'N'

-- shelf 3
	client.view.destAngle = 0	-- TODO stop it with dirIndex?
	clientEnt:walkTo(9,20,2, 'N')
	client:dialog"But could it be that 'serpahim' really meant serpent-angel instead of fire-angel?"
	clientEnt:walkTo(10,20,2, 'N')
	client:dialog"Yahweh even told Moses to craft a menorah, a seven-headed-candlestick."
	clientEnt:walkTo(11,20,2, 'N')
	client:dialog"Yahweh also instructed Solomon in the design of His temple, including menorahs and cherubims."
	clientEnt:walkTo(12,20,2, 'N')
	client:dialog"And carvings of Menorahs are found throughout ancient Israel."

	clientEnt:look'W'	-- towards camera
	client:dialog"Are menorahs depictions of seraphims?"
	clientEnt:runAnim'blink'
	client:dialog"If that were so, seraphim could be both fire-angel and seven-headed-serpent-angel."
	clientEnt:runAnim'blink'
	client:dialog"Though not all angels are made of fire of course, that's just silly."
	clientEnt:runAnim'blink'
	client:dialog"But it would make sense, Satan was a seraphim, a seven-headed-serpent-angel that went rogue."
	clientEnt:runAnim'blink'
	clientEnt:runAnim'blink'

-- shelf 4
	clientEnt:walkTo(12,16,2, 'N')
	client:dialog"And from his rebellion, Yahweh slain him, striking a mortal wound to one of his seven heads."
	clientEnt:walkTo(11,16,2, 'N')
	client:dialog"Satan and his seven heads solidifed into what is now known as Earth."
	clientEnt:walkTo(10,16,2, 'N')
	client:dialog"Each continent rests on top of a head of Satan."
	clientEnt:walkTo(9,16,2, 'N')
	client:dialog"The seventh, slain head of course is Antarctica..."

end, finally=||do
	clientEnt:look'W'	-- towards camera
	client.canTurnCamera = true
	client.canControlLeader = true
	client:closeAllWindows()
end}

end

--[[
SCENE NOTES

start at 8,5,0, facing N, camera facing N

	shelf 1, side 1:
walk to 7,16,2, facing N
		6,16,2, facing N
		5,16,2, facing N
		4,16,2, facing N
			side 2:
		4,18,2, facing S (and camera facing S also)
		5,18,2 " "
		6,18,2 " "
		7,18,2 " "
shelf 2:
walk to 4,20,2, facing N
	5,20,2, facing N
	6,20,2, facing N
	7,20,2, facing N

shelf 3:
	9,20,2 facing N
	10,20,2 facing N
	11,20,2 facing N
	12,20,2 facing N

shelf 4:
	12,18,2 facing S
	11,18,2 facing S
	10,18,2 facing S
	9,18,2 facing S
		side 2:
	9,16,2 facing N
	10,16,2 facing N
	11,16,2 facing N
	12,16,2 facing N
--]]

return scene_2
