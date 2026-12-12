/*
    File: fn_command_updateZeusAreas.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_fob_event_built and KPLIB_fob_event_removed handler on the server. Moves the camera area of every limited Zeus to the current FOBs.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

{
    [_y] call KPLIB_fnc_command_updateZeusArea;
} forEach GVAR(zeusByUid);
