/*
    File: fn_command_releaseGarrison.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_command_event_garrisonReleaseRequested handler on the server. Brings the garrison of a sector back next to the player who asked.

    Parameter(s):
        _player - Player who asked [OBJECT, defaults to objNull]
        _marker - Sector marker [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_player", objNull, [objNull]],
    ["_marker", "", [""]]
];

if !([_player, _marker] call KPLIB_fnc_command_canManageGarrison) exitWith {
    ["KPLIB_command_event_garrisonChanged", ["STR_GARRISON_REFUSED"], _player] call CBA_fnc_targetEvent;
};

([_marker] call KPLIB_fnc_campaign_getPlayerGarrison) params ["_infantry", "_vehicles"];

if (_infantry isEqualTo [] && {_vehicles isEqualTo []}) exitWith {};

[_marker, [], []] call KPLIB_fnc_campaign_setPlayerGarrison;

private _position = getPosATL _player;

{
    private _vehiclePosition = _position findEmptyPosition GARRISON_VEHICLE_SEARCH;

    if (_vehiclePosition isEqualTo []) then {
        _vehiclePosition = _position;
    };

    private _vehicle = createVehicle [_x, _vehiclePosition, [], 0, "NONE"];
    [_vehicle] call KPLIB_fnc_core_addObjectInit;
} forEach _vehicles;

private _joinsPlayer = (count units group _player + count _infantry) <= KPLIB_param_maxSquadSize;
private _group = createGroup [KPLIB_side_player, true];

[_group, _infantry apply {[_x, _position]}, {}, {
    params ["_group", "_arguments"];
    _arguments params ["_player", "_joinsPlayer"];

    if (_joinsPlayer && {alive _player}) then {
        (units _group) joinSilent (group _player);
    };
}, [_player, _joinsPlayer]] call KPLIB_fnc_core_spawnUnits;

["KPLIB_command_event_garrisonChanged", [["STR_GARRISON_RELEASED_GROUP", "STR_GARRISON_RELEASED_SQUAD"] select _joinsPlayer], _player] call CBA_fnc_targetEvent;
