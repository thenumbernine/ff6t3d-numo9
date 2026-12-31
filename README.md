[![BuyMeACoffee](https://img.shields.io/badge/BuyMeA-Coffee-tan.svg)](https://buymeacoffee.com/thenumbernine)<br>

# Final Fantasy VI 3D Tactical-RPG

[![original mode, Narshe Battle](https://i.ytimg.com/vi/NpzIKsCcoU8/hqdefault.jpg)](https://www.youtube.com/watch?v=NpzIKsCcoU8)

[![voxel mode, Narshe Intro](https://i.ytimg.com/vi/EUv8v0D50rg/hqdefault.jpg)](https://www.youtube.com/watch?v=EUv8v0D50rg)

[![Sabin reading from the Figaro Library](https://i.ytimg.com/vi/uhR-NuW4b0Y/hqdefault.jpg)](https://www.youtube.com/watch?v=uhR-NuW4b0Y)

[![early prgress in voxelmap](https://i.ytimg.com/vi/PhINJhQlxKQ/hqdefault.jpg)](https://www.youtube.com/watch?v=PhINJhQlxKQ)

This is my remake of Final Fantasy VI but as a Tactical-RPG and with stages swapped out for voxelmap stages.

It is implemented as a "cartridge" of my [NuMo9](https://github.com/thenumbernine/numo9) Fantasy-Console.

Lots of supporting functionality comes from my [FF6Lib](https://github.com/thenumbernine/ff6lib-lua) project.

While there are citations of sources scattered throughout these various repos, the one that has brought me the most help overall and deserves proper credit is [everything8215](http://github.com/everything8215), especially his [ff6](https://github.com/everything8215/ff6) and [ff6tools](https://github.com/everything8215/ff6tools) repos.

You can find posted updates to the Cartridge and the Fantasy Console at my [NuMo9 Discord](https://discord.gg/5mRZPNHccB).

Meanwhile most my devlog posts have been at the FF6T3D Discord channel in [FFV Central](https://ff5central.com/discord/).

# Features

- Play through using original 2D stages & gameplay or with 3D voxelmaps and billboards.
- Lighting, SSAO,HDR, Blurring, "HD2D" effects.
- Jobs, JP, Skill Learning & Skill Equipping.
- Chocobos now boost movement in battle, true to FFT.  This means they can't be used to dodge battles like in FFVI, but I at least added a 50% boost to dodging battles.  Chocobo colors and breeding soon, and maybe treating them as separate units in battle (like FFT).
- Multi-Party battles.  While the original FFVI only has a few places for this, I've designed the underlying "cart" "engine" to allow for instant-switching of multiple parties, and designed that multiple battles can run simultaneously.  The multiple-simultanous-battles is disabled for the original game's playthrough because it tends to make the scenerios of defending from oncoming armies much more difficult, instead it stays true to the original of pausing per each battle.  However the capabilities are present.

# Jobs

I'm designing this to be something of a crossover between Final Fantasy VI and Final Fantasy Tactics.
I"m drawing from FFT for its job and skill divisions (and a bit from the other FF's, see [this spreadsheet](https://docs.google.com/spreadsheets/d/1hTUEQmy6kMqzP8L0FDJWCoTTecgsY6Xls6Gj3p4yDRU/edit?usp=sharing)).

The original spell behavior is mostly there.  I've ported over what spells/skills align to the original games as best I saw fit, and will continue to add more skills to get the jobs to line up with FFT's equivalent jobs (i.e. adding movement skills which otherwise wouldn't exist in FFVI).

At the moment I am unlocking jobs as they relate to specific characters at certain events in the story.

JP is rewarded similar to FFT, upon successful action.

Here's the job list so far, along with when they unlock:

- BlackMage - unlocked when you get Terra
- Chemist - unlocked when you get Terra
- RuneKnight - unlocked when you get Celes
- TimeMage - unlocked when you get Celes
- Thief - unlocked when you get Locke
- Engineer - unlocked when you get Edgar
- Knight - unlocked when you get Edgar
- Monk - unlocked when you get Sabin
- WhiteMage - unlocked when you get Banon
- Ninja - unlocked when you get Shadow
- Archer - unlocked when you get Shadow
- Samurai - unlocked when you get Cyan
- Dragoon - unlocked when you get Cyan
- Trainer - unlocked when you get Gau
- Summoner - unlocked after you meet Kefka at Narshe
- Gambler - unlocked when you get Setzer
- Dancer - unlocked when you get Mog
- Geomancer - unlocked when you get Mog
- HolyKnight - unlocked after you meet Kefka at Thamasa
- Regulator - unlocked after you meet Kefka at Thamasa
- BlueMage - unlocked when you get Strago
- Artist - unlocked when you get Relm
- Oracle - unlocked when you get Relm
- Mime - unlocked when you get Gogo
- Berserker - unlocked when you get Umaro

Nothing is set in stone right now.

A few sugestion have been to have jobs unlock with certain espers.

I am tempted to also add job prerequisites, so that some grinding is necessary before allowing one character to switch to any other job, but I haven't done this yet.

# Progress

The original 2D version of the game is (🤞) fully playable.

The original 2D version does not respect z-order of layers.  I know that's gonna offend a lot of people, but hey, it is only there as a stepping stone to the 3D version.  Maybe I'll polish it out into its own thing later, after the 3D stages are all done.

With regards to battles, it is currently only and always a Tactical-RPG, even in 2D mode.

A few battle event scripts and animations still aren't connected.  Intro Tritoch battle script fails to show electricity.  The "M.m.m.magic?" dialog isn't hooked up just yet.

The next big step is to design the voxelmap stages.

Oh yeah, there's no sound.  My computer doesn't have speakers.  I don't have a job.  I'm probably not going to be able to fix my speakers and work on porting sound any time soon.

# Voxelmap Stage Progress So Far

For the most part I am making stages to be 1:1 tile with the original.

I took some liberties in some places.  I designed Figaro Castle to be one contiguous voxelmap , which meant stretching out and rearranging a lot of the outdoors architecture.  This process turned out to be a bit slower than the typical 1:1 stages, so maybe I won't do that again, but at the same time I am building up the F.C. features as I go to hopefully make the process smoother and easier.

I am very very tempted to convert the whole thing into a voxelmap open world.  Very tempted.

Here are the stages, in roughly the order they appear in the game:

### WoB
- ✅ WoB world map
- ✅ narshe
- - ✅ outdoors
- - ✅ indoors
- - ✅ north mines
- - ✅ west caves
- - ❌ hilltop
- - fix up building edges, change palette to be original narshe map palette... proly requires a new sprite-sheet too ...
- ✅ figaro castle
- - ❌ this was an experiment in merging indoors and outdoors into a single voxelmap. I think it failed. replace it with a 1:1 version ...
- ✅ cave to south figaro
- - ❌ WoR cave from turtle room to castle prison
- ❌ south figaro
- - ✅ outdoors
- - ❌ indoors
- ❌ sabin's / duncan's house
- - ✅ outdoors
- - ❌ indoors
- - ❌ use original palette
- ❌ mt kolts
- ❌ returners hideout
- ❌ lete river
- ❌ gau's dad's house
- ❌ imperial base
- ❌ doma castle
- ❌ phantom forest
- ❌ phantom train
- ❌ baron falls
- ❌ mobliz
- ❌ crescent mountain cave WoB
- ❌ serpent trench
- ❌ nikeah
- ❌ kohlingen
- ❌ dragon's neck crazy guy
- ❌ jidoor
- ❌ zozo
- ❌ opera house
- ❌ vector
- ❌ albrook
- ❌ maranda
- ❌ tzen
- ❌ magitek factory
- ❌ imperial base
- ❌ phoenix cave / cave of sealed gate
- ❌ vector emperor ziggurat
- ❌ esperville
- ❌ thamasa
- - ✅ outdoors
- - ❌ indoors
- - ❌ use original palette.
- ❌ cave of the statues
- ❌ floating continent

### WoR
- ❌ WoB world map
- ❌ solitary island
- ❌ daryl's tomb
- ✅ colosseum
- - ❌ this is another all-in-one-voxelmap that I should replace with 1:1
- - ❌ use original palette.
- ❌ jidoor owzer's house
- ❌ mt zozo
- ❌ fanatic's tower
- ❌ crescent mountain cave WoR
- ❌ ebot's rock
- ❌ phoenix cave
- ❌ zozo's lair
- ❌ umaro's cave
- ❌ kefka's tower
