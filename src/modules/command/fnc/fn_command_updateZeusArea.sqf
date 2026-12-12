/*
    File: fn_command_updateZeusArea.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Keeps the camera of a limited Zeus within range of the FOBs, or of the start base while there is no FOB.

    Parameter(s):
        _zeus - Zeus module [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_zeus", objNull, [objNull]]
];

if (isNull _zeus || {!(_zeus getVariable ["KPLIB_limited", false])}) exitWith {};

private _centres = [] call KPLIB_fnc_fob_getFobs;

if (_centres isEqualTo []) then {
    _centres = [markerPos KPLIB_respawn_marker];
};

removeAllCuratorCameraAreas _zeus;

{
    _zeus addCuratorCameraArea [_forEachIndex, _x, ZEUS_LIMITED_RADIUS];
} forEach _centres;

_zeus setCuratorCameraAreaCeiling ZEUS_LIMITED_CEILING;
