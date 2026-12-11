/*
    File: fn_core_getPlayerCount.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Counts connected players, not including headless clients.

    Parameter(s):
        None

    Returns:
        Number of players [NUMBER]
*/

count (allPlayers - entities "HeadlessClient_F")
