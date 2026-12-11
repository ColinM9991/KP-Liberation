/*
    File: fn_player_saveRespawnLoadout.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Remembers what the player carries now as the loadout to respawn with.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

SVAR(respawnLoadout, getUnitLoadout player);

hint localize "STR_MAKE_RESPAWN_LOADOUT_HINT";
