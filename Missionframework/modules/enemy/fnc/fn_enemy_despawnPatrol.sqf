/*
    File: fn_enemy_despawnPatrol.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Despawn code of the patrol profiles. Stores who is left of a patrol in the data of its profile and
        deletes the units. A crew that lost its vehicle goes on as infantry. Vehicles the players captured stay.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]
        _group - Group of the patrol [GROUP, defaults to grpNull]

    Returns:
        Somebody is left of the patrol [BOOL]
*/

#include "..\defines.hpp"


params [
    ["_profile", locationNull, [locationNull]],
    ["_group", grpNull, [grpNull]]
];

private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;
private _survivors = (units _group) select {alive _x};
private _vehicle = objectParent (leader _group);

if (isNull _vehicle || {!alive _vehicle}) then {
    _data deleteAt "vehicle";
    _data set ["units", _survivors apply {typeOf _x}];
    [_profile, [_profile, "route", []] call KPLIB_fnc_profile_get, PATROL_SPEED_INFANTRY] call KPLIB_fnc_profile_setRoute;
} else {
    _data set ["vehicleDamage", damage _vehicle];
};

{
    if (!isNull (objectParent _x)) then {
        [objectParent _x] call KPLIB_fnc_enemy_cleanVehicle;
    };

    deleteVehicle _x;
} forEach (units _group);

_survivors isNotEqualTo []
