/*
    File: fn_command_enforceWhitelist.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Ends the mission for a player who took the commander slot without being whitelisted. Admins are always allowed.

    Parameter(s):
        None

    Returns:
        Nothing
*/

if (player isNotEqualTo ([] call KPLIB_fnc_command_getCommander) || {serverCommandAvailable "#kick"}) exitWith {};
if ((getPlayerUID player) in KPLIB_whitelist_cmdrSlot) exitWith {};

endMission "END1";
