/*
    File: fn_civilian_despawnCell.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Despawn code of the guerilla cell profiles. Stores how many fighters are left and deletes them.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]
        _group - Group of the cell [GROUP, defaults to grpNull]

    Returns:
        Somebody is left of the cell [BOOL]
*/

params [
    ["_profile", locationNull, [locationNull]],
    ["_group", grpNull, [grpNull]]
];

private _count = {alive _x} count (units _group);

([_profile, "data", createHashMap] call KPLIB_fnc_profile_get) set ["count", _count];

{
    deleteVehicle _x;
} forEach (units _group);

_count > 0
