/*
    File: fn_fob_confirmPlacement.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-17
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Registers a placed FOB and consumes the deployment box or truck.

    Parameter(s):
        _building - Placed FOB building [OBJECT, defaults to objNull]
        _id - Placement ID [NUMBER, defaults to -1]
        _player - Player placing the FOB [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_building", objNull, [objNull]],
    ["_id", -1, [0]],
    ["_player", objNull, [objNull]]
];

private _placement = [_player, _id] call KPLIB_fnc_fob_getPlacement;

if (_placement isEqualTo [] || {typeOf _building isNotEqualTo KPLIB_b_fobBuilding}) exitWith {};

_placement params ["", "_source"];

private _position = getPosATL _building;
private _error = [_position] call KPLIB_fnc_fob_checkPlacement;

if (!alive _source || {_error isNotEqualTo []}) exitWith {
    deleteVehicle _building;

    if (_error isNotEqualTo []) then {
        ["KPLIB_core_event_hintRequested", _error, _player] call CBA_fnc_targetEvent;
    };
};

deleteVehicle _source;
[_position, false] call KPLIB_fnc_fob_create;
