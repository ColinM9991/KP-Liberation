/*
    File: fn_player_applyOptions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Applies the player options: terrain detail, radio chatter, view distance, vehicle sound volume,
        the view distance adjustment by frame rate, the unit map markers and the 3D overlay.
        Map markers and the overlay stay off while the mission disables map markers.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


private _options = GVAR(options);
private _terrainGrid = OPTIONS_TERRAIN_GRIDS select OPTIONS_TERRAIN_DEFAULT;
private _radioMode = [OPTIONS_RADIO_MODES, _options get "radio", OPTIONS_RADIO_MODES select 0] call KPLIB_fnc_core_selectOrDefault;

_radioMode params ["_radioEnabled", "_radioVolume"];

setTerrainGrid ([OPTIONS_TERRAIN_GRIDS, _options get "terrain", _terrainGrid] call KPLIB_fnc_core_selectOrDefault);
enableRadio _radioEnabled;
OPTIONS_FADE_TIME fadeRadio _radioVolume;

[(_options get "targetFps") > 0] call KPLIB_fnc_player_toggleViewFactor;
[] call KPLIB_fnc_player_handleVehicleChange;

[KPLIB_param_mapMarkers && {_options get "mapMarkers"}] call KPLIB_fnc_player_toggleUnitMarkers;
[KPLIB_param_mapMarkers && {(_options get "groupOverlay") || {_options get "nameTags"}}] call KPLIB_fnc_player_toggleOverlay;
