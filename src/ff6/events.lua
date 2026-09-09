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
--require 'ff6.event.5'(env)	-- game over / black generic stage

-- Narshe:
require 'ff6.event.narshe'(env)
--require 'ff6.event.18'(env)	-- intro cliff
require 'ff6.event.19'(env)		-- intro narshe
require 'ff6.event.20'(env)		-- wob narshe south exterior
require 'ff6.event.23'(env)		-- intro cutscene narshe north cliff
require 'ff6.event.30'(env)		-- narshe indoors
require 'ff6.event.39'(env)		-- intro narshe south exterior
require 'ff6.event.41'(env)		-- narshe caves: intro north mines & west cave to south exit
require 'ff6.event.42'(env)		-- intro narshe tritoch mines
require 'ff6.event.50'(env)		-- narshe west caves
require 'ff6.event.51'(env)		-- narshe west caves defend-terra locke+moogles battle
require 'ff6.event.104'(env)	-- tutorial house entrance hallway
require 'ff6.event.105'(env)	-- tutorial house left room
require 'ff6.event.106'(env)	-- tutorial house middle room
require 'ff6.event.107'(env)	-- tutorial house right room

-- Vector:
require 'ff6.event.244'(env)	-- vector ziggurat roof
require 'ff6.event.250'(env)	-- vector indoors & banquet

-- World Map:
require 'ff6.event.0'(env)		-- WoB map
--require 'ff6.event.14'(env)	-- chocobo stable WoB outside
require 'ff6.event.15'(env)		-- chocobo stable inside

-- Figaro Castle
require 'ff6.event.figarocastle'(env)
require 'ff6.event.55'(env)		-- figaro castle outside
require 'ff6.event.57'(env)		-- figaro castle left tower
require 'ff6.event.58'(env)		-- figaro castle throneroom
require 'ff6.event.59'(env)		-- figaro castle interior
require 'ff6.event.60'(env)		-- figaro castle library
require 'ff6.event.61'(env)		-- figaro castle engine room
--require 'ff6.event.54'(env)	-- figaro castle submerging
--require 'ff6.event.56'(env)	-- figaro castle sand

-- Cave To South Figaro
require 'ff6.event.71'(env)		-- cave to south figaro outside
require 'ff6.event.73'(env)		-- cave to south figaro turtle room (terra/locke/edgar)
require 'ff6.event.72'(env)		-- cave to south figaro (terra/locke/edgar)

-- Sabin's House
require 'ff6.event.93'(env)		-- sabin's house: exterior
require 'ff6.event.94'(env)		-- sabin's house: interior

-- South Figaro
require 'ff6.event.southfigaro'(env)
require 'ff6.event.75'(env)		-- south figaro: exterior (wob)
require 'ff6.event.76'(env)		-- south figaro: inn/relic shop
require 'ff6.event.77'(env)		-- south figaro: arsenal
require 'ff6.event.78'(env)		-- south figaro: cafe
--(79 unused)
require 'ff6.event.80'(env)		-- south figaro: chocobo stable
require 'ff6.event.81'(env)		-- south figaro: rich man's house
--(82 unused)
require 'ff6.event.83'(env)		-- South Figaro: Basement
require 'ff6.event.84'(env)		-- South Figaro: Clock Room
require 'ff6.event.85'(env)		-- South Figaro: Item Shop
require 'ff6.event.86'(env)		-- South Figaro: Other Rooms
--require 'ff6.event.87'(env)	-- South Figaro: Escape Tunnel
require 'ff6.event.88'(env)		-- South Figaro: Basement Save Point
--require 'ff6.event.89'(env)		-- South Figaro: Basement Treasure Rooms
-- TODO error require 'ff6.event.91'(env)		-- South Figaro: Docks


-- TODO everythign beneath this line...
-- 3-split choose-your-adventure...
--require 'ff6.event.70'(env)		-- cave to south figaro (locke/celes)


