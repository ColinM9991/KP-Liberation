# KP Liberation: agent rules and coding standards

These rules apply to every change in this repository. The coding standards come from the build system (`src/modules/build`), which is the reference implementation, plus the parts of the [ACE3 coding guidelines](https://ace3.acemod.org/wiki/development/coding-guidelines) that fit a mission. When something here is unclear, match the build system. Where ACE and this file disagree, this file wins. The CBA/ACE macro system (`GVAR`, `FUNC`, `QUOTE`, `EFUNC`, `PREP`, `script_component.hpp`) is not used: function, event and variable names are written out in full so the code reads as plain SQF. The only macros are each module's own `SVAR`/`GVAR` accessors, constants and IDCs.

## Static check

Run `hemtt check` and `python _tools/sqf-check/check.py` (or pass the changed files) before every commit and fix everything they report.

`hemtt check` lints the SQF, the dialogs and the stringtable. It reports files as `addons/kp_liberation_altis/<path>`, which is `src/<path>` in the repository. The addon folders are filled in memory, so never put mission code in `addons/`. Unused stringtable keys are only a notice. Lint settings are in `.hemtt/lints.toml`.

`check.py` catches unbalanced brackets, unregistered or undefined functions, undefined macros and macro calls whose arguments the preprocessor splits.

**A macro argument must never contain a comma.** Arma's preprocessor has no variadic macros and splits arguments on every comma, even inside `()`, `[]` or `{}`, so `SVAR(courier, [_profile, objNull])` or `PGVAR(list, createHashMapFromArray [["a", 1]])` fails to compile. Assign the value to a local variable and pass that: `private _courier = [_profile, objNull]; SVAR(courier, _courier);`. This has broken the mission more than once.

## Git

- Commit only on the branch you were asked to work on. Never push.
- Every commit is authored and committed as Colin: `Colin M <57466042+ColinM9991@users.noreply.github.com>`. If the local git identity is not set, pass it with `git -c user.name="Colin M" -c user.email="57466042+ColinM9991@users.noreply.github.com" commit ...`.
- No `Co-Authored-By`, `Claude-Session` or any other trailer. Commit messages never mention Claude or an AI tool.
- Commit messages are one imperative sentence in sentence case, with no prefix: `Move sector monitor to a CBA state machine`. Add a body only when the change needs explaining.
- Never rewrite history that already exists on a remote branch.

## Comments

- The file header is the only comment in a file.
- No inline comments, no block comments, no commented-out code, no section dividers.
- If code needs a comment to be understood, rename variables or split it into a function instead.

## File header

Every `.sqf` and `.hpp` file starts with a filled-in header. No placeholder text such as "No description added yet".

```sqf
/*
    File: fn_resources_getFobResources.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns the supplies, ammo and fuel stored at a FOB.

    Parameter(s):
        _fobPos - Position of the FOB [ARRAY, defaults to []]

    Returns:
        [supplies, ammo, fuel] [ARRAY]
*/
```

- `File` matches the file name exactly.
- `Author` is always `ColinM - https://github.com/ColinM9991/KP-Liberation`, including files rewritten from older Liberation code.
- Types are upper case: `ARRAY`, `BOOL`, `CODE`, `CONFIG`, `CONTROL`, `DISPLAY`, `GROUP`, `HASHMAP`, `LOCATION`, `NAMESPACE`, `NUMBER`, `OBJECT`, `SIDE`, `STRING`. Join several types with `or`, and write typed arrays as `ARRAY of STRINGs`.
- When code is written in a less readable way for performance, the reason goes in the `Description`, not in a comment next to the code.
- `Date` is when the file was created and `Last Update` is the date of the latest change, both `YYYY-MM-DD`.
- `Parameter(s)` lists each parameter as `_name - Description [TYPE, defaults to VALUE]`, or `None`.
- `Returns` describes the value and its type, or `Nothing`. Do not end a function with `true` just to have a return value.
- `.hpp` headers have `File`, `Author`, `Date`, `Last Update`, `License` and `Description` only.
- A function is at most 250 lines, not counting the header and includes.

## Formatting

- 4 spaces for indentation, no tabs. LF line endings, UTF-8, final newline, no trailing whitespace (see `.editorconfig`).
- Opening brace on the same line as its keyword. The closing brace goes on its own line, lined up with the keyword. `else` goes on the closing brace's line: `} else {`.
- One space after keywords and commas: `if (`, `params [`, `[1, 1, 1, 1]`, `format ["%1", _x]`.
- Conditions always go in brackets. Leave out any other brackets that don't change meaning or help reading.
- Multi-line `params` with one parameter per line.
- A blank line between logical blocks. No more than one blank line in a row.

## Language

- Every local variable is declared with `private` or `params`. Locals are `_camelCase` with descriptive names, never single letters.
- Declare a variable in the smallest scope that needs it, at the point where it first gets a meaningful value.
- `getVariable` always gives a default: `_x getVariable ["KPLIB_build_className", ""]`. Don't use a default after an `isNil` check.
- Functions take data through arguments and return it. Never pass data between functions through globals.
- Constants are `#define` macros, not globals that are never reassigned.
- Return a meaningful value, or nothing. Never leave unreachable code.
- Check error values returned by functions you call before using the result.
- Code used more than once goes in its own function. The exception is a snippet under 5 lines inside a per-frame handler.
- `params` always gives a default and the accepted types: `["_pos", [], [[]]]`, `["_radius", -1, [0]]`, `["_player", objNull, [objNull]]`.
- An index that can be -1, such as the result of `find`, `findIf` or `lbCurSel`, never goes into `param` or `select`. Use `[_array, _index, _default] call KPLIB_fnc_core_selectOrDefault`: `param` has been reported to return the first element for index -1.
- Destructure returned arrays with `params`: `([_fob] call KPLIB_fnc_getFobResources) params ["", "_supplies", "_ammo", "_fuel"];`.
- Compare with `isEqualTo` and `isNotEqualTo`, not `==` and `!=`.
- Lazy evaluation for every condition after the first: `_a && {_b} && {_c}`, `_a || {_b}`.
- Guard clauses with `exitWith` instead of nested `if` blocks.
- Inline choice uses `if (_cond) then [{_a}, {_b}]`.
- Multi-way branching on conditions uses `switch (true) do { case (...): {...}; }`.
- Functions with no arguments are called as `[] call KPLIB_fnc_x`.
- Prefer `forEach`, `apply`, `select`, `findIf` and `count` over index loops. When an index loop is needed, use `for "_i" from 0 to _n do`, not the three-block `for [{}, {}, {}]` form.
- `while` is only for loops with an unknown but finite number of steps.
- Add to arrays with `pushBack` or `append`, never `_array = _array + [_x]` or `set [count _array, _x]`.
- Check for an empty array with `isEqualTo []`.
- Use the array form of `createVehicle`. Create local objects with `createVehicleLocal` at `[0, 0, 0]`, then move them, to skip the slow empty-position search.
- Anything visible or time-critical runs unscheduled.
- Hashmaps for lookups by key. Build a lookup once and keep it on the module namespace, not in a loose global.
- No `spawn`, `execVM`, `sleep`, `waitUntil` or `while {true}` in new code. The only scheduled code is what the engine already runs scheduled, such as `postInit`.
- No `compile preprocessFileLineNumbers` into globals. Every function is registered in `CfgFunctions`.

## Engine commands, CBA and BIS functions

CBA is a hard requirement. Never write a fallback for when CBA is missing.

Order of preference:

1. Engine scripting commands. Newer commands replace many older CBA and BIS functions (for example native hashmaps instead of `CBA_fnc_hash*`, `findIf`, `insert`, `getOrDefault`, `isNotEqualTo`). Check the command list before writing a helper.
2. CBA or BIS functions, only where they give extensibility, modularity, event handling or a clear performance or design benefit over doing it with commands. BIS functions are not preferred over CBA just because they ship with the game: many are slow or scheduled, and deprecated ones are never used.

| Need | Use |
| --- | --- |
| Something happened (sector captured, FOB built, unit killed) | CBA event handler or engine event handler |
| State per entity across many entities (sectors, groups, patrols, civilians), or anything that used to be an FSM | `CBA_statemachine_fnc_create`, `addState`, `addTransition`, `addEventTransition` |
| Work at a fixed interval | `CBA_fnc_addPerFrameHandler` with a delay |
| One delayed or conditional action | `CBA_fnc_waitAndExecute`, `CBA_fnc_waitUntilAndExecute`, `CBA_fnc_execNextFrame` |
| Client asks the server to act | `CBA_fnc_serverEvent` |
| Server tells clients | `CBA_fnc_globalEvent`, `CBA_fnc_targetEvent` |
| Same machine | `CBA_fnc_localEvent` |
| Setup for every object of a class | `CBA_fnc_addClassEventHandler` |
| React to player unit, vehicle or loadout changes | `CBA_fnc_addPlayerEventHandler` |
| Mission option | `CBA_fnc_addSetting` |
| Key binding | `CBA_fnc_addKeybind` |
| Message to a player | `CBA_fnc_notify` with a localized string |

- No new `remoteExec` or `remoteExecCall` where a CBA event fits, and no `*_remote_call` scripts.
- No polling loops that rebroadcast variables. The owner publishes state when it changes.
- Handlers that should run once remove themselves with `[_thisType, _thisId] call CBA_fnc_removeEventHandler`. Pass context with `CBA_fnc_addEventHandlerArgs` and `_thisArgs`.

## Skills

Read the matching skill in `.agents/skills` before writing or reviewing SQF:

- `arma-sqf`: engine commands, BIS functions, and SQF performance and multiplayer practices.
- `cba-functions`: the CBA functions in use, with arguments and pitfalls.

`.claude/skills` holds a short pointer to each one, because Claude Code does not read `.agents`. When a skill's name or description changes, change its pointer too.

## Modules

Each module lives in `src/modules/<module>/`:

```
<module>/
    CfgFunctions.hpp
    defines.hpp
    fnc/
        fn_<module>_preInit.sqf
        fn_<module>_<name>.sqf
    ui/
        defines.hpp
        <dialog>.hpp
```

- `CfgFunctions.hpp` declares `class <Module> { file = "modules\<module>\fnc"; ... };` with `preInit = 1` on the entry point. Functions are named `KPLIB_fnc_<module>_<name>`.
- The root `CfgFunctions.hpp` includes modules in dependency order. Folders have no number prefix.
- `preInit` only declares state, registers settings and registers event handlers. It never waits and never touches world objects.
- There is no `init.sqf`. Core starts the mission from `CBA_settingsInitialized`, and a module starts its work from the events it registered for in `preInit`: `KPLIB_persistence_event_loaded` on the server once the save is restored, `KPLIB_core_event_playerReady` on a client once the player unit is alive, and `KPLIB_core_event_playerSpawned` on every spawn.
- Only add the files a module needs. No README, no empty start function, no empty save handlers.
- The call order of the modules is core, persistence, campaign, fob, resources, command, build, logistics, player, profile, enemy, civilian, intel, hud. A module calls functions only from modules before it in that order. Everything else goes through CBA events.
- A module owns its state. Other modules read it through the owner's getter functions and never write it.
- The server validates every request a client sends, even when the client already checked it.

## Locality and headless clients

Every feature that creates AI offloads it to a headless client when one is connected.

- Spawn AI groups on the server, then hand each group to `[] call KPLIB_fnc_core_getLessLoadedHC` with `setGroupOwner`. When it returns `objNull`, the server keeps the group.
- Code that drives AI after spawning (waypoints, behaviour, combat mode, `doMove`) works on whichever machine owns the group. Check `local`, or send a CBA event to the owner with `CBA_fnc_targetEvent`. Never assume `isServer` owns a unit.
- Event handlers fit a unit that may be remote: `MPKilled` or a CBA event instead of `Killed`, and local handlers are added again or checked after an ownership change.
- The server keeps campaign state, persistence and resource counts. A headless client only runs AI and reports back with `CBA_fnc_serverEvent`.
- Code that runs on every machine checks `hasInterface` before touching UI, the player unit or anything else player only, so it never runs on a headless client.

## Naming

| Thing | Pattern | Example |
| --- | --- | --- |
| Function | `KPLIB_fnc_<module>_<name>` | `KPLIB_fnc_build_getCartTotals` |
| Event | `KPLIB_<module>_event_<name>` | `KPLIB_build_event_itemBuilt` |
| Module namespace | `KPLIB_<module>Logic` | `KPLIB_buildLogic` |
| Object variable | `KPLIB_<module>_<name>` | `KPLIB_build_className` |
| Global (only when a namespace variable will not do) | `KPLIB_<module>_<name>` | `KPLIB_campaign_sectorsActive` |
| CBA setting | `KPLIB_param_<name>` | `KPLIB_param_maxSquadSize` |
| Stringtable key | `STR_<MODULE>_<NAME>` | `STR_BUILD_CONTROL_CONFIRM` |
| Macro and IDC | `UPPER_SNAKE_CASE`, prefixed with the module | `BUILD_CART_IDC`, `BUILD_KEY_CONFIRM` |

## Module state

Module state is reached only through macros in the module's `defines.hpp`, so the storage can change without touching call sites.

State used on one machine is a native hashmap:

```sqf
#define SVAR(var, val) (KPLIB_buildLogic set [#var, val])
#define GVAR(var) (KPLIB_buildLogic get #var)
```

```sqf
KPLIB_buildLogic = createHashMap;
```

State that clients need from the server lives on a global namespace that the server creates with `[true] call CBA_fnc_createNamespace` and broadcasts once with `publicVariable`:

```sqf
#define PSVAR(var, val) (KPLIB_campaignLogic setVariable [#var, val, true])
#define PGVAR(var, default) (KPLIB_campaignLogic getVariable [#var, default])
```

A module that has both kinds keeps its machine-local state on the same namespace, set without the broadcast flag:

```sqf
#define SVAR(var, val) (KPLIB_campaignLogic setVariable [#var, val])
#define GVAR(var) (KPLIB_campaignLogic getVariable #var)
```

- Other modules never touch a module's state. They call its getter functions (`KPLIB_fnc_campaign_getPlayerSectors`) or listen to its events.
- A macro argument must not contain a comma, because the preprocessor splits arguments on every comma, even inside parentheses or brackets. Assign the value to a local variable first and pass that. See "Static check".

- Key codes, IDCs and other constants are macros in `defines.hpp` or `ui/defines.hpp`, never literal numbers in code.

## Strings and logging

- Every player-facing string comes from `stringtable.xml` through `localize`. Every key has an English entry, and no language entry is left empty.
- Log with `[format [...], "<MODULE>"] call KPLIB_fnc_log`, tagged with the module name in upper case.

## graphify

This project has a knowledge graph at graphify-out/ with god nodes, community structure, and cross-file relationships.

Rules:
- When graphify-out/graph.json exists, run `graphify query "<question>"` before your first grep, search or source-file read for a codebase question, and put this rule in every subagent prompt that explores code. Read raw files only for lines the graph or an earlier read already located. Use `graphify path "<A>" "<B>"` for relationships and `graphify explain "<concept>"` for focused concepts. These return a scoped subgraph, usually much smaller than GRAPH_REPORT.md or raw grep output.
- If graphify-out/wiki/index.md exists, use it for broad navigation instead of raw source browsing.
- Read graphify-out/GRAPH_REPORT.md only for broad architecture review or when query/path/explain do not surface enough context.
- After modifying code, run `python _tools/graphify/build_sqf_graph.py` to keep the graph current. Never run `graphify update`, `graphify extract`, `graphify watch`, `graphify hook install` or a full `/graphify` build: they skip `.sqf` files and can replace the graph with one that has no SQF in it.
- A committed graphify-out/graph.json is rewritten whole on every build, so a large diff to it in a pull request is expected. Do not flag it as churn or suggest skipping the graph rebuild or its hooks.
