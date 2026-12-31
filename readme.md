# azerothcore_installer

> **Deprecated.** You do not need this installer any more: [mod-playerbots](https://github.com/hermensbas/mod-playerbots#install)
> installs itself now, with one `make` command for each step. Begin there for a new server.
>
> You already have a server that was made with this installer? It goes on working, but this repository gets no more updates.

Installs AzerothCore (WotLK 3.3.5a) with mod-playerbots on Ubuntu, for development and play.

[![Intro!](https://i3.ytimg.com/vi/iCn14KLCerY/maxresdefault.jpg)](https://www.youtube.com/watch?v=iCn14KLCerY)

- [Requirements](#requirements)
- [Installation](#installation)
- [Daily use](#daily-use)
- [Client](#client)
- [Commands in the game](#commands-in-the-game)
- [Playerbot wiki](https://github.com/hermensbas/mod-playerbots/blob/master/wiki/Home.md)

## Requirements

- Ubuntu Server 24.04 (minimal setup), for example in VMware Player with the network in bridged mode
- 100 GB of disk space
- The settings in `config/` are made for 3000 bots on 16 threads (AMD 7945HX) and 64 GB of memory. For a
  smaller machine, lower `Playerbots.MinRandomBots` and `Playerbots.MaxRandomBots` in
  `config/modules/playerbots.conf`.
- [MySQL settings for many bots](install_mysql_8.4.2_lts.md#settings-that-a-server-with-many-bots-needs) (recommended), and MySQL 8.4

## Installation

### 1. Download and settings

```bash
sudo apt update && sudo apt install -y git nano
git clone https://github.com/hermensbas/azerothcore_installer.git
cd azerothcore_installer

ip -4 addr                       # shows the IP address of the server
nano settings.env                # set REALM_IP and REALM_NAME
./setup.sh && source ~/.bashrc   # adds the commands to your shell
```

`settings.env` also has the repositories, the branches and the client data release.

### 2. Compile

```bash
install                          # downloads the source code and the client data
build                            # makes the server folder _server/
compile
```

### 3. Generate the mmaps

Bots need mmaps to find their way. The mmaps of the client data release work, so you can skip this step.
The generator of the core branch in `settings.env` makes better ones: bots then get stuck less often, for
example on spiral ramps. Generate them once. This does not need a WoW client.

```bash
make -C _server/azerothcore/modules/mod-playerbots playerbot-map
```

It takes about 8 minutes on 24 threads, and longer with fewer.

`build` keeps these mmaps as long as the core needs the same version. With the mmaps of the client data
release, `build` says so at the end.

### 4. First start

Switch the bots off for the first start: set `Playerbots.Enabled = 0` in `config/modules/playerbots.conf`. Then:

```bash
config
start
wow                              # opens the console of the worldserver
```

The first start creates the databases, which takes a few minutes. When the worldserver is ready, create the
accounts in its console:

```
account create admin mypass
account set gmlevel admin 3 -1
```

Leave the console with `Ctrl-b`, then `d`. Now that the database exists, set the address of the realm. Without
it, a client on another computer cannot enter the world.

```bash
./script/update_realm_ip.sh
./script/update_realm_name.sh
```

### 5. Playerbots and the auction house

All settings of the bots, also those of the auction house, are in `config/modules/playerbots.conf`. It has five parts,
and each setting has its explanation above it:

| Part | What is in it |
|---|---|
| SERVER | Number of bots, performance, what they do, your own bots, chat, equipment |
| LEVEL BRACKETS | How many bots there are of each level |
| AUCTION HOUSE | What bots sell and buy |
| BOT SPECS AND TALENTS | How many healers there are. The builds are in `playerbots.conf.dist`, copy a line from there to change it |
| ENGINE | How bots think and move. Only for developers |

More: ["I want ..." and the setting for it](https://github.com/hermensbas/mod-playerbots/blob/master/wiki/Playerbot-Configuration.md), [the auction house](https://github.com/hermensbas/mod-playerbots/blob/master/wiki/playerbots-ah-config.md),
and [a fast server](https://github.com/hermensbas/mod-playerbots/blob/master/wiki/install-mod-playerbots-performance-and-config.md).

Set `Playerbots.Enabled = 1` in `config/modules/playerbots.conf` again, and restart:

```bash
stop
config
start
```

## Daily use

| Command | What it does |
|---|---|
| `menu` | Shows all commands |
| `install` | Downloads the source code and the client data |
| `update` | Updates the source code to the latest version of the branches in `settings.env` |
| `build` | Deletes `_server/` and makes it again from the source code |
| `compile` | Compiles the server |
| `compile_debug` | Compiles with debug information and without optimization: a slow server, use fewer bots |
| `config` | Applies `config/` and the realm settings. **Deletes all random bots.** |
| `start` | Starts the authserver and the worldserver |
| `start_debug` | The same, with the worldserver in GDB (needs `compile_debug`). See [Server crashes](#server-crashes) |
| `stop` | Saves all characters and stops both servers |
| `wow` / `auth` | Opens the console of the worldserver / authserver |

- **New version of the source code:** `stop`, `update`, `build`, `compile`, `config`, `start`.
- **Changed something in `config/`:** `stop`, `config`, `start`. Change the files in `config/`, not those in
  `_server/`: `build` and `config` overwrite them.
- **Changed `settings.env`:** `update` for a repository or a branch, `install` for the client data, `config` for
  the realm.

In a console (tmux):

- Leave it without stopping the server: `Ctrl-b`, then `d`.
- Scroll with the mouse wheel, or with `Ctrl-b`, then `[` and the arrow keys. `q` ends scrolling.
- Hold `Shift` while you select text to copy it to your PC.

### Server crashes

`start` restarts the worldserver after a crash. To find the cause, run it in the debugger:

```bash
stop
compile_debug                    # once; the server is a lot slower, so use fewer bots
start_debug
```

After the next crash, the backtrace of all threads is in `/tmp/ac/crashes/worldserver_gdb_<date>.log`. Copy it
before you restart the computer: Linux clears `/tmp`. Type `stop` to end the session. When the server hangs,
press `Ctrl-C` in its console (`wow`) to get the same backtrace. Go back to the fast server with `stop`,
`compile` and `start`.

### Public server

Forward these ports to the server in your router and firewall:

| Port | Server |
|---|---|
| 3724 TCP | authserver |
| 8085 TCP | worldserver |

## Client

- WoW 3.3.5a, for example from Chromiecraft.com. Set the IP address of your server in
  `Data/enUS/realmlist.wtf`.
- Optional: the Chromiecraft HD patch (I prefer it without the T-patch, that stays blizzlike), or the
  [23 GB graphics patch](https://github.com/Marotheit/A-Guide-to-Modernizing-the-WotLK-Client/).

Addons ([download](https://felbite.com/chromiecraft-addons)):

- [MultiBot](https://github.com/Macx-Lio/MultiBot) or UnBot
  ([English version](https://github.com/noisiver/unbot-addon/tree/english)) to control bots
- Allstats, Grid, [CompactRaidFrame](https://gitlab.com/Tsoukie/compactraidframe-3.3.5)
- Mapster, with the option that shows the whole map switched off
- [AI_VoiceOver](https://github.com/mrthinger/wow-voiceover/releases/download/v1.4.3/AI_VoiceOver-WoW_3.3.5-v1.4.3.zip)
  with [AI_VoiceOverData_Vanilla](https://github.com/mrthinger/wow-voiceover/releases/download/v1.3.1/AI_VoiceOverData_Vanilla-v1.0.0.zip)

## Commands in the game

All bot commands are in [wiki/Playerbot-Commands.md](https://github.com/hermensbas/mod-playerbots/blob/master/wiki/Playerbot-Commands.md), all GM commands in the
[AzerothCore wiki](https://www.azerothcore.org/wiki/gm-commands). The ones used most:

### GM

```
.server info                      latency and number of bots
.server shutdown 5                stop the server in 5 seconds
.gm fly on | off
.modify speed <number>            1 is normal
.modify money <copper>
.levelup <levels to add>
.character level <name> <level>
.maxskill
.learn all my class
.additem <item id>
.lookup item Thunderfury
.lookup event moonfair
.event start | stop <id>
.tele orgrimmar
.appear <name>
.gps
.go xyz
.distance                         yards between you and your target
```

### Bots

```
.playerbots bot self                       let the bot AI play your character
.playerbots bot add <character>            log on your own character as a bot (or an account name)
.playerbots bot init=rare                  new equipment: common, uncommon, rare, epic, legendary, or auto
.playerbots rndbot init                    make all random bots new

/w <bot> autogear                          equipment, see the limits in playerbots.conf
/w <bot> maintenance                       skills, spells, talents, ammo, food and other supplies
/w <bot> nc +rpg,+grind,+gather,+loot,+quest
/w <bot> nc +pvp                           attack players on sight (nc -pvp to stop)
/w <bot> co +passive                       do not attack (co -passive to stop)
```

After `init` or new talents, reset the AI of the bot.

Let the tank start and the others follow 10 seconds later:

```
@tank attack
/in 10 @dps attack
```

### Debugging bots

```
/w <bot> rpg status                        what the bot is doing
/w <bot> nc +debug move                    the bot reports every movement step
/w <bot> nc +debug spell
.playerbots pmon toggle                    performance monitor
.playerbots pmon stack
.playerbots debug bg showpath=all          only in a battleground
```

Where the commands are in the source code of mod-playerbots:
[ChatActionContext.h](https://github.com/hermensbas/mod-playerbots/blob/master/src/Ai/Base/ChatActionContext.h),
[ActionContext.h](https://github.com/hermensbas/mod-playerbots/blob/master/src/Ai/Base/ActionContext.h),
[ChatFilter.cpp](https://github.com/hermensbas/mod-playerbots/blob/master/src/Bot/Cmd/ChatFilter.cpp),
[PlayerbotMgr.cpp](https://github.com/hermensbas/mod-playerbots/blob/master/src/Bot/PlayerbotMgr.cpp)
