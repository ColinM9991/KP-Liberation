/*
    File: fn_player_saveRecord.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Records what a deployed player carries, where they stand and how hurt they are on the server.
        The record reaches the disk with the next campaign save.
        A dead player loses the record. Without ACE, a player who leaves while incapacitated loses it too.

    Parameter(s):
        _unit - Unit of the player [OBJECT, defaults to objNull]
        _uid - Steam id of the player [STRING, defaults to ""]
        _isLeaving - The player is disconnecting [BOOL, defaults to false]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_unit", objNull, [objNull]],
    ["_uid", "", [""]],
    ["_isLeaving", false, [false]]
];

if (isNull _unit || {_uid isEqualTo ""}) exitWith {};

private _side = side group _unit;

if (!alive _unit) exitWith {
    [_uid, _side] call KPLIB_fnc_player_deleteRecord;
};

if !(_unit getVariable ["KPLIB_player_deployed", false]) exitWith {};

private _hasAce = !isNil "ace_medical_fnc_serializeState";

if (!_hasAce && {(lifeState _unit) isEqualTo INCAPACITATED}) exitWith {
    if (_isLeaving) then {
        [_uid, _side] call KPLIB_fnc_player_deleteRecord;
    };
};

private _key = [_uid, _side] call KPLIB_fnc_player_getRecordKey;
private _position = getPosASL _unit;

if (!isNull objectParent _unit) then {
    _position set [2, (getTerrainHeightASL _position) max 0];
};

private _aceState = if (_hasAce) then [{[_unit] call ace_medical_fnc_serializeState}, {""}];

(getAllHitPointsDamage _unit) params [["_hitPoints", []], "", ["_damages", []]];

GVAR(records) set [_key, [
    [] call KPLIB_fnc_player_getClockHours,
    getUnitLoadout _unit,
    _position,
    getDir _unit,
    GVAR(respawnLoadouts) getOrDefault [_key, []],
    _aceState,
    [_hitPoints, _damages]
]];
