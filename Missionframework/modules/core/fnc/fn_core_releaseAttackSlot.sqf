/*
    File: fn_core_releaseAttackSlot.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Releases the attack slot if the given sector or FOB holds it.
        The slot can stay blocked for a cooldown, so the next attack does not start right away.

    Parameter(s):
        _owner - Namespace of the attacked sector or FOB [LOCATION, defaults to locationNull]
        _cooldown - Seconds until the next attack may start [NUMBER, defaults to 0]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_owner", locationNull, [locationNull]],
    ["_cooldown", 0, [0]]
];

if (GVAR(attackSlotOwner) isNotEqualTo _owner) exitWith {};

SVAR(attackSlotOwner, locationNull);
SVAR(attackSlotFreeTime, time + _cooldown);
