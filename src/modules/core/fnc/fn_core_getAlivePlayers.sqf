/*
    File: fn_core_getAlivePlayers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-17
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the living players, without headless clients.

    Parameter(s):
        None

    Returns:
        Living players, shared for the frame and not to be changed [ARRAY of OBJECTs]
*/

#include "..\defines.hpp"

if (GVAR(playerFrame) isNotEqualTo diag_frameNo) then {
    private _players = (allPlayers - (entities "HeadlessClient_F")) select {alive _x};

    SVAR(alivePlayers, _players);
    SVAR(playerFrame, diag_frameNo);
};

GVAR(alivePlayers)
