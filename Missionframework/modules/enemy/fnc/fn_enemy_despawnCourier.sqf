/*
    File: fn_enemy_despawnCourier.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Despawn code of the courier profiles. Takes the car and its crew out of the world unless the courier was killed.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]
        _group - Group of the courier [GROUP, defaults to grpNull]

    Returns:
        The courier is still on its way [BOOL]
*/

params [
    ["_profile", locationNull, [locationNull]],
    ["_group", grpNull, [grpNull]]
];

private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;

if (_data getOrDefault ["isAbandoned", false]) exitWith {false};

private _vehicle = _data getOrDefault ["vehicle", objNull];
private _isAlive = alive (_data getOrDefault ["officer", objNull]);

deleteVehicleCrew _vehicle;
[_vehicle] call KPLIB_fnc_enemy_cleanVehicle;

{
    deleteVehicle _x;
} forEach (units _group);

_isAlive
