/*
    File: fn_enemy_surrenderUnit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_enemy_event_surrenderRequested handler on the machine the unit is local to. An enemy
        soldier on foot drops his gear, puts his hands up and waits to be captured. One in a
        vehicle is removed.

    Parameter(s):
        _unit - Soldier that surrenders [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_unit", objNull, [objNull]]
];

if (!alive _unit || {!(_unit isKindOf "Man")} || {side (group _unit) isNotEqualTo KPLIB_side_enemy}) exitWith {};

if (!isNull (objectParent _unit)) exitWith {
    deleteVehicle _unit;
};

[{
    if (!alive _this) exitWith {};

    removeAllWeapons _this;
    removeBackpack _this;
    removeVest _this;
    _this unlinkItem (hmd _this);

    if (typeOf _this != KPLIB_b_heliPilotUnit) then {
        removeHeadgear _this;
    };

    _this setUnitPos "UP";

    [{
        if (!alive _this) exitWith {};

        [_this] joinSilent (createGroup [KPLIB_side_civilian, true]);
        [_this, true] call KPLIB_fnc_core_setSurrendered;

        ["KPLIB_enemy_event_unitSurrendered", [_this]] call CBA_fnc_serverEvent;
    }, _this, SURRENDER_SETTLE_DELAY] call CBA_fnc_waitAndExecute;
}, _unit, random SURRENDER_MAX_DELAY] call CBA_fnc_waitAndExecute;
