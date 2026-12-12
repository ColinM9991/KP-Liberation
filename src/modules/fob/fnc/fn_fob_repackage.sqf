/*
    File: fn_fob_repackage.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_fob_event_repackageRequested handler. Removes a FOB and its building and leaves a FOB box
        or a FOB truck near the player who asked for it.

    Parameter(s):
        _position - Position of the FOB [ARRAY, defaults to []]
        _asTruck - Repackage into a truck instead of a box [BOOL, defaults to false]
        _player - Player who asked for it [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_position", [], [[]]],
    ["_asTruck", false, [false]],
    ["_player", objNull, [objNull]]
];

if ((([] call KPLIB_fnc_fob_getFobs) findIf {_x isEqualTo _position}) < 0) exitWith {};

[_position] call KPLIB_fnc_fob_remove;

{
    deleteVehicle _x;
} forEach ((_position nearObjects [KPLIB_b_fobBuilding, REPACKAGE_RADIUS]) select {getObjectType _x >= 8});

[{
    params ["_asTruck", "_player"];

    private _origin = getPosATL _player;
    private _spawnPosition = _origin findEmptyPosition REPACKAGE_SPAWN_SEARCH;

    if (_spawnPosition isEqualTo []) then {
        _spawnPosition = _origin;
    };

    private _carrier = createVehicle [[KPLIB_b_fobBox, KPLIB_b_fobTruck] select _asTruck, _spawnPosition, [], 0, "NONE"];

    [_carrier] call KPLIB_fnc_core_addObjectInit;
    ["KPLIB_fob_event_repackaged", [], _player] call CBA_fnc_targetEvent;
}, [_asTruck, _player], REPACKAGE_SPAWN_DELAY] call CBA_fnc_waitAndExecute;
