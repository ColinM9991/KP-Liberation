# BIS functions in this mission

Each name links to its wiki page. The full list is [Functions](https://community.bistudio.com/wiki/Category:Arma_3:_Functions), and [Functions by Functionality](https://community.bistudio.com/wiki/Category:Functions_by_Functionality) groups them by purpose.

Arguments and behaviour were read from the function sources in the installed game on 2026-12-12. "Suspends" means the caller has to be scheduled. `[x]` marks an optional argument.

| Function | Arguments | Returns | Suspends | Notes |
| --- | --- | --- | --- | --- |
| [`BIS_fnc_addScriptedEventHandler`](https://community.bistudio.com/wiki/BIS_fnc_addScriptedEventHandler) | namespace or object, name, code | Handler ID | No | Only for events the game raises itself, such as `arsenalClosed`. Our own events are CBA events |
| [`BIS_fnc_addSupportLink`](https://community.bistudio.com/wiki/BIS_fnc_addSupportLink) | requester unit, requester module, provider module | Nothing | No | Support modules only. Broadcasts variables |
| [`BIS_fnc_addVirtualBackpackCargo`](https://community.bistudio.com/wiki/BIS_fnc_addVirtualBackpackCargo), [`BIS_fnc_addVirtualItemCargo`](https://community.bistudio.com/wiki/BIS_fnc_addVirtualItemCargo), [`BIS_fnc_addVirtualMagazineCargo`](https://community.bistudio.com/wiki/BIS_fnc_addVirtualMagazineCargo), [`BIS_fnc_addVirtualWeaponCargo`](https://community.bistudio.com/wiki/BIS_fnc_addVirtualWeaponCargo) | object or namespace, class or classes, [global], [add action] | All virtual items | No | Pass whole lists in one call. `true` in place of the list allows everything |
| [`BIS_fnc_arrayShuffle`](https://community.bistudio.com/wiki/BIS_fnc_arrayShuffle) | the array itself | New array | No | Copies the input. `CBA_fnc_shuffle` does the same job |
| [`BIS_fnc_arsenal`](https://community.bistudio.com/wiki/BIS_fnc_arsenal) | mode, mode argument | Depends on mode | Starts its own scripts | `["Open", false]` opens the restricted arsenal |
| [`BIS_fnc_baseWeapon`](https://community.bistudio.com/wiki/BIS_fnc_baseWeapon) | weapon class | Class without attachments | No | Walks the config. Keep results when checking many weapons |
| [`BIS_fnc_crewCount`](https://community.bistudio.com/wiki/BIS_fnc_crewCount) | vehicle class, [include cargo] | Number | No | Takes a class name, not an object |
| [`BIS_fnc_curatorObjectEdited`](https://community.bistudio.com/wiki/BIS_fnc_curatorObjectEdited) | curator, object | Bool | Starts its own scripts | Used to give a dropped crate a parachute |
| [`BIS_fnc_drawCuratorLocations`](https://community.bistudio.com/wiki/BIS_fnc_drawCuratorLocations) | curator | Bool | No | Adds icons for named towns near the player |
| [`BIS_fnc_dynamicText`](https://community.bistudio.com/wiki/BIS_fnc_dynamicText) | text, [x], [y], [duration], [fade in], [y movement], [layer] | Nothing | Yes | `spawn` it |
| [`BIS_fnc_getParamValue`](https://community.bistudio.com/wiki/BIS_fnc_getParamValue) | parameter class, [default] | Number | No | Mission parameters only. New options are CBA settings |
| [`BIS_fnc_guiMessage`](https://community.bistudio.com/wiki/BIS_fnc_guiMessage) | text, [title], [OK], [cancel], [parent display], [reuse control], [pause] | Bool | Yes | Waits for the player. Call it from a `spawn`, with nothing after it that is time-critical |
| [`BIS_fnc_holdActionAdd`](https://community.bistudio.com/wiki/BIS_fnc_holdActionAdd) | target, title, idle icon, progress icon, show condition, progress condition, start, progress, completed, interrupted, arguments, duration, priority, remove when done, show when unconscious | Action ID | Starts its own scripts | Local to the machine. Add it on every client |
| [`BIS_fnc_itemType`](https://community.bistudio.com/wiki/BIS_fnc_itemType) | item class | `[category, type]` | No | Keep results when checking many items |
| [`BIS_fnc_limitSupport`](https://community.bistudio.com/wiki/BIS_fnc_limitSupport) | requester module, support type, limit (-1 is unlimited) | Nothing | No | Broadcasts a variable |
| [`BIS_fnc_loadInventory`](https://community.bistudio.com/wiki/BIS_fnc_loadInventory) | unit, config or `[namespace, name]`, [ignored entries] | Bool | No | Only for loadouts saved by the BIS arsenal. Otherwise `setUnitLoadout` |
| [`BIS_fnc_moduleSupportsInitRequester`](https://community.bistudio.com/wiki/BIS_fnc_moduleSupportsInitRequester), [`BIS_fnc_moduleSupportsInitProvider`](https://community.bistudio.com/wiki/BIS_fnc_moduleSupportsInitProvider) | module | | Not checked | Entry points of the support modules |
| [`BIS_fnc_nearestRoad`](https://community.bistudio.com/wiki/BIS_fnc_nearestRoad) | position, [radius, 50], [excluded roads] | Road or `objNull` | No | Loops over `nearRoads`. Check for `objNull` |
| [`BIS_fnc_overviewAuthor`](https://community.bistudio.com/wiki/BIS_fnc_overviewAuthor) | config | String | No | Used in the start-up log only |
| [`BIS_fnc_reviveInit`](https://community.bistudio.com/wiki/BIS_fnc_reviveInit) | none | | Starts its own scripts | Vanilla revive |
| [`BIS_fnc_showNotification`](https://community.bistudio.com/wiki/BIS_fnc_showNotification) | `CfgNotifications` class, [arguments] | Bool | No, queues | For the styled `lib_*` notifications. Plain messages use `CBA_fnc_notify` |
| [`BIS_fnc_sideName`](https://community.bistudio.com/wiki/BIS_fnc_sideName) | side | Localised name | No | |
| [`BIS_fnc_taskCreate`](https://community.bistudio.com/wiki/BIS_fnc_taskCreate) | owner, ID or `[ID, parent]`, `[description, title, marker]`, destination, state, priority, [notify], [type], [3D marker] | Task ID | No | |
| [`BIS_fnc_taskSetState`](https://community.bistudio.com/wiki/BIS_fnc_taskSetState) | task ID, state, [notify] | Task ID | No | `CREATED`, `ASSIGNED`, `AUTOASSIGNED`, `SUCCEEDED`, `FAILED`, `CANCELED` |
| [`BIS_fnc_taskExists`](https://community.bistudio.com/wiki/BIS_fnc_taskExists), [`BIS_fnc_taskCompleted`](https://community.bistudio.com/wiki/BIS_fnc_taskCompleted) | task ID | Bool | No | Completed also covers failed and cancelled |

## Do not add

| Function | Use |
| --- | --- |
| [`BIS_fnc_MP`](https://community.bistudio.com/wiki/BIS_fnc_MP) | A CBA event. The wiki marks it deprecated |
| [`BIS_fnc_selectRandom`](https://community.bistudio.com/wiki/BIS_fnc_selectRandom) | `selectRandom` |
| [`BIS_fnc_param`](https://community.bistudio.com/wiki/BIS_fnc_param) | `params` |
| [`BIS_fnc_relPos`](https://community.bistudio.com/wiki/BIS_fnc_relPos) | `_position getPos [distance, direction]` |
| [`BIS_fnc_listPlayers`](https://community.bistudio.com/wiki/BIS_fnc_listPlayers) | `CBA_fnc_players` |
