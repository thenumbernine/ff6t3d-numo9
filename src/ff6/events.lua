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
local env = setmetatable({}, {__index=require 'ff6.event-env'})

-- includes GameOver which loads map 5
require 'ff6.event.common'(env)

-- this has the playback of maps 23, 20, 244, 18, 19
require 'ff6.event.start'(env)
-- (no scripts) require 'ff6.event.5'(env)	-- Empty (Mog Narration)

-- here instead of further below because it is used by:
-- 	9: 3-way split stage
-- 	30: narshe
-- 	75: south figaro
require 'ff6.event.story-3-fork'(env)

-- Narshe, intro:
require 'ff6.event.narshe'(env)
-- (no scripts) require 'ff6.event.18'(env)	-- Narshe: Mountaintop (Intro)
require 'ff6.event.19'(env)		-- Narshe: South Exterior (Intro)
require 'ff6.event.20'(env)		-- Narshe: South Exterior (WoB)
require 'ff6.event.23'(env)		-- Narshe: Cliffs (WoB)
require 'ff6.event.30'(env)		-- Narshe: Other Rooms
require 'ff6.event.39'(env)		-- Narshe: North Exterior (Intro)
require 'ff6.event.41'(env)		-- Narshe: Whelk Cave (Intro)
require 'ff6.event.42'(env)		-- Narshe: Tritoch's Cave (Intro)
require 'ff6.event.50'(env)		-- Narshe: South Caves (WoB)
require 'ff6.event.51'(env)		-- Narshe: 3-Party Cave (WoB)
require 'ff6.event.104'(env)	-- Narshe: Beginner's House (main room)
require 'ff6.event.105'(env)	-- Narshe: Beginner's House (left room)
require 'ff6.event.106'(env)	-- Narshe: Beginner's House (middle room)
require 'ff6.event.107'(env)	-- Narshe: Beginner's House (right room)
-- narshe after the 3-way-split joins
require 'ff6.event.21'(env)		-- Narshe: North Exterior (WoB)
require 'ff6.event.22'(env)		-- Narshe: Hills Maze (WoB)
require 'ff6.event.24'(env)		-- Narshe: Weapon Shop
require 'ff6.event.25'(env)		-- Narshe: Armor Shop
require 'ff6.event.26'(env)		-- Narshe: Item Shop
require 'ff6.event.27'(env)		-- Narshe: Relic Shop
require 'ff6.event.28'(env)		-- Narshe: Inn
require 'ff6.event.29'(env)		-- Narshe: Cafe
-- (no scripts) require 'ff6.event.31'(env)		-- Narshe: Chocobo Stable
-- (no scripts) require 'ff6.event.43'(env)		-- Narshe: Tritoch's Cave (WoB)

-- Vector (intro cutscene & flashback):
require 'ff6.event.244'(env)	-- Vector: Upper Castle Exterior
require 'ff6.event.250'(env)	-- Vector: Castle Interior

-- World Map, Narshe to Figaro Castle:
require 'ff6.event.0'(env)		-- World of Balance
-- (no scripts) require 'ff6.event.14'(env)	-- Chocobo Stable: Exterior (WoB)
require 'ff6.event.15'(env)		-- Chocobo Stable: Interior

-- Figaro Castle
require 'ff6.event.figaro-castle'(env)
require 'ff6.event.55'(env)		-- Figaro Castle: Exterior
require 'ff6.event.57'(env)		-- Figaro Castle: West Tower
require 'ff6.event.58'(env)		-- Figaro Castle: Throne Room
require 'ff6.event.59'(env)		-- Figaro Castle: Other Rooms
require 'ff6.event.60'(env)		-- Figaro Castle: Library
require 'ff6.event.61'(env)		-- Figaro Castle: Switch Room and Prison
-- (no scripts) require 'ff6.event.54'(env)	-- Figaro Castle: Submerging
-- (no scripts) require 'ff6.event.56'(env)	-- Figaro Castle: Empty Desert
-- (no scripts) requrie 'ff6.event.67'(env)	-- Figaro Castle: Night Time

