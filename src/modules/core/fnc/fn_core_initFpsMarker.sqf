/*
    File: fn_core_initFpsMarker.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates a map marker below the map that shows the fps, local groups and local units of the server or headless client it runs on.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _source = "Server";
private _position = 0;

if (!isServer) then {
    private _index = ["HC1", "HC2", "HC3"] findIf {
        private _hc = missionNamespace getVariable [_x, objNull];
        !isNull _hc && {local _hc}
    };

    if (_index != -1) then {
        _source = format ["HC%1", _index + 1];
        _position = _index + 1;
    };
};

private _marker = createMarker [format ["fpsmarker%1", _source], [0, -500 - (500 * _position)]];
_marker setMarkerTypeLocal "mil_start";
_marker setMarkerSize [0.7, 0.7];

[{
    (_this select 0) params ["_marker", "_source"];

    private _fps = diag_fps;
    private _color = switch (true) do {
        case (_fps < 10): {KPLIB_color_enemyActive};
        case (_fps < 20): {"ColorORANGE"};
        case (_fps < 30): {"ColorYELLOW"};
        default {"ColorGREEN"};
    };

    _marker setMarkerColorLocal _color;
    _marker setMarkerText format ["%1: %2 fps, %3 local groups, %4 local units", _source, (round (_fps * 100)) / 100, {local _x} count allGroups, {local _x} count allUnits];
}, FPS_MARKER_INTERVAL, [_marker, _source]] call CBA_fnc_addPerFrameHandler;
