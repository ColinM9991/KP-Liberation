/*
    File: fn_intel_warnOperation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_enemy_event_operationPlanned handler on the server. While the players hold a radio tower
        they intercept what the enemy commander prepares: everyone is told, and a planned raid is marked
        on the map until it launches.

    Parameter(s):
        _type - Name of the operation [STRING, defaults to ""]
        _target - What the operation is run against [ANY, defaults to nil]
        _launchAt - Mission time of the launch [NUMBER, defaults to 0]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_type", "", [""]],
    "_target",
    ["_launchAt", 0, [0]]
];

private _keys = createHashMapFromArray WARNING_OPERATIONS;

if (
    !(_type in _keys)
    || {isNil "_target"}
    || {(KPLIB_sectors_tower arrayIntersect ([] call KPLIB_fnc_campaign_getPlayerSectors)) isEqualTo []}
) exitWith {};

private _position = if (_target isEqualType objNull) then [{getPos _target}, {_target select 0}];
private _place = markerText ([WARNING_SECTOR_RANGE, _position] call KPLIB_fnc_campaign_getNearestSector);

if (_place isEqualTo "") then {
    _place = mapGridPosition _position;
};

["KPLIB_intel_event_warningIssued", [_keys get _type, [_place, ceil ((_launchAt - CBA_missionTime) / 60)]]] call CBA_fnc_globalEvent;

if (_type isNotEqualTo "raid") exitWith {};

private _count = GVAR(warningCount) + 1;
private _marker = createMarker [format ["%1%2", WARNING_MARKER_PREFIX, _count], _position];

_marker setMarkerType "hd_warning";
_marker setMarkerColor KPLIB_color_enemyActive;
_marker setMarkerText (localize "STR_INTEL_WARNING_MARKER");

SVAR(warningCount, _count);
GVAR(warnings) pushBack [_target, _marker];