-- Cave To South Figaro
require 'ff6.event.71'(env)		-- Cave to South Figaro: Outside
require 'ff6.event.73'(env)		-- Cave to South Figaro: Turtle Room (Terra/Locke/Edgar)
require 'ff6.event.72'(env)		-- Cave to South Figaro (Terra/Locke/Edgar)

-- Sabin's House
require 'ff6.event.93'(env)		-- Sabin's House: Exterior
require 'ff6.event.94'(env)		-- Sabin's House: Interior

-- South Figaro
require 'ff6.event.south-figaro'(env)
require 'ff6.event.75'(env)		-- South Figaro: Exterior (WoB)
require 'ff6.event.76'(env)		-- South Figaro: Inn/Relic Shop
require 'ff6.event.77'(env)		-- South Figaro: Arsenal
require 'ff6.event.78'(env)		-- South Figaro: Cafe
--79	South Figaro (Unused)
require 'ff6.event.80'(env)		-- South Figaro: Chocobo Stable
require 'ff6.event.81'(env)		-- South Figaro: Rich Man's House
--82	South Figaro: Interior (Unused)
require 'ff6.event.83'(env)		-- South Figaro: Basement
require 'ff6.event.84'(env)		-- South Figaro: Clock Room
require 'ff6.event.85'(env)		-- South Figaro: Item Shop
require 'ff6.event.86'(env)		-- South Figaro: Other Rooms
-- (no scripts) require 'ff6.event.87'(env)	-- South Figaro: Escape Tunnel
require 'ff6.event.88'(env)		-- South Figaro: Basement Save Point
-- (no scripts) require 'ff6.event.89'(env)	-- South Figaro: Basement Treasure Rooms
require 'ff6.event.91'(env)		-- South Figaro: Docks
--220	South Figaro: Docks (Unused)

-- Mt Kolts:
require 'ff6.event.95'(env)		-- Mt. Kolts: Entrance
-- (no scripts) require 'ff6.event.100'(env)	-- Mt. Kolts: Interior
require 'ff6.event.96'(env)		-- Mt. Kolts: Lower Exterior
-- (no scripts) require 'ff6.event.102'(env)	-- Mt. Kolts: Back Side Exterior
require 'ff6.event.97'(env)		-- Mt. Kolts: Upper Exterior
require 'ff6.event.103'(env)	-- Mt. Kolts: Save Point
require 'ff6.event.98'(env)		-- Mt. Kolts: Vargas' Area
require 'ff6.event.101'(env)	-- Mt. Kolts: Exit
--99	Mt. Kolts (Unused)

-- Returner's Hideout:
require 'ff6.event.returners-hideout'(env)
require 'ff6.event.108'(env)	-- Returner's Hideout: Entrance
require 'ff6.event.109'(env)	-- Returner's Hideout: Main Room
require 'ff6.event.110'(env)	-- Returner's Hideout: Other Rooms
require 'ff6.event.111'(env)	-- Returner's Hideout: Inn
require 'ff6.event.112'(env)	-- Returner's Hideout: Tunnel to Lete River

-- Lete River:
require 'ff6.event.lete-river'(env)
require 'ff6.event.113'(env)	-- Lete River: Exterior
require 'ff6.event.114'(env)	-- Lete River: Caves

-- 3-split choose-your-adventure...
require 'ff6.event.9'(env)		-- Blank Map (3 Scenarios)

-- locke's scenerio:
require 'ff6.event.69'(env)		-- Cave to South Figaro (Locke/Celes)
require 'ff6.event.70'(env)		-- Cave to South Figaro: Turtle Room (Locke/Celes)

-- banon's scenerio
-- (no scripts) require 'ff6.event.48'(env)		-- Narshe: Cave to Checkpoint (WoB)
require 'ff6.event.49'(env)		-- Narshe: Checkpoint Cave (WoB)
require 'ff6.event.52'(env)		-- Narshe: Moogle Cave (WoB)
--40	Narshe: Caves (Unused)

