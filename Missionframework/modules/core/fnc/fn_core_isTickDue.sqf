/*
    File: fn_core_isTickDue.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Tells whether an interval has passed since it last answered true for the given key, and
        restarts the interval when it has. Lets a state machine list code release its list only
        once per interval.

    Parameter(s):
        _state - Hashmap that keeps the next due time [HASHMAP, defaults to an empty hashmap]
        _key - Key of the due time in the hashmap [STRING, defaults to ""]
        _interval - Seconds between two true answers [NUMBER, defaults to 1]

    Returns:
        Interval has passed [BOOL]
*/

params [
    ["_state", createHashMap, [createHashMap]],
    ["_key", "", [""]],
    ["_interval", 1, [0]]
];

if (CBA_missionTime < (_state getOrDefault [_key, 0])) exitWith {false};

_state set [_key, CBA_missionTime + _interval];

true
