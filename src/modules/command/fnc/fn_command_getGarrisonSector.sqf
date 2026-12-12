/*
    File: fn_command_getGarrisonSector.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Returns the held sector a player stands in, where they can manage its garrison.

    Parameter(s):
        _player - Player [OBJECT, defaults to objNull]

    Returns:
        Sector marker, or an empty string [STRING]
*/

#include "..\defines.hpp"

params [
    ["_player", objNull, [objNull]]
];

if (isNull _player) exitWith {""};

private _marker = [KPLIB_range_sectorCapture, getPosATL _player] call KPLIB_fnc_campaign_getNearestSector;

[_marker, ""] select (_marker isEqualTo "" || {!([_marker] call KPLIB_fnc_campaign_isPlayerSector)})
