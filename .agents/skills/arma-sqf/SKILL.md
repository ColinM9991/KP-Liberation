---
name: arma-sqf
description: Arma 3 engine commands, BIS functions and SQF best practices from the Bohemia Interactive wiki, for KP Liberation. Use before writing, changing or reviewing any .sqf file, when choosing a command, checking its syntax, locality or minimum game version, or when looking at performance, scheduling or multiplayer behaviour.
---

# Arma 3 SQF

`AGENTS.md` holds the coding standards and wins over anything here. For CBA functions use the `cba-functions` skill.

## Choosing what to call

1. An engine command, if one does the job.
2. A CBA or BIS function, only where it adds extensibility, event handling or a clear performance or design benefit.
3. A new function in the module that owns the behaviour.

## Reference files

| File | Contents | How to use it |
| --- | --- | --- |
| [references/commands.md](references/commands.md) | Syntax, locality and minimum version of the commands this mission uses, plus some useful ones it does not | Search it for the command name. Do not read it whole |
| [references/bis-functions.md](references/bis-functions.md) | Every BIS function this mission calls: arguments, whether it suspends, and what to use instead | Read before adding or changing a `BIS_fnc_*` call |
| [references/best-practices.md](references/best-practices.md) | Performance, scheduling, locality and common mistakes | Read before writing or reviewing SQF |

## Wiki pages

The wiki is the authority on engine behaviour. Start from the page for the topic, and link it when explaining a choice.

| Page | Covers |
| --- | --- |
| [Code Optimisation](https://community.bistudio.com/wiki/Code_Optimisation) | Choosing between commands, benchmarks, readable code |
| [Mission Optimisation](https://community.bistudio.com/wiki/Mission_Optimisation) | Network messages, markers, triggers, loops, AI and object counts |
| [Scheduler](https://community.bistudio.com/wiki/Scheduler) | Scheduled and unscheduled code, the 3 ms limit, suspending |
| [Initialisation Order](https://community.bistudio.com/wiki/Initialisation_Order) | When `preInit`, `postInit` and object init run, and on which machine |
| [Multiplayer Scripting](https://community.bistudio.com/wiki/Multiplayer_Scripting) | Locality, players who join later, where code runs |
| [Remote Execution](https://community.bistudio.com/wiki/Arma_3:_Remote_Execution) | `remoteExec`, and `CfgRemoteExec` limits |
| [Headless Client](https://community.bistudio.com/wiki/Arma_3:_Headless_Client) | Moving AI off the server |
| [Dynamic Simulation](https://community.bistudio.com/wiki/Arma_3:_Dynamic_Simulation) | Freezing distant units and objects |
| [Position](https://community.bistudio.com/wiki/Position) | ATL, ASL, AGL, AGLS and world formats |
| [HashMap](https://community.bistudio.com/wiki/HashMap) | Hashmap keys, copies and commands |
| [Magic Variables](https://community.bistudio.com/wiki/Magic_Variables) | `_this`, `_x`, `_forEachIndex` and similar |
| [Event Handlers](https://community.bistudio.com/wiki/Arma_3:_Event_Handlers) | Object events, their parameters and locality |
| [Mission Event Handlers](https://community.bistudio.com/wiki/Arma_3:_Mission_Event_Handlers) | Events of the whole mission, such as `EntityKilled` |
| [Scripted Event Handlers](https://community.bistudio.com/wiki/Arma_3:_Scripted_Event_Handlers) | Events raised by BIS functions, such as the arsenal |
| [Functions Library](https://community.bistudio.com/wiki/Arma_3:_Functions_Library) | `CfgFunctions`, function attributes and recompiling |
| [Scripting Commands](https://community.bistudio.com/wiki/Category:Arma_3:_Scripting_Commands) | Every command |
| [Functions](https://community.bistudio.com/wiki/Category:Arma_3:_Functions) | Every BIS function |

## Looking up a command or function

The page for a command or function is `https://community.bistudio.com/wiki/<name>`, for example [findIf](https://community.bistudio.com/wiki/findIf) or [BIS_fnc_holdActionAdd](https://community.bistudio.com/wiki/BIS_fnc_holdActionAdd). Open it first if you can. The wiki blocks most automated requests with a security check. Do not try to get around it. If the page does not open, use these:

- **Command:** `https://raw.githubusercontent.com/acemod/arma3-wiki/dist/commands/<name>.yml`, a copy of the wiki data kept by the ACE team. Names are case sensitive, for example `setDamage.yml`. `argument_loc` and `effect_loc` give the locality and `since: arma_3` the minimum version.
- **Event handler:** the `events` folder of the same repository and branch.
- **Topic page:** a web search limited to `community.bistudio.com`, which returns extracts.
- **BIS function:** the header of the function in the Functions Viewer in the game's editor, or a web search for the wiki page.

If none of these settles the syntax, say so. Do not guess.

## Before finishing

- No macro argument contains a comma, not even inside `()`, `[]` or `{}`: the preprocessor splits on all of them. Pass a local variable instead.
- `python _tools/sqf-check/check.py` reports no problems for the changed files.
- Each command's argument locality holds on the machine the code runs on.
- Each command with a local effect runs on every machine that needs the effect.
- No call that suspends runs in unscheduled code.
