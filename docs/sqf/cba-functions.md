# CBA function index

Source: https://cbateam.github.io/CBA_A3/docs/index/General.html (indexed 2026-12-11). Docs for a function are at `https://cbateam.github.io/CBA_A3/docs/files/<path>`.

Verdicts follow the order of preference in `AGENTS.md`:

- **Use**: CBA adds extensibility, modularity, event handling or a clear performance or design benefit.
- **Native**: an engine command does the job. Use the command named.
- **Avoid**: deprecated, superseded or not relevant to a mission.

The engine commands named under Native are suggestions. Confirm the exact syntax and minimum game version on the BI wiki before using one.

## Events and handlers

| Function | Verdict | Path | Summary |
| --- | --- | --- | --- |
| CBA_fnc_addEventHandler | Use | events/fnc_addEventHandler-sqf.html | Registers a handler for a CBA event |
| CBA_fnc_addEventHandlerArgs | Use | events/fnc_addEventHandlerArgs-sqf.html | Registers a handler with arguments (`_thisArgs`, `_thisType`, `_thisId`) |
| CBA_fnc_removeEventHandler | Use | events/fnc_removeEventHandler-sqf.html | Removes a CBA event handler |
| CBA_fnc_localEvent | Use | events/fnc_localEvent-sqf.html | Raises an event on the local machine |
| CBA_fnc_serverEvent | Use | events/fnc_serverEvent-sqf.html | Raises an event on the server |
| CBA_fnc_globalEvent | Use | events/fnc_globalEvent-sqf.html | Raises an event on all machines, including the local one |
| CBA_fnc_globalEventJIP | Use | events/fnc_globalEventJIP-sqf.html | Raises an event on all machines and for join-in-progress clients |
| CBA_fnc_removeGlobalEventJIP | Use | events/fnc_removeGlobalEventJIP-sqf.html | Removes a JIP event |
| CBA_fnc_remoteEvent | Use | events/fnc_remoteEvent-sqf.html | Raises an event on all machines except the local one |
| CBA_fnc_targetEvent | Use | events/fnc_targetEvent-sqf.html | Raises an event where the given objects are local |
| CBA_fnc_ownerEvent | Use | events/fnc_ownerEvent-sqf.html | Raises an event on a client ID's machine |
| CBA_fnc_turretEvent | Use | events/fnc_turretEvent-sqf.html | Raises an event where a vehicle turret is local |
| CBA_fnc_addClassEventHandler | Use | xeh/fnc_addClassEventHandler-sqf.html | Adds an event handler to a class and all children, including future objects |
| CBA_fnc_addPlayerEventHandler | Use | events/fnc_addPlayerEventHandler-sqf.html | Player events such as unit, vehicle, loadout or visible map changes |
| CBA_fnc_removePlayerEventHandler | Use | events/fnc_removePlayerEventHandler-sqf.html | Removes a player event handler |
| CBA_fnc_addBISEventHandler | Use | events/fnc_addBISEventHandler-sqf.html | Engine event handler with arguments. Plain `addEventHandler` when no arguments are needed |
| CBA_fnc_addBISPlayerEventHandler | Use | events/fnc_addBISPlayerEventHandler-sqf.html | Engine event handler that follows the controlled unit |
| CBA_fnc_removeBISPlayerEventHandler | Use | events/fnc_removeBISPlayerEventHandler-sqf.html | Removes the above |
| CBA_fnc_addMarkerEventHandler | Use | events/fnc_addMarkerEventHandler-sqf.html | Code on marker created or deleted |
| CBA_fnc_removeMarkerEventHandler | Use | events/fnc_removeMarkerEventHandler-sqf.html | Removes the above |
| CBA_fnc_addDisplayHandler | Use | events/fnc_addDisplayHandler-sqf.html | Adds an action to the main display |
| CBA_fnc_removeDisplayHandler | Use | events/fnc_removeDisplayHandler-sqf.html | Removes the above |
| CBA_fnc_registerChatCommand | Use | events/fnc_registerChatCommand-sqf.html | Custom chat command on the local machine |
| CBA_fnc_weaponEvents | Avoid | events/fnc_weaponEvents-sqf.html | Weapon events framework, config driven |
| CBA_events_fnc_playerEvent | Avoid | events/fnc_playerEvent-sqf.html | Internal polling for player events |

## Timing and scheduling

