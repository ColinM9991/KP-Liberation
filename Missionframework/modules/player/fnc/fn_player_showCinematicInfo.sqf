/*
    File: fn_player_showCinematicInfo.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shows the name of the player and place the cinematic camera looks at.

    Parameter(s):
        _position - Position the camera shows [ARRAY, defaults to [0, 0, 0]]
        _target - Object the camera follows [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_target", objNull, [objNull]]
];

private _unitName = ["", name _target] select (isPlayer _target);
private _place = "";

if ((_position distance startbase) < CINEMATIC_PLACE_RADIUS) then {
    _place = "BEGIN OF OPERATION";
} else {
    private _sector = [CINEMATIC_PLACE_RADIUS, _position] call KPLIB_fnc_campaign_getNearestSector;

    if (_sector != "") then {
        _place = markerText _sector;
    } else {
        private _fobIndex = ([] call KPLIB_fnc_fob_getFobs) findIf {(_x distance _position) < CINEMATIC_PLACE_RADIUS};

        if (_fobIndex != -1) then {
            _place = format ["FOB %1", KPLIB_militaryAlphabet select _fobIndex];
        };
    };
};

[
    format ["<t size='0.7' align='left'>%1<br/>%2</t>", _unitName, _place],
    1,
    0.8,
    CINEMATIC_INFO_DURATION,
    1
] spawn BIS_fnc_dynamicText;
