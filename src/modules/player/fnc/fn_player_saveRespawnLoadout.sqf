/*
    File: fn_player_saveRespawnLoadout.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Remembers what the player carries now as the loadout to respawn with.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _loadout = getUnitLoadout player;

SVAR(respawnLoadout, _loadout);
SVAR(respawnLoadoutName, GVAR(lastLoadoutName));
["KPLIB_player_event_respawnLoadoutSaved", [player, _loadout]] call CBA_fnc_serverEvent;

hint localize "STR_MAKE_RESPAWN_LOADOUT_HINT";

[] call KPLIB_fnc_player_updateLoadoutList;
