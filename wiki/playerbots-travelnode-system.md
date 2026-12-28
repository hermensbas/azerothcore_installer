# The travel nodes: how bots find their way

Bots walk, swim, fly and sail through the whole world. For a long trip they use a map of their own: the travel nodes. It works out of the box: you do not have to do anything.

> **Advanced.** You only need this page when bots cannot reach a place, or when you are curious.

## How it works

| Word | What it is |
|---|---|
| **Node** | A place where bots want to go, or that they must pass: an inn, a flight master, the entrance of a cave, a dock |
| **Link** | A bot can go from this node to that one. The server has tried it |
| **Route** | A chain of links to a far place |

A bot goes to a far place in this order:

1. **Straight there.** It searches a way on the walking maps (`mmaps`). For most trips that is enough.
2. **Over the nodes,** when the first search does not arrive, for example because of a mountain or a sea. It takes the fastest route, with the real time of each flight and ship. Is walking faster than the ship? Then it walks.
3. **One big search,** as a last try.
4. **No way at all?** Then it gives up, and does something else.

So the nodes are the plan B. A bot that walks to the next quest does not need them.

**What is in it now:** 4,722 nodes and 21,251 links.

| Links | |
|---|---|
| Walking | 19,458 |
| Flight masters | 809 |
| Ships, zeppelins, lifts and trams | 608 |
| Portals and entrances | 376 |

## All commands

You need a game master account. Type them in the game, or in the console of the server without the dot.

| Command | What it does | Where |
|---|---|---|
| `.playerbots debug zone showpath=node` | Shows the nodes of this zone, as lights. They go out after a minute | Game |
| `.playerbots debug zone showpath=link` | Shows the links between them | Game |
| `.playerbots debug zone showpath=all` | Shows both | Game |
| `.playerbots travel addnode <name>` | Makes a node where you stand. Bots use it at once | Game |
| `.playerbots travel remnode` | Removes the nearest node, up to 50 yards away | Game |
| `.playerbots travel savenode` | Saves what you added and removed. Without it, all is as before after a restart | Game, console |
| `.playerbots travel generatenode` | Tries all walking links again at the next start of the server | Game, console |
| Whisper `nc +debug move` to a bot | It says for each step how it goes, and whether it uses the nodes. `nc -debug move` ends that | Game |

## The pictures

One for each zone, with the nodes in yellow and the walking links in blue. This is Elwynn Forest:

