/*
    File: fn_player_toggleUnitMarkers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts or stops the map markers for players, the AI of the own group and their vehicles.
        Stopping them removes the markers.

    Parameter(s):
        _enabled - Whether the markers should show [BOOL, defaults to false]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_enabled", false, [false]]
];

private _handler = GVAR(unitMarkerHandler);

if (_enabled isEqualTo (_handler >= 0)) exitWith {};

if (_enabled) then {
    _handler = [KPLIB_fnc_player_updateUnitMarkers, UNIT_MARKER_INTERVAL] call CBA_fnc_addPerFrameHandler;
} else {
    [_handler] call CBA_fnc_removePerFrameHandler;
    _handler = -1;

    {
        deleteMarkerLocal (_x select 1);
    } forEach GVAR(unitMarkers);
    SVAR(unitMarkers, []);
};

SVAR(unitMarkerHandler, _handler);
SVAR(unitMarkerTicks, 0);
