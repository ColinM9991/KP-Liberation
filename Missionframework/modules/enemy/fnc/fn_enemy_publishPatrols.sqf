/*
    File: fn_enemy_publishPatrols.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shares the rough positions of the enemy patrols that are not spawned with the clients, for the sighting markers.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


private _positions = [];

{
    private _profile = _x getVariable ["profile", locationNull];

    if ([_profile] call KPLIB_fnc_profile_exists && {isNull ([_profile, "group", grpNull] call KPLIB_fnc_profile_get)}) then {
        ([_profile, "position", [0, 0, 0]] call KPLIB_fnc_profile_get) params ["_posX", "_posY"];

        _positions pushBack [round _posX, round _posY, 0];
    };
} forEach GVAR(patrols);

if (_positions isNotEqualTo PGVAR(virtualPatrols, [])) then {
    PSVAR(virtualPatrols, _positions);
};
