# Measure and find mistakes

> **Advanced.** To make a server faster, begin with [Speed](install-mod-playerbots-performance-and-config.md). For an error, begin with [Something does not work](Troubleshooting.md).

## What do all bots do?

Type this in the console of the server:

| Command | What you see |
|---|---|
| `playerbots rndbot stats` | How many bots there are, where they are and what they do. Quests, deaths and trips per hour. Bots with a problem, such as no weapon or full bags |
| `server info` | **Mean** is how long one update of the world takes. Below 100 ms is good |

Did you change something? Write down `rndbot stats` before and after, with the same number of bots, and at least 15 minutes after the start.

## What costs time?

| Command | What it does |
|---|---|
| `playerbots pmon toggle` | Starts to measure. Type it again to stop |
| `playerbots pmon` | The time of each thing that bots do, added up since the start |
| `playerbots pmon stack` | The same, and what called it |
| `playerbots pmon tick` | The same for one update of a bot, on average |
| `playerbots pmon reset` | Starts at zero |

For numbers that you can compare: set `BotActiveAlone = 100` and `BotActiveAloneSmartScale = 0`, wait until all bots are logged in, and measure for 5 minutes. Set them back after it.

## What does this bot do, and why?

Whisper it to a bot. A minus in place of the plus ends it.

| Whisper | It tells you |
|---|---|
| `nc +debug` | Everything that it does |
| `nc +debug move` | How it goes to a place: straight, over the travel nodes, by ship |
| `nc +debug spell` | Each spell, and why a spell failed |
| `nc ?` and `co ?` | Its strategies outside a fight, and in a fight |

## The log of the bots

`Playerbots.log`, in the folder of `LogsDir`. Search for a name, or for one of these words:

| Word | About |
|---|---|
| `[New RPG]` | What a bot chooses to do, and its quests |
| `[Travel]`, `[Path]` | Trips, and the search for a way |
| `[Still]`, `[Unstuck]` | Bots that stand still for minutes, and how they got free |
| `[Death]`, `[Flee]` | Who killed it, and when it ran |
| `[Guild]`, `[Craft]`, `[Fish]` | Guild, professions, fishing |

You need this in `worldserver.conf` (`make config` does it):

```ini
Appender.Playerbots=2,5,0,Playerbots.log,w
Logger.playerbots=5,Console Playerbots
```

## The server crashes

A report is only useful when it says where it happened. With `make`:

```bash
make stop && make build-debug && make start-debug
```

This server is slow, so use fewer bots. After the next crash, the state of all threads is in `env/dist/crashes`. By hand, without a new compile: see [a crash](Troubleshooting.md#slow-or-a-crash).

<details>
<summary>Mistakes in memory and threads, for developers</summary>

Compile a second server with AddressSanitizer (`-DCMAKE_CXX_FLAGS="-fsanitize=address"`) or ThreadSanitizer (`-fsanitize=thread`), with its own databases and ports. It is 2 to 5 times slower and stops at the first mistake, with the exact line.
</details>
