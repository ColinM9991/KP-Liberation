/*
    File: fn_intel_canIntercept.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Tells whether the players can listen in on the enemy: they hold a radio tower or a FOB has a signals station.

    Parameter(s):
        None

    Returns:
        Enemy radio traffic is intercepted [BOOL]
*/

(KPLIB_sectors_tower findIf {[_x] call KPLIB_fnc_campaign_isPlayerSector}) > -1
|| {["signals"] call KPLIB_fnc_fob_hasUpgrade}
