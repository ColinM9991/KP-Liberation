/*
    File: fn_intel_warnOperation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_enemy_event_operationPlanned handler on the server. Warns the players of an operation they intercepted.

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
    || {
        (KPLIB_sectors_tower findIf {[_x] call KPLIB_fnc_campaign_isPlayerSector}) isEqualTo -1
        && {!(["signals"] call KPLIB_fnc_fob_hasUpgrade)}
    }
) exitWith {};

private _position = [_target] call KPLIB_fnc_enemy_getTargetPosition;
private _place = markerText ([WARNING_SECTOR_RANGE, _position] call KPLIB_fnc_campaign_getNearestSector);

if (_place isEqualTo "") then {
    _place = mapGridPosition _position;
};

["KPLIB_intel_event_warningIssued", [_keys get _type, [_place, ceil ((_launchAt - CBA_missionTime) / 60)]]] call CBA_fnc_globalEvent;

if (_type isNotEqualTo "raid") exitWith {};

private _count = GVAR(warningCount) + 1;
private _marker = createMarker [format ["%1%2", WARNING_MARKER_PREFIX, _count], _position];

_marker setMarkerTypeLocal "hd_warning";
_marker setMarkerColorLocal KPLIB_color_enemyActive;
_marker setMarkerText (localize "STR_INTEL_WARNING_MARKER");

SVAR(warningCount, _count);
GVAR(warnings) pushBack [_target, _marker];
