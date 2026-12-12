/*
    File: fn_campaign_countObjectives.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Counts the objectives of a sector that are not dealt with yet.

    Parameter(s):
        _sector - Sector [LOCATION, defaults to locationNull]

    Returns:
        Number of open objectives [NUMBER]
*/

params [
    ["_sector", locationNull, [locationNull]]
];

{[_x] call KPLIB_fnc_campaign_isObjectiveOpen} count (_sector getVariable ["KPLIB_campaign_objectives", []])