| Function | Verdict | Path | Summary |
| --- | --- | --- | --- |
| CBA_fnc_addPerFrameHandler | Use | common/fnc_addPerFrameHandler-sqf.html | Runs code every frame or every x seconds, unscheduled |
| CBA_fnc_removePerFrameHandler | Use | common/fnc_removePerFrameHandler-sqf.html | Removes a PFH |
| CBA_fnc_createPerFrameHandlerObject | Use | common/fnc_createPerFrameHandlerObject-sqf.html | PFH with start, end and run conditions |
| CBA_fnc_deletePerFrameHandlerObject | Use | common/fnc_deletePerFrameHandlerObject-sqf.html | Deletes a PFH object |
| CBA_fnc_waitAndExecute | Use | common/fnc_waitAndExecute-sqf.html | Runs code once after a delay, unscheduled |
| CBA_fnc_waitUntilAndExecute | Use | common/fnc_waitUntilAndExecute-sqf.html | Runs code once when a condition is true, with optional timeout |
| CBA_fnc_execNextFrame | Use | common/fnc_execNextFrame-sqf.html | Runs code next frame, unscheduled |
| CBA_fnc_execAfterNFrames | Use | common/fnc_execAfterNFrames-sqf.html | Runs code after N frames |
| CBA_fnc_directCall | Use | common/fnc_directCall-sqf.html | Runs code unscheduled from scheduled code |
| CBA_fnc_isScheduled | Use | xeh/fnc_isScheduled-sqf.html | Whether the current scope is scheduled |

## State machines

| Function | Verdict | Path | Summary |
| --- | --- | --- | --- |
| CBA_statemachine_fnc_create | Use | statemachine/fnc_create-sqf.html | Creates a state machine over a list, one item per frame |
| CBA_statemachine_fnc_addState | Use | statemachine/fnc_addState-sqf.html | Adds a state with onState, onStateEntered, onStateLeaving |
| CBA_statemachine_fnc_addTransition | Use | statemachine/fnc_addTransition-sqf.html | Condition-based transition |
| CBA_statemachine_fnc_addEventTransition | Use | statemachine/fnc_addEventTransition-sqf.html | Transition triggered by a CBA event |
| CBA_statemachine_fnc_manualTransition | Use | statemachine/fnc_manualTransition-sqf.html | Forces a transition |
| CBA_statemachine_fnc_getCurrentState | Use | statemachine/fnc_getCurrentState-sqf.html | Current state of an item |
| CBA_statemachine_fnc_updateList | Use | statemachine/fnc_updateList-sqf.html | Refreshes the item list |
| CBA_statemachine_fnc_delete | Use | statemachine/fnc_delete-sqf.html | Deletes a state machine |
| CBA_statemachine_fnc_createFromConfig | Avoid | statemachine/fnc_createFromConfig-sqf.html | Config-defined state machines. Build them in SQF instead |
| CBA_statemachine_fnc_toString | Use | statemachine/fnc_toString-sqf.html | Debug string of a state machine |
| CBA_statemachine_fnc_dumpPerformanceCounters | Avoid | statemachine/fnc_dumpPerformanceCounters-sqf.html | Needs an addon build flag |
| CBA_statemachine_fnc_clockwork | Avoid | statemachine/fnc_clockwork-sqf.html | Internal |

## Settings, input and UI

| Function | Verdict | Path | Summary |
| --- | --- | --- | --- |
| CBA_fnc_addSetting | Use | settings/fnc_addSetting-sqf.html | Mission or server setting |
| CBA_fnc_addKeybind | Use | keybinding/fnc_addKeybind-sqf.html | Rebindable key action. Missions cannot define engine user actions |
| CBA_fnc_getKeybind | Use | keybinding/fnc_getKeybind-sqf.html | Looks up a registered keybind |
| CBA_fnc_localizeKey | Use | keybinding/fnc_localizeKey-sqf.html | Readable name for a key combination |
| CBA_fnc_registerKeybindModPrettyName | Use | keybinding/fnc_registerKeybindModPrettyName-sqf.html | Display name for the keybind category |
| CBA_fnc_registerKeybind | Avoid | keybinding/fnc_registerKeybind-sqf.html | Deprecated, use CBA_fnc_addKeybind |
| CBA_fnc_registerKeybindToFleximenu | Avoid | keybinding/fnc_registerKeybindToFleximenu-sqf.html | Deprecated |
| CBA_fnc_addKeybindToFleximenu | Avoid | keybinding/fnc_addKeybindToFleximenu-sqf.html | Fleximenu, not used |
| CBA_fnc_addKeyHandler | Avoid | events/fnc_addKeyHandler-sqf.html | Fixed key handler. Use CBA_fnc_addKeybind, or display event handlers inside dialogs |
| CBA_fnc_addKeyHandlerFromConfig | Avoid | events/fnc_addKeyHandlerFromConfig-sqf.html | Config key handler |
| CBA_fnc_changeKeyHandler | Avoid | events/fnc_changeKeyHandler-sqf.html | Fixed key handler |
| CBA_fnc_removeKeyHandler | Avoid | events/fnc_removeKeyHandler-sqf.html | Fixed key handler |
| CBA_fnc_readKeyFromConfig | Avoid | events/fnc_readKeyFromConfig-sqf.html | Config key handler |
| CBA_fnc_notify | Use | ui/fnc_notify-sqf.html | Player notification. Remote players get it through a targeted CBA event, not remoteExec |
| CBA_fnc_progressBar | Use | ui/fnc_progressBar-sqf.html | Progress bar with condition and callbacks |
| CBA_fnc_addItemContextMenuOption | Use | ui/fnc_addItemContextMenuOption-sqf.html | Inventory context menu option |
| CBA_fnc_consumeItem | Use | ui/fnc_consumeItem-sqf.html | Removes an item from inventory |
| CBA_fnc_renameInventoryItem | Use | ui/fnc_renameInventoryItem-sqf.html | Renames an inventory item locally |
| CBA_fnc_addPauseMenuOption | Use | ui/fnc_addPauseMenuOption-sqf.html | Option in the pause menu |
| CBA_fnc_getAspectRatio | Use | ui/fnc_getAspectRatio-sqf.html | Screen aspect ratio |
| CBA_fnc_getUISize | Use | ui/fnc_getUISize-sqf.html | Interface size setting |
| CBA_fnc_getFov | Use | ui/fnc_getFov-sqf.html | Camera field of view and zoom |
| CBA_fnc_openLobbyManager | Avoid | ui/fnc_openLobbyManager-sqf.html | Eden only |
| CBA_fnc_addPlayerAction | Avoid | common/fnc_addPlayerAction-sqf.html | Persistent action. Add actions in the player-ready handler and on respawn instead |
| CBA_fnc_removePlayerAction | Avoid | common/fnc_removePlayerAction-sqf.html | See above |
| CBA_fnc_actionArgument | Avoid | common/fnc_actionArgument-sqf.html | Old addAction helper |

