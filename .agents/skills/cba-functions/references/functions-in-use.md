# CBA functions in this mission

Checked on 2026-12-12 against the CBA documentation, and against the CBA source where the pitfalls say more than the documentation. `[x]` marks an optional argument. All of this code runs unscheduled.

## Events

| Function | Arguments | Returns |
| --- | --- | --- |
| `CBA_fnc_addEventHandler` | name, code | Handler ID |
| `CBA_fnc_addEventHandlerArgs` | name, code, [arguments] | Handler ID |
| `CBA_fnc_removeEventHandler` | name, handler ID | Nothing |
| `CBA_fnc_localEvent` | name, [parameters] | Result of the last handler |
| `CBA_fnc_serverEvent` | name, [parameters] | Nothing |
| `CBA_fnc_globalEvent` | name, [parameters] | Nothing |
| `CBA_fnc_targetEvent` | name, parameters, object, group or array of them | Nothing |
| `CBA_fnc_addPlayerEventHandler` | type, code, [run now] | Handler ID, -1 without an interface |
| `CBA_fnc_addClassEventHandler` | class, event, code, [include children, true], [excluded classes], [apply `init` to existing objects, false] | Bool |

```sqf
["KPLIB_example_event_flagMoved", {
    params [["_flag", objNull, [objNull]], ["_position", [], [[]]]];

    _flag setPosATL _position;
}] call CBA_fnc_addEventHandler;

["KPLIB_example_event_flagMoved", [_flag, _position], _flag] call CBA_fnc_targetEvent;
```

- The handler gets the parameters in `_this`. Always send an array, so that `params` works the same with one value or several.
- A handler added with `addEventHandlerArgs` also has `_thisArgs`, `_thisType` and `_thisId`. A handler that runs once removes itself with `[_thisType, _thisId] call CBA_fnc_removeEventHandler`.
- `globalEvent` runs on the sender straight away and on the others after the network delay. Players who join later do not get it.
- `serverEvent` on the server, and `targetEvent` for a local target, run immediately, before the next statement.
- `targetEvent` needs an object, a group or an array of them. It does nothing for an empty array. A client sends it through the server.
- A machine only reacts if the handler was added there. Register handlers in `preInit`.
- `addClassEventHandler` gives the handler the parameters of the engine event.
- Player event types: `unit`, `weapon`, `turretweapon`, `muzzle`, `weaponMode`, `loadout`, `vehicle`, `turret`, `turretOpticsMode`, `visionMode`, `cameraView`, `featureCamera`, `visibleMap`, `group`, `leader`. Parameters start with the unit, then the new value and for most types the old one.

## Timing

| Function | Arguments | Returns |
| --- | --- | --- |
| `CBA_fnc_addPerFrameHandler` | code, [delay in seconds, 0], [arguments] | Handle |
| `CBA_fnc_removePerFrameHandler` | handle | Bool |
| `CBA_fnc_waitAndExecute` | code, [arguments], [delay in seconds, 0] | Nothing |
| `CBA_fnc_waitUntilAndExecute` | condition, code, [arguments], [timeout, -1], [timeout code] | Nothing |
| `CBA_fnc_execNextFrame` | code, [arguments] | Nothing |
| `CBA_fnc_execAfterNFrames` | code, [arguments], [frames, 0] | Nothing |
| `CBA_fnc_directCall` | code, [arguments] | Result of the code |

```sqf
[{
    params ["_args", "_handle"];
    _args params ["_vehicle", "_marker"];

    if (!alive _vehicle) exitWith {
        [_handle] call CBA_fnc_removePerFrameHandler;
    };

    _marker setMarkerPosLocal getPosATL _vehicle;
}, 1, [_vehicle, _marker]] call CBA_fnc_addPerFrameHandler;
```

- A per-frame handler gets `[arguments, handle]`. The other functions pass the arguments directly as `_this`.
- The argument order differs: the delay comes second in `addPerFrameHandler` and third in `waitAndExecute`.
- The arguments of a per-frame handler are the same array on every run, so changes to it stay.
- Local variables of the calling code do not exist inside the code. Pass them as arguments.
- `waitAndExecute` follows mission time, so it stops while the game is paused and speeds up with time acceleration. The per-frame handler delay follows real time.
- `waitUntilAndExecute` checks its condition every frame. Keep the condition cheap, and add a timeout when it may never become true. The condition, the code and the timeout code all get the same arguments.
- A delayed call cannot be cancelled. Check at the start of the code that the object still exists and the state still applies.
- Give a per-frame handler the longest delay that works. Delay 0 is only for things that are drawn or moved each frame.
- `directCall` runs code unscheduled from scheduled code.

## State machines

