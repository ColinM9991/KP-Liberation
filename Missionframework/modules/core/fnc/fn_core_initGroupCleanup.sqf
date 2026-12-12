/*
    File: fn_core_initGroupCleanup.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Periodically marks every group to be deleted once it is empty.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (!isServer) exitWith {};

[{
    {
        ["KPLIB_core_event_groupCleanupRequested", [_x], _x] call CBA_fnc_targetEvent;
    } forEach (allGroups select {!isGroupDeletedWhenEmpty _x});
}, GROUP_CLEANUP_INTERVAL] call CBA_fnc_addPerFrameHandler;
