/*
    File: fn_player_toggleOverlay.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts or stops the 3D overlay of group icons and name tags.
        The groups and units to draw are collected at an interval, the drawing itself runs each frame.

    Parameter(s):
        _enabled - Whether the overlay should show [BOOL, defaults to false]

    Returns:
        Nothing
*/

#include "..\defines.hpp"


params [
    ["_enabled", false, [false]]
];

private _handler = GVAR(overlayHandler);

if (_enabled) then {
    [] call KPLIB_fnc_player_updateOverlayUnits;
};

if (_enabled isEqualTo (_handler >= 0)) exitWith {};

if (_enabled) then {
    private _drawHandler = addMissionEventHandler ["Draw3D", {
        [] call KPLIB_fnc_player_drawOverlay;
    }];

    SVAR(overlayDrawHandler, _drawHandler);
    _handler = [KPLIB_fnc_player_updateOverlayUnits, OVERLAY_CACHE_INTERVAL] call CBA_fnc_addPerFrameHandler;
} else {
    removeMissionEventHandler ["Draw3D", GVAR(overlayDrawHandler)];
    [_handler] call CBA_fnc_removePerFrameHandler;
    _handler = -1;
};

SVAR(overlayHandler, _handler);
