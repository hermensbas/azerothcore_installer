# How the bots work

> **For developers.** A short tour. Everything in detail is in [CONTEXT.md](https://github.com/hermensbas/mod-playerbots/blob/master/CONTEXT.md), and the rules for a change are in [AGENTS.md](https://github.com/hermensbas/mod-playerbots/blob/master/AGENTS.md).

## In one minute

- A bot is a **normal player without a client**. It has a `Player` and a `WorldSession`, only no socket.
- It thinks in `PlayerbotAI::UpdateAI`, in the **thread of its map**. Bots on different maps think at the same time.
- In each turn it does **one** action: the possible and useful one with the highest number.

| Part | Question | Example |
|---|---|---|
| **Value** | What do I see? | The target, my health, the enemies around me |
| **Trigger** | Does something happen? | "Low health", "enemy healer casts" |
| **Action** | What do I do? | Drink a potion, kick |
| **Strategy** | Which triggers lead to which actions? | `tank`, `loot`, `new rpg` |

## Three rules that prevent most mistakes

1. **In the thread of a map, touch only this map.** Groups, guilds, mail, battleground queues and logins belong to the world thread: `RunActionInWorldThread`.
2. **Between two turns keep the GUID, not the pointer.** The other one can be gone.
3. **No query that waits** (`Query`) while a bot thinks. Everybody on the map would wait.

## How a bot does something in the core

| Way | For |
|---|---|
| Call the core: `CastSpell`, `MotionMaster` | The bot itself and its map |
| Call the handler of an opcode: `HandleGossipHelloOpcode` | What a client would click, on this map |
| Queue the opcode: `QueuePacket` | What needs the world thread |
| Give the work away: `RunInWorldThread` | Several steps in the world thread |

The answer comes back as a packet. A hook catches it, and it becomes a trigger.

## Where is what

| Folder | What is in it |
|---|---|
| `src/Bot` | One bot (`PlayerbotAI`), all random bots (`RandomPlayerbotMgr`), the engine, and making a new bot |
| `src/Ai/Base` | What every class can do |
| `src/Ai/Class` | Spells and rotation of each class |
| `src/Ai/World/Rpg` | What a free bot does: quests, cities, gathering, exploring, guilds |
| `src/Ai/Dungeon`, `src/Ai/Raid` | Scripts for boss fights |
| `src/Mgr` | Movement, travel nodes, items, guilds, auction house, chat |
| `src/Script` | The hooks of the core, the commands, and the world thread |

## Your first change

1. Look how [cmangos](https://github.com/cmangos/playerbots) does it. It is our example.
2. Change it. Is it something small that a free bot does now and then? Give it `ACTION_BESIDE_RPG`, or it hardly ever gets a turn.
3. `python3 apps/codestyle/codestyle-cpp.py`, then `make build`.
4. Test it in the game, and [count how often it happens](advanced-measure-and-debug.md).
5. Send a pull request, one subject per request.
