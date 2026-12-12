/*
    File: fn_enemy_deleteGarrison.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Deletes the units of a garrison. Vehicles are only deleted when the players did not capture or seize them.

    Parameter(s):
        _units - Units and vehicles of the garrison [ARRAY, defaults to []]
        _keepPlayerSide - True to keep soldiers who joined the player side, like prisoners [BOOL, defaults to false]

    Returns:
        Nothing
*/

params [
    ["_units", [], [[]]],
    ["_keepPlayerSide", false, [false]]
];

{
    if (_x isKindOf "Man") then {
        if (!_keepPlayerSide || {side group _x isNotEqualTo KPLIB_side_player}) then {
            deleteVehicle _x;
        };
    } else {
        [_x] call KPLIB_fnc_enemy_cleanVehicle;
    };
} forEach (_units select {!isNull _x});
