/*
    File: fn_enemy_updateInstallations.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Runs the recurring work of the installations that have any, such as the fire of a mortar position.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

{
    private _data = [_x, "data", createHashMap] call KPLIB_fnc_profile_get;
    private _definition = GVAR(installationKinds) getOrDefault [_data getOrDefault ["kind", ""], createHashMap];

    [_x] call (_definition getOrDefault ["update", {}]);
} forEach ([INSTALLATION_PROFILE_TYPE] call KPLIB_fnc_profile_getProfiles);
