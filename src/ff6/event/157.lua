return |env|do setfenv(1, env)
---------------- map157_ ----------------
-- Mobliz: Exterior (WoB)

map157_start=||do
	objSetSolid(28, false)
	if mapFlagGet(438) then return end
	objScript{objIndex=17, cb=|objIndex|do
		repeat
			objMove(objIndex, 2, 1)
			objMove(objIndex, 3, 4)
			objMove(objIndex, 2, 3)
			objMove(objIndex, 3, 7)
			objMove(objIndex, 0, 1)
			sleep(16/15)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 1, 7)
			objMove(objIndex, 0, 3)
			objMove(objIndex, 1, 4)
			objMove(objIndex, 0, 1)
			objSetDir(objIndex, 1)
			sleep(16/15)
			objMove(objIndex, 2, 8)
			objMove(objIndex, 2, 2)
			objMoveDiag(objIndex, 1)
			objMove(objIndex, 2, 1)
			objMoveDiag(objIndex, 2)
			objMove(objIndex, 2, 5)
			objMoveDiag(objIndex, 1)
			objMove(objIndex, 1, 4)
			objSetDir(objIndex, 0)
			sleep(16/15)
			objMove(objIndex, 3, 4)
			objMoveDiag(objIndex, 3)
			objMove(objIndex, 0, 5)
			objMoveDiag(objIndex, 0)
			objMove(objIndex, 0, 1)
			objMoveDiag(objIndex, 3)
			objMove(objIndex, 0, 2)
			objMove(objIndex, 0, 8)
			objSetDir(objIndex, 1)
			sleep(16/15)
		until false
	end}
	objScript{objIndex=26, cb=|objIndex|do
		repeat
			objSetDir(objIndex, 3)
			sleep(16/15)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 0, 3)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 2, 1)
			objMove(objIndex, 2, 2)
			objMove(objIndex, 1, 2)
			objMove(objIndex, 0, 3)
			objMove(objIndex, 3, 2)
			objMove(objIndex, 2, 1)
		until false
	end}
	objScript{objIndex=28, cb=|objIndex|do
		repeat
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 3, 2)
			sleep(12/15)
			objMove(objIndex, 1, 4)
			sleep(12/15)
			objMove(objIndex, 2, 1)
			sleep(16/15)
			objMove(objIndex, 0, 1)
			sleep(12/15)
			objMove(objIndex, 0, 2)
			sleep(16/15)
			objMove(objIndex, 2, 2)
			objSetSpeed(objIndex, 2)
			objMove(objIndex, 3, 1)
			objJump(objIndex)
			objMove(objIndex, 3, 2)
			sleep(12/15)
			objSetSpeed(objIndex, 1)
			objMove(objIndex, 1, 1)
			sleep(12/15)
		until false
	end}
	objScript{objIndex=30, cb=|objIndex|do
		repeat
			objSetDir(objIndex, 3)
			sleep(16/15)
			objSetDir(objIndex, 2)
			sleep(32/15)
			objSetDir(objIndex, 1)
			sleep(32/15)
			objSetDir(objIndex, 2)
			sleep(8/15)
			objSetDir(objIndex, 1)
			sleep(16/15)
			objSetDir(objIndex, 2)
			sleep(4/15)
			objSetDir(objIndex, 3)
			sleep(32/15)
		until false
	end}
end

map157_npc0=||do
	dialog"You came via Baren Falls?\nUnbelievable! It's flowing like there's no tomorrow…!"
end
map157_npc1=||do
	dialog"Only carrier pigeons link our village to the outside."
end
map157_npc2=||do
	dialog"Letters tell us that war has broken out!"
end
map157_npc3=||do
	dialog"Duane and Katrin are both 16 and in love!"
end
map157_npc13=||do
	dialog"DUANE: ……"
end
map157_npc15=||do
	dialog"KATARIN: ……"
end
map157_npc4=||do
	dialog"You stop by the house up in the far north? The guy there's a tad psycho.[CLEAR]Threw his own kid out, thinking it was a monster!"
end
map157_npc6=||do
	dialog"This region's called the Veldt. Monsters from all over the world migrate here."
end
map157_npc5=||do
	dialog"Out hunting, I noticed a kid running with a herd of beasts!\nHis parents know where he is?"
end
map157_npc8=||do
	dialog"Some soldier wandered here. Busted up pretty bad, too.\nIt doesn't look good…[CLEAR]Only the letters coming from the town of Maranda are keeping him going…"
end
map157_npc9=||do
	dialog"The soldier in here is hurt pretty bad."
end
map157_npc7=||do
	dialog"Strong currents run through the Serpent Trench.[CLEAR]Heard about it?\n[PROMPT] Yes\n[PROMPT] No"
	callForDialogResult(
		||do
			dialog"If you had a helmet you could make it to Nikeah."
		end,
		||do
			fadeOutSong{speed=128}
			sleep(1)
			playSong(58)
			mapFlagSet(460, true)

			--_0c66f5
			setMap{mapIndex=0, dir=0, pos={0xd5, 0x95}, vehicle=1}
			vehicleScript{cb=|objIndex|do
				objSetVisible(objIndex, false)
				airship.alt = 32256
				unknown_c0(32)
				changeCameraDir(0)
				changeMoveDir(180)
				sleep(16/60)
				airship:moveFwd{speed=256}
				sleep(32/60)
				airship:moveFwd{speed=1024}
				changeMoveDir(80)
				sleep(28/60)
				changeMoveDir(60)
				sleep(16/60)
				changeMoveDir(30)
				sleep(16/60)
				changeMoveDir(5)
				sleep(52/60)
				changeMoveDir(80)
				sleep(8/60)
				changeMoveDir(70)
				sleep(8/60)
				airship:moveFwd{speed=768}
				changeMoveDir(80)
				sleep(16/60)
				airship:moveFwd{speed=0}
				sleep(4/60)
				changeMoveDir(0)
				airship:moveFwd{speed=96}
				moveVehicle{dir=64, dist=32}
				sleep(8/60)
				airship:moveFwd{speed=0}
				sleep(20/60)
				fadeOut()
				sleep(6/60)
			end}
			setMap{mapIndex=157, zUpper=true, dir=0, pos={0x16, 0x12}, useStartEvent=true}

			playSong(42)
			mapFlagSet(460, false)
			mapFlagSet(443, true)
			objScript{objIndex=23, block=true, cb=|objIndex|do
				objSetDir(objIndex, 2)
			end}
			sleep(1/2)
			dialog"Hop into the current, and you'll be swept to Nikeah!\nToo bad our under water breathing device was stolen!"

			_0c6928()

			setUserControl(true)
		end
	)
end

map157_npc10=||do
	dialog"Keep your voices down!"
end
map157_npc11=||do
	dialog"I threw some “Dried Meat” into a herd of hungry animals, and some kid emerged and grabbed it!"
end

map157_npc14=||do
	playSound(192)
	sleep(1/4)
	playSound(192)
	sleep(1/4)
end

-- also map150_npc4, map158_npc0, map158_npc1, map165_npc3, map191_npc1, map284_npc3, map284_npc4:
map157_npc16=||do
	playSound(151)
	sleep(1/4)
end

end	-- setfenv
