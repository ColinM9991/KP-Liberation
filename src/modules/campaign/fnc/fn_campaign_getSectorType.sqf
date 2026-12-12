/*
    File: fn_campaign_getSectorType.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns the type of a sector.

    Parameter(s):
        _marker - Sector marker [STRING, defaults to ""]

    Returns:
        Type as "capital", "city", "factory", "military" or "tower", "" when the marker is no sector [STRING]
*/

params [
    ["_marker", "", [""]]
];

KPLIB_sectors_types getOrDefault [_marker, ""]
