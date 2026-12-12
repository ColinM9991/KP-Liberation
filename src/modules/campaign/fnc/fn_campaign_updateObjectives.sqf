/*
    File: fn_campaign_updateObjectives.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Notices the objectives of a sector that were dealt with without the hold action, such as a destroyed cache or a killed officer.

    Parameter(s):
        _sector - Sector [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

params [
    ["_sector", locationNull, [locationNull]]
];

{
    if (!(_x getVariable ["KPLIB_campaign_objectiveDone", false]) && {!([_x] call KPLIB_fnc_campaign_isObjectiveOpen)}) then {
        [_x] call KPLIB_fnc_campaign_completeObjective;
    };
} forEach ((_sector getVariable ["KPLIB_campaign_objectives", []]) select {!isNull _x});