-- sabin's scenerio
require 'ff6.event.gau-dad'(env)
require 'ff6.event.115'(env)	-- Crazy Old Man's House: Exterior (WoB)
require 'ff6.event.116'(env)	-- Crazy Old Man's House: Interior

require 'ff6.event.imperial-camp'
require 'ff6.event.117'(env)	-- Imperial Camp: On Foot
require 'ff6.event.119'(env)	-- Imperial Camp: Magitek Armor
require 'ff6.event.120'(env)	-- Doma Castle: Exterior (Imperial Siege)
require 'ff6.event.121'(env)	-- Doma Castle: Exterior (Poisoning)
require 'ff6.event.123'(env)	-- Doma Castle: Interior
require 'ff6.event.124'(env)	-- Doma Castle: Cyan's Room
require 'ff6.event.285'(env)	-- Doma Castle: Exterior (WoB)

-- (no scripts) require 'ff6.event.132'(env)	-- Phantom Forest: Main Area
require 'ff6.event.133'(env)	-- Phantom Forest: Recovery Spring
require 'ff6.event.134'(env)	-- Phantom Forest: Fork
-- (no scripts) require 'ff6.event.135'(env)	-- Phantom Forest: Path to Phantom Train
-- (no scripts) require 'ff6.event.130'(env)	-- Phantom Forest (Ending)

-- (no scripts) require 'ff6.event.139'(env)	-- Phantom Train: Platform (Dead People Get On)
require 'ff6.event.phantom-train'(env)
require 'ff6.event.140'(env)	-- Phantom Train: Platform (Party Gets On)
require 'ff6.event.141'(env)	-- Phantom Train: Exterior (Front Cars)
require 'ff6.event.142'(env)	-- Phantom Train: Exterior (Rear Cars)
require 'ff6.event.145'(env)	-- Phantom Train: Seating Cars
require 'ff6.event.146'(env)	-- Phantom Train: Caboose Room and Engine Room
require 'ff6.event.147'(env)	-- Phantom Train: Dining Car
require 'ff6.event.149'(env)	-- Phantom Train: Seating Car with Switch
require 'ff6.event.151'(env)	-- Phantom Train: Hallway
require 'ff6.event.152'(env)	-- Phantom Train: Caboose
require 'ff6.event.153'(env)	-- Phantom Train: Small Rooms
-- (no scripts) require 'ff6.event.138'(env)	-- Phantom Train: Platform (Party Gets Off)
require 'ff6.event.137'(env)	-- Phantom Train: Platform (After Train Leaves)

-- (no scripts) require 'ff6.event.166'(env)	-- Baren Falls: Entrance
require 'ff6.event.155'(env)	-- Baren Falls: Interior
require 'ff6.event.156'(env)	-- Baren Falls: Exterior
-- (no scripts) require 'ff6.event.159'(env)	-- Baren Falls: Riverbank

-- Mobliz
require 'ff6.event.157'(env)	-- Mobliz: Exterior (WoB)
require 'ff6.event.160'(env)	-- Mobliz: Inn
require 'ff6.event.161'(env)	-- Mobliz: Arsenal
require 'ff6.event.162'(env)	-- Mobliz: Relic Shop
require 'ff6.event.163'(env)	-- Mobliz: Mail House
require 'ff6.event.164'(env)	-- Mobliz: Item Shop
require 'ff6.event.165'(env)	-- Mobliz: Other Rooms

-- TODO Crescent Mountain
require 'ff6.event.crescent-mountain'(env)
require 'ff6.event.167'(env)	-- Crescent Mountain: Interior
require 'ff6.event.168'(env)	-- Crescent Mountain: Exterior

require 'ff6.event.169'(env)	-- Nikeah: Exterior
require 'ff6.event.171'(env)	-- Nikeah: Inn
require 'ff6.event.172'(env)	-- Nikeah: Cafe
require 'ff6.event.173'(env)	-- Nikeah: Chocobo Stable
require 'ff6.event.187'(env)	-- Nikeah: Docks

