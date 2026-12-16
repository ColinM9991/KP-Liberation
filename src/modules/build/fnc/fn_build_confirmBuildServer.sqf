/*
    File: fn_build_confirmBuildServer.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-01-25
    Last Update: 2026-12-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Fulfils the build orders a player can afford and is allowed to place.

    Parameter(s):
        _items - Requested placements [ARRAY, defaults to []]
        _player - Requesting player [OBJECT, defaults to objNull]
        _singleBuildEvent - Special placement event and arguments [ARRAY, defaults to []]

    Returns:
        Nothing
*/

params [
    ["_items", [], [[]]],
    ["_player", objNull, [objNull]],
    ["_singleBuildEvent", [], [[]]]
];

if (!isServer || {!isPlayer _player} || {_items isEqualTo []}) exitWith {};

if !([_player] call KPLIB_fnc_build_canConstruct) exitWith {
    if ((_singleBuildEvent param [0, ""]) isEqualTo "KPLIB_build_event_fobCreated") then {
        FOB_build_in_progress = false;
        publicVariable "FOB_build_in_progress";
    };

    ["KPLIB_build_event_itemsSkipped", [count _items], _player] call CBA_fnc_targetEvent;
};

if (_singleBuildEvent isNotEqualTo []) exitWith {
    [_items select 0, _player, _singleBuildEvent] call KPLIB_fnc_build_confirmSingle;
};

private _fob = [getPosATL _player] call KPLIB_fnc_fob_getNearest;

if (_fob isEqualTo [] || {_player distance2D _fob > KPLIB_range_fob}) exitWith {};

([_items, _fob, count units group _player] call KPLIB_fnc_build_prepareCart) params ["_accepted", "_cost"];

if !([_fob, _cost] call KPLIB_fnc_resources_consume) exitWith {
    {
        _x params ["", "", "", "_group"];

        if (!isNull _group) then {
            deleteGroup _group;
        };
    } forEach _accepted;

    [] call KPLIB_fnc_resources_update;
    ["KPLIB_build_event_itemsSkipped", [count _items], _player] call CBA_fnc_targetEvent;
};

private _skipped = count _items - count _accepted;

{
    _x params ["_className", "_position", "_orientation", "_group"];

    if (_className isEqualType []) then {
        [_group, _className, ASLToAGL _position] call KPLIB_fnc_build_recruitSquad;
        continue;
    };

    private _object = [_className, _position, _orientation, group _player] call KPLIB_fnc_build_buildItem;

    if (isNull _object) then {
        _skipped = _skipped + 1;
    };
} forEach _accepted;

[] call KPLIB_fnc_resources_refresh;

if (_skipped > 0) then {
    ["KPLIB_build_event_itemsSkipped", [_skipped], _player] call CBA_fnc_targetEvent;
};
