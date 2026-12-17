/*
    File: fn_build_confirmEditsServer.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-13
    Last Update: 2026-12-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Validates and applies the moves and removals of saved FOB objects confirmed by a player.

    Parameter(s):
        _moves - Moved objects as [object, position, [vectorDir, vectorUp]] [ARRAY, defaults to []]
        _removals - Objects to remove [ARRAY, defaults to []]
        _player - Player who confirmed the edits [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

params [
    ["_moves", [], [[]]],
    ["_removals", [], [[]]],
    ["_player", objNull, [objNull]]
];

if (!isServer || {!isPlayer _player}) exitWith {};

if !([_player] call KPLIB_fnc_build_canConstruct) exitWith {
    ["KPLIB_build_event_editsSkipped", [count _moves + count _removals], _player] call CBA_fnc_targetEvent;
};

private _fob = [getPosATL _player] call KPLIB_fnc_fob_getNearest;

if (_fob isEqualTo [] || {(_player distance2D _fob) > KPLIB_range_fob}) exitWith {};

private _isInFob = {
    _this inArea [_fob, KPLIB_range_fob, KPLIB_range_fob]
};

private _moved = 0;

{
    _x params [
        ["_object", objNull, [objNull]],
        ["_position", [], [[]], 3],
        ["_vectorDirAndUp", [], [[]], 2]
    ];

    if (
        _position isEqualTo []
        || {_vectorDirAndUp isEqualTo []}
        || {!([_object] call KPLIB_fnc_build_isEditable)}
        || {!((getPosWorld _object) call _isInFob)}
        || {!(_position call _isInFob)}
    ) then {
        continue;
    };

    ["KPLIB_build_event_objectMoved", [_object, _position, _vectorDirAndUp], _object] call CBA_fnc_targetEvent;
    _moved = _moved + 1;
} forEach _moves;

private _removed = [];

{
    if (
        !(_x isEqualType objNull)
        || {!([_x] call KPLIB_fnc_build_isEditable)}
        || {!((getPosWorld _x) call _isInFob)}
    ) then {
        continue;
    };

    ["KPLIB_build_event_removalRequested", [_x, _player, _removed]] call CBA_fnc_localEvent;
} forEach _removals;

private _applied = _moved + count _removed;
private _skipped = count _moves + count _removals - _applied;

if (_applied > 0) then {
    [] call KPLIB_fnc_persistence_requestSave;
};

if (_skipped > 0) then {
    ["KPLIB_build_event_editsSkipped", [_skipped], _player] call CBA_fnc_targetEvent;
};