## Namespaces and data

| Function | Verdict | Path | Summary |
| --- | --- | --- | --- |
| CBA_fnc_createNamespace | Use | common/fnc_createNamespace-sqf.html | Only `[true]` global namespaces for replicated module state. Local state uses `createHashMap` |
| CBA_fnc_deleteNamespace | Use | common/fnc_deleteNamespace-sqf.html | Deletes a CBA namespace |
| CBA_fnc_allNamespaces | Use | common/fnc_allNamespaces-sqf.html | Lists CBA namespaces |
| CBA_fnc_hashCreate | Native | hashes/fnc_hashCreate-sqf.html | `createHashMap`, `createHashMapFromArray` |
| CBA_fnc_hashGet | Native | hashes/fnc_hashGet-sqf.html | `get`, `getOrDefault` |
| CBA_fnc_hashSet | Native | hashes/fnc_hashSet-sqf.html | `set` |
| CBA_fnc_hashHasKey | Native | hashes/fnc_hashHasKey-sqf.html | `in` |
| CBA_fnc_hashRem | Native | hashes/fnc_hashRem-sqf.html | `deleteAt` |
| CBA_fnc_hashKeys | Native | hashes/fnc_hashKeys-sqf.html | `keys` |
| CBA_fnc_hashValues | Native | hashes/fnc_hashValues-sqf.html | `values` |
| CBA_fnc_hashSize | Native | hashes/fnc_hashSize-sqf.html | `count` |
| CBA_fnc_hashEachPair | Native | hashes/fnc_hashEachPair-sqf.html | `forEach` over a hashmap (`_x`, `_y`) |
| CBA_fnc_hashFilter | Native | hashes/fnc_hashFilter-sqf.html | `select` / `forEach` over a hashmap |
| CBA_fnc_isHash | Native | hashes/fnc_isHash-sqf.html | `_x isEqualType createHashMap` |
| CBA_fnc_serializeNamespace | Avoid | hashes/fnc_serializeNamespace-sqf.html | CBA hash based |
| CBA_fnc_deserializeNamespace | Avoid | hashes/fnc_deserializeNamespace-sqf.html | CBA hash based |
| CBA_fnc_encodeJSON | Use | hashes/fnc_encodeJSON-sqf.html | Serialises to JSON. Check for a native JSON command first |
| CBA_fnc_parseJSON | Use | hashes/fnc_parseJSON-sqf.html | Parses JSON. Check for a native JSON command first |
| CBA_fnc_parseYAML | Avoid | hashes/fnc_parseYAML-sqf.html | Not needed in a mission |
| CBA_fnc_createUUID | Use | common/fnc_createUUID-sqf.html | Version 4 UUID |
| CBA_fnc_compileFinal | Native | common/fnc_compileFinal-sqf.html | `CfgFunctions`, or `compileFinal` |
| CBA_fnc_compileFunction | Avoid | xeh/fnc_compileFunction-sqf.html | Addon function caching |
| CBA_fnc_compileEventHandlers | Avoid | xeh/fnc_compileEventHandlers-sqf.html | Internal |
| CBA_fnc_isRecompileEnabled | Avoid | xeh/fnc_isRecompileEnabled-sqf.html | Addon development |
| CBA_fnc_supportMonitor | Avoid | xeh/fnc_supportMonitor-sqf.html | Diagnostic |

## Arrays

