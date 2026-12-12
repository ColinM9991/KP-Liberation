/*
    File: fn_enemy_addSightings.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_enemy_event_playersSighted handler on the server. Notes where the enemy saw players.

    Parameter(s):
        _positions - Positions of the players that were seen [ARRAY of ARRAYs, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_positions", [], [[]]]
];

{
    _x params [["_posX", 0, [0]], ["_posY", 0, [0]]];

    GVAR(sightings) set [[floor (_posX / KNOWLEDGE_CELL), floor (_posY / KNOWLEDGE_CELL)], [CBA_missionTime, _x]];
} forEach _positions;
