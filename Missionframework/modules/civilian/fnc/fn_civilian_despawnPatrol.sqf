/*
    File: fn_civilian_despawnPatrol.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Despawn code of the civilian traffic profiles. Stores who is left in the data of the profile and
        deletes the units and their car, unless a player sits in the car.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]
        _group - Group of the traffic [GROUP, defaults to grpNull]

    Returns:
        Somebody is left of the traffic [BOOL]
*/

params [
    ["_profile", locationNull, [locationNull]],
    ["_group", grpNull, [grpNull]]
];

private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;
private _survivors = (units _group) select {alive _x};
private _vehicle = assignedVehicle (leader _group);

_data set ["units", _survivors apply {typeOf _x}];

if (!isNull _vehicle) then {
    _data set ["vehicleDamage", damage _vehicle];

    if (((crew _vehicle) findIf {alive _x && {(side (group _x)) isEqualTo KPLIB_side_player}}) isEqualTo -1) then {
        deleteVehicle _vehicle;
    };
};

{
    deleteVehicle _x;
} forEach (units _group);

_survivors isNotEqualTo []
