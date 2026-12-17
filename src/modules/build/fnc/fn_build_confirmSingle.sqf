/*
    File: fn_build_confirmSingle.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-16
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Places a new FOB or sector storage building.

    Parameter(s):
        _item - Class, position and orientation [ARRAY, defaults to []]
        _player - Requesting player [OBJECT, defaults to objNull]
        _event - Event name and optional placement ID [ARRAY, defaults to []]

    Returns:
        Nothing
*/

params [
    ["_item", [], [[]]],
    ["_player", objNull, [objNull]],
    ["_event", [], [[]]]
];

_event params [
    ["_eventName", "", [""]],
    ["_arguments", [], [[], 0]]
];

_item params [
    ["_className", "", [""]],
    ["_position", [], [[]], 3],
    ["_orientation", [], [[]], 2]
];

if (_className isEqualTo "" || {_position isEqualTo []} || {_orientation isEqualTo []}) exitWith {};

private _expected = switch (_eventName) do {
    case "KPLIB_build_event_fobCreated": {
        if !(_arguments isEqualType 0) exitWith {""};

        private _placement = [_player, _arguments] call KPLIB_fnc_fob_getPlacement;

        if (_placement isEqualTo []) exitWith {""};

        _placement params ["", "_source"];

        if (alive _source) then [{KPLIB_b_fobBuilding}, {""}]
    };
    case "KPLIB_build_event_sectorStorageCreated": {KPLIB_b_smallStorage};
    default {""};
};

if (_className isNotEqualTo _expected) exitWith {
    [format ["Rejected single build of %1 for %2 from %3", _className, _eventName, name _player], "BUILD"] call KPLIB_fnc_core_log;
};

private _object = [_expected, _position, _orientation] call KPLIB_fnc_build_buildItem;

if (!isNull _object) then {
    [_eventName, [_object, _arguments, _player]] call CBA_fnc_localEvent;
};
