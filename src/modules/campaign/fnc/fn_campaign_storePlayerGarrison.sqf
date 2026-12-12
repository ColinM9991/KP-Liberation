/*
    File: fn_campaign_storePlayerGarrison.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Puts the surviving units of a sector's player garrison back into reserve once the attack is over.

    Parameter(s):
        _sector - Sector namespace [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", locationNull, [locationNull]]
];

(_sector getVariable ["KPLIB_campaign_playerGarrison", [[], []]]) params ["_groups", "_vehicles"];

_sector setVariable ["KPLIB_campaign_playerGarrison", [[], []]];

private _marker = SECTOR_MARKER(_sector);

if !(IS_PLAYER_SECTOR(_marker)) exitWith {};

private _position = markerPos _marker;
private _range = KPLIB_range_sectorCapture * PLAYER_GARRISON_STORE_RANGE_FACTOR;

([_marker] call KPLIB_fnc_campaign_getPlayerGarrison) params ["_infantry", "_storedVehicles"];

{
    [_x] call KPLIB_fnc_core_cancelSpawn;

    {
        if (alive _x && {!isPlayer _x} && {isNull objectParent _x || {(objectParent _x) in _vehicles}}) then {
            _infantry pushBack (typeOf _x);
            deleteVehicle _x;
        };
    } forEach (units _x);
} forEach (_groups select {!isNull _x});

{
    if (alive _x && {(_x distance2D _position) < _range} && {((crew _x) findIf {isPlayer _x}) isEqualTo -1}) then {
        _storedVehicles pushBack (typeOf _x);
        deleteVehicleCrew _x;
        deleteVehicle _x;
    };
} forEach (_vehicles select {!isNull _x});

[_marker, _infantry, _storedVehicles] call KPLIB_fnc_campaign_setPlayerGarrison;
