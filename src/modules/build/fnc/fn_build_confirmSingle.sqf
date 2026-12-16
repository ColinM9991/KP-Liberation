/*
    File: fn_build_confirmSingle.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-16
    Last Update: 2026-12-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks a special placement against its allowed class before raising the corresponding build event.

    Parameter(s):
        _item - Class, position and orientation [ARRAY, defaults to []]
        _player - Requesting player [OBJECT, defaults to objNull]
        _event - Event name and optional FOB box [ARRAY, defaults to []]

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
    ["_arguments", [], [[], objNull]]
];

_item params [
    ["_className", "", [""]],
    ["_position", [], [[]], 3],
    ["_orientation", [], [[]], 2]
];

if (_className isEqualTo "" || {_position isEqualTo []} || {_orientation isEqualTo []}) exitWith {};

if (_eventName isEqualTo "KPLIB_build_event_fobCreated" && {!(_arguments isEqualType objNull)}) exitWith {};

private _expected = switch (_eventName) do {
    case "KPLIB_build_event_fobCreated": {KPLIB_b_fobBuilding};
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