| Function | Verdict | Path | Summary |
| --- | --- | --- | --- |
| CBA_fnc_filter | Native | arrays/fnc_filter-sqf.html | `apply` |
| CBA_fnc_select | Native | arrays/fnc_select-sqf.html | `select {}` |
| CBA_fnc_reject | Native | arrays/fnc_reject-sqf.html | `select {!(...)}` |
| CBA_fnc_inject | Native | arrays/fnc_inject-sqf.html | `forEach` with an accumulator |
| CBA_fnc_insert | Native | arrays/fnc_insert-sqf.html | `insert` |
| CBA_fnc_join | Native | arrays/fnc_join-sqf.html | `joinString` |
| CBA_fnc_findNil | Native | arrays/fnc_findNil-sqf.html | `findIf {isNil "_x"}` |
| CBA_fnc_findNull | Native | arrays/fnc_findNull-sqf.html | `findIf {isNull _x}` |
| CBA_fnc_findTypeName | Native | arrays/fnc_findTypeName-sqf.html | `findIf {_x isEqualType ...}` |
| CBA_fnc_findTypeOf | Native | arrays/fnc_findTypeOf-sqf.html | `findIf {typeOf _x == ...}` |
| CBA_fnc_findMax | Native | arrays/fnc_findMax-sqf.html | `selectMax`, then `find` for the index |
| CBA_fnc_findMin | Native | arrays/fnc_findMin-sqf.html | `selectMin`, then `find` for the index |
| CBA_fnc_getArrayDiff | Native | arrays/fnc_getArrayDiff-sqf.html | Array `-` and `arrayIntersect` |
| CBA_fnc_getArrayElements | Use | arrays/fnc_getArrayElements-sqf.html | Counts of each element |
| CBA_fnc_selectBest | Use | arrays/fnc_selectBest-sqf.html | Best element by a scoring function |
| CBA_fnc_selectRandomArray | Use | arrays/fnc_selectRandomArray-sqf.html | N random elements without repeats |
| CBA_fnc_shuffle | Use | arrays/fnc_shuffle-sqf.html | Random order |
| CBA_fnc_sortNestedArray | Native | arrays/fnc_sortNestedArray-sqf.html | `sort`, or `apply` to a sort key then `sort` |
| CBA_fnc_standardDeviation | Use | arrays/fnc_standardDeviation-sqf.html | Standard deviation |

## Strings

| Function | Verdict | Path | Summary |
| --- | --- | --- | --- |
| CBA_fnc_split | Native | strings/fnc_split-sqf.html | `splitString` |
| CBA_fnc_find | Native | strings/fnc_find-sqf.html | `find` |
| CBA_fnc_strLen | Native | strings/fnc_strLen-sqf.html | `count` |
| CBA_fnc_substr | Native | strings/fnc_substr-sqf.html | `select [start, length]` |
| CBA_fnc_substring | Native | strings/fnc_substring-sqf.html | `select [start, length]` |
| CBA_fnc_trim | Native | strings/fnc_trim-sqf.html | `trim` |
| CBA_fnc_leftTrim | Native | strings/fnc_leftTrim-sqf.html | `trim` with side option |
| CBA_fnc_rightTrim | Native | strings/fnc_rightTrim-sqf.html | `trim` with side option |
| CBA_fnc_replace | Native | strings/fnc_replace-sqf.html | `regexReplace`, or `splitString` and `joinString` |
| CBA_fnc_removeWhitespace | Native | strings/fnc_removeWhitespace-sqf.html | `regexReplace` |
| CBA_fnc_floatToString | Native | strings/fnc_floatToString-sqf.html | `toFixed` |
| CBA_fnc_capitalize | Use | strings/fnc_capitalize-sqf.html | First letter upper case |
| CBA_fnc_formatNumber | Use | strings/fnc_formatNumber-sqf.html | Integer width and decimal places |
| CBA_fnc_formatElapsedTime | Use | strings/fnc_formatElapsedTime-sqf.html | Seconds to a time string |
| CBA_fnc_sanitizeHTML | Use | strings/fnc_sanitizeHTML-sqf.html | Escapes `<`, `>` and `&` for structured text |
| CBA_fnc_escapeRegex | Use | common/fnc_escapeRegex-sqf.html | Escapes regex characters |
| CBA_fnc_decodeURL | Use | strings/fnc_decodeURL-sqf.html | URL decoding |
| CBA_fnc_prettyFormat | Use | strings/fnc_prettyFormat-sqf.html | Readable array dump for logs |

## Vectors and maths

