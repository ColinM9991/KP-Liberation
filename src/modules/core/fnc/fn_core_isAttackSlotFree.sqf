/*
    File: fn_core_isAttackSlotFree.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks if the enemy may start a new attack on a sector or FOB.
        Only one attack runs at a time, and the slot stays taken for a cooldown after an attack ended.

    Parameter(s):
        None

    Returns:
        True if no attack is running [BOOL]
*/

#include "..\defines.hpp"

isNull GVAR(attackSlotOwner) && {time >= GVAR(attackSlotFreeTime)}
