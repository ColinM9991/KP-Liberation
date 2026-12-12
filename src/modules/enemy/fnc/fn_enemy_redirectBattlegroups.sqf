/*
    File: fn_enemy_redirectBattlegroups.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sends every battlegroup to the player FOB or sector that is nearest to it now. Called when the
        front line has moved.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

{
    [_x] call KPLIB_fnc_enemy_directBattlegroup;
} forEach (allGroups select {_x getVariable ["KPLIB_isBattleGroup", false]});

{
    private _objective = [[_x, "position", [0, 0, 0]] call KPLIB_fnc_profile_get] call KPLIB_fnc_enemy_getNearestObjective;

    if (_objective isNotEqualTo []) then {
        ([_x, "data", createHashMap] call KPLIB_fnc_profile_get) set ["destination", _objective];
        [_x, [_objective]] call KPLIB_fnc_profile_setRoute;
    };
} forEach ([BATTLEGROUP_PROFILE_TYPE] call KPLIB_fnc_profile_getProfiles);