![Elwynn Forest](https://raw.githubusercontent.com/hermensbas/mod-playerbots/master/travelnodes/eastern_kingdoms/Elwynn.jpg)

<details>
<summary>The pictures of all 72 zones</summary>

| | |
|---|---|
| **Eastern Kingdoms** | [Alterac Mountains](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/Alterac.jpg), [Arathi Highlands](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/Arathi.jpg), [Badlands](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/Badlands.jpg), [Blasted Lands](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/BlastedLands.jpg), [Burning Steppes](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/BurningSteppes.jpg), [Deadwind Pass](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/DeadwindPass.jpg), [Dun Morogh](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/DunMorogh.jpg), [Duskwood](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/Duskwood.jpg), [Eastern Plaguelands](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/EasternPlaguelands.jpg), [Elwynn Forest](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/Elwynn.jpg), [Eversong Woods](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/EversongWoods.jpg), [Ghostlands](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/Ghostlands.jpg), [Hillsbrad Foothills](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/Hillsbrad.jpg), [The Hinterlands](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/Hinterlands.jpg), [Ironforge](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/Ironforge.jpg), [Loch Modan](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/LochModan.jpg), [Isle of Quel'Danas](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/QuelDanas.jpg), [Redridge Mountains](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/Redridge.jpg), [Searing Gorge](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/SearingGorge.jpg), [Silvermoon City](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/SilvermoonCity.jpg), [Silverpine Forest](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/Silverpine.jpg), [Stormwind City](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/Stormwind.jpg), [Stranglethorn Vale](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/Stranglethorn.jpg), [Swamp of Sorrows](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/SwampOfSorrows.jpg), [Tirisfal Glades](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/Tirisfal.jpg), [Undercity](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/Undercity.jpg), [Western Plaguelands](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/WesternPlaguelands.jpg), [Westfall](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/Westfall.jpg), [Wetlands](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/eastern_kingdoms/Wetlands.jpg) |
| **Kalimdor** | [Ashenvale](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/kalimdor/Ashenvale.jpg), [Azshara](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/kalimdor/Azshara.jpg), [Azuremyst Isle](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/kalimdor/AzuremystIsle.jpg), [The Barrens](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/kalimdor/Barrens.jpg), [Bloodmyst Isle](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/kalimdor/BloodmystIsle.jpg), [Darkshore](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/kalimdor/Darkshore.jpg), [Darnassus](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/kalimdor/Darnassus.jpg), [Desolace](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/kalimdor/Desolace.jpg), [Durotar](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/kalimdor/Durotar.jpg), [Dustwallow Marsh](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/kalimdor/Dustwallow.jpg), [Felwood](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/kalimdor/Felwood.jpg), [Feralas](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/kalimdor/Feralas.jpg), [Moonglade](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/kalimdor/Moonglade.jpg), [Mulgore](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/kalimdor/Mulgore.jpg), [Orgrimmar](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/kalimdor/Orgrimmar.jpg), [Silithus](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/kalimdor/Silithus.jpg), [Stonetalon Mountains](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/kalimdor/StonetalonMountains.jpg), [Tanaris](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/kalimdor/Tanaris.jpg), [Teldrassil](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/kalimdor/Teldrassil.jpg), [The Exodar](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/kalimdor/TheExodar.jpg), [Thousand Needles](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/kalimdor/ThousandNeedles.jpg), [Thunder Bluff](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/kalimdor/ThunderBluff.jpg), [Un'Goro Crater](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/kalimdor/UngoroCrater.jpg), [Winterspring](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/kalimdor/Winterspring.jpg) |
| **Outland** | [Blade's Edge Mountains](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/outland/BladesEdgeMountains.jpg), [Hellfire Peninsula](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/outland/Hellfire.jpg), [Nagrand](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/outland/Nagrand.jpg), [Netherstorm](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/outland/Netherstorm.jpg), [Shadowmoon Valley](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/outland/ShadowmoonValley.jpg), [Shattrath City](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/outland/ShattrathCity.jpg), [Terokkar Forest](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/outland/TerokkarForest.jpg), [Zangarmarsh](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/outland/Zangarmarsh.jpg) |
| **Northrend** | [Borean Tundra](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/northrend/BoreanTundra.jpg), [Crystalsong Forest](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/northrend/CrystalsongForest.jpg), [Dragonblight](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/northrend/Dragonblight.jpg), [Grizzly Hills](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/northrend/GrizzlyHills.jpg), [Howling Fjord](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/northrend/HowlingFjord.jpg), [Hrothgar's Landing](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/northrend/HrothgarsLanding.jpg), [Icecrown](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/northrend/IcecrownGlacier.jpg), [Wintergrasp](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/northrend/LakeWintergrasp.jpg), [Sholazar Basin](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/northrend/SholazarBasin.jpg), [The Storm Peaks](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/northrend/TheStormPeaks.jpg), [Zul'Drak](https://github.com/hermensbas/mod-playerbots/blob/master/travelnodes/northrend/ZulDrak.jpg) |
</details>

## The tools

They come with the module, in the folder `modules/mod-playerbots`:

| Tool | What it does | How to use it |
|---|---|---|
| [Node routes image generator](https://github.com/hermensbas/mod-playerbots/tree/master/tools/node_routes_image_generator) | Draws the pictures, with the nodes that your server has now | Fill in the folder of your game at `CLIENT_DATA` in `installer.env`, then `make node-images` |
| [Missing node finder](https://github.com/hermensbas/mod-playerbots/tree/master/tools/missing_node_finder) | Reads the log of your server, and tells you where bots found no way and which spot would help | `./build.sh` once, then `./find_nodes.py`, see its page |
| [Client map extractor](https://github.com/hermensbas/mod-playerbots/tree/master/tools/client_map_extractor) | Makes better walking maps. Without those no node helps | `make mmaps`, or `make client-maps` with your own game |

## Bots cannot reach a place

A node at the right spot solves it for every bot, for example at the junction in a cave. It costs nothing while the server runs.

1. Go there. Stand **on the ground**, with flying off.
2. Type `.playerbots travel addnode my cave junction`. The server stops for a moment while it looks for the links. Bots use the node at once.
3. Look at it with `.playerbots debug zone showpath=all`. Does it have links to both sides?
4. Send a bot there, and watch it.

| | Type this |
|---|---|
| It works | `.playerbots travel savenode` saves it. At its next start the server makes the final links, which also keep away from groups of creatures |
| It does not work | Stand near it and type `.playerbots travel remnode`. Or restart the server without saving |

A node with a flight, a ship, a lift or a portal cannot be removed.

**Add only a few, and test each one.** More nodes do not make bots better. They try to walk straight first anyway.

**Do you not know where a node is missing?** Use the missing node finder, see [the tools](#the-tools).

## After an update

> New nodes come with an update of the module, and they **replace all nodes** in your database. Your own ones are gone then. Write down where they were, and add them again.

The server loads them by itself at its next start.

## Make all links again

You almost never need this. It is useful after you changed the world database or made other walking maps.

1. Make a backup:

   ```bash
   mysqldump --set-gtid-purged=OFF -u acore -p acore_playerbots playerbots_travelnode playerbots_travelnode_link playerbots_travelnode_path > travelnodes_backup.sql
   ```

2. Type `playerbots travel generatenode` in the console, and restart the server.
3. Wait. **That start takes about 20 minutes.** All nodes stay, missing ones are added, and the server tries every walking link again.

To go back, stop the server and load the backup:

```bash
mysql -u acore -p acore_playerbots < travelnodes_backup.sql
```

<details>
<summary>What it does, step by step</summary>

1. It removes the walking links. All nodes stay, also yours. The links of flights, portals, ships and lifts stay too.
2. It looks up the places in the game data: innkeepers, flight masters, spirit healers, world bosses, some dungeon bosses, start places, portals, dungeon entrances, ships, lifts and the centre of each area. A place without a node near it gets one.
3. From each node it looks for a way to every node within 2000 yards, with the same search and the same walking maps as the bots. Only a way that arrives becomes a link.
4. It removes links that add nothing. No connection is lost.
5. It calculates what each link costs: the distance, the swimming, and the level of the creatures on the way.
6. It saves everything in the database.
</details>

## Something is wrong

| What you see | Why | What to do |
|---|---|---|
| `The travel node tables are empty` in the log | The database has no nodes | Is `Playerbots.Updates.EnableDatabases = 1`? Otherwise use `generatenode` |
| `There is no way on foot from here to another node` | The spot is on a roof, a rock or in a wall | Stand on the ground where bots walk |
| `PreloadAllNonInstancedMapGrids is off` in the log | Bots plan their trips over all maps at the same time. For that the whole world must be in memory | Set it to `1` in `worldserver.conf` |
| Bots stand still everywhere | That is not the nodes. The walking maps are missing | [Check them](install-guide-core-map-generation.md#step-4-get-the-maps) |
| Bots walk against a wall, or into a gap | The walking maps are old | [Make better ones](install-guide-core-map-generation.md#step-5-advised-make-better-mmaps) |
| My node is gone | You did not save it, or an update replaced it | Add it again, and `savenode` |

## For developers

- The code is in `src/Mgr/Travel/TravelNode.cpp`. The nodes began with those of cmangos.
- The tables are in the database `acore_playerbots`: `playerbots_travelnode` (the places), `playerbots_travelnode_link` (the links, their type and their cost) and `playerbots_travelnode_path` (each point of a walking link).
- The type of a link: 1 walking, 2 an entrance or a portal that you walk through, 3 ship, zeppelin, lift or tram, 4 flight master, 6 a portal that you click.
- How far bots search on the walking maps is `Playerbots.PathSearch.MaxNodes`. **Do not raise it to repair one place:** every bot pays for it in every search. A node is free.
