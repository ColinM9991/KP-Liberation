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

## Looking up anything else

The wiki page for a command or function is `https://community.bistudio.com/wiki/<name>`. The wiki blocks automated requests with a security check. Do not try to get around it. Use these instead:

- **Command:** `https://raw.githubusercontent.com/acemod/arma3-wiki/dist/commands/<name>.yml`, a copy of the wiki data kept by the ACE team. Names are case sensitive, for example `setDamage.yml`. `argument_loc` and `effect_loc` give the locality and `since: arma_3` the minimum version.
- **Event handler:** the `events` folder of the same repository and branch.
- **BIS function:** the header of the function in the Functions Viewer in the game's editor, or a web search for the wiki page.

If none of these settles the syntax, say so. Do not guess.

## Before finishing

- Each command's argument locality holds on the machine the code runs on.
- Each command with a local effect runs on every machine that needs the effect.
- No call that suspends runs in unscheduled code.
