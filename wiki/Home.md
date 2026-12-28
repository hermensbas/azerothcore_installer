# Playerbots

Bots that play World of Warcraft with you: they fill the world, quest, trade, fight in battlegrounds, and go into dungeons and raids with you.

## Install

**Do these pages in this order.** Each one ends with a link to the next.

| | Page | What you have after it |
|---|---|---|
| **1** | [Server and maps](install-guide-core-map-generation.md) | A compiled server, with the bots in it |
| **2** | [Database](installation-database-and-config.md) | A database that is fast enough |
| **3** | [Playerbots and settings](install-mod-playerbots-and-config-settings.md) | A server that runs, with bots |
| **4** | [Speed](install-mod-playerbots-performance-and-config.md) | The right number of bots for your computer |
| **5** | [Auction house](playerbots-ah-config.md) | Prices and amounts as you want them |

In a hurry? The [README of the module](https://github.com/hermensbas/mod-playerbots#readme) does all of it with a few `make` commands on Linux, and the [azerothcore_installer](https://github.com/hermensbas/azerothcore_installer) does all of it on Ubuntu.

## Play

| Page | |
|---|---|
| [Commands](Playerbot-Commands.md) | How you get bots, and what you can tell them |
| [Raids and dungeons: what works](Playerbot-Raid-Completion-Status.md) | Before you begin |
| [Raid guide](Playerbot-Raid-Strategy-Guide.md) | What bots do in each fight, and what you do |
| [Macros](Playerbot-Macro-Collection.md) | Ready to copy |
| [Addons and other modules](Playerbot-Addons-and-Sub‐Modules.md) | Buttons in place of commands |

## Run your server

| Page | |
|---|---|
| [Settings](Playerbot-Configuration.md) | "I want ..." and the setting for it |
| [The travel nodes](playerbots-travelnode-system.md) | How bots find their way, and what to do when they cannot reach a place |
| [Queries](Playerbot-Queries.md) | For the database |
| [Something does not work](Troubleshooting.md) | What you see, why, and what to do |

## Update

Always the core **and** the module, together:

```bash
cd ~/azerothcore && git pull
cd modules/mod-playerbots && git pull
cd ../.. && ./acore.sh compiler build
```

Then look for new settings in `playerbots.conf.dist`. Make a [backup](installation-database-and-config.md#backups) first.
