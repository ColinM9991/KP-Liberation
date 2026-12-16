/*
    File: fn_resources_updateCounts.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Counts player units, pending recruits, helicopters and planes on the server.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _unitCount = {
    side group _x isEqualTo KPLIB_side_player
    && {alive _x}
    && {isPlayer _x || {(_x distance startbase) > STARTBASE_EXCLUSION_RADIUS}}
} count allUnits;

private _pending = PGVAR(pendingRecruits, []) select {
    !isNull _x && {[_x] call KPLIB_fnc_core_isGroupSpawning}
};

SVAR(pendingRecruits, _pending);

{
    _unitCount = _unitCount + (_x getVariable ["KPLIB_resources_pendingRecruits", 0]);
} forEach _pending;

private _aircraft = vehicles select {
    alive _x
    && {!(_x getVariable ["KPLIB_preplaced", false])}
    && {(typeOf _x) in KPLIB_b_air_classes}
    && {!([typeOf _x] call KPLIB_fnc_core_isClassUAV)}
};

private _counts = [
    _unitCount,
    "Helicopter" countType _aircraft,
    "Plane" countType _aircraft
];

PUBLISH(counts, _counts);
