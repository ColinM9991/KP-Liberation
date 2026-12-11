/*
    File: fn_enemy_surrenderUnits.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Lets the soldiers around a position decide if they surrender to the players.

    Parameter(s):
        _position - Center of the area [ARRAY, defaults to [0, 0, 0]]
        _radius - Radius of the area in meters [NUMBER, defaults to 0]
        _enemyOnly - True to only ask soldiers of the enemy side [BOOL, defaults to false]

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
    _soldiers = _soldiers select {side group _x isEqualTo KPLIB_side_enemy};
};

{
    [_x] spawn prisonner_ai;
} forEach _soldiers;
