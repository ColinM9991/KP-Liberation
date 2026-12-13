/*
    File: fn_enemy_scanSightings.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Reports the players that the enemy groups of this machine have detected and still know about to the server.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _groups = allGroups select {
    local _x
    && {(side _x) isEqualTo KPLIB_side_enemy}
    && {_x getVariable ["KPLIB_enemy_hasDetected", false]}
};

if (_groups isEqualTo []) exitWith {};

private _positions = [];

{
    private _target = vehicle _x;

    if (alive _x && {(_groups findIf {(_x knowsAbout _target) >= KNOWLEDGE_MIN}) > -1}) then {
        (getPosATL _target) params ["_posX", "_posY"];

        _positions pushBack [round _posX, round _posY, 0];
    };
} forEach (allPlayers - (entities "HeadlessClient_F"));

if (_positions isNotEqualTo []) then {
    ["KPLIB_enemy_event_playersSighted", [_positions]] call CBA_fnc_serverEvent;
};
