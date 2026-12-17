/*
    File: fn_core_handleHcDisconnect.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-17
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        HandleDisconnect handler on the server. Takes back the groups of a headless client that left.

    Parameter(s):
        _unit - Unit of the client that left [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_unit", objNull, [objNull]]
];

if (!(_unit isKindOf "HeadlessClient_F")) exitWith {};

private _owner = owner _unit;
private _groups = allGroups select {groupOwner _x isEqualTo _owner};

if (_groups isEqualTo []) exitWith {};

private _offloaded = _groups select {_x getVariable ["KPLIB_core_offloaded", false]};

GVAR(orphanGroups) append (_groups - _offloaded);

[{
    {
        if (local _x) then {
            [_x] call KPLIB_fnc_core_offloadGroup;
        };
    } forEach (_this select {!isNull _x});
}, _offloaded, HC_REOFFLOAD_DELAY] call CBA_fnc_waitAndExecute;

if (GVAR(orphanHandler) < 0 && {GVAR(orphanGroups) isNotEqualTo []}) then {
    private _handler = [KPLIB_fnc_core_updateOrphanGroups, ORPHAN_CHECK_INTERVAL] call CBA_fnc_addPerFrameHandler;

    SVAR(orphanHandler, _handler);
};

[format ["Headless client %1 left with %2 groups", name _unit, count _groups], "HC"] call KPLIB_fnc_core_log;
