/*
    File: fn_logistics_removeConvoy.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Removes a logistic convoy that is on standby and has no trucks, and renames the convoys after
        it.

    Parameter(s):
        _index - Index of the convoy [NUMBER, defaults to -1]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_index", -1, [0]]
];

private _convoys = +PGVAR(convoys, []);
private _convoy = [_convoys, _index, []] call KPLIB_fnc_core_selectOrDefault;

if (
    _convoy isEqualTo []
    || {(_convoy select CONVOY_STATUS) != STATUS_STANDBY}
    || {(_convoy select CONVOY_TRUCKS) > 0}
) exitWith {};

_convoys deleteAt _index;

{
    _x set [CONVOY_NAME, [_forEachIndex] call KPLIB_fnc_core_getMilitaryId];
} forEach _convoys;

[_convoys] call KPLIB_fnc_logistics_setConvoys;
