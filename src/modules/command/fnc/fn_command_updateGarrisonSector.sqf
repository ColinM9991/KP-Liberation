/*
    File: fn_command_updateGarrisonSector.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Keeps track of the held sector the local player stands in for the garrison action.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (isNull player) exitWith {};

player setVariable ["KPLIB_command_garrisonSector", [player] call KPLIB_fnc_command_getGarrisonSector];