| Function | Arguments | Returns |
| --- | --- | --- |
| `CBA_statemachine_fnc_create` | list, or code that returns the list, [skip null items, false] | State machine |
| `CBA_statemachine_fnc_addState` | machine, [while active], [on enter], [on leave], [name] | State name, empty on error |
| `CBA_statemachine_fnc_addTransition` | machine, from, to, condition, [on transition], [name] | Bool |
| `CBA_statemachine_fnc_addEventTransition` | machine, from, to, event names, [condition], [on transition], [name] | Bool |
| `CBA_statemachine_fnc_getCurrentState` | item, machine | State name |
| `CBA_statemachine_fnc_delete` | machine | Nothing |

```sqf
private _stateMachine = [{+GVAR(trucks)}] call CBA_statemachine_fnc_create;

[_stateMachine, {}, {}, {}, "driving"] call CBA_statemachine_fnc_addState;
[_stateMachine, {}, {
    ["KPLIB_example_event_arrived", [_this]] call CBA_fnc_serverEvent;
}, {}, "arrived"] call CBA_statemachine_fnc_addState;

[_stateMachine, "driving", "arrived", {
    _this getVariable ["hasArrived", false]
}, {}, "reachedDestination"] call CBA_statemachine_fnc_addTransition;
```

- Each machine handles one item per frame. With 60 items, each is checked every 60 frames.
- The first state added is the initial state.
- `_this` is the item, not an array. Items must support `setVariable`: objects, groups or namespaces from `CBA_fnc_createNamespace`, not strings or hashmaps.
- List code runs again after the last item, and every frame while the list is empty. Keep it cheap. Return a copy (`+_list`), because the owner can change the original during the pass.
- Transitions are tested in the order they were added, and the first true one is taken. The order of the calls is on leave, on transition, on enter.
- The code can also read `_stateMachine`, `_thisState`, `_thisOrigin`, `_thisTarget` and `_thisTransition`.
- Set skip null to `true` when the list holds objects or groups. Deleted ones otherwise cause errors.
- For work that does not need checking every pass, return an empty list until it is due, as `KPLIB_fnc_core_isTickDue` is used in the civilian module.

## Namespaces

| Function | Arguments | Returns |
| --- | --- | --- |
| `CBA_fnc_createNamespace` | [global, false] | Location, or an object when global |
| `CBA_fnc_deleteNamespace` | namespace | Nothing |

- A global namespace is created once, on the server, then sent with `publicVariable`. Its values reach other machines only through `setVariable [name, value, true]`.
- Use `createHashMap` for data on one machine. A local namespace is only for state machine items.
- Nothing removes a namespace during the mission. Delete it when its entity is gone.

## Settings and keys

| Function | Arguments | Returns |
| --- | --- | --- |
| `CBA_fnc_addSetting` | name, type, title or `[title, tooltip]`, category or `[category, subcategory]`, values, [scope, 0], [on change], [needs restart, false] | Bool |
| `CBA_settings_fnc_set` | name, [value], [priority], [source], [store] | Bool |
| `CBA_fnc_addKeybind` | category, ID, title or `[title, tooltip]`, key down code, key up code, [`[key, [shift, ctrl, alt]]`], [repeat while held], [hold delay] | Current keybind |

- Types and their values: `CHECKBOX` default; `LIST` `[values, titles, default index]`; `SLIDER` `[min, max, default, decimals]`; `EDITBOX` default; `COLOR` default colour; `TIME` `[min, max, default]`.
- Scope 1 makes the server's value apply to everyone. Scope 2 means it cannot be overwritten.
- Add mission settings in `KPLIB_fnc_core_initSettings`, and player actions with a key through `KPLIB_fnc_core_addPlayerAction`, instead of calling CBA directly.
- A setting has its final value only after `CBA_settingsInitialized`. Do not read one in `preInit`.
- `CBA_settings_fnc_set` is not in the CBA documentation index. It is used only to configure GRAD Civilians. Its source can be `client`, `mission` or `server`.

## Players, loadouts and text

| Function | Arguments | Returns |
| --- | --- | --- |
| `CBA_fnc_notify` | text, or `[text, size, colour]`, or several lines, [skippable] | Nothing |
| `CBA_fnc_formatNumber` | number, [integer width, 1], [decimals, 0], [thousands separator, false] | String |
| `CBA_fnc_addPlayerAction` | array as for `addAction` | Index, -1 on a dedicated server |
| `CBA_fnc_setLoadout` | unit, extended loadout, [refill magazines] | Nothing |
| `CBA_fnc_weaponComponents` | weapon class | `[base weapon, attachments...]` in lower case, empty if unknown |

- `notify` shows on the local machine only and queues messages. Reach another player through a targeted event.
- Remove an action added with `addPlayerAction` using `CBA_fnc_removePlayerAction`, never `removeAction`.
- `setLoadout` takes the format of `CBA_fnc_getLoadout`, which is not the format of `getUnitLoadout`.
- Compare the result of `weaponComponents` with lower case class names.
