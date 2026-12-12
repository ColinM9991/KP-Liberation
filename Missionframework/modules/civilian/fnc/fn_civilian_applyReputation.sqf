/*
    File: fn_civilian_applyReputation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Makes the resistance side friendly or hostile to the players and to the enemy, depending
        on the civilian reputation.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _reputation = PGVAR(reputation, 0);
private _towardsEnemy = [0, 1] select (_reputation < REPUTATION_FRIENDLY);
private _towardsPlayers = [0, 1] select (_reputation >= REPUTATION_HOSTILE);

KPLIB_side_resistance setFriend [KPLIB_side_enemy, _towardsEnemy];
KPLIB_side_enemy setFriend [KPLIB_side_resistance, _towardsEnemy];
KPLIB_side_resistance setFriend [KPLIB_side_player, _towardsPlayers];
KPLIB_side_player setFriend [KPLIB_side_resistance, _towardsPlayers];
