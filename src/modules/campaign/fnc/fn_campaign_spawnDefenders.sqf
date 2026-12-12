/*
    File: fn_campaign_spawnDefenders.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns the friendly squad which defends an attacked sector.
        Military sectors get a regular infantry squad, every other sector a light squad.

    Parameter(s):
        _sector - Sector namespace [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", locationNull, [locationNull]]
];

private _marker = SECTOR_MARKER(_sector);
private _classes = [KPLIB_b_squadLight, KPLIB_b_squadInf] select ((KPLIB_sectors_types getOrDefault [_marker, ""]) isEqualTo "military");

_sector setVariable ["KPLIB_campaign_defenders", [markerPos _marker, _classes] call KPLIB_fnc_core_spawnDefenders];
