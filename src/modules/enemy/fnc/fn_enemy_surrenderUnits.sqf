/*
    File: fn_enemy_surrenderUnits.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gives the soldiers around a position the chance to surrender. Each one that does is told
        so on the machine it is local to.

    Parameter(s):
        _position - Centre of the area [ARRAY, defaults to [0, 0, 0]]
        _radius - Radius of the area [NUMBER, defaults to 0]
        _enemyOnly - Only look at units of the enemy side [BOOL, defaults to false]

    Returns:
        Nothing
*/

params [
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_radius", 0, [0]],
    ["_enemyOnly", false, [false]]
];

private _soldiers = _position nearEntities ["Man", _radius];

if (_enemyOnly) then {
    _soldiers = _soldiers select {side (group _x) isEqualTo KPLIB_side_enemy};
};

{
    if ((random 100) <= KPLIB_surrender_chance) then {
        ["KPLIB_enemy_event_surrenderRequested", [_x], _x] call CBA_fnc_targetEvent;
    };
} forEach _soldiers;
