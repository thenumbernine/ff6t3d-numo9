scene_2 = {}
scene_2.start = |:|do
trace('scene_2:start')	
	-- no stage.  or stage is nil.
	stage = Stage{index=0}		-- sabin's house
	stage:buildCanStand()
end

scene_2.startClient = |:, client| do
trace('scene_2:startClient')	
	local player = Player{
		standPos = vec3(7, 3, 0),
		dirIndex = 1,
		army = client.army,
		job = jobs.Monk,
	}
	assert.eq(player, player.army.leader)

	-- TODO fade-in

	client:dialog"Wow!!"
	client:dialog"This ancient text says that the world is built on the back of a giant serpent Satan with his seven heads."
	client:dialog"And this ancient text says that the world is built on the back of a giant serpent Ananta-Shesha with seven heads."
	client:dialog"And this ancient text says that the world is built on the back of a giant serpent Jormungandr."	-- Jörmungandr ... unicode
	client:dialog"And here and here and here are carvings of seven-headed-serpents that go back millenia."
	client:dialog"Could it be true?"
	client:dialog"Are the seven continents of the world also the seven heads of Satan the seven-headed serpent?"
	
	client:dialog"This text says Satan was a fallen-angel, of light"
	client:dialog"This text says Yahweh's throne has 'seraphim angels' in His presence constantly."
	client:dialog"The root word 'seraph' was used for 'burning' and for 'serpent', because the serpents bites felt like fire."
	client:dialog"The orthodox then solidified the definition of 'seraphim' as a burning-angel."
	client:dialog"The apocrypha and Muslims then solidified it further by claiming all angels were made of fire."
	
	client:dialog"But could it be that 'serpahim' really meant serpent-angel instead of fire-angel?"
	client:dialog"Yahweh even told Moses to craft a menorah, a seven-headed-candlestick."
	client:dialog"Yahweh also instructed Solomon in the design of His temple, including menorahs and cherubims."
	client:dialog"And carvings of Menorahs are found throughout ancient Israel."
	client:dialog"Are menorahs depictions of seraphims?"
	client:dialog"If that were so, seraphim could be both fire-angel and seven-headed-serpent-angel."
	client:dialog"Though not all angels are made of fire of course, that's just silly."
	
	client:dialog"But it would make sense, Satan was a seraphim, a seven-headed-serpent-angel that went rogue."
	client:dialog"And from his rebellion, Yahweh slain him, striking a mortal wound to one of his seven heads."
	client:dialog"Satan and his seven heads solidifed into what is now known as Earth."
	client:dialog"Each continent rests on top of a head of Satan."
	client:dialog"The seventh, slain head of course is Antarctica..."
end