| Function | Verdict | Path | Summary |
| --- | --- | --- | --- |
| CBA_fnc_vectAdd | Native | vectors/fnc_vectAdd-sqf.html | `vectorAdd` |
| CBA_fnc_vectSubtract | Native | vectors/fnc_vectSubtract-sqf.html | `vectorDiff` |
| CBA_fnc_vectCross | Native | vectors/fnc_vectCross-sqf.html | `vectorCrossProduct` |
| CBA_fnc_vectCross2D | Use | vectors/fnc_vectCross2D-sqf.html | 2D cross product |
| CBA_fnc_vectDot | Native | vectors/fnc_vectDot-sqf.html | `vectorDotProduct` |
| CBA_fnc_vectMagn | Native | vectors/fnc_vectMagn-sqf.html | `vectorMagnitude` |
| CBA_fnc_vectMagn2D | Native | vectors/fnc_vectMagn2D-sqf.html | `vectorMagnitude` on `[x, y, 0]` |
| CBA_fnc_scaleVect | Native | vectors/fnc_scaleVect-sqf.html | `vectorMultiply` |
| CBA_fnc_scaleVectTo | Native | vectors/fnc_scaleVectTo-sqf.html | `vectorNormalized` then `vectorMultiply` |
| CBA_fnc_vectDir | Native | vectors/fnc_vectDir-sqf.html | `getDir`, `atan2` |
| CBA_fnc_vectElev | Use | vectors/fnc_vectElev-sqf.html | Elevation angle of a vector |
| CBA_fnc_vectRotate2D | Use | vectors/fnc_vectRotate2D-sqf.html | Rotates a 2D vector around a centre |
| CBA_fnc_vectRotate3D | Use | vectors/fnc_vectRotate3D-sqf.html | Rotates a vector around an axis |
| CBA_fnc_vect2Polar | Use | vectors/fnc_vect2polar-sqf.html | Vector to polar |
| CBA_fnc_polar2vect | Use | vectors/fnc_polar2vect-sqf.html | Polar to vector |
| CBA_fnc_vectMap3D | Native | vectors/fnc_vectMap3D-sqf.html | `matrixMultiply` |
| CBA_fnc_matrixProduct3D | Native | vectors/fnc_matrixProduct3D-sqf.html | `matrixMultiply` |
| CBA_fnc_matrixTranspose | Native | vectors/fnc_matrixTranspose-sqf.html | `matrixTranspose` |
| CBA_fnc_randomVector3D | Use | vectors/fnc_randomVector3D-sqf.html | Random unit vector |
| CBA_fnc_simplifyAngle | Use | vectors/fnc_simplifyAngle-sqf.html | Angle to 0 to 360 |
| CBA_fnc_simplifyAngle180 | Use | vectors/fnc_simplifyAngle180-sqf.html | Angle to -180 to 180 |
| CBA_fnc_weekDay | Use | common/fnc_weekDay-sqf.html | Day of the week for a date |

## Positions, map and objects

| Function | Verdict | Path | Summary |
| --- | --- | --- | --- |
| CBA_fnc_getPos | Native | common/fnc_getPos-sqf.html | `getPos`, `getPosATL`, `getMarkerPos`, `getPosASL` |
| CBA_fnc_setPos | Native | common/fnc_setPos-sqf.html | `setPos`, `setPosATL`, `setPosASL` |
| CBA_fnc_getDistance | Native | common/fnc_getDistance-sqf.html | `distance`, `distance2D` |
| CBA_fnc_setHeight | Native | common/fnc_setHeight-sqf.html | `setPosATL` |
| CBA_fnc_realHeight | Use | common/fnc_realHeight-sqf.html | Real height, for roofs |
| CBA_fnc_randPos | Use | common/fnc_randPos-sqf.html | Random position around a centre |
| CBA_fnc_randPosArea | Use | common/fnc_randPosArea-sqf.html | Uniform random position in an area |
| CBA_fnc_getArea | Use | common/fnc_getArea-sqf.html | Area array from a marker, trigger or location |
| CBA_fnc_getNearest | Native | common/fnc_getNearest-sqf.html | `nearestObject`, `nearEntities`, `sort` by distance |
| CBA_fnc_getNearestBuilding | Use | common/fnc_getNearestBuilding-sqf.html | Nearest building and its position count |
| CBA_fnc_buildingPositions | Use | ai/fnc_buildingPositions-sqf.html | Building positions including custom ones |
| CBA_fnc_findEntity | Native | common/fnc_findEntity-sqf.html | `nearEntities` |
| CBA_fnc_nearPlayer | Use | common/fnc_nearPlayer-sqf.html | Whether players are within a distance |
| CBA_fnc_getTerrainProfile | Use | common/fnc_getTerrainProfile-sqf.html | Terrain profile between two positions |
| CBA_fnc_isTerrainObject | Use | common/fnc_isTerrainObject-sqf.html | Whether an object is part of the terrain |
| CBA_fnc_mapGridToPos | Use | common/fnc_mapGridToPos-sqf.html | Grid reference to position |
| CBA_fnc_mapRelPos | Use | common/fnc_mapRelPos-sqf.html | Relative map position |
| CBA_fnc_mapDirTo | Use | common/fnc_mapDirTo-sqf.html | Direction between grid references |
| CBA_fnc_northingReversed | Use | common/fnc_northingReversed-sqf.html | Map northing check |
| CBA_fnc_getPosFromString | Avoid | modules/fnc_getPosFromString-sqf.html | Module helper |
| CBA_fnc_createMarker | Native | common/fnc_createMarker-sqf.html | `createMarker`, `createMarkerLocal` and setters |
| CBA_fnc_createTrigger | Native | common/fnc_createTrigger-sqf.html | `createTrigger` |
| CBA_fnc_deleteEntity | Native | common/fnc_deleteEntity-sqf.html | `deleteVehicle`, `deleteGroup`, `deleteMarker` |
| CBA_fnc_getVolume | Use | common/fnc_getVolume-sqf.html | Bounding box volume |
| CBA_fnc_objectRandom | Avoid | common/fnc_objectRandom-sqf.html | Velocity based pseudo random |
| CBA_fnc_getObjectConfig | Use | common/fnc_getObjectConfig-sqf.html | Config of an object or class name |
| CBA_fnc_getItemConfig | Use | common/fnc_getItemConfig-sqf.html | Config of an item |
| CBA_fnc_getConfigEntry | Native | common/fnc_getConfigEntry-sqf.html | `getText`, `getNumber`, `getArray`, `configFile >>` |
| CBA_fnc_inheritsFrom | Native | common/fnc_inheritsFrom-sqf.html | `inheritsFrom`, `isKindOf` |
| CBA_fnc_colorRGBtoDecimal | Use | common/fnc_colorRGBtoDecimal-sqf.html | Colour conversion. The other colour helpers are the same family |
| CBA_fnc_colorRGBAtoDecimal | Use | common/fnc_colorRGBAtoDecimal-sqf.html | Colour conversion |
| CBA_fnc_colorHEXtoDecimal | Use | common/fnc_colorHEXtoDecimal-sqf.html | Colour conversion |
| CBA_fnc_colorHEXAtoDecimal | Use | common/fnc_colorHEXAtoDecimal-sqf.html | Colour conversion |
| CBA_fnc_colorAHEXtoDecimal | Use | common/fnc_colorAHEXtoDecimal-sqf.html | Colour conversion |
| CBA_fnc_colorARGBtoDecimal | Use | common/fnc_colorARGBtoDecimal-sqf.html | Colour conversion |
| CBA_fnc_cssColorToDecimal | Use | common/fnc_cssColorToDecimal-sqf.html | Colour conversion |
| CBA_fnc_cssColorToHEX | Use | common/fnc_cssColorToHEX-sqf.html | Colour conversion |
| CBA_fnc_cssColorToTexture | Use | common/fnc_cssColorToTexture-sqf.html | Colour conversion |

