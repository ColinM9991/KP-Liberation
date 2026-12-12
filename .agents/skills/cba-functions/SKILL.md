---
name: cba-functions
description: CBA_A3 functions for KP Liberation, covering events, per-frame handlers, delayed execution, state machines, settings, keybinds, namespaces and notifications. Use when writing or reviewing SQF that calls CBA_fnc_* or CBA_statemachine_fnc_*, or when something has to happen on an event, on a timer, per entity, or on another machine.
---

# CBA functions

CBA is always loaded, so never write a fallback. `AGENTS.md` holds the coding standards. For engine commands and BIS functions use the `arma-sqf` skill.

## Choosing a function

| Need | Use |
| --- | --- |
| React on the same machine | `CBA_fnc_localEvent` |
| Client asks the server | `CBA_fnc_serverEvent`. The server checks the request again |
| Server tells every machine | `CBA_fnc_globalEvent` |
| Run where an object or group is local | `CBA_fnc_targetEvent` |
| Players who join later need it too | Stored state on a global namespace, or `CBA_fnc_globalEventJIP` |
| Fixed interval | `CBA_fnc_addPerFrameHandler` with a delay |
| Once, after a delay | `CBA_fnc_waitAndExecute` |
| Once, when something becomes true | `CBA_fnc_waitUntilAndExecute`, with a timeout |
| Once, next frame | `CBA_fnc_execNextFrame` |
| States for each of many entities | `CBA_statemachine_fnc_create` |
| Player unit, vehicle or loadout changed | `CBA_fnc_addPlayerEventHandler` |
| Every object of a class, now and later | `CBA_fnc_addClassEventHandler` |
| Human players only | `CBA_fnc_players` |

## Reference files

| File | Contents |
| --- | --- |
| [references/functions-in-use.md](references/functions-in-use.md) | Arguments, return values and pitfalls of every CBA function this mission calls. Read it before adding or changing a CBA call |
| `docs/sqf/cba-functions.md` in the repository root | Every CBA function with a verdict: **Use**, **Native** (an engine command replaces it) or **Avoid**. Search it before using a function that is not in the first file |

Full documentation is at `https://cbateam.github.io/CBA_A3/docs/files/<path>`, with the path from `docs/sqf/cba-functions.md`. Where it is unclear, read the source at `https://github.com/CBATeam/CBA_A3/tree/master/addons`.

When the mission starts using another CBA function, add it to `functions-in-use.md`.
