/*
    File: fn_core_claimAttackSlot.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Takes the attack slot for a sector or FOB, so no other attack starts until it is released.

    Parameter(s):
        _owner - Namespace of the attacked sector or FOB [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_owner", locationNull, [locationNull]]
];

SVAR(attackSlotOwner, _owner);
