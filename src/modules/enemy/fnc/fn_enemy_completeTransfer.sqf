/*
    File: fn_enemy_completeTransfer.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Adds the troops of an arrived transfer to the garrison of its destination and removes the transfer.

    Parameter(s):
        _profile - Transfer profile [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]]
];

private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;
private _marker = _data getOrDefault ["target", ""];
private _sent = (_data getOrDefault ["troopCount", 0]) max 1;
private _arrived = count (_data getOrDefault ["troops", []]);
private _share = (_data getOrDefault ["share", 0]) * (_arrived / _sent);

[_profile] call KPLIB_fnc_profile_remove;

private _transfers = GVAR(transfers) - [_profile];

SVAR(transfers, _transfers);

if (_marker isEqualTo "" || {[_marker] call KPLIB_fnc_campaign_isPlayerSector}) exitWith {};

private _record = GVAR(garrisonRecords) getOrDefault [_marker, []];

if (_record isEqualTo []) exitWith {};

private _factor = (_record select 0) + _share;

if (_factor >= 1) then {
    GVAR(garrisonRecords) deleteAt _marker;
} else {
    _record set [0, _factor];
};

[format ["Transfer reached %1 with %2 of %3 soldiers", markerText _marker, _arrived, _sent], "ENEMY"] call KPLIB_fnc_core_log;
