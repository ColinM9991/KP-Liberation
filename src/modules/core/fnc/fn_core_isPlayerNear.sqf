/*
    File: fn_core_isPlayerNear.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-17
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks whether a living player is within the given horizontal distance.

    Parameter(s):
        _pos - Search centre [ARRAY or OBJECT, defaults to [0, 0, 0]]
        _radius - Search radius [NUMBER, defaults to 100]

    Returns:
        True when at least one player is nearby [BOOL]
*/

params [
    ["_pos", [0, 0, 0], [[], objNull], [2, 3]],
    ["_radius", 100, [0]]
];

if (_pos isEqualType objNull && {isNull _pos}) exitWith {false};

(([] call KPLIB_fnc_core_getAlivePlayers) findIf {_x distance2D _pos < _radius}) isNotEqualTo -1
