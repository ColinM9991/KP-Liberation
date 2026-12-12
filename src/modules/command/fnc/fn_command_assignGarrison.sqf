/*
    File: fn_command_assignGarrison.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_command_event_garrisonAssignRequested handler on the server. Takes AI near a player off the map and adds it to the garrison of the sector.

    Parameter(s):
        _player - Player who asked [OBJECT, defaults to objNull]
        _marker - Sector marker [STRING, defaults to ""]
        _group - AI group to hand over, or grpNull for the AI in the player's own group [GROUP, defaults to grpNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_player", objNull, [objNull]],
    ["_marker", "", [""]],
    ["_group", grpNull, [grpNull]]
];

if !([_player, _marker] call KPLIB_fnc_command_canManageGarrison) exitWith {
    ["KPLIB_command_event_garrisonChanged", ["STR_GARRISON_REFUSED"], _player] call CBA_fnc_targetEvent;
};

private _units = [];

if (isNull _group) then {
    _units = (units group _player) select {alive _x && {!isPlayer _x} && {(_x distance2D _player) < GARRISON_ASSIGN_RANGE}};
} else {
    if (
        side _group isEqualTo KPLIB_side_player
        && {((units _group) findIf {isPlayer _x}) isEqualTo -1}
        && {(leader _group distance2D _player) < GARRISON_ASSIGN_RANGE}
    ) then {
        _units = (units _group) select {alive _x};
    };
};

if (_units isEqualTo []) exitWith {
    ["KPLIB_command_event_garrisonChanged", ["STR_GARRISON_NOTHING_TO_ASSIGN"], _player] call CBA_fnc_targetEvent;
};

private _vehicles = [];

{
    private _vehicle = objectParent _x;

    if (!isNull _vehicle && {alive _vehicle} && {((crew _vehicle) findIf {!(_x in _units)}) isEqualTo -1}) then {
        _vehicles pushBackUnique _vehicle;
    };
} forEach _units;

([_marker] call KPLIB_fnc_campaign_getPlayerGarrison) params ["_infantry", "_storedVehicles"];

if (
    (count _infantry + count _units) > GARRISON_MAX_INFANTRY
    || {(count _storedVehicles + count _vehicles) > GARRISON_MAX_VEHICLES}
) exitWith {
    ["KPLIB_command_event_garrisonChanged", ["STR_GARRISON_FULL"], _player] call CBA_fnc_targetEvent;
};

_infantry append (_units apply {typeOf _x});
_storedVehicles append (_vehicles apply {typeOf _x});

{
    deleteVehicle _x;
} forEach _units;

{
    deleteVehicle _x;
} forEach _vehicles;

if (!isNull _group && {(units _group) isEqualTo []}) then {
    deleteGroup _group;
};

[_marker, _infantry, _storedVehicles] call KPLIB_fnc_campaign_setPlayerGarrison;

["KPLIB_command_event_garrisonChanged", ["STR_GARRISON_ASSIGNED"], _player] call CBA_fnc_targetEvent;
