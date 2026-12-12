/*
    File: fn_enemy_despawnConvoy.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Despawn code of the convoy profiles. Stores who is left of a convoy and takes it out of the world unless it was beaten.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]
        _group - First living group of the convoy [GROUP, defaults to grpNull]

    Returns:
        The convoy is still on its way [BOOL]
*/

params [
    ["_profile", locationNull, [locationNull]],
    ["_group", grpNull, [grpNull]]
];

private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;

if (_data getOrDefault ["isAbandoned", false]) exitWith {false};

private _vehicles = (_data getOrDefault ["objects", []]) select {!isNull _x};
private _troops = [];

{
    _troops append (((units _x) select {alive _x && {isNull (objectParent _x) || {(assignedVehicleRole _x param [0, ""]) isEqualTo "cargo"}}}) apply {typeOf _x});
} forEach ([_profile, "groups", []] call KPLIB_fnc_profile_get);

_data set ["vehicles", (_vehicles select {alive _x && {!(_x getVariable ["KPLIB_captured", false])}}) apply {typeOf _x}];
_data set ["troops", _troops];

{
    {
        deleteVehicle _x;
    } forEach (attachedObjects _x);

    deleteVehicleCrew _x;
    [_x] call KPLIB_fnc_enemy_cleanVehicle;
} forEach _vehicles;

{
    {
        deleteVehicle _x;
    } forEach (units _x);
} forEach ([_profile, "groups", []] call KPLIB_fnc_profile_get);

(_data get "vehicles") isNotEqualTo []
