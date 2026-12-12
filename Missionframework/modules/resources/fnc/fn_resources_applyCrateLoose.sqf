/*
    File: fn_resources_applyCrateLoose.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_resources_event_crateLooseChanged handler. A loose crate can be sling loaded and, with
        ACE, carried. A stored crate can not.

    Parameter(s):
        _crate - Resource crate [OBJECT, defaults to objNull]
        _loose - Crate is loose and not stored [BOOL, defaults to true]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_crate", objNull, [objNull]],
    ["_loose", true, [true]]
];

_crate enableRopeAttach _loose;

if (KPLIB_ace) then {
    [_crate, _loose, CRATE_ACE_CARRY_OFFSET, 0] call ace_dragging_fnc_setCarryable;
};
