/*
    File: fn_core_updateAttackMarkers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Keeps one local map marker per attacked position, labelled with the time left until the position is lost.
        Markers of attacks which ended are deleted.

    Parameter(s):
        _prefix - Name prefix which keeps the markers of the calling module apart [STRING, defaults to ""]
        _attacks - Attacks as [position, end time] [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_prefix", "", [""]],
    ["_attacks", [], [[]]]
];

private _markerCounts = GVAR(attackMarkerCounts);
private _previousCount = _markerCounts getOrDefault [_prefix, 0];

{
    _x params ["_position", "_endTime"];

    private _marker = format ["%1_%2", _prefix, _forEachIndex];

    if (_forEachIndex >= _previousCount) then {
        createMarkerLocal [_marker, _position];
        _marker setMarkerTypeLocal ATTACK_MARKER_TYPE;
        _marker setMarkerColorLocal KPLIB_color_enemyActive;
    };

    _marker setMarkerPosLocal _position;
    _marker setMarkerTextLocal ([_endTime] call KPLIB_fnc_core_getAttackTimerText);
} forEach _attacks;

for "_index" from (count _attacks) to (_previousCount - 1) do {
    deleteMarkerLocal format ["%1_%2", _prefix, _index];
};

_markerCounts set [_prefix, count _attacks];