-- (no scripts) require 'ff6.event.2'(env)	-- Serpent Trench
require 'ff6.event.175'(env)	-- Serpent Trench: Caves
require 'ff6.event.47'(env)		-- South Figaro: Exterior (Sneaking Out)

require 'ff6.event.kohlingen'(env)
require 'ff6.event.188'(env)	-- Kohlingen: Exterior (WoB)
require 'ff6.event.191'(env)	-- Kohlingen: Inn
--require 'ff6.event.192'(env)	-- Kohlingen (Unused)
--require 'ff6.event.193'(env)	-- Kohlingen (Unused)
require 'ff6.event.194'(env)	-- Kohlingen: General Store
require 'ff6.event.195'(env)	-- Kohlingen: Crazy Man's House
require 'ff6.event.197'(env)	-- Kohlingen: Rachel's House

-- TODO everything beneath this line...

--[[ from everything8215's ff6tools:
(what's left)
1	World of Ruin
3	Empty
4	Empty (Shadow's Dream)
6	Blackjack: Exterior
7	Blackjack: Interior
8	Blackjack: Parlor
10	Blackjack: Exterior (Cutscenes)
11	Falcon: Exterior
12	Falcon: Interior
13	Blackjack: Exterior (Breaking Apart)
16	Chocobo Stable: Exterior (WoR)
17	Falcon: Exterior (Cutscenes)
32	Narshe: South Exterior (WoR)
33	Narshe: North Exterior (WoR)
34	Narshe: Hills Maze (WoR)
35	Narshe: Cliffs (WoR)
36	Narshe: North Caves (WoR)
37	Narshe: 3-Party Cave (WoR)
38	Narshe: South Caves (WoR)
44	Narshe: Moogle Cave (WoR)
45 	missing
46 	missing
118	missing
122	missing
53	Cave to South Figaro: Siegfried's Tunnel
62	Figaro Castle: Upper Basement
63	Figaro Castle: Lower Basement
64	Figaro Castle: Engine Room
65	Figaro Castle: Treasury
66	Figaro Castle: Basement Treasure Room
68	Cave to South Figaro (WoR)
74	South Figaro: Exterior (WoR)
90	Cave to South Figaro: Turtle Room (WoR)
92	South Figaro: Cave Behind Turtle
143	Phantom Train: Exterior (Cyan's Dream)
144	Phantom Train: 2nd Train Car (Cyan's Dream)
125	Doma Castle: Exterior (Cyan's Dream)
126	Doma Castle: Interior (Cyan's Dream)
127	Duncan's House: Exterior
128	Duncan's House: Interior
129	Mountaintop (Ending)
131	Crazy Old Man's House: Exterior (WoR)
136	Mountain Waterfall (Ending)
148	Mobliz: Exterior (Light of Judgement)
150	Mobliz: Cave 2
154	Mobliz: Cave 1
158	Mobliz: Exterior (WoR)
170	Baren Falls: Riverbank (Shadow's Dream)
174	Phantom Forest (Shadow's Dream)
176	Mt. Zozo: Bridge
177	Mt. Zozo: Treasure Cliff
178	Mt. Zozo: Cliff to Cyan's Cave
179	Mt. Zozo: Interior
180	Mt. Zozo: Cyan's Cave
181	Mt. Zozo: Cyan's Cliff
182	Thamasa: Exterior (Shadow's Dream)
183	Mobliz: Cave 1 (Ending)
184	Mobliz: Exterior (Ending)
185	Colosseum Guy's House: Exterior
186	Colosseum Guy's House: Interior
189	Kohlingen: Exterior (WoR)
190	Lete River: Exterior (Ending)
196	Maranda: Lola's House
198	Jidoor: Exterior
199	missing
200	Jidoor: Auction House
201	Jidoor: Item Shop
202	Jidoor: Relic Shop
203	Jidoor: Armor Shop
204	Jidoor: Weapon Shop
205	Jidoor: Chocobo Stable
206	Jidoor: Inn
207	Jidoor: Owzer's Basement
208	Jidoor: Chadarnook's Room
209	Jidoor: Owzer's House
210	Doma Castle: Exterior (Ending)
211	Narshe: Cliffs (Ending)
212	Gogo's Cave: Bridges (Ending)
213	Crescent Mountain: Interior (Ending)
214	Mt. Zozo: Bridge (Setzer/Darill Flashback)
215	Blank (Falcon Flying Off)
216	Esper World: Doors Closing
217	Esper World: Exterior
218	Esper World: Cave to Exit
219	Esper World: Interior
221	Zozo: Exterior
222	missing
223	missing
224	missing
225	Zozo: Interior
226	Zozo: Ramuh's Room
227	missing
228	missing
229	missing
230	missing
231	Opera House: Theater (WoR)
232	Opera House: Backstage (Before Opera)
233	Opera House: Stage (Fight Scene)
234	Opera House: Stage (Intro)
235	Opera House: Stage (Catwalk)
236	Opera House: Castle
237	Opera House: Lobby
238	Opera House: Backstage (During Opera)
239	Opera House: Stage (Lights Out)
240	Vector: Town Exterior (After Train Ride)
241	Vector: Upper Castle Exterior (Cranes)
242	Vector: Town Exterior
243	Vector: Lower Castle Exterior
245	Vector: Inn
246	Vector: Weapon Shop
247	Vector: Cafe
248	Vector: Armor Shop
249	Vector: Tiny House
251	Vector: Castle Dining Room
252	Vector: Castle Barracks
253	Vector: Town Exterior (On Fire)
254	missing
255	missing
256	missing
257	missing
258	missing
259	missing
260	missing
261	missing
262	Magitek Factory: Upper Room
263	Magitek Factory: Lower Room
264	Magitek Factory: Garbage Room
265	Magitek Factory (Unused)
266	Magitek Research Facility: Elevator
267	Kefka's Tower: Stairway (Unused)
268	Magitek Research Facility: Tube Room (Ending)
269	Magitek Research Facility: Stairway
270	Magitek Factory: Save Point
271	Magitek Research Facility: Tube Room
272	Magitek Research Facility: Train Room
273	Magitek Research Facility: Number 024's Room
274	Magitek Research Facility: Esper Room
275	Unused
276	Gogo's Cave: First 3 Rooms
277	Gogo's Cave: Short Tunnel
278	Gogo's Cave: Gogo's Room
279	Gogo's Cave: Save Point
280	Gogo's Cave: Last 2 Rooms
281	Umaro's Cave: Other Caves
282	Umaro's Cave: Second Cave
283	Umaro's Cave: Umaro's Room
284	Maranda: Exterior
286	missing
287	Kefka's Tower: After Guardian
288	Maranda: Inn
289	Maranda: Weapon Shop
290	Maranda: Armor Shop
291	Kefka's Tower: Guardian's Room
292	Kefka's Tower: Small Switch Room
293	Kefka's Tower
294	Kefka's Tower: Before Gold Dragon
295	Kefka's Tower: Before Tube Room
296	Kefka's Tower: Inferno's Room (Upstairs)
297	Darill's Tomb: Entrance
298	Darill's Tomb: First Room
299	Darill's Tomb: Upstairs
300	Darill's Tomb: Downstairs
301	Darill's Tomb: Stairway
302	Thamasa: Exterior (Ending)
303	Kefka's Tower
304	Kefka's Tower: Fixed Dice Room
305	Tzen: Exterior (WoR)
306	Tzen: Exterior (WoB)
307	Tzen: Item Shop
308	Tzen: Inn
309	Tzen: Weapon Shop
310	Tzen: Armor Shop
311	Tzen: Collapsing House
312	Tzen: Relic Shop
313	Phoenix Cave: Downstairs
314	Phoenix Cave: Downstairs (?)
315	Phoenix Cave: Upstairs
316	Phoenix Cave: Upstairs (?)
317	Cyan's Dream: 3 Stooges
318	Phoenix Cave: Entrance
319	Cyan's Dream: Cliffs
320	Cyan's Dream: Caves
321	Phantom Train: Third Train Car (Cyan's Dream)
322	Phantom Train: First Train Car (Cyan's Dream)
323	Albrook: Exterior (WoB)
324	Albrook: Exterior (WoR)
325	Albrook: Inn
326	Albrook: Weapon Shop
327	Albrook: Armor Shop
328	Albrook: Item Shop
329	Kefka's Tower
330	Albrook: Cafe/Relic Shop
331	Kefka's Tower: Atma's Room
332	Albrook: Docks
333	missing
334	Kefka's Tower: Exterior
335	Kefka's Tower: Gold Dragon's Room
336	Kefka's Tower
337	Kefka's Tower: Lower Switch Room
338	Kefka's Tower: Minerva Room and Tack Star Room
339	Kefka's Tower
340	Thamasa: Exterior (WoB)
341	Thamasa: Exterior (Kefka Attack)
342	Thamasa: Exterior (Baram & Clyde)
343	Thamasa: Exterior (WoB, First Time)
344	Thamasa: Exterior (WoR)
345	Thamasa: Armory
346	Thamasa: Inn
347	Thamasa: Item Shop
348	Thamasa: Elder's House
349	Thamasa: Strago & Relm's House
350	Thamasa: Relic Shop
351	Thamasa: Burning Building
352	Kefka's Tower: Tube Room
353	Cave in the Veldt
354	Kefka's Tower: Goddess/Skull Dragon Rooms
355	Kefka's Tower: Doom/Upper Switch Rooms
356	Kefka's Tower: Top
357	Kefka's Tower: Top
358	Floating Island: Save Point
359	Fanatics' Tower: 2nd Level
360	Fanatics' Tower: 3rd Level
361	Fanatics' Tower: 4th Level
362	Fanatics' Tower: Bottom
363	Fanatics' Tower: 1st Level
364	Fanatics' Tower: Top
365	Fanatics' Tower: 1st Treasure Room
366	Fanatics' Tower: Top Treasure Room
367	Fanatics' Tower: 2nd Treasure Room
368	Fanatics' Tower: 3rd Treasure Room
369	Fanatics' Tower: 4th Treasure Room
370	Fanatics' Tower: Secret Treasure Room
371	Esper Mountain: Statue Cave
372	Esper Mountain: Exterior A
373	Esper Mountain: Exterior B
374	Esper Mountain: Exterior C
375	Esper Mountain: Caves
376	Floating Island: Exterior (Start of Collapse)
377	Imperial Base: Exterior
378	Imperial Base: Interior
379	Imperial Base (Unused)
380	Floating Island: Parallax Only
381	missing
382	Cave to the Sealed Gate: 1st Cave
383	Cave to the Sealed Gate: 2nd Cave
384	Cave to the Sealed Gate: Other Caves
385	Cave to the Sealed Gate: Lava Puzzle
386	Cave to the Sealed Gate: Save Point
387	Cave to the Sealed Gate (Unused)
388	Cave to the Sealed Gate (Unused)
389	missing
390	missing
391	Cave to the Sealed Gate: Gate
392	Jidoor: Exterior (Floating Island Shadow)
393	Floating Island: Exterior (Collapsing)
394	Floating Island: Exterior
395	missing
396	Solitary Island: House Exterior
397	Solitary Island: House Interior
398	Solitary Island: Beach (Fish)
399	Solitary Island: Cliff
400	Solitary Island: Beach (Raft)
401	Ancient Castle: Cave
402	Ancient Castle: Save Point Cave
403	Solitary Island: Beach
404	Ebot's Rock: Teleport Caves
405	Ebot's Rock: Other Caves
406	Ancient Castle: Interior
407	Ancient Castle: Exterior
408	Ancient Castle: Library/Basement
409	Kefka's Tower: Tube Room
410	Kefka's Tower: Inferno's Room
411	Kefka's Tower: Final Switch Room
412	Kefka's Tower: Behind Poltergeist
413	Colosseum
414	missing
--]]

return env
