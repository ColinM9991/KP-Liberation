/*
    File: fn_build_recruitSquad.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-16
    Last Update: 2026-12-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Reserves the squad slots before queuing recruits. Each completed step releases its slot, including failed spawns.

    Parameter(s):
        _group - Empty squad group [GROUP, defaults to grpNull]
        _classes - Recruits [ARRAY of STRINGs, defaults to []]
        _position - Spawn position in AGL coordinates [ARRAY, defaults to []]

    Returns:
        Nothing
*/

params [
    ["_group", grpNull, [grpNull]],
    ["_classes", [], [[]]],
    ["_position", [], [[]], 3]
];

if (isNull _group || {_classes isEqualTo []} || {_position isEqualTo []}) exitWith {};

private _size = count _classes;
private _specs = _classes apply {[_x, _position]};

[_group, _size] call KPLIB_fnc_resources_setPendingRecruits;

[_group, _specs, {
    params [
        ["_unit", objNull, [objNull]],
        ["_context", [], [[]]],
        ["_index", 0, [0]]
    ];

    _context params ["_group", "_size"];

    [_group, _size - _index - 1] call KPLIB_fnc_resources_setPendingRecruits;

    if (!isNull _unit) then {
        ["KPLIB_build_event_itemBuilt", _unit] call CBA_fnc_localEvent;
    };
}, {
    params [
        ["_group", grpNull, [grpNull]]
    ];

    [_group] call KPLIB_fnc_core_offloadGroup;
    [] call KPLIB_fnc_resources_updateCounts;
}, [_group, _size]] call KPLIB_fnc_core_spawnUnits;
