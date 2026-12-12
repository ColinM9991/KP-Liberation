# SQF best practices

The command behaviour below comes from the wiki's command notes unless it says otherwise. Compare alternatives with `diag_codePerformance` before choosing a less readable one.

## Scheduling

Wiki: [Scheduler](https://community.bistudio.com/wiki/Scheduler), [Initialisation Order](https://community.bistudio.com/wiki/Initialisation_Order), [Functions Library](https://community.bistudio.com/wiki/Arma_3:_Functions_Library).

- Unscheduled code runs to the end before the game continues. Event handlers, CBA handlers and code started from them are unscheduled. `sleep`, `uiSleep` and a `waitUntil` that has to wait raise an error there.
- Scheduled code (`spawn`, `execVM`, `postInit`) shares about 3 ms per frame with every other script, so it can stop between any two statements and finish late. `spawn` gives no guarantee about order.
- `call` keeps the environment of the code that calls it. `canSuspend` tells which one that is.
- `preInit` functions run unscheduled, `postInit` functions run scheduled.
- `remoteExec` runs a function scheduled, and `remoteExecCall` runs it unscheduled. Neither runs it immediately. Script commands always run unscheduled.
- Split heavy work over frames. `KPLIB_fnc_core_runSteps` already runs a list of steps with a time budget per frame.

## Locality

Wiki: [Multiplayer Scripting](https://community.bistudio.com/wiki/Multiplayer_Scripting), [Headless Client](https://community.bistudio.com/wiki/Arma_3:_Headless_Client).

- **Local argument**: the object or group must be local to the machine that runs the command. Send a CBA event to the owner with `CBA_fnc_targetEvent`.
- **Local effect**: only the machine that runs the command sees the result. Raise the event on every machine that needs it.
- **Global effect**: run it once, normally on the server. Running it on every client repeats the network traffic.
- `setGroupOwner` works only on the server, and only for a group whose leader is not a player. Do not move AI units with `setOwner`.
- `disableAI` and similar settings are stored on the machine that set them. Apply them again after an ownership change.
- Use the `Local` form of marker commands for all changes but the last. The last one, without `Local`, sends the whole marker state once.
- `allPlayers` includes headless clients, virtual curators and dead players, and can be incomplete at mission start.

## Network traffic

Wiki: [Mission Optimisation](https://community.bistudio.com/wiki/Mission_Optimisation), [Remote Execution](https://community.bistudio.com/wiki/Arma_3:_Remote_Execution).

- `publicVariable` and `setVariable [name, value, true]` send the whole value and keep it for players who join later. Send when the value changes, not on a timer.
- `setPos` and its variants send the new position to every client. Do not call them repeatedly on remote or global objects.
- Keep broadcast values small. Send the changed entry in an event instead of a large array.
- Effects that players who join later need have to be part of stored state, not a one-off event.

## Positions

Wiki: [Position](https://community.bistudio.com/wiki/Position), [Code Optimisation](https://community.bistudio.com/wiki/Code_Optimisation).

- `getPos _object` measures height from the surface below, has no matching setter, and can be about 20 times slower than the other position commands in dense areas. `_a setPos getPos _b` is always wrong.
- Use `getPosATL`, `getPosASL` or `getPosWorld`, and write back with the setter of the same format. Over water, use `getPosASL`.
- `_position getPos [distance, direction]` is a different syntax and is fine for an offset.
- The wiki's benchmark puts `getPosATL`, `getPosASL` and `getPosWorld` at about 0.002 ms, and `getPos` at 0.003 to 0.03 ms depending on the surroundings.
- Use `distance2D` when height does not matter, and `distanceSqr` when only comparing distances.

## Finding objects

Wiki: [Code Optimisation](https://community.bistudio.com/wiki/Code_Optimisation).

| Need | Use |
| --- | --- |
| Living units and vehicles in a radius | `nearEntities`. It skips dead entities and crew inside vehicles |
| Filter a known list by area | `inAreaArray` |
| Objects that are not entities, unsorted | `nearObjects` |
| Sorted by distance | `nearestObjects`. About twice as slow as `nearEntities` at 50 m in the wiki's benchmark |
| Trees, rocks, walls and other terrain objects | `nearestTerrainObjects` |
| All of a type in the mission | `entities` with few, common base classes |

Pass the smallest radius and the fewest types that work.

## Arrays and hashmaps

Wiki: [Code Optimisation](https://community.bistudio.com/wiki/Code_Optimisation), [HashMap](https://community.bistudio.com/wiki/HashMap).

- `findIf` stops at the first match. `count {}` always checks every element, so use it only when the number matters.
- `findIf` and `find` return -1 when nothing matches. Check before using the index. `deleteAt` ignores a negative index.
- `sort`, `pushBack`, `append`, `insert`, `set`, `resize` and `deleteAt` change the original array. Arrays and hashmaps are passed by reference, so copy with `+_array` before changing one you do not own.
- Do not delete from an array inside `forEach` over it. Use `select` to build the kept list, or `forEachReversed`.
- Use `arrayIntersect` for the elements two arrays share, not a loop.
- `isEqualTo` is false for arrays that contain `nil`.
- `get` returns nothing for a missing key. Use `getOrDefault`.

## Strings and class names

- `isEqualTo`, `in`, `find` and hashmap keys are case sensitive. `==` on strings is not.
- Config lookups ignore case, but `typeOf` returns the case of the config. Normalise class names once, when a list is built.
- Use `toLowerANSI` for class and variable names. Use `toLower` only for text that can hold non-Latin letters.
- `str` and `format` shorten numbers to about 6 digits. Use `toFixed` for money, counts and coordinates.

## Creating and deleting

Wiki: [Mission Optimisation](https://community.bistudio.com/wiki/Mission_Optimisation), [Dynamic Simulation](https://community.bistudio.com/wiki/Arma_3:_Dynamic_Simulation).

- Use `createVehicle [class, position, markers, placement, special]`. `"CAN_COLLIDE"` skips the search for free space.
- `createVehicleLocal` objects exist on one machine only and do not reach the network.
- `createUnit` creates nothing when the group is `grpNull`, which is what `createGroup` returns once the side's group limit is reached. Check it.
- A marker made with `createMarker` is invisible until it has a type.
- `deleteVehicle` takes effect on the next frame. Use `deleteVehicleCrew` for units inside a vehicle.
- Triggers check their condition every 0.5 seconds. Prefer a CBA event or handler. If a trigger is needed, make it on the server only and raise its interval with `setTriggerInterval`.
- Create groups with `deleteWhenEmpty` set, or delete them, so they do not count towards the limit.

## Variables

Wiki: [Magic Variables](https://community.bistudio.com/wiki/Magic_Variables).

- Declare every local with `private` or `params`. Without it, an inner scope overwrites the caller's variable of the same name.
- Variables in `missionNamespace`, `uiNamespace` and `profileNamespace` cannot have the name of a command, such as `west`.
- `isNil "name"` tests a variable. `isNil {code}` runs the code unscheduled.

## Sources

- The wiki pages linked in each section. Their optimisation, scheduler and initialisation figures were read through web search extracts on 2026-12-12, because the wiki blocks automated requests.
- [Wiki command data](https://github.com/acemod/arma3-wiki/tree/dist), read 2026-12-12.
- [ACE3 coding guidelines](https://ace3.acemod.org/wiki/development/coding-guidelines), as adopted in `AGENTS.md`.
- Points about copying, normalising class names and cleaning up groups are general SQF practice, not taken from a page.
