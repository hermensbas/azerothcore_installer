# The travel nodes: how bots find their way

> **Advanced.** It works out of the box. You only need this page when bots cannot reach a place, or when you are curious.

A bot walks straight to its goal when the walking maps (`mmaps`) show a way. Does that not arrive, because of a mountain or a sea? Then it goes over the **travel nodes**: 4,722 places such as inns, flight masters, docks and cave entrances, with 21,251 tested **links** between them, on foot, by flight, by ship and through portals. It takes the fastest route.

## Commands

For a game master, in the game. The last two also work in the console, without the dot.

| Command | What it does |
|---|---|
| `.playerbots debug zone showpath=all` | Shows the nodes and links of this zone as lights, for a minute. Also `=node` and `=link` |
| `.playerbots travel addnode <name>` | Makes a node where you stand. Bots use it at once |
| `.playerbots travel remnode` | Removes the nearest one, up to 50 yards away. Not one with a flight, ship, lift or portal |
| `.playerbots travel savenode` | Saves your changes. Without it they are gone after a restart |
| `.playerbots travel generatenode` | Tries all walking links again at the next start, which then takes about 20 minutes |

Whisper `nc +debug move` to a bot, and it tells you for each step how it goes.

## Bots cannot reach a place

1. Stand there **on the ground**, for example at the junction in the cave, and type `.playerbots travel addnode my junction`.
2. Look at it with `showpath=all`: are there links to both sides?
3. Send a bot there: type `.gps` at the goal, and whisper a bot that stands outside `go <x>,<y>` with those numbers.
4. Good? `savenode`. Not good? `remnode`.

Add only a few. One node solves it for all bots, and costs nothing.

> An update of the module can replace all nodes. Write down where your own ones are.

## Pictures

Nodes in yellow, walking links in blue. This is Elwynn Forest:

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

## Tools

| Tool | What it does |
|---|---|
| [Missing node finder](https://github.com/hermensbas/mod-playerbots/tree/master/tools/missing_node_finder) | Reads the log of your server, and tells you which spot needs a node |
| [Node routes image generator](https://github.com/hermensbas/mod-playerbots/tree/master/tools/node_routes_image_generator) | Draws the pictures with the nodes of your server: `make node-images` |
| [Client map extractor](https://github.com/hermensbas/mod-playerbots/tree/master/tools/client_map_extractor) | Better walking maps: `make mmaps`. Do bots walk against walls everywhere? Then it is the maps, and not the nodes |

## For developers

The code is `src/Mgr/Travel/TravelNode.cpp`. The tables are in `acore_playerbots`:

| Table | What is in it |
|---|---|
| `playerbots_travelnode` | The places |
| `playerbots_travelnode_link` | The links. Type 1 walking, 2 entrance or portal, 3 ship, lift or tram, 4 flight, 6 a portal that you click |
| `playerbots_travelnode_path` | Each point of a walking link |

Before `generatenode`, make a backup of these three tables. Do not raise `Playerbots.PathSearch.MaxNodes` for one place: every bot pays for it, and a node is free.
