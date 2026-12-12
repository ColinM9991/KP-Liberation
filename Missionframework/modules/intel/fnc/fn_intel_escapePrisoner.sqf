/*
    File: fn_intel_escapePrisoner.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_intel_event_prisonerEscaped handler on every machine. The machine an unguarded
        prisoner is local to lets him join his side again and run for the nearest enemy sector.

    Parameter(s):
        _unit - Escaping prisoner [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_unit", objNull, [objNull]]
];

if (!local _unit || {!alive _unit}) exitWith {};

private _group = createGroup [KPLIB_side_enemy, true];

[_unit] joinSilent _group;

_unit setUnitPos "AUTO";
_unit setCaptive false;

if (!isNull (objectParent _unit) && {_unit isNotEqualTo (driver (objectParent _unit))}) then {
    unassignVehicle _unit;
    moveOut _unit;
};

[_group] call KPLIB_fnc_core_resetWaypoints;

private _sectors = (KPLIB_sectors_all - ([] call KPLIB_fnc_campaign_getPlayerSectors)) apply {[(markerPos _x) distance _unit, _x]};
_sectors = _sectors select {(_x select 0) < PRISONER_ESCAPE_RANGE};

if (_sectors isEqualTo []) exitWith {};

_sectors sort true;

[_group, markerPos ((_sectors select 0) select 1), 300, ["MOVE"], ["FULL"]] call KPLIB_fnc_core_addWaypoints;