## Units, groups and players

| Function | Verdict | Path | Summary |
| --- | --- | --- | --- |
| CBA_fnc_players | Use | common/fnc_players-sqf.html | Human players without headless clients. `allPlayers` includes them |
| CBA_fnc_currentUnit | Use | common/fnc_currentUnit-sqf.html | Controlled unit, including remote control |
| CBA_fnc_switchPlayer | Use | common/fnc_switchPlayer-sqf.html | Switches player to another unit |
| CBA_fnc_getAlive | Native | common/fnc_getAlive-sqf.html | `select {alive _x}` |
| CBA_fnc_isAlive | Native | common/fnc_isAlive-sqf.html | `alive`, `units _group findIf {alive _x}` |
| CBA_fnc_getGroup | Native | common/fnc_getGroup-sqf.html | `group` |
| CBA_fnc_getSharedGroup | Use | common/fnc_getSharedGroup-sqf.html | Existing or new group on a side |
| CBA_fnc_getGroupIndex | Use | common/fnc_getGroupIndex-sqf.html | Unit's group index |
| CBA_fnc_setCallsign | Native | common/fnc_setCallsign-sqf.html | `setGroupIdGlobal` |
| CBA_fnc_isPerson | Native | common/fnc_isPerson-sqf.html | `isKindOf "CAManBase"` |
| CBA_fnc_vehicleRole | Use | common/fnc_vehicleRole-sqf.html | Unit's role in its vehicle |
| CBA_fnc_turretPath | Use | common/fnc_turretPath-sqf.html | Unit's turret path |
| CBA_fnc_turretPathWeapon | Use | common/fnc_turretPathWeapon-sqf.html | Turret path of a weapon |
| CBA_fnc_getTurret | Use | common/fnc_getTurret-sqf.html | Config of a turret path |
| CBA_fnc_isTurnedOut | Use | common/fnc_isTurnedOut-sqf.html | Turned out check |
| CBA_fnc_isUnitGetOutAnim | Use | common/fnc_isUnitGetOutAnim-sqf.html | Get-out animation check |
| CBA_fnc_getUnitAnim | Use | common/fnc_getUnitAnim-sqf.html | Stance and speed |
| CBA_fnc_getUnitDeathAnim | Use | common/fnc_getUnitDeathAnim-sqf.html | Death animation |
| CBA_fnc_getAnimType | Use | common/fnc_getAnimType-sqf.html | Animation type of held weapon |
| CBA_fnc_headDir | Use | common/fnc_headDir-sqf.html | Head direction |
| CBA_fnc_modelHeadDir | Use | common/fnc_modelHeadDir-sqf.html | Head direction for any unit |
| CBA_fnc_viewDir | Use | common/fnc_viewDir-sqf.html | Head or weapon direction |
| CBA_fnc_turretDir | Use | common/fnc_turretDir-sqf.html | Turret direction |
| CBA_fnc_getFirer | Use | common/fnc_getFirer-sqf.html | Exact unit that fired |
| CBA_fnc_getActiveFeatureCamera | Use | common/fnc_getActiveFeatureCamera-sqf.html | Active feature camera (Zeus, Arsenal, spectator) |
| CBA_fnc_registerFeatureCamera | Use | common/fnc_registerFeatureCamera-sqf.html | Registers a feature camera, such as the build camera |
| CBA_fnc_randomizeFacewear | Use | common/fnc_randomizeFacewear-sqf.html | Weighted random facewear |
| CBA_fnc_getArg | Avoid | common/fnc_getArg-sqf.html | Use `params` |

