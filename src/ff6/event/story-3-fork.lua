return |env|do setfenv(1, env)
-- 3-way story fork scripts

-- "choose a scenerio, kupo!"
-- called by map30_touch0, map70_touch0, map114_touch3, map187_npc0
_0aad4c=||do
	waitForFade()
	mapFlagSet(460, false)
	fadeOutSong{speed=208}
	charSetName(13, 28)
	charResetStats(13, 28)
	createObj(13)
	objSetSprite(13, 10)
	objSetPal(13, 5)
	objSetVisible(13, true)
	charSetParty(0, 0)
	charSetParty(13, 1)
	charSetParty(14, 0)
	charSetParty(4, 0)
	charSetParty(1, 0)
	charSetParty(6, 0)
	charSetParty(5, 0)
	charSetParty(2, 0)
	charSetParty(11, 0)
	deleteObj(0)
	deleteObj(14)
	deleteObj(4)
	deleteObj(1)
	deleteObj(6)
	deleteObj(5)
	deleteObj(2)
	deleteObj(11)
	setMap{mapIndex=9, zUpper=true, dir=2, pos={0x08, 0x06}, noFadeIn=true, async=true}
	if mapFlagGet(33) and mapFlagGet(30) and mapFlagGet(68) then
--_0aadb9:
		objSetVisible(49, false)
		objSetVisible(21, false)
		fadeIn()
		sleep(16/4)
		dialog("\nThe three have reached Narshe,\nand a decisive battle is about to\ntake place…", {hideBG=true})
		sleep(2)
		return _0cb4da()
	end
	objScript{objIndex=49, block=true, cb=|objIndex|do
		objSetPos(objIndex, 8, 3)
		objSetDir(objIndex, 2)
	end}
	objSetVisible(49, true)
	fadeIn()
	waitForFade()
	if not mapFlagGet(33) or mapFlagGet(30) or mapFlagGet(68) then
		dialog"[EDGAR] and [TERRA] race toward Narshe while protecting Banon…[CLEAR]…but what about [SABIN], who was swallowed by the raging waters…?\nAnd…[CLEAR]…how is [LOCKE] faring, after having penetrated the Empire's defenses in South Figaro…[CLEAR]Is all going according to plan…?"
	end
	sleep(1/2)
	dialog"\n   Choose a scenario…kupo!"
end

end	-- setfenv