--[[ from everything8215's ff6tools:
0	World of Balance
1	World of Ruin
2	Serpent Trench
3	Empty
4	Empty (Shadow's Dream)
5	Empty (Mog Narration)
6	Blackjack: Exterior
7	Blackjack: Interior
8	Blackjack: Parlor
9	Blank Map (3 Scenarios)
10	Blackjack: Exterior (Cutscenes)
11	Falcon: Exterior
12	Falcon: Interior
13	Blackjack: Exterior (Breaking Apart)
14	Chocobo Stable: Exterior (WoB)
15	Chocobo Stable: Interior
16	Chocobo Stable: Exterior (WoR)
17	Falcon: Exterior (Cutscenes)
18	Narshe: Mountaintop (Intro)
19	Narshe: South Exterior (Intro)
20	Narshe: South Exterior (WoB)
21	Narshe: North Exterior (WoB)
22	Narshe: Hills Maze (WoB)
23	Narshe: Cliffs (WoB)
24	Narshe: Weapon Shop
25	Narshe: Armor Shop
26	Narshe: Item Shop
27	Narshe: Relic Shop
28	Narshe: Inn
29	Narshe: Cafe
30	Narshe: Other Rooms
31	Narshe: Chocobo Stable
32	Narshe: South Exterior (WoR)
33	Narshe: North Exterior (WoR)
34	Narshe: Hills Maze (WoR)
35	Narshe: Cliffs (WoR)
36	Narshe: North Caves (WoR)
37	Narshe: 3-Party Cave (WoR)
38	Narshe: South Caves (WoR)
39	Narshe: North Exterior (Intro)
40	Narshe: Caves (Unused)
41	Narshe: Whelk Cave (Intro)
42	Narshe: Tritoch's Cave (Intro)
43	Narshe: Tritoch's Cave (WoB)
44	Narshe: Moogle Cave (WoR)
45 	ing
46 	ing
47	South Figaro: Exterior (Sneaking Out)
48	Narshe: Cave to Checkpoint (WoB)
49	Narshe: Checkpoint Cave (WoB)
50	Narshe: South Caves (WoB)
51	Narshe: 3-Party Cave (WoB)
52	Narshe: Moogle Cave (WoB)
53	Cave to South Figaro: Siegfried's Tunnel
54	Figaro Castle: Submerging
55	Figaro Castle: Exterior
56	Figaro Castle: Empty Desert
57	Figaro Castle: West Tower
58	Figaro Castle: Throne Room
59	Figaro Castle: Other Rooms
60	Figaro Castle: Library
61	Figaro Castle: Switch Room and Prison
62	Figaro Castle: Upper Basement
63	Figaro Castle: Lower Basement
64	Figaro Castle: Engine Room
65	Figaro Castle: Treasury
66	Figaro Castle: Basement Treasure Room
67	Figaro Castle: Night Time
68	Cave to South Figaro (WoR)
69	Cave to South Figaro (Locke/Celes)
70	Cave to South Figaro: Turtle Room (Locke/Celes)
71	Cave to South Figaro: Outside
72	Cave to South Figaro (Terra/Locke/Edgar)
73	Cave to South Figaro: Turtle Room (Terra/Locke/Edgar)
74	South Figaro: Exterior (WoR)
75	South Figaro: Exterior (WoB)
76	South Figaro: Inn/Relic Shop
77	South Figaro: Arsenal
78	South Figaro: Cafe
79	South Figaro: Unused
80	South Figaro: Chocobo Stable
81	South Figaro: Rich Man's House
82	South Figaro: Interior (Unused)
83	South Figaro: Basement
84	South Figaro: Clock Room
85	South Figaro: Item Shop
86	South Figaro: Other Rooms
87	South Figaro: Escape Tunnel
88	South Figaro: Basement Save Point
89	South Figaro: Basement Treasure Rooms
90	Cave to South Figaro: Turtle Room (WoR)
91	South Figaro: Docks
92	South Figaro: Cave Behind Turtle
93	Sabin's House: Exterior
94	Sabin's House: Interior
95	Mt. Kolts: Entrance
96	Mt. Kolts: Lower Exterior
97	Mt. Kolts: Upper Exterior
98	Mt. Kolts: Vargas' Area
99	Mt. Kolts: Unused
100	Mt. Kolts: Interior
101	Mt. Kolts: Exit
102	Mt. Kolts: Back Side Exterior
103	Mt. Kolts: Save Point
104	Narshe: Beginner's House (main room)
105	Narshe: Beginner's House (left room)
106	Narshe: Beginner's House (middle room)
107	Narshe: Beginner's House (right room)
108	Returner's Hideout: Entrance
109	Returner's Hideout: Main Room
110	Returner's Hideout: Other Rooms
111	Returner's Hideout: Inn
112	Returner's Hideout: Tunnel to Lete River
113	Lete River: Exterior
114	Lete River: Caves
115	Crazy Old Man's House: Exterior (WoB)
116	Crazy Old Man's House: Interior
117	Imperial Camp: On Foot
118	missing
119	Imperial Camp: Magitek Armor
120	Doma Castle: Exterior (Imperial Siege)
121	Doma Castle: Exterior (Poisoning)
122	missing
123	Doma Castle: Interior
124	Doma Castle: Cyan's Room
125	Doma Castle: Exterior (Cyan's Dream)
126	Doma Castle: Interior (Cyan's Dream)
127	Duncan's House: Exterior
128	Duncan's House: Interior
129	Mountaintop (Ending)
130	Phantom Forest (Ending)
131	Crazy Old Man's House: Exterior (WoR)
132	Phantom Forest: Main Area
133	Phantom Forest: Recovery Spring
134	Phantom Forest: Fork
135	Phantom Forest: Path to Phantom Train
136	Mountain Waterfall (Ending)
137	Phantom Train: Platform (After Train Leaves)
138	Phantom Train: Platform (Party Gets Off)
139	Phantom Train: Platform (Dead People Get On)
140	Phantom Train: Platform (Party Gets On)
141	Phantom Train: Exterior (Front Cars)
142	Phantom Train: Exterior (Rear Cars)
143	Phantom Train: Exterior (Cyan's Dream)
144	Phantom Train: 2nd Train Car (Cyan's Dream)
145	Phantom Train: Seating Cars
146	Phantom Train: Caboose Room and Engine Room
147	Phantom Train: Dining Car
148	Mobliz: Exterior (Light of Judgement)
149	Phantom Train: Seating Car with Switch
150	Mobliz: Cave 2
151	Phantom Train: Hallway
152	Phantom Train: Caboose
153	Phantom Train: Small Rooms
154	Mobliz: Cave 1
155	Baren Falls: Interior
156	Baren Falls: Exterior
157	Mobliz: Exterior (WoB)
158	Mobliz: Exterior (WoR)
159	Baren Falls: Riverbank
160	Mobliz: Inn
161	Mobliz: Arsenal
162	Mobliz: Relic Shop
163	Mobliz: Mail House
164	Mobliz: Item Shop
165	Mobliz: Other Rooms
166	Baren Falls: Entrance
167	Crescent Mountain: Interior
168	Crescent Mountain: Exterior
169	Nikeah: Exterior
170	Baren Falls: Riverbank (Shadow's Dream)
171	Nikeah: Inn
172	Nikeah: Cafe
173	Nikeah: Chocobo Stable
174	Phantom Forest (Shadow's Dream)
175	Serpent Trench: Caves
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
187	Nikeah: Docks
188	Kohlingen: Exterior (WoB)
189	Kohlingen: Exterior (WoR)
190	Lete River: Exterior (Ending)
191	Kohlingen: Inn
192	Kohlingen: Unused
193	Kohlingen: Unused
194	Kohlingen: General Store
195	Kohlingen: Crazy Man's House
196	Maranda: Lola's House
197	Kohlingen: Rachel's House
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
220	South Figaro: Docks (Unused)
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
244	Vector: Upper Castle Exterior
245	Vector: Inn
246	Vector: Weapon Shop
247	Vector: Cafe
248	Vector: Armor Shop
249	Vector: Tiny House
250	Vector: Castle Interior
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
265	Magitek Factory: Unused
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
285	Doma Castle: Exterior (WoB)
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
379	Imperial Base: Unused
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