## Inventory and loadouts

| Function | Verdict | Path | Summary |
| --- | --- | --- | --- |
| CBA_fnc_getLoadout | Use | loadout/fnc_getLoadout-sqf.html | Extended loadout, includes mod data. `getUnitLoadout` when not needed |
| CBA_fnc_setLoadout | Use | loadout/fnc_setLoadout-sqf.html | Extended loadout. `setUnitLoadout` when not needed |
| CBA_fnc_addItem | Use | common/fnc_addItem-sqf.html | Adds an item with capacity checks |
| CBA_fnc_removeItem | Use | common/fnc_removeItem-sqf.html | Removes an item |
| CBA_fnc_canAddItem | Native | common/fnc_canAddItem-sqf.html | `canAdd`, `canAddItemToUniform` and similar |
| CBA_fnc_addMagazine | Use | common/fnc_addMagazine-sqf.html | Adds a magazine with checks |
| CBA_fnc_removeMagazine | Use | common/fnc_removeMagazine-sqf.html | Removes a magazine |
| CBA_fnc_addWeapon | Use | common/fnc_addWeapon-sqf.html | Adds a weapon with checks |
| CBA_fnc_addWeaponWithoutItems | Use | common/fnc_addWeaponWithoutItems-sqf.html | Adds a weapon without loading a magazine |
| CBA_fnc_removeWeapon | Use | common/fnc_removeWeapon-sqf.html | Removes a weapon, including binoculars |
| CBA_fnc_addItemCargo | Native | common/fnc_addItemCargo-sqf.html | `addItemCargoGlobal` |
| CBA_fnc_addMagazineCargo | Native | common/fnc_addMagazineCargo-sqf.html | `addMagazineCargoGlobal` |
| CBA_fnc_addWeaponCargo | Native | common/fnc_addWeaponCargo-sqf.html | `addWeaponCargoGlobal` |
| CBA_fnc_addBackpackCargo | Native | common/fnc_addBackpackCargo-sqf.html | `addBackpackCargoGlobal` |
| CBA_fnc_removeItemCargo | Use | common/fnc_removeItemCargo-sqf.html | Removes specific items from cargo, which the engine cannot do directly |
| CBA_fnc_removeMagazineCargo | Use | common/fnc_removeMagazineCargo-sqf.html | Removes specific magazines from cargo |
| CBA_fnc_removeWeaponCargo | Use | common/fnc_removeWeaponCargo-sqf.html | Removes specific weapons from cargo |
| CBA_fnc_removeBackpackCargo | Use | common/fnc_removeBackpackCargo-sqf.html | Removes specific backpacks from cargo |
| CBA_fnc_dropItem | Use | common/fnc_dropItem-sqf.html | Drops an item |
| CBA_fnc_dropMagazine | Use | common/fnc_dropMagazine-sqf.html | Drops a magazine |
| CBA_fnc_dropWeapon | Use | common/fnc_dropWeapon-sqf.html | Drops a weapon |
| CBA_fnc_uniqueUnitItems | Use | common/fnc_uniqueUnitItems-sqf.html | Unique items in a unit's inventory |
| CBA_fnc_compatibleMagazines | Native | common/fnc_compatibleMagazines-sqf.html | `compatibleMagazines` |
| CBA_fnc_compatibleItems | Native | jr/fnc_compatibleItems-sqf.html | `compatibleItems` |
| CBA_fnc_getMuzzles | Use | common/fnc_getMuzzles-sqf.html | Muzzles of a weapon |
| CBA_fnc_getWeaponModes | Use | common/fnc_getWeaponModes-sqf.html | Fire modes of a weapon |
| CBA_fnc_selectWeapon | Use | common/fnc_selectWeapon-sqf.html | Selects a weapon and mode |
| CBA_fnc_canUseWeapon | Use | common/fnc_canUseWeapon-sqf.html | Whether a unit can use a weapon now |
| CBA_fnc_weaponComponents | Use | common/fnc_weaponComponents-sqf.html | Base weapon and attachments of a preset weapon |
| CBA_fnc_getNonPresetClass | Use | common/fnc_getNonPresetClass-sqf.html | Ancestor class without preset contents |
| CBA_fnc_currentMagazineIndex | Use | common/fnc_currentMagazineIndex-sqf.html | Loaded magazine ID |
| CBA_fnc_getMagazineIndex | Use | common/fnc_getMagazineIndex-sqf.html | Magazine IDs of a type |
| CBA_fnc_binocularMagazine | Use | common/fnc_binocularMagazine-sqf.html | Rangefinder magazine |
| CBA_fnc_addBinocularMagazine | Use | common/fnc_addBinocularMagazine-sqf.html | Adds a rangefinder magazine |
| CBA_fnc_removeBinocularMagazine | Use | common/fnc_removeBinocularMagazine-sqf.html | Removes a rangefinder magazine |
| CBA_fnc_firedDisposable | Avoid | disposable/fnc_firedDisposable-sqf.html | Internal to CBA disposables |
| CBA_fnc_switchableAttachments | Use | accessory/fnc_switchableAttachments-sqf.html | Attachments an item can switch to |
| CBA_fnc_addAttachmentCondition | Use | accessory/fnc_addAttachmentCondition-sqf.html | Condition for switching to an attachment |
| CBA_accessory_fnc_switchAttachment | Use | accessory/fnc_switchAttachment-sqf.html | Switches an attachment |
| CBA_optics_fnc_setOpticMagnification | Use | optics/fnc_setOpticMagnification-sqf.html | Sets optic magnification |
| CBA_optics_fnc_setOpticMagnificationHelper | Avoid | optics/fnc_setOpticMagnificationHelper-sqf.html | Config helper |
| CBA_optics_fnc_setOpticMagnificationHelperZeroing | Avoid | optics/fnc_setOpticMagnificationHelperZeroing-sqf.html | Config helper |

