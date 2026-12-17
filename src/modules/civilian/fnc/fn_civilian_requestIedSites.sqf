/*
    File: fn_civilian_requestIedSites.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_civilian_event_iedSitesRequested handler on the server. Plants the IED sites of an activated town or of an ambush, and sometimes a suicide bomber.

    Parameter(s):
        _sector - Sector marker [STRING, defaults to ""]
        _count - Number of sites [NUMBER, defaults to 0]
        _radius - Distance from the sector [NUMBER, defaults to 100]
        _isAmbush - Sites belong to an ambush [BOOL, defaults to false]
        _minRadius - Closest distance to the sector [NUMBER, defaults to 0]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]],
    ["_count", 0, [0]],
    ["_radius", 100, [0]],
    ["_isAmbush", false, [false]],
    ["_minRadius", 0, [0]]
];

private _center = markerPos _sector;

if (_isAmbush) exitWith {
    [_center, _count, _radius, KPLIB_side_resistance, CBA_missionTime + IED_AMBUSH_LIFETIME] call KPLIB_fnc_civilian_planIedSites;
};

private _existing = {((_x getVariable ["position", [0, 0, 0]]) distance2D _center) < _radius} count GVAR(iedSites);

[_center, _count - _existing, _radius, sideUnknown, -1, _minRadius] call KPLIB_fnc_civilian_planIedSites;

if (
    KPLIB_param_suicideBombers
    && {([_sector] call KPLIB_fnc_civilian_getReputation) < IED_BOMBER_REPUTATION}
    && {(random 100) < IED_BOMBER_CHANCE}
    && {(GVAR(iedSites) findIf {(_x getVariable ["variant", ""]) isEqualTo "bomber" && {(_x getVariable ["town", ""]) isEqualTo _sector}}) isEqualTo -1}
) then {
    private _spot = (_center getPos [random (_radius / 2), random 360]) findEmptyPosition [0, 50, "Man"];

    if (_spot isNotEqualTo []) then {
        [_spot, "command", "bomber", KPLIB_side_resistance] call KPLIB_fnc_civilian_addIedSite;
    };
};
