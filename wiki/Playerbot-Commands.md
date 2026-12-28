# Commands

There are two kinds:

| Kind | How | Example |
|---|---|---|
| **Chat commands** | Whisper them to a bot, or write them in the group (`/p`) or raid (`/r`) for all bots | `/p follow` |
| **Dot commands** | Type them in the chat, with a dot. In the console of the server without the dot | `.playerbots bot add Bob` |

Whisper `help` to a bot, and it tells you all chat commands that it knows.

**On this page**

1. [Quick start](#1-quick-start)
2. [Get bots](#2-get-bots)
3. [Talk to some of your bots only](#3-talk-to-some-of-your-bots-only)
4. [Move](#4-move)
5. [Fight](#5-fight)
6. [Spells and buffs](#6-spells-and-buffs)
7. [Talents, glyphs and equipment](#7-talents-glyphs-and-equipment)
8. [Items, loot and trade](#8-items-loot-and-trade)
9. [Quests](#9-quests)
10. [Send bots on their own way](#10-send-bots-on-their-own-way)
11. [Pets](#11-pets)
12. [Groups and guilds](#12-groups-and-guilds)
13. [Ask a bot something](#13-ask-a-bot-something)
14. [Strategies: how a bot behaves](#14-strategies-how-a-bot-behaves)
15. [What bots do by themselves](#15-what-bots-do-by-themselves)
16. [For game masters](#16-for-game-masters)

`[item]`, `[quest]` = a link: hold Shift and click on it. `<name>` = write a name there.

---

## 1. Quick start

Five bots for a dungeon, in one minute:

```
.playerbots bot addclass warrior
.playerbots bot addclass priest
.playerbots bot addclass mage
.playerbots bot addclass rogue
/p summon
/p maintenance
/p autogear
```

Then:

| Say | It does |
|---|---|
| `/p follow` | They come with you |
| `/p attack` | They attack your target |
| `/p stay` | They wait here |
| `/p flee` | They run to you and ignore everything |
| `/p summon` | They are next to you at once |
| `/p leave` | They leave the group |

## 2. Get bots

**A new bot of a class**

| Command | What it does |
|---|---|
| `.playerbots bot addclass <class>` | A bot of your level. Classes: `warrior paladin hunter rogue priest dk shaman mage warlock druid` |
| `.playerbots bot addclass <class> male` or `female` | The same, and you choose the gender |

**Your own characters** (altbots)

| Command | What it does |
|---|---|
| `.playerbots bot add <name1,name2>` | Your characters log in as bots |
| `.playerbots bot add *` | All altbots of your group |
| `.playerbots bot addaccount <account>` | All characters of an account |
| `.playerbots bot remove <name>` | Logs the bot out. `*` = all of your group |
| `.playerbots bot list` | Your bots, and the characters that can be one |
| `.playerbots bot self` | The bot plays your own character. The same command stops it |

**A bot from the world**: invite it as you invite a player, or whisper `join`.

**Characters of another account.** Both accounts need a key:

| Command | What it does |
|---|---|
| `.playerbots account setKey <key>` | On the other account: choose a key |
| `.playerbots account link <account> <key>` | On your account: link it |
| `.playerbots account linkedAccounts` | Shows your links |
| `.playerbots account unlink <account>` | Ends the link, for both |

## 3. Talk to some of your bots only

Put one of these in front of a command in the group or raid:

| Filter | Who listens |
|---|---|
| `@tank` `@heal` `@dps` | By role |
| `@melee` `@ranged` `@meleedps` `@rangeddps` | By distance |
| `@warrior` `@priest` ... | By class |
| `@group1` `@group2-4` `@group1,3` | By raid group |
| `@60` `@60-70` | By level |
| `@skull` `@star` ... | Whoever attacks the target with this icon |
| `@aura <spell id>` `@noaura <spell id>` | Whoever has this effect, or not |
| `@aggroby <name>` | Whoever is attacked by this creature |
| `@guild` `@guild=<name>` `@noguild` `@gleader` `@rank=<name>` | Bots in a guild, in this guild, without one, guild leaders, and bots with this rank. Names without spaces: `@rank=guildmaster`. A new rank name works after 5 minutes at most |

Example: `/r @ranged stay`, `/r @group2 attack`, `/r @tank tank attack`

## 4. Move

| Command | What it does |
|---|---|
| `wander` | Follows you loosely, and looks around while you stand in a town. This is the default |
| `follow` | Follows you to its exact place |
| `stay` | Stays here |
| `guard` | Guards this place: it fights around it and comes back after a fight. With `nc +grind` it also attacks what comes near by itself. `follow` ends it |
| `flee` | Runs to you and ignores everything else |
| `runaway` | Runs from the enemy |
| `summon` | Teleports to you |
| `go <name>` or `go <x>,<y>` | Goes to an NPC, an object or a place |
| `move from group` | Goes away from the group |
| `jump` `jump forward` `jump back` | Jumps |
| `formation <name>` | How they walk with you: `near` `far` `melee` `queue` `chaos` `circle` `line` `shield` `arrow` |
| `disperse set <yards>` | Keeps this distance to the others |
| `disperse disable` | Stops that |
| `position <name> set` `?` `reset` | Remembers a place under a name |
| `enter vehicle` `leave vehicle` | Gets in or out |
| `taxi ?` | Shows the flights at a flight master. `taxi <number>` takes one |
| `home` | Makes the selected innkeeper its home |

**`wander` or `follow`?**

| | `wander` (the default) | `follow` |
|---|---|---|
| When you walk | It comes after you when it is more than 5 yards from its place | It always goes to its exact place |
| When you stand in a town | It walks to the NPCs around you and looks at them. It takes no quests, and sells and buys nothing | It stands next to you |
| Loot, eating, herbs | First that, then it comes | The same |
| More than 50 yards away | It comes back | It comes back |

- They look more like real players with `wander`. With `follow` they stay in a tight group, which is easier in small corridors.
- For all bots: `Playerbots.UseWanderAsDefaultFollowStrategy = 0` makes `follow` the default.
- A bot keeps what you told it. One that you know from before still has `follow`: whisper `wander` once.
- `nc -follow` ends both.

**How far: `range`**

`range <what> <yards>` changes a distance for one bot, `range <what> 0` gives the default back, and `range ?` shows all of them. The bot remembers it.

| `<what>` | What it is | Default |
|---|---|---|
| `follow` `followraid` | How near it follows you, and the same in a raid | 1.5 and 5 |
| `wandermin` `wandermax` | With `wander`: when it comes after you, and how far it may go from you | 5 and 50 |
| `loot` | How far it goes for loot, 50 at most | 25 alone, 15 in a group, 10 in your group |
| `guard` | With `guard`: how far from its place an enemy may be | 75 |
| `spell` `shoot` `heal` `flee` | In a fight | 28.5, 26, 38.5 and 8 |

Example: `/p range wandermax 20` keeps them closer to you.

**Send bots to a place with the mouse** ([video](https://www.youtube.com/watch?v=Pwt7schIC08))

| Command | What it does |
|---|---|
| `rtsc` | Gives you the spell "aedm". Cast it on the ground |
| `rtsc save <number>` | The next click is saved under this number |
| `rtsc go <number>` | Bots go there: `/r @tank rtsc go 1` |
| `rtsc unsave <number>` | Forgets the place |
| `rtsc cancel` | Takes the spell away |

## 5. Fight

| Command | What it does |
|---|---|
| `attack` | Attacks your target |
| `do attack my target` | The same, but stops everything else, and says why when it cannot |
| `tank attack` | Only the tanks attack |
| `pull` | A tank pulls your target. `pull rti target` = the one with the icon |
| `max dps` | All damage, no care for mana or threat |
| `grind` | Attacks everything nearby |
| `warning` | Bots leave a dangerous place |
| `release` `revive` | A dead bot leaves its body, or comes back at a spirit healer |
| `reset botAI` | The bot forgets all your orders and strategies |

**Icons above targets**

| Command | What it does |
|---|---|
| `rti <icon>` | The bots attack the target with this icon first: `skull cross circle star square triangle diamond moon` |
| `rti cc <icon>` | They keep the target with this icon out of the fight, for example with Polymorph. Default: `moon` |
| `do attack rti target` | Attack the icon now |

**Healers**

| Command | What it does |
|---|---|
| `focus heal +<name>` | Heals this player first. `-<name>` takes one off the list |
| `focus heal ?` | Shows the list. `focus heal clear` empties it |

**Hunters:** `range shoot <yards>`. The same for `spell`, `heal`, `flee`. `range shoot ?` shows it.

## 6. Spells and buffs

| Command | What it does |
|---|---|
| `spells` | Shows its spells |
| `cast <spell>` | Casts it. `cast <spell> on <name>` = on somebody |
| `castnc <spell>` | The same, outside of a fight |
| `cancel cat form` | Druid: ends the form. Also `bear`, `travel`, `tree`, `moonkin` and `aquatic` |
| `ra [spell]` | Takes an effect off the bot |
| `ss +<spell id>` | Never uses this spell. `ss -<spell id>` allows it again |
| `ss ?` `ss reset` | Shows the list, or empties it |
| `rebuff` | Gives all buffs again |
| `buff` | Shows the food, elixirs and so on in its bags that give a buff |
| `trainer` | What it can learn from the selected trainer. `trainer learn` learns it |
| `runeforge` | Death knight: a rune on its weapon. With a link it takes that rune |

## 7. Talents, glyphs and equipment

| Command | What it does |
|---|---|
| `maintenance` | Everything at once: spells, talents, food, repair, enchantments, gems |
| `autogear` | Better equipment |
| `autogear green` | Not better than this quality: `white green blue purple orange` |
| `autogear 200` | Up to this item level |
| `autogear match` | As good as yours |
| `autogear reset` | Takes everything off first |
| `autogear bis` | The best of a raid. Needs `AutoGear.BisCommand = 1` |
| `equip upgrade` | Puts on better items from its bags |
| `talents` | Shows the build |
| `talents spec list` | Shows all builds. `talents spec <name>` takes one |
| `talents apply <link>` | Takes the talents of a link |
| `talents switch` | Changes between the first and the second build |
| `glyphs` | Shows its glyphs. `glyph equip <6 ids>` puts them in, `remove glyph` takes them out |

## 8. Items, loot and trade

| Command | What it does |
|---|---|
| `c` or `items` | Shows its bags. `c [item]` = how many it has |
| `e [item]` | Puts it on. `ue [item]` takes it off |
| `u [item]` | Uses it. `u [item] [target]` = on something |
| `s [item]` | Sells it. `s *` = all grey items, `s vendor` = everything that sells |
| `b [item]` | Buys it |
| `t [item]` | Trades it to you. `nt [item]` = without an answer |
| `2g 3s 5c` | Gives you this money |
| `bank [item]` | Puts it in the bank. `bank -[item]` takes it out |
| `gb [item]` | The same for the guild bank |
| `sendmail <name> [item]` | Sends it by mail |
| `mail ?` | Shows its mail. Also `mail take`, `mail read`, `mail delete` |
| `destroy [item]` | Destroys it |
| `eat` `drink` | Now |
| `open items` | Opens bags and boxes with loot in them |
| `unlock items` | Rogue: opens the locked boxes in its bags. `unlock traded item` = the one in the trade window |
| `roll [item]` | Rolls for it when it is better than what it has |
| `craft [item]` | Makes it for you |
| `mill` `mill [herb]` | Scribe: turns five herbs into pigments |
| `prospect` `prospect [ore]` | Jewelcrafter: looks for gems in five pieces of ore |
| `wts [item]` | A random bot may say what it would pay for it |
| `qi [item]` | Says what it thinks about an item |

**Outfits**

| Command | What it does |
|---|---|
| `outfit <name> +[item]` | Adds an item. `-[item]` takes it off the list |
| `outfit <name> update` | Saves what it wears now |
| `outfit <name> equip` | Puts it on. `replace` takes everything else off first |
| `outfit ?` | Shows all. `outfit <name> reset` deletes one |

**What bots pick up**

| Command | What it does |
|---|---|
| `nc +loot` | Bots take loot |
| `ll all` `ll normal` `ll gray` `ll quest` `ll skill` | What they take |
| `ll [item]` | Also this item. `ll -[item]` = not any more |
| `add all loot` | Takes everything around it now |

**Words in place of an item.** `s gray`, `gb herb` and `bank recipe all` work too:

| Group | Words |
|---|---|
| Quality | `gray white green blue epic legendary` |
| Materials | `cloth leather ore meat herb elemental enchanting` |
| To use | `potion elixir flask scroll food bandage` |
| Other | `recipe` (that it can learn), `recipe all`, `arrows`, `bullets`, and places such as `head` or `trinket 1` |

## 9. Quests

| Command | What it does |
|---|---|
| `quests` | How many it has. `quests all` = the list |
| `[quest]` or `q [quest]` | How far it is |
| `accept [quest]` | Takes it from the selected NPC. `accept *` = all |
| `drop [quest]` | Gives it up |
| `share [quest]` | Shares it with the group |
| `talk` | Talks to the selected NPC, and hands quests in |
| `r [item]` | Takes this reward |
| `u [object]` | Uses an object. `los` shows the links |

## 10. Send bots on their own way

| Command | What it does |
|---|---|
| `rpg status` | What the bot does now |
| `rpg status do quest` | Works on its quests. `rpg status do quest <id>` = this one |
| `rpg do quest [quest]` | Any quest |
| `rpg status go grind` | Kills creatures of its level |
| `rpg status go city` | Visits a city |
| `rpg status go fish` | Goes fishing |
| `rpg status go explore` | Discovers areas that it does not know |
| `rpg status do gather` | Gathers herbs, ore or skins |
| `rpg status go camp` | Goes to an inn or flight master |
| `rpg status travel flight` | Takes a flight |
| `rpg status wander random` | Walks around |
| `rpg status wander npc` | Visits NPCs |
| `rpg status rest` | Rests |
| `rpg status idle` | Chooses something new |

**Your own bots quest by themselves:** `/p nc +rpg,+grind,-follow`. Then you can leave the group.

**What they do on such a trip**

| Command | What happens |
|---|---|
| `rpg status do gather` | The bot goes to the nearest herbs, ore veins or creatures of its level, for one of its professions: Herbalism, Mining or Skinning. It goes from one to the next for 15 minutes. It leaves a herb or vein alone when two strong enemies stand next to it |
| `rpg status go explore` | The bot goes to an area of its level where it has never been, and from there to others nearby, up to five. It gets the experience for them. It does not go to the towns of the other side |
| `rpg status go fish` | The bot fishes for 15 minutes at a lake, a river or the sea |
| `rpg status go city` | Bank, mailbox, auction house and trainers |

Bots without a player do all this by themselves. How often: chapter 7 of the settings, see [Configuration](Playerbot-Configuration.md).

## 11. Pets

| Command | What it does |
|---|---|
| `pet aggressive` `pet defensive` `pet passive` | What the pet does by itself. `pet stance` shows it |
| `pet attack` `pet follow` `pet stay` | Now |
| `tame name <name>` | Hunter: gets this pet. Also `tame id <id>` and `tame family <family>` |
| `tame rename <name>` | A new name for the pet |

## 12. Groups and guilds

| Command | What it does |
|---|---|
| `join` | The bot joins your group |
| `leave` | Leaves the group |
| `give leader` | Gives you the lead |
| `lfg` | The bot fills an empty place: tank, healer or damage. `lfg 25` = for a raid of 25 |
| `ginvite <name>` | Invites somebody to its guild |
| `guild promote <name>` `guild demote <name>` | Changes a rank |
| `guild remove <name>` `guild leave` | Out of the guild |
| `guild join` | The bot joins your guild. You need the right to invite |
| `guild leader <name>` | A bot that leads its guild gives the lead to this member |

**Work for the guild.** You lead a guild with random bots? Then give them work without a whisper. Write it in the guild window:

| Where | Example | What the bots do |
|---|---|---|
| Message of the day | `Meeting: Goldshire 20:00 21:00` | All bots go there, from 30 minutes before the start until the end |
| Officer note of a bot | `Farm: Copper Ore 40` | Collects 40 pieces |
| | `Craft: Heavy Silk Bandage 20` | Makes 20 |
| | `Kill: Defias Pillager` | Hunts them |
| | `Explore: Westfall` | Walks around there |
| | `skip order` | Does no work for the guild |
| Guild information | `Share:` | What everybody should have, in the lines below it. The bots make it, farm it, buy it and give it to each other |
| | `all Heavy Runecloth Bandage 20` | For all members |
| | `tank Flask of the Titans 2` | Also `melee`, `ranged`, `dps`, `heal` or a class |

It takes up to a minute until a bot begins. Times are those of the server.

Bots in your guild craft only with real materials. For the share list they pay at most 1.5 times the price that bots ask in the auction house.

## 13. Ask a bot something

| Command | What it does |
|---|---|
| `who` | Race, build, class, level, equipment, zone |
| `who <profession>` | Its skill |
| `stats` | Bags, gold, experience |
| `attackers` | Who attacks it |
| `calc [item]` | What an item is worth to it |
| `pvp stats` | Honor, arena points, teams |
| `rep` | Its reputation |
| `emblems` | Its emblems |
| `los` | What it can see: creatures, NPCs, objects, items |
| `target me` | It selects you |
| `speak /s Hello` | It says this. Also `/y /p /g /r`, or `/1` to `/3` for a channel |
| `emote <name>` | An emote |
| `flag cloak off` | Hides the cloak. Also `helm`, `pvp`, and `on` or `toggle` |

## 14. Strategies: how a bot behaves

A strategy is a way to behave that you can switch on and off.

| Command | When it counts |
|---|---|
| `co` | In a fight |
| `nc` | Outside of a fight |
| `de` | While it is dead |

| Write | It does |
|---|---|
| `co ?` | Shows what is on |
| `co +<name>` | On |
| `co -<name>` | Off |
| `co ~<name>` | Changes it |
| `co !` | Back to normal |

Several at once: `co +aoe,-threat`. Bots choose the right ones by their talents, so most of the time you need none of these.

**In a fight (`co`)**

| Strategy | What it does |
|---|---|
| `tank` `dps` `heal` | The role |
| `tank assist` | A tank takes enemies away from others |
| `assist` | All attack the same enemy |
| `aoe` | Spells that hit many |
| `focus` | Only one enemy, no spells that hit others |
| `cc` | Keeps enemies out of the fight |
| `boost` | Uses its strongest spells. Switch it on when you need it |
| `threat` | Takes care not to get the enemy |
| `behind` | Goes behind the target |
| `tank face` | Turns the enemy away from the group |
| `avoid aoe` | Leaves dangerous ground |
| `save mana` | A healer saves mana |
| `healer dps` | A healer also does damage |
| `wait for attack` | Waits first. `wait for attack time 5` = 5 seconds |
| `pull` `pull back` | A tank pulls from far, and comes back |
| `mark rti` | Puts icons above enemies |
| `explosives` | Throws bombs |
| `survive` | Saves itself when it gets dangerous. On for bots that are alone |
| `silent` | Does not whisper to you |

**Outside of a fight (`nc`)**

| Strategy | What it does |
|---|---|
| `wander` `follow` `stay` `guard` | As the commands, see [Move](#4-move). Only one of them is on |
| `food` | Eats and drinks |
| `loot` | Takes loot |
| `grind` | Looks for enemies |
| `rpg` | Lives its own life: quests, cities, flights |
| `fish` | Fishes |
| `pvp` | Attacks enemy players |
| `worldbuff` | Has the buffs of a raid |
| `ai chat` | Talks with a language model, see `LLM` in `playerbots.conf` |

**For one class**

| Class | Strategies |
|---|---|
| Druid | `bear` `cat` `caster`, `feral charge`, `tranquility`, `blanketing` (heals before the damage comes) |
| Hunter | `trap weave`. Aspects (`nc`): `bdps` `bspeed` `bmana` `rnature` |
| Mage | `fire` `frost`, `firestarter` (goes near for Flamestrike) |
| Paladin | Blessings (`nc`): `bmight` `bwisdom` `bkings` `bsanc`. Auras: `barmor` `baoe` `bcast` `bspeed` `rfire` `rfrost` `rshadow` |
| Priest | `rshadow`: Shadow Protection (`nc`) |
| Shaman | The name of a totem, for example `co +tremor` |
| Warlock | Demons (`nc`): `imp` `voidwalker` `succubus` `felhunter` `felguard`. Soulstone on: `ss master` `ss self` `ss tank` `ss healer`. `meta melee` |

**For dungeons and raids** bots switch the right one on by themselves when they go in, and tell you. See [the raid guide](Playerbot-Raid-Strategy-Guide.md).

**Your own order of spells:** `cs <name> <number> <command>`. For experts.

## 15. What bots do by themselves

| You | Your bots |
|---|---|
| Take a quest | Take it too |
| Talk to a quest giver | Hand in their finished quests |
| Mount or dismount | Do the same |
| Go into a dungeon | Follow you |
| Use a meeting stone | Teleport to it |
| Take a flight | Fly with you |
| Click an object and stop | Use it |
| Open a trade window | Show their bags |
| Fish | Fish next to you |
| Start a ready check | Answer it |

**Random bots** without a player also work with their professions in towns: they craft, put better enchantments on their gear, and turn herbs and ore into pigments and gems. Your own bots do that only when you ask: `craft`, `mill` and `prospect`, see [Items](#8-items-loot-and-trade).

## 16. For game masters

**One bot**

| Command | What it does |
|---|---|
| `.playerbots bot init=auto <name>` | New level, talents and equipment, as yours |
| `.playerbots bot init=rare <name>` | The same with a quality: `white green blue epic legendary` |
| `.playerbots bot levelup <name>` | One level more |
| `.playerbots bot refresh <name>` | Repairs, heals, new food |
| `.playerbots bot refresh=raid <name>` | Removes its saved dungeons and raids |
| `.playerbots bot random <name>` | A completely new bot |
| `.playerbots bot initself` | **Careful:** does this with **your own** character |
| `playerbots exec <bot> <command>` | This bot does it, as if it told itself |
| `playerbots inspect <bot> <what>` | Shows what a bot thinks: `state`, `position`, `movement`, `target`, `hp`, `strategy`, `action`, `values` or `budget` |
| `wipe` | Whisper it to your bot, or say it in the group: the bot dies at once |

**All random bots** (best in the console)

| Command | What it does |
|---|---|
| `playerbots rndbot stats` | How many there are, what they do and where, which bots have a problem (no weapon, broken gear, full bags), how fast the server is, and what happened in the last 10 minutes |
| `playerbots rndbot reload` | Reads the settings again |
| `playerbots rndbot init` | New level, talents and equipment for all |
| `playerbots rndbot refresh` | Heals and repairs all |
| `playerbots rndbot teleport` | All to a place of their level |
| `playerbots rndbot level` | One level more for all |
| `playerbots rndbot clear` | **All** back to the first level |
| `playerbots rndbot reset` | Forgets what the server remembers about the bots. Restart after it |

**Other**

| Command | What it does |
|---|---|
| `.playerbots ah stats` | [The auction house](playerbots-ah-config.md#commands) |
| `playerbots pmon toggle` | [Measures the bots](install-mod-playerbots-performance-and-config.md#find-out-what-is-slow) |
| `.playerbots debug zone showpath=node` | Shows the travel nodes of this zone as lights. `=all` also the ways |
| `.playerbots travel addnode <name>` | A new travel node here. `remnode` removes it, `savenode` saves them all |
| `playerbots travel generatenode` | Makes all ways between the nodes new at the next start of the server. That start takes long |
| `.playerbots debug bg` | For developers, inside a battleground: the paths that bots take there |

---

Thanks to Whipowill for the [first manual](https://github.com/whipowill/wow-addon-playerbots/blob/master/MANUAL.md), and to fuzz1111 and Ky for testing many commands.
