/*
    File: fn_civilian_getSectorCivilianCount.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Rolls how many civilians wander around a sector once it is activated.

    Parameter(s):
        _sector - Sector marker [STRING, defaults to ""]

    Returns:
        Number of civilians [NUMBER]
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]]
];

private _amount = round ((SECTOR_CIVILIANS_MIN + floor (random SECTOR_CIVILIANS_RANDOM)) * KPLIB_param_civActivity);

if (([_sector] call KPLIB_fnc_campaign_getSectorType) isEqualTo "capital") then {
    _amount = _amount + SECTOR_CIVILIANS_CAPITAL_BONUS;
};

floor (_amount * (sqrt KPLIB_param_unitcap))
