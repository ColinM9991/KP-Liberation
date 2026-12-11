/*
    File: fn_resources_updateCounts.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Counts the player side units, helicopters and planes on the server. Units at the start base only count when they are players.
        The counts are published only when they changed.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _unitCount = {
    side group _x == KPLIB_side_player
    && {alive _x}
    && {isPlayer _x || {(_x distance startbase) > STARTBASE_EXCLUSION_RADIUS}}
} count allUnits;

private _aircraft = vehicles select {
    alive _x
    && {!(_x getVariable ["KPLIB_preplaced", false])}
    && {(toLower typeOf _x) in KPLIB_b_air_classes}
    && {!([typeOf _x] call KPLIB_fnc_core_isClassUAV)}
};

private _counts = [
    _unitCount,
    {_x isKindOf "Helicopter"} count _aircraft,
    {_x isKindOf "Plane"} count _aircraft
];

PUBLISH(counts, _counts);
