# Playerbots

Bots that play World of Warcraft with you: they fill the world, quest, trade, fight in battlegrounds, and go into dungeons and raids with you.

**Choose what fits you:**

| | |
|---|---|
| [**I want to play**](#i-want-to-play) | Get bots, tell them what to do, and go into a dungeon or raid |
| [**I have a server**](#i-have-a-server) | Install it, choose the number of bots, and change the settings |
| [**Advanced**](#advanced) | Repair the ways of the bots, measure, or change the code |

## I want to play

| Page | |
|---|---|
| [Commands](Playerbot-Commands.md) | How you get bots, and what you can tell them. Begin with the quick start |
| [Raids and dungeons: what works](Playerbot-Raid-Completion-Status.md) | Before you begin |
| [Raid guide](Playerbot-Raid-Strategy-Guide.md) | What bots do in each fight, and what you do |
| [Macros](Playerbot-Macro-Collection.md) | Ready to copy |
| [Addons and other modules](Playerbot-Addons-and-Sub‐Modules.md) | Buttons in place of commands |

## I have a server

**The easy way, on Linux:** the [README of the module](https://github.com/hermensbas/mod-playerbots#readme). A few `make` commands, and you are done.

**By hand, or on Windows:** do these pages in this order. Each one ends with a link to the next.

| | Page | What you have after it |
|---|---|---|
| **1** | [Server and maps](install-guide-core-map-generation.md) | A compiled server, with the bots in it |
| **2** | [Database](installation-database-and-config.md) | A database that is fast enough |
| **3** | [Playerbots and settings](install-mod-playerbots-and-config-settings.md) | A server that runs, with bots |
| **4** | [Speed](install-mod-playerbots-performance-and-config.md) | The right number of bots for your computer |
| **5** | [Auction house](playerbots-ah-config.md) | Prices and amounts as you want them |

**When it runs:**

| Page | |
|---|---|
| [Settings](Playerbot-Configuration.md) | "I want ..." and the setting for it |
| [Something does not work](Troubleshooting.md) | What you see, why, and what to do |
| [Queries](Playerbot-Queries.md) | For the database |

<details>
<summary>Update by hand</summary>

Always the core **and** the module, together:

```bash
cd ~/azerothcore && git pull
cd modules/mod-playerbots && git pull
cd ../.. && ./acore.sh compiler build
```

Then look for new settings in `playerbots.conf.dist`. Make a [backup](installation-database-and-config.md#backups) first.
</details>

## Advanced

You do not need these pages to play or to have a server.

| Page | For |
|---|---|
| [The travel nodes](playerbots-travelnode-system.md) | Game masters: how bots find their way, and how to help them to a place that they cannot reach |
| [Measure and find mistakes](advanced-measure-and-debug.md) | Everybody who wants to know what bots do, why the server is slow, or where it crashed |
| [How the bots talk with the core](https://github.com/hermensbas/mod-playerbots/blob/master/CONTEXT.md) | Developers: threads, opcodes, and what may run where |
