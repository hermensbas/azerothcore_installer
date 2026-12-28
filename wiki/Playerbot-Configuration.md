# Settings of the bots

All settings are in one file, with an explanation above each one:

| System | File |
|---|---|
| Linux | `env/dist/etc/modules/playerbots.conf` |
| Windows | `configs\modules\playerbots.conf` |

Change the file **without** `.dist`. The one with `.dist` holds the defaults, and an update overwrites it.

After a change: type `.reload config` in the game. Some settings need a restart. When you are not sure, restart.

## The five parts

| Part | Chapters | What is in it |
|---|---|---|
| **SERVER** | 1 to 21 | Number of bots, speed, what they do, chat, your own bots, equipment |
| **LEVEL BRACKETS** | 22 to 24 | Balance: how many bots of each level, and the levels of each zone |
| **AUCTION HOUSE** | 25 to 28 | [What bots sell and buy](playerbots-ah-config.md) |
| **BOT SPECS AND TALENTS** | 29, 30 | Which builds bots have, and how often |
| **ENGINE** | 31 to 39 | How a bot thinks, moves and fights. **Only for developers.** One wrong number, and bots stand still |

A text goes between `""`, a number does not: `Playerbots.RandomBotAccount.Prefix = "rndbot"`, `Playerbots.MinRandomBots = 500`.

Two marks in the text:

- `[TOGETHER]`: these settings belong together. Look at the others too.
- `[DANGER]`: it can delete bots, stop the server or make it slow.

## Three kinds of bots

| Kind | What it is |
|---|---|
| **Random bots** | The server makes them. They fill the world, and you can invite them |
| **Addclass bots** | Made for the command `addclass`: a bot of a class, ready to play with you |
| **Altbots** | The characters of a real account, logged in as a bot |

## I want ...

All names below begin with `Playerbots.`

| I want | Settings | Chapter |
|---|---|---|
| More or fewer bots | `MinRandomBots`, `MaxRandomBots` | 4 |
| No random bots, only my own | `RandomBotAutologin = 0` | 1 |
| Bots only while I play | `DisabledWithoutRealPlayer = 1` | 1 |
| More of one class or race | `ClassRaceProb.<class>.<race>`, see the lines above it. Needs new characters | 4 |
| My other characters live on while I am away | `AlwaysOnlineAlts = 1`, and their names or accounts below it. **The bot really plays them** | 13 |
| Random bots wear tabards of cities | `RandomGear.TabardChance = 0.1` = one of ten | 18 |
| Bots of my level | `LevelBrackets.Dynamic.UseDynamicDistribution = 1` and `...RealPlayerWeight = 10` | 22 |
| Bots that are never higher than me | `SyncLevelWithPlayers = 1` | 5 |
| Only the old world, up to level 60 | `RandomBotMaxLevel = 60`, `RandomBotMaps = 0,1` | 5, 6 |
| Bots level slower or faster | `RandomBotXPRate` | 5 |
| Bots that talk with a language model | `LLM.Enabled = 1`, and a program such as KoboldCPP | 16 |
| Silent bots | `RandomBotTalk`, `RandomBotEmote`, `EnableBroadcasts`, `EnableGreet`, `GuildRepliesRate = 0` | 15 |
| Battlegrounds without waiting | `RandomBotAutoJoin.BG = 1`, and choose the levels | 11 |
| No PvP builds | The builds with `pvp` in `RandomClassSpecProb` = 0 | 29 |
| Bots in better equipment | `RandomGear.QualityLimit = 4` | 18 |
| My bots get better equipment | `AutoGear.QualityLimit`, then whisper `autogear` | 13 |
| Everybody can invite every bot | `GroupInvitationPermission = 2` | 13 |
| My bots come to me when they join | `SummonWhenGroup = 1` | 13 |
| Bots stay next to me | `UseWanderAsDefaultFollowStrategy = 0`, or whisper `follow` | 13 |
| More gathering, fishing, exploring, cities or flights | `RpgStatusProbWeight.DoGather`, `.GoFish`, `.GoExplore`, `.GoCity`, `.TravelFlight` | 7 |
| Bots use the bank of my guild too | `GuildBank = 2` | 12 |
| Random bots that go out in groups | `RandomBotGroupNearby = 1`, but read [this](#groups-of-random-bots) first | 12 |
| Bots take the shortest way | `RouteProbWeight.Short = 100`, and `.Middle`, `.Long`, `.Flight` = 0 | 7, 8 |
| Bots do not jump | `Jump.NoCombatChance = 0`, `Jump.MeleeInCombatChance = 0` | 9 |
| Bots do not need food | The word `food` in `BotCheats` (it is there by default) | 14 |
| A faster server | [This page](install-mod-playerbots-performance-and-config.md) | 3 |

## How weights work

What a random bot does (chapter 7), and which way it takes on a long trip (chapter 8), is a draw. A weight is the number of lots:

| `RpgStatusProbWeight` | Lots | So |
|---|---|---|
| `DoQuest` | 95 | Most of the time a bot works on a quest |
| `DoGather` | 10 | A bot with a gathering skill goes for herbs, ore or skins |
| `TravelFlight`, `GoCity` | 5 each | Now and then a flight or a city |
| `GoFish`, `GoExplore` | 3 each | Sometimes it fishes, or discovers new areas |
| `OutdoorPvp`, `Rest` | 0 | Never |

- **More fishing?** Set `GoFish = 20`. You do not have to lower the others: the sum does not have to be 100.
- **Which way:** `RouteProbWeight` has four ways: `Short`, `Middle` (through a town), `Long` (through a town farther away) and `Flight`. So not all bots walk the same trail.

## Groups of random bots

With `Playerbots.RandomBotGroupNearby = 1` random bots invite other bots around them and in their guild. The group quests and fights together, and groups of more than 3 bots also go to rares and world bosses. A group ends when nothing happens for 15 minutes, and a bot leaves after 5 deaths. Of 100 bots 20 always stay alone.

It is **off by default**, because a bot in such a group is not free for players:

- It cannot take a normal invitation. Whisper `join` to it: then it leaves its group and comes into yours.
- It does not use the dungeon finder, so you can wait longer for a dungeon.

If you switch it on, take more bots (`MinRandomBots` and `MaxRandomBots`, chapter 4).

`Playerbots.RandomBotRaidNearby = 1` lets 5 of 100 bots form a raid of 10 or 25 instead of a small group. It only counts when `RandomBotGroupNearby` is on.

## Start over with new bots

1. Set `Playerbots.DeleteRandomBotAccounts = 1` and start the server. It deletes all random bots and stops.
2. Set it back to `0`, and start again. The server makes new bots.

> Accounts that begin with `rndbot` belong to the bots, and are deleted too. Never use that name for a player.

## Old settings

- `AiPlayerbot.` at the beginning of a name is now `Playerbots.`
- Many names have a dot now: `AutoGearQualityLimit` is `AutoGear.QualityLimit`.
- The old names do nothing any more. The best way is to begin with a new copy of `playerbots.conf.dist`, and put your own numbers in it.

## Settings without a file

Each setting can also come from the system, for example for Docker. Take the name in capitals, with `_` between the words, and `AC_` in front:

```
Playerbots.MinRandomBots = 500    becomes    AC_PLAYERBOTS_MIN_RANDOM_BOTS=500
```

It wins from the file.