## AI

| Function | Verdict | Path | Summary |
| --- | --- | --- | --- |
| CBA_fnc_taskPatrol | Use | ai/fnc_taskPatrol-sqf.html | Random patrol in a radius |
| CBA_fnc_taskDefend | Use | ai/fnc_taskDefend-sqf.html | Defend a position, garrisoning buildings |
| CBA_fnc_taskAttack | Use | ai/fnc_taskAttack-sqf.html | Attack a position |
| CBA_fnc_taskSearchArea | Use | ai/fnc_taskSearchArea-sqf.html | Search an area indefinitely |
| CBA_fnc_searchNearby | Use | ai/fnc_searchNearby-sqf.html | Search a nearby building |
| CBA_fnc_addWaypoint | Use | ai/fnc_addWaypoint-sqf.html | Adds a waypoint with options |
| CBA_fnc_clearWaypoints | Use | ai/fnc_clearWaypoints-sqf.html | Clears waypoints correctly |
| CBA_fnc_moduleAttack | Avoid | modules/fnc_moduleAttack-sqf.html | Eden module wrapper |
| CBA_fnc_moduleDefend | Avoid | modules/fnc_moduleDefend-sqf.html | Eden module wrapper |
| CBA_fnc_modulePatrol | Avoid | modules/fnc_modulePatrol-sqf.html | Eden module wrapper |

## Network

| Function | Verdict | Path | Summary |
| --- | --- | --- | --- |
| CBA_fnc_globalExecute | Avoid | network/fnc_globalExecute-sqf.html | Superseded by CBA events |
| CBA_fnc_publicVariable | Native | network/fnc_publicVariable-sqf.html | `publicVariable` when the value changed |
| CBA_fnc_setVarNet | Native | network/fnc_setVarNet-sqf.html | `setVariable [name, value, true]` |
| CBA_fnc_globalSay | Avoid | network/fnc_globalSay-sqf.html | Raise a CBA event and play the sound in its handler |
| CBA_fnc_globalSay3d | Avoid | network/fnc_globalSay3d-sqf.html | Same as above |

## Music

| Function | Verdict | Path | Summary |
| --- | --- | --- | --- |
| CBA_fnc_playMusic | Use | music/fnc_playMusic-sqf.html | Plays music |
| CBA_fnc_stopMusic | Use | music/fnc_stopMusic-sqf.html | Stops music |
| CBA_fnc_isMusicPlaying | Use | music/fnc_isMusicPlaying-sqf.html | Whether music is playing |
| CBA_fnc_getMusicPlaying | Use | music/fnc_getMusicPlaying-sqf.html | Current music time |
| CBA_fnc_findMusic | Use | music/fnc_findMusic-sqf.html | Songs by type and tags |
| CBA_fnc_getMusicData | Use | music/fnc_getMusicData-sqf.html | Data of a music class |
| CBA_fnc_getMusicPath | Use | music/fnc_getMusicPath-sqf.html | Config path of a music class |
| CBA_fnc_compileMusic | Avoid | music/fnc_compileMusic-sqf.html | Internal |

## Diagnostics

| Function | Verdict | Path | Summary |
| --- | --- | --- | --- |
| CBA_fnc_debug | Avoid | diagnostic/fnc_debug-sqf.html | Use `KPLIB_fnc_log` |
| CBA_fnc_test | Avoid | diagnostic/fnc_test-sqf.html | Addon unit tests |
| CBA_fnc_addUnitTrackProjectiles | Use | diagnostic/fnc_addUnitTrackProjectiles-sqf.html | Development only |
| CBA_fnc_removeUnitTrackProjectiles | Use | diagnostic/fnc_removeUnitTrackProjectiles-sqf.html | Development only |
| CBA_diagnostic_fnc_initTargetDebugConsole | Use | diagnostic/fnc_initTargetDebugConsole-sqf.html | Development only |
