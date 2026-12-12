/*
    File: fn_enemy_despawnBattlegroup.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Despawn code of the battlegroup profiles. Stores who is left of a battlegroup and deletes its units and vehicles.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]
        _group - First living group of the battlegroup [GROUP, defaults to grpNull]

    Returns:
        Somebody is left of the battlegroup [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]],
    ["_group", grpNull, [grpNull]]
];

private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;
private _groups = [_profile, "groups", []] call KPLIB_fnc_profile_get;
private _squads = [];
private _vehicles = [];

{
    private _survivors = (units _x) select {alive _x};
    private _onFoot = _survivors select {isNull (objectParent _x)};

    if (_onFoot isNotEqualTo []) then {
        _squads pushBack (_onFoot apply {typeOf _x});
    };

    {
        _vehicles pushBackUnique (objectParent _x);
    } forEach (_survivors - _onFoot);
} forEach _groups;

private _classes = (_vehicles select {alive _x && {canMove _x} && {!(_x getVariable ["KPLIB_captured", false])}}) apply {typeOf _x};

{
    deleteVehicleCrew _x;
    [_x] call KPLIB_fnc_enemy_cleanVehicle;
} forEach _vehicles;

{
    {
        deleteVehicle _x;
    } forEach (units _x);
} forEach _groups;

_data set ["squads", _squads];
_data set ["vehicles", _classes];

[
    _profile,
    [_data getOrDefault ["destination", [0, 0, 0]]],
    [BATTLEGROUP_SPEED_VEHICLE, BATTLEGROUP_SPEED_INFANTRY] select (_classes isEqualTo [])
] call KPLIB_fnc_profile_setRoute;

_squads isNotEqualTo [] || {_classes isNotEqualTo []}
