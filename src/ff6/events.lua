--[[
master file for returning entire game-script
I'll generate it per-map / region and then tidy things up per file
I'll also only use one env file for lookup's sake

individual ff6/event/*.lua are built with scripts/build-event-scripts.rua

I would like to give each file its own unique env.
and this works smoothly for generated levels loading into generated event/touch code...
but it gets messy when remapping all internal calls to common functions.
so to smooth that over, I'll just put it in one env
--]]

local env = require 'ff6.events-env'

-- for now merge common into events fenv
-- includes GameOver which loads map 5
--table.union(env, require 'ff6.event.common')

-- this has the playback of maps 23, 20, 244, 18, 19
--require 'ff6.event.start'(env)
-- (no scripts) require 'ff6.event.5'(env)	-- Empty (Mog Narration)

-- here instead of further below because it is used by:
-- 	9: 3-way split stage
-- 	30: narshe
-- 	75: south figaro
--require 'ff6.event.story-3-fork'(env)

-- Narshe, intro:
--require 'ff6.event.narshe'(env)
-- (no scripts) require 'ff6.event.18'(env)	-- Narshe: Mountaintop (Intro)
--require 'ff6.event.19'(env)		-- Narshe: South Exterior (Intro)
--require 'ff6.event.20'(env)		-- Narshe: South Exterior (WoB)
--require 'ff6.event.23'(env)		-- Narshe: Cliffs (WoB)
--require 'ff6.event.30'(env)		-- Narshe: Other Rooms
--require 'ff6.event.39'(env)		-- Narshe: North Exterior (Intro)
--require 'ff6.event.41'(env)		-- Narshe: Whelk Cave (Intro)
--require 'ff6.event.42'(env)		-- Narshe: Tritoch's Cave (Intro)
--require 'ff6.event.50'(env)		-- Narshe: South Caves (WoB)
--require 'ff6.event.51'(env)		-- Narshe: 3-Party Cave (WoB)
--require 'ff6.event.104'(env)	-- Narshe: Beginner's House (main room)
--require 'ff6.event.105'(env)	-- Narshe: Beginner's House (left room)
--require 'ff6.event.106'(env)	-- Narshe: Beginner's House (middle room)
--require 'ff6.event.107'(env)	-- Narshe: Beginner's House (right room)
-- narshe after the 3-way-split joins
--require 'ff6.event.21'(env)		-- Narshe: North Exterior (WoB)
--require 'ff6.event.22'(env)		-- Narshe: Hills Maze (WoB)
--require 'ff6.event.24'(env)		-- Narshe: Weapon Shop
--require 'ff6.event.25'(env)		-- Narshe: Armor Shop
--require 'ff6.event.26'(env)		-- Narshe: Item Shop
--require 'ff6.event.27'(env)		-- Narshe: Relic Shop
--require 'ff6.event.28'(env)		-- Narshe: Inn
--require 'ff6.event.29'(env)		-- Narshe: Cafe
-- (no scripts) require 'ff6.event.31'(env)		-- Narshe: Chocobo Stable
-- (no scripts) require 'ff6.event.43'(env)		-- Narshe: Tritoch's Cave (WoB)

-- Vector (intro cutscene & flashback):
--require 'ff6.event.vector'(env)
--require 'ff6.event.244'(env)	-- Vector: Upper Castle Exterior
--require 'ff6.event.250'(env)	-- Vector: Castle Interior

-- World Map, Narshe to Figaro Castle:
--require 'ff6.event.0'(env)		-- World of Balance
-- (no scripts) require 'ff6.event.14'(env)	-- Chocobo Stable: Exterior (WoB)
--require 'ff6.event.15'(env)		-- Chocobo Stable: Interior

-- Figaro Castle
--require 'ff6.event.figaro-castle'(env)
--require 'ff6.event.55'(env)		-- Figaro Castle: Exterior
--require 'ff6.event.57'(env)		-- Figaro Castle: West Tower
--require 'ff6.event.58'(env)		-- Figaro Castle: Throne Room
--require 'ff6.event.59'(env)		-- Figaro Castle: Other Rooms
--require 'ff6.event.60'(env)		-- Figaro Castle: Library
--require 'ff6.event.61'(env)		-- Figaro Castle: Switch Room and Prison
-- (no scripts) require 'ff6.event.54'(env)	-- Figaro Castle: Submerging
-- (no scripts) require 'ff6.event.56'(env)	-- Figaro Castle: Empty Desert
-- (no scripts) requrie 'ff6.event.67'(env)	-- Figaro Castle: Night Time

-- Cave To South Figaro
--require 'ff6.event.71'(env)		-- Cave to South Figaro: Outside
--require 'ff6.event.73'(env)		-- Cave to South Figaro: Turtle Room (Terra/Locke/Edgar)
--require 'ff6.event.72'(env)		-- Cave to South Figaro (Terra/Locke/Edgar)

-- Sabin's House
--require 'ff6.event.93'(env)		-- Sabin's House: Exterior
--require 'ff6.event.94'(env)		-- Sabin's House: Interior

-- South Figaro
--require 'ff6.event.south-figaro'(env)
--require 'ff6.event.75'(env)		-- South Figaro: Exterior (WoB)
--require 'ff6.event.76'(env)		-- South Figaro: Inn/Relic Shop
--require 'ff6.event.77'(env)		-- South Figaro: Arsenal
--require 'ff6.event.78'(env)		-- South Figaro: Cafe
-- (no scripts) require 'ff6.event.79'(env)	-- South Figaro (Unused)
--require 'ff6.event.80'(env)		-- South Figaro: Chocobo Stable
--require 'ff6.event.81'(env)		-- South Figaro: Rich Man's House
-- (no scripts) require 'ff6.event.82'(env)	-- South Figaro: Interior (Unused)
--require 'ff6.event.83'(env)		-- South Figaro: Basement
--require 'ff6.event.84'(env)		-- South Figaro: Clock Room
--require 'ff6.event.85'(env)		-- South Figaro: Item Shop
--require 'ff6.event.86'(env)		-- South Figaro: Other Rooms
-- (no scripts) require 'ff6.event.87'(env)	-- South Figaro: Escape Tunnel
--require 'ff6.event.88'(env)		-- South Figaro: Basement Save Point
-- (no scripts) require 'ff6.event.89'(env)	-- South Figaro: Basement Treasure Rooms
--require 'ff6.event.91'(env)		-- South Figaro: Docks
-- (no scripts) require 'ff6.event.220'(env)	-- South Figaro: Docks (Unused)

-- Mt Kolts:
--require 'ff6.event.95'(env)		-- Mt. Kolts: Entrance
-- (no scripts) require 'ff6.event.100'(env)	-- Mt. Kolts: Interior
--require 'ff6.event.96'(env)		-- Mt. Kolts: Lower Exterior
-- (no scripts) require 'ff6.event.102'(env)	-- Mt. Kolts: Back Side Exterior
--require 'ff6.event.97'(env)		-- Mt. Kolts: Upper Exterior
--require 'ff6.event.103'(env)	-- Mt. Kolts: Save Point
--require 'ff6.event.98'(env)		-- Mt. Kolts: Vargas' Area
--require 'ff6.event.101'(env)	-- Mt. Kolts: Exit
-- (no scripts) require 'ff6.event.99'(env)	-- Mt. Kolts (Unused)

-- Returner's Hideout:
--require 'ff6.event.returners-hideout'(env)
--require 'ff6.event.108'(env)	-- Returner's Hideout: Entrance
--require 'ff6.event.109'(env)	-- Returner's Hideout: Main Room
---require 'ff6.event.110'(env)	-- Returner's Hideout: Other Rooms
--require 'ff6.event.111'(env)	-- Returner's Hideout: Inn
--require 'ff6.event.112'(env)	-- Returner's Hideout: Tunnel to Lete River

-- Lete River:
--require 'ff6.event.lete-river'(env)
--require 'ff6.event.113'(env)	-- Lete River: Exterior
--require 'ff6.event.114'(env)	-- Lete River: Caves

-- 3-split choose-your-adventure...
--require 'ff6.event.9'(env)		-- Blank Map (3 Scenarios)

-- locke's scenerio:
--require 'ff6.event.69'(env)		-- Cave to South Figaro (Locke/Celes)
--require 'ff6.event.70'(env)		-- Cave to South Figaro: Turtle Room (Locke/Celes)

-- banon's scenerio
-- (no scripts) require 'ff6.event.48'(env)		-- Narshe: Cave to Checkpoint (WoB)
--require 'ff6.event.49'(env)		-- Narshe: Checkpoint Cave (WoB)
--require 'ff6.event.52'(env)		-- Narshe: Moogle Cave (WoB)
-- (no scripts) require 'ff6.event.40'(env)	-- Narshe: Caves (Unused)

-- sabin's scenerio
--require 'ff6.event.gau-dad'(env)
--require 'ff6.event.115'(env)	-- Crazy Old Man's House: Exterior (WoB)
--require 'ff6.event.116'(env)	-- Crazy Old Man's House: Interior

--require 'ff6.event.imperial-camp'(env)	-- needs to be before 117, 121, 285
--require 'ff6.event.117'(env)	-- Imperial Camp: On Foot
--require 'ff6.event.119'(env)	-- Imperial Camp: Magitek Armor
--require 'ff6.event.120'(env)	-- Doma Castle: Exterior (Imperial Siege)
--require 'ff6.event.121'(env)	-- Doma Castle: Exterior (Poisoning)
--require 'ff6.event.123'(env)	-- Doma Castle: Interior
--require 'ff6.event.124'(env)	-- Doma Castle: Cyan's Room
--require 'ff6.event.285'(env)	-- Doma Castle: Exterior (WoB)

-- (no scripts) require 'ff6.event.132'(env)	-- Phantom Forest: Main Area
--require 'ff6.event.133'(env)	-- Phantom Forest: Recovery Spring
--require 'ff6.event.134'(env)	-- Phantom Forest: Fork
-- (no scripts) require 'ff6.event.135'(env)	-- Phantom Forest: Path to Phantom Train
-- (no scripts) require 'ff6.event.130'(env)	-- Phantom Forest (Ending)

--require 'ff6.event.phantom-train'(env)
--require 'ff6.event.140'(env)	-- Phantom Train: Platform (Party Gets On)
--require 'ff6.event.141'(env)	-- Phantom Train: Exterior (Front Cars)
--require 'ff6.event.142'(env)	-- Phantom Train: Exterior (Rear Cars)
--require 'ff6.event.145'(env)	-- Phantom Train: Seating Cars
--require 'ff6.event.146'(env)	-- Phantom Train: Caboose Room and Engine Room
--require 'ff6.event.147'(env)	-- Phantom Train: Dining Car
--require 'ff6.event.149'(env)	-- Phantom Train: Seating Car with Switch
--require 'ff6.event.151'(env)	-- Phantom Train: Hallway
--require 'ff6.event.152'(env)	-- Phantom Train: Caboose
--require 'ff6.event.153'(env)	-- Phantom Train: Small Rooms
-- (no scripts) require 'ff6.event.138'(env)	-- Phantom Train: Platform (Party Gets Off)
-- (no scripts) require 'ff6.event.139'(env)	-- Phantom Train: Platform (Dead People Get On)
--require 'ff6.event.137'(env)	-- Phantom Train: Platform (After Train Leaves)

-- (no scripts) require 'ff6.event.166'(env)	-- Baren Falls: Entrance
--require 'ff6.event.155'(env)	-- Baren Falls: Interior
--require 'ff6.event.156'(env)	-- Baren Falls: Exterior
-- (no scripts) require 'ff6.event.159'(env)	-- Baren Falls: Riverbank

-- Mobliz
--require 'ff6.event.157'(env)	-- Mobliz: Exterior (WoB)
--require 'ff6.event.160'(env)	-- Mobliz: Inn
--require 'ff6.event.161'(env)	-- Mobliz: Arsenal
--require 'ff6.event.162'(env)	-- Mobliz: Relic Shop
--require 'ff6.event.163'(env)	-- Mobliz: Mail House
--require 'ff6.event.164'(env)	-- Mobliz: Item Shop
--require 'ff6.event.165'(env)	-- Mobliz: Other Rooms

-- Crescent Mountain
--require 'ff6.event.crescent-mountain'(env)
--require 'ff6.event.167'(env)	-- Crescent Mountain: Interior
--require 'ff6.event.168'(env)	-- Crescent Mountain: Exterior

--require 'ff6.event.169'(env)	-- Nikeah: Exterior
--require 'ff6.event.171'(env)	-- Nikeah: Inn
--require 'ff6.event.172'(env)	-- Nikeah: Cafe
--require 'ff6.event.173'(env)	-- Nikeah: Chocobo Stable
--require 'ff6.event.187'(env)	-- Nikeah: Docks

-- (no scripts) require 'ff6.event.2'(env)	-- Serpent Trench
--require 'ff6.event.175'(env)	-- Serpent Trench: Caves
--require 'ff6.event.47'(env)		-- South Figaro: Exterior (Sneaking Out)

--require 'ff6.event.kohlingen'(env)
--require 'ff6.event.188'(env)	-- Kohlingen: Exterior (WoB)
--require 'ff6.event.191'(env)	-- Kohlingen: Inn
--require 'ff6.event.194'(env)	-- Kohlingen: General Store
--require 'ff6.event.195'(env)	-- Kohlingen: Crazy Man's House
--require 'ff6.event.197'(env)	-- Kohlingen: Rachel's House
--require 'ff6.event.192'(env)	-- Kohlingen (Unused) ... but it has scripts ...
--require 'ff6.event.193'(env)	-- Kohlingen (Unused) ... but it has scripts ...

-- dragon's neck
-- (no scripts) require 'ff6.event.185'(env)	-- Colosseum Guy's House: Exterior
--require 'ff6.event.186'(env)	-- Colosseum Guy's House: Interior

-- jidoor
--require 'ff6.event.jidoor'(env)
--require 'ff6.event.198'(env)	-- Jidoor: Exterior
--require 'ff6.event.200'(env)	-- Jidoor: Auction House
--require 'ff6.event.201'(env)	-- Jidoor: Item Shop
--require 'ff6.event.202'(env)	-- Jidoor: Relic Shop
--require 'ff6.event.203'(env)	-- Jidoor: Armor Shop
--require 'ff6.event.204'(env)	-- Jidoor: Weapon Shop
--require 'ff6.event.205'(env)	-- Jidoor: Chocobo Stable
--require 'ff6.event.206'(env)	-- Jidoor: Inn
--require 'ff6.event.209'(env)	-- Jidoor: Owzer's House


-- maybe this goes further down ...
--require 'ff6.event.floating-continent'(env)	-- place before map 10
--require 'ff6.event.airship'(env)	-- place before map 3, 6
--require 'ff6.event.3'(env)		-- Empty

-- zozo
--require 'ff6.event.221'(env)	-- Zozo: Exterior
--require 'ff6.event.225'(env)	-- Zozo: Interior
--require 'ff6.event.226'(env)	-- Zozo: Ramuh's Room

-- zozo ramuh 226, cave of sealed gate 391, esper cave, some from thamasa 341
-- maybe i'll put "Esper World" scripts here too?
--require 'ff6.event.esperville'(env)

-- sealed gate cave (called by map226 ramuh's room)
--require 'ff6.event.391'(env)	-- Cave to the Sealed Gate: Gate

-- esper world
--require 'ff6.event.217'(env)	-- Esper World: Exterior
--require 'ff6.event.219'(env)	-- Esper World: Interior
--require 'ff6.event.218'(env)	-- Esper World: Cave to Exit
-- (no scripts) require 'ff6.event.216'(env)	-- Esper World: Doors Closing

-- opera house
--require 'ff6.event.opera-house'(env)
--require 'ff6.event.231'(env)	-- Opera House: Theater (WoR)
--require 'ff6.event.232'(env)	-- Opera House: Backstage (Before Opera)
--require 'ff6.event.233'(env)	-- Opera House: Stage (Fight Scene)
--require 'ff6.event.234'(env)	-- Opera House: Stage (Intro)
--require 'ff6.event.235'(env)	-- Opera House: Stage (Catwalk)
--require 'ff6.event.236'(env)	-- Opera House: Castle
--require 'ff6.event.237'(env)	-- Opera House: Lobby
--require 'ff6.event.238'(env)	-- Opera House: Backstage (During Opera)
-- (no scripts) require 'ff6.event.239'(env)	-- Opera House: Stage (Lights Out)

-- blackjack
--require 'ff6.event.6'(env)		-- Blackjack: Exterior
--require 'ff6.event.7'(env)		-- Blackjack: Interior
--require 'ff6.event.8'(env)		-- Blackjack: Parlor
--require 'ff6.event.10'(env)		-- Blackjack: Exterior (Cutscenes)
-- (no scripts) require 'ff6.event.13'(env)		-- Blackjack: Exterior (Breaking Apart)

-- vector
--require 'ff6.event.240'(env)	-- Vector: Town Exterior (After Train Ride)
-- (no scripts) require 'ff6.event.241'(env)	-- Vector: Upper Castle Exterior (Cranes)
--require 'ff6.event.242'(env)	-- Vector: Town Exterior
--require 'ff6.event.243'(env)	-- Vector: Lower Castle Exterior
--require 'ff6.event.245'(env)	-- Vector: Inn
--require 'ff6.event.246'(env)	-- Vector: Weapon Shop
--require 'ff6.event.247'(env)	-- Vector: Cafe
--require 'ff6.event.248'(env)	-- Vector: Armor Shop
--require 'ff6.event.249'(env)	-- Vector: Tiny House
--require 'ff6.event.253'(env)	-- Vector: Town Exterior (On Fire)
--require 'ff6.event.251'(env)	-- Vector: Castle Dining Room
--require 'ff6.event.252'(env)	-- Vector: Castle Barracks

-- imperial base
--require 'ff6.event.377'(env)	-- Imperial Base: Exterior
--require 'ff6.event.378'(env)	-- Imperial Base: Interior
-- (no scripts) require 'ff6.event.379'(env)	-- Imperial Base (Unused)

-- albrook
--require 'ff6.event.323'(env)	-- Albrook: Exterior (WoB)
--require 'ff6.event.325'(env)	-- Albrook: Inn
--require 'ff6.event.326'(env)	-- Albrook: Weapon Shop
--require 'ff6.event.327'(env)	-- Albrook: Armor Shop
--require 'ff6.event.328'(env)	-- Albrook: Item Shop
--require 'ff6.event.330'(env)	-- Albrook: Cafe/Relic Shop
--require 'ff6.event.332'(env)	-- Albrook: Docks

-- maranda
--require 'ff6.event.196'(env)	-- Maranda: Lola's House
--require 'ff6.event.284'(env)	-- Maranda: Exterior
--require 'ff6.event.288'(env)	-- Maranda: Inn
--require 'ff6.event.289'(env)	-- Maranda: Weapon Shop
--require 'ff6.event.290'(env)	-- Maranda: Armor Shop

-- tzen
--require 'ff6.event.306'(env)	-- Tzen: Exterior (WoB)
--require 'ff6.event.307'(env)	-- Tzen: Item Shop
---require 'ff6.event.308'(env)	-- Tzen: Inn
--require 'ff6.event.309'(env)	-- Tzen: Weapon Shop
--require 'ff6.event.310'(env)	-- Tzen: Armor Shop
--require 'ff6.event.311'(env)	-- Tzen: Collapsing House
--require 'ff6.event.312'(env)	-- Tzen: Relic Shop

-- magitek factory
--require 'ff6.event.262'(env)	-- Magitek Factory: Upper Room
--require 'ff6.event.263'(env)	-- Magitek Factory: Lower Room
--require 'ff6.event.264'(env)	-- Magitek Factory: Garbage Room
-- (no scripts) require 'ff6.event.265'(env)	-- Magitek Factory (Unused)
-- (no scripts) require 'ff6.event.266'(env)	-- Magitek Research Facility: Elevator
-- (no scripts) require 'ff6.event.269'(env)	-- Magitek Research Facility: Stairway
--require 'ff6.event.270'(env)	-- Magitek Factory: Save Point
-- (no scripts) require 'ff6.event.271'(env)	-- Magitek Research Facility: Tube Room
--require 'ff6.event.272'(env)	-- Magitek Research Facility: Train Room
--require 'ff6.event.273'(env)	-- Magitek Research Facility: Number 024's Room
--require 'ff6.event.274'(env)	-- Magitek Research Facility: Esper Room

-- cave of the sealed gate
-- (no scripts) require 'ff6.event.382'(env)	-- Cave to the Sealed Gate: 1st Cave
-- (no scripts) require 'ff6.event.383'(env)	-- Cave to the Sealed Gate: 2nd Cave
--require 'ff6.event.384'(env)	-- Cave to the Sealed Gate: Other Caves
--require 'ff6.event.385'(env)	-- Cave to the Sealed Gate: Lava Puzzle
--require 'ff6.event.386'(env)	-- Cave to the Sealed Gate: Save Point
-- (no scripts) require 'ff6.event.387'(env)	-- Cave to the Sealed Gate (Unused)
-- (no scripts) require 'ff6.event.388'(env)	-- Cave to the Sealed Gate (Unused)

-- thamasa
--require 'ff6.event.thamasa'(env)
--require 'ff6.event.343'(env)	-- Thamasa: Exterior (WoB, First Time)
--require 'ff6.event.340'(env)	-- Thamasa: Exterior (WoB)
--require 'ff6.event.345'(env)	-- Thamasa: Armory
--require 'ff6.event.346'(env)	-- Thamasa: Inn
--require 'ff6.event.347'(env)	-- Thamasa: Item Shop
--require 'ff6.event.348'(env)	-- Thamasa: Elder's House
--require 'ff6.event.349'(env)	-- Thamasa: Strago & Relm's House
--require 'ff6.event.350'(env)	-- Thamasa: Relic Shop
--require 'ff6.event.351'(env)	-- Thamasa: Burning Building
--require 'ff6.event.341'(env)	-- Thamasa: Exterior (Kefka Attack)

-- esper mountain cave
--require 'ff6.event.371'(env)	-- Esper Mountain: Statue Cave
-- (no scripts) require 'ff6.event.372'(env)	-- Esper Mountain: Exterior A
--require 'ff6.event.373'(env)	-- Esper Mountain: Exterior B
-- (no scripts) require 'ff6.event.374'(env)	-- Esper Mountain: Exterior C
--require 'ff6.event.375'(env)	-- Esper Mountain: Caves

-- floating continent
--require 'ff6.event.376'(env)	-- Floating Island: Exterior (Start of Collapse)
-- (no scripts) require 'ff6.event.148'(env)	-- Mobliz: Exterior (Light of Judgement)
-- (no scripts) require 'ff6.event.392'(env)	-- Jidoor: Exterior (Floating Island Shadow)
--require 'ff6.event.393'(env)	-- Floating Island: Exterior (Collapsing)
--require 'ff6.event.358'(env)	-- Floating Island: Save Point
-- (no scripts) require 'ff6.event.380'(env)	-- Floating Island: Parallax Only
--require 'ff6.event.394'(env)	-- Floating Island: Exterior

-- celes on solitary island
-- (no scripts) require 'ff6.event.396'(env)	-- Solitary Island: House Exterior
--require 'ff6.event.397'(env)	-- Solitary Island: House Interior
--require 'ff6.event.398'(env)	-- Solitary Island: Beach (Fish)
--require 'ff6.event.399'(env)	-- Solitary Island: Cliff
--require 'ff6.event.400'(env)	-- Solitary Island: Beach (Raft)
-- (no scripts) require 'ff6.event.403'(env)	-- Solitary Island: Beach

-- world of ruin
--require 'ff6.event.1'(env)		-- World of Ruin
-- (no scripts) require 'ff6.event.16'(env)		-- Chocobo Stable: Exterior (WoR)
--require 'ff6.event.324'(env)	-- Albrook: Exterior (WoR)

-- get sabin
--require 'ff6.event.305'(env)	-- Tzen: Exterior (WoR)

-- get terra
--require 'ff6.event.158'(env)	-- Mobliz: Exterior (WoR)
--require 'ff6.event.150'(env)	-- Mobliz: Cave 2
--require 'ff6.event.154'(env)	-- Mobliz: Cave 1

-- gerad
--require 'ff6.event.74'(env)		-- South Figaro: Exterior (WoR)
--require 'ff6.event.68'(env)		-- Cave to South Figaro (WoR)
--require 'ff6.event.90'(env)		-- Cave to South Figaro: Turtle Room (WoR)
-- (no scripts) require 'ff6.event.92'(env)		-- South Figaro: Cave Behind Turtle
--require 'ff6.event.53'(env)		-- Cave to South Figaro: Siegfried's Tunnel
--require 'ff6.event.62'(env)		-- Figaro Castle: Upper Basement
--require 'ff6.event.63'(env)		-- Figaro Castle: Lower Basement
--require 'ff6.event.64'(env)		-- Figaro Castle: Engine Room
-- (no scripts) require 'ff6.event.65'(env)		-- Figaro Castle: Treasury
-- (no scripts) require 'ff6.event.66'(env)		-- Figaro Castle: Basement Treasure Room

-- daryl
--require 'ff6.event.189'(env)	-- Kohlingen: Exterior (WoR)
--require 'ff6.event.daryls-tomb'(env)
--require 'ff6.event.297'(env)	-- Daryl's Tomb: Entrance
-- (no scripts) require 'ff6.event.298'(env)	-- Daryl's Tomb: First Room
--require 'ff6.event.299'(env)	-- Daryl's Tomb: Upstairs
--require 'ff6.event.300'(env)	-- Daryl's Tomb: Downstairs
--require 'ff6.event.301'(env)	-- Daryl's Tomb: Stairway
-- (no scripts) require 'ff6.event.214'(env)	-- Mt. Zozo: Bridge (Setzer/Daryl Flashback)
--require 'ff6.event.11'(env)		-- Falcon: Exterior
--require 'ff6.event.12'(env)		-- Falcon: Interior
--require 'ff6.event.17'(env)		-- Falcon: Exterior (Cutscenes)
-- (no scripts) require 'ff6.event.215'(env)	-- Blank (Falcon Flying Off)

--require 'ff6.event.413'(env)	-- Colosseum

-- cyan in mt zozo
-- (no scripts) require 'ff6.event.176'(env)	-- Mt. Zozo: Bridge
-- (no scripts) require 'ff6.event.177'(env)	-- Mt. Zozo: Treasure Cliff
-- (no scripts) require 'ff6.event.178'(env)	-- Mt. Zozo: Cliff to Cyan's Cave
--require 'ff6.event.179'(env)	-- Mt. Zozo: Interior
--require 'ff6.event.180'(env)	-- Mt. Zozo: Cyan's Cave
--require 'ff6.event.181'(env)	-- Mt. Zozo: Cyan's Cliff

-- relm in jidoor
--require 'ff6.event.207'(env)	-- Jidoor: Owzer's Basement
--require 'ff6.event.208'(env)	-- Jidoor: Chadarnook's Room

-- sabin's quest
--require 'ff6.event.127'(env)	-- Duncan's House: Exterior
--require 'ff6.event.128'(env)	-- Duncan's House: Interior

-- gau's
--require 'ff6.event.353'(env)	-- Cave in the Veldt
--require 'ff6.event.131'(env)	-- Crazy Old Man's House: Exterior (WoR)

-- shadow's dreams
--require 'ff6.event.shadows-dreams'(env)
-- (no scripts) require 'ff6.event.4'(env)		-- Empty (Shadow's Dream)
-- (no scripts) require 'ff6.event.174'(env)	-- Phantom Forest (Shadow's Dream)
-- (no scripts) require 'ff6.event.170'(env)	-- Baren Falls: Riverbank (Shadow's Dream)
-- (no scripts) require 'ff6.event.182'(env)	-- Thamasa: Exterior (Shadow's Dream)
-- (no scripts) require 'ff6.event.342'(env)	-- Thamasa: Exterior (Baram & Clyde)

-- narshe / mog / umaro
--require 'ff6.event.32'(env)		-- Narshe: South Exterior (WoR)
--require 'ff6.event.33'(env)		-- Narshe: North Exterior (WoR)
--require 'ff6.event.34'(env)		-- Narshe: Hills Maze (WoR)
--require 'ff6.event.umaros-cave'(env)
--require 'ff6.event.35'(env)		-- Narshe: Cliffs (WoR)
-- (no scripts) require 'ff6.event.36'(env)		-- Narshe: North Caves (WoR)
-- (no scripts) require 'ff6.event.37'(env)		-- Narshe: 3-Party Cave (WoR)
-- (no scripts) require 'ff6.event.38'(env)		-- Narshe: South Caves (WoR)
--require 'ff6.event.44'(env)		-- Narshe: Moogle Cave (WoR)
--require 'ff6.event.281'(env)	-- Umaro's Cave: Other Caves
--require 'ff6.event.282'(env)	-- Umaro's Cave: Second Cave
--require 'ff6.event.283'(env)	-- Umaro's Cave: Umaro's Room

-- strago at fanatic's tower
--require 'ff6.event.362'(env)	-- Fanatics' Tower: Bottom
--require 'ff6.event.363'(env)	-- Fanatics' Tower: 1st Level
-- (no scripts) require 'ff6.event.359'(env)	-- Fanatics' Tower: 2nd Level
-- (no scripts) require 'ff6.event.360'(env)	-- Fanatics' Tower: 3rd Level
-- (no scripts) require 'ff6.event.361'(env)	-- Fanatics' Tower: 4th Level
--require 'ff6.event.364'(env)	-- Fanatics' Tower: Top
--require 'ff6.event.365'(env)	-- Fanatics' Tower: 1st Treasure Room
-- (no scripts) require 'ff6.event.367'(env)	-- Fanatics' Tower: 2nd Treasure Room
--require 'ff6.event.368'(env)	-- Fanatics' Tower: 3rd Treasure Room
-- (no scripts) require 'ff6.event.369'(env)	-- Fanatics' Tower: 4th Treasure Room
-- (no scripts) require 'ff6.event.370'(env)	-- Fanatics' Tower: Secret Treasure Room
--require 'ff6.event.366'(env)	-- Fanatics' Tower: Top Treasure Room

-- thamasa wor / ebot's rock
--require 'ff6.event.ebots-rock'(env)
--require 'ff6.event.344'(env)	-- Thamasa: Exterior (WoR)
--require 'ff6.event.404'(env)	-- Ebot's Rock: Teleport Caves
--require 'ff6.event.405'(env)	-- Ebot's Rock: Other Caves

-- locke at phoenix cave
--require 'ff6.event.phoenix-cave'(env)
--require 'ff6.event.318'(env)	-- Phoenix Cave: Entrance
--require 'ff6.event.315'(env)	-- Phoenix Cave: Upstairs
--require 'ff6.event.313'(env)	-- Phoenix Cave: Downstairs
-- (no scripts) require 'ff6.event.316'(env)	-- Phoenix Cave: Upstairs (Unused)
-- (no scripts) require 'ff6.event.314'(env)	-- Phoenix Cave: Downstairs (Unused)

-- gogo
--require 'ff6.event.276'(env)	-- Gogo's Cave: First 3 Rooms
-- (no scripts) require 'ff6.event.277'(env)	-- Gogo's Cave: Short Tunnel
--require 'ff6.event.279'(env)	-- Gogo's Cave: Save Point
--require 'ff6.event.280'(env)	-- Gogo's Cave: Last 2 Rooms
--require 'ff6.event.278'(env)	-- Gogo's Cave: Gogo's Room

-- cyan's dreams / doma castle wor
--require 'ff6.event.cyans-dream'(env)
--require 'ff6.event.125'(env)	-- Doma Castle: Exterior (Cyan's Dream)
--require 'ff6.event.126'(env)	-- Doma Castle: Interior (Cyan's Dream)
--require 'ff6.event.317'(env)	-- Cyan's Dream: 3 Stooges
--require 'ff6.event.143'(env)	-- Phantom Train: Exterior (Cyan's Dream)
--require 'ff6.event.322'(env)	-- Phantom Train: 1st Train Car (Cyan's Dream)
--require 'ff6.event.144'(env)	-- Phantom Train: 2nd Train Car (Cyan's Dream)
--require 'ff6.event.321'(env)	-- Phantom Train: 3rd Train Car (Cyan's Dream)
--require 'ff6.event.319'(env)	-- Cyan's Dream: Cliffs
--require 'ff6.event.320'(env)	-- Cyan's Dream: Caves

-- ancient castle
-- (no scripts) require 'ff6.event.401'(env)	-- Ancient Castle: Cave
--require 'ff6.event.402'(env)	-- Ancient Castle: Save Point Cave
--require 'ff6.event.407'(env)	-- Ancient Castle: Exterior
--require 'ff6.event.406'(env)	-- Ancient Castle: Interior
--require 'ff6.event.408'(env)	-- Ancient Castle: Library/Basement

-- kefka's tower
	-- party 1 route
--require 'ff6.event.kefkas-tower'(env)
--require 'ff6.event.334'(env)	-- Kefka's Tower: Exterior
--require 'ff6.event.303'(env)	-- Kefka's Tower
-- (no scripts) require 'ff6.event.304'(env)	-- Kefka's Tower: Fixed Dice Room
--require 'ff6.event.292'(env)	-- Kefka's Tower: Small Switch Room
	-- stuck ... party 2 route
--require 'ff6.event.338'(env)	-- Kefka's Tower: Minerva Room and Tack Star Room
--require 'ff6.event.331'(env)	-- Kefka's Tower: Atma's Room
--require 'ff6.event.329'(env)	-- Kefka's Tower
--require 'ff6.event.409'(env)	-- Kefka's Tower: Tube Room
	-- ... party 1 continues
-- (no scripts) require 'ff6.event.352'(env)	-- Kefka's Tower: Tube Room
-- (no scripts) require 'ff6.event.295'(env)	-- Kefka's Tower: Before Tube Room
--require 'ff6.event.337'(env)	-- Kefka's Tower: Lower Switch Room
	-- ... party 2 continues
-- (no scripts) require 'ff6.event.294'(env)	-- Kefka's Tower: Before Gold Dragon
--require 'ff6.event.335'(env)	-- Kefka's Tower: Gold Dragon's Room
--require 'ff6.event.354'(env)	-- Kefka's Tower: Goddess/Skull Dragon Rooms
	-- party 3
-- (no scripts) require 'ff6.event.339'(env)	-- Kefka's Tower
-- (no scripts) require 'ff6.event.296'(env)	-- Kefka's Tower: Inferno's Room (Upstairs)
--require 'ff6.event.410'(env)	-- Kefka's Tower: Inferno's Room
-- (no scripts) require 'ff6.event.293'(env)	-- Kefka's Tower
	-- all 3 parties
--require 'ff6.event.355'(env)	-- Kefka's Tower: Doom/Upper Switch Rooms
--require 'ff6.event.291'(env)	-- Kefka's Tower: Guardian's Room
--require 'ff6.event.411'(env)	-- Kefka's Tower: Final Switch Room
--require 'ff6.event.287'(env)	-- Kefka's Tower: After Guardian
--require 'ff6.event.412'(env)	-- Kefka's Tower: Behind Poltergeist
--require 'ff6.event.336'(env)	-- Kefka's Tower
--require 'ff6.event.356'(env)	-- Kefka's Tower: Top
--require 'ff6.event.357'(env)	-- Kefka's Tower: Top
--(no scripts) require 'ff6.event.267'(env)	-- Kefka's Tower: Stairway (Unused)

-- ending
-- (no scripts) require 'ff6.event.129'(env)	-- Mountaintop (Ending)
-- (no scripts) require 'ff6.event.136'(env)	-- Mountain Waterfall (Ending)
-- (no scripts) require 'ff6.event.183'(env)	-- Mobliz: Cave 1 (Ending)
-- (no scripts) require 'ff6.event.184'(env)	-- Mobliz: Exterior (Ending)
-- (no scripts) require 'ff6.event.190'(env)	-- Lete River: Exterior (Ending)
-- (no scripts) require 'ff6.event.210'(env)	-- Doma Castle: Exterior (Ending)
-- (no scripts) require 'ff6.event.211'(env)	-- Narshe: Cliffs (Ending)
-- (no scripts) require 'ff6.event.212'(env)	-- Gogo's Cave: Bridges (Ending)
-- (no scripts) require 'ff6.event.213'(env)	-- Crescent Mountain: Interior (Ending)
-- (no scripts) require 'ff6.event.268'(env)	-- Magitek Research Facility: Tube Room (Ending)
-- (no scripts) require 'ff6.event.302'(env)	-- Thamasa: Exterior (Ending)

-- (no scripts) require 'ff6.event.275'(env)	-- Unused
--require 'ff6.event.45'(env)	-- missing
--require 'ff6.event.46'(env)	-- missing
--require 'ff6.event.118'(env)	-- missing
--require 'ff6.event.122'(env)	-- missing
--require 'ff6.event.199'(env)	-- missing
--require 'ff6.event.222'(env)	-- missing
--require 'ff6.event.223'(env)	-- missing
--require 'ff6.event.224'(env)	-- missing
--require 'ff6.event.227'(env)	-- missing
--require 'ff6.event.228'(env)	-- missing
--require 'ff6.event.229'(env)	-- missing
--require 'ff6.event.230'(env)	-- missing
--require 'ff6.event.254'(env)	-- missing
--require 'ff6.event.255'(env)	-- missing
--require 'ff6.event.256'(env)	-- missing
--require 'ff6.event.257'(env)	-- missing
--require 'ff6.event.258'(env)	-- missing
--require 'ff6.event.259'(env)	-- missing
--require 'ff6.event.260'(env)	-- missing
--require 'ff6.event.261'(env)	-- missing
--require 'ff6.event.286'(env)	-- missing
--require 'ff6.event.333'(env)	-- missing
--require 'ff6.event.381'(env)	-- missing
--require 'ff6.event.389'(env)	-- missing
--require 'ff6.event.390'(env)	-- missing
--require 'ff6.event.395'(env)	-- missing
--require 'ff6.event.414'(env)	-- missing

return env
