/*
    File: fn_campaign_checkVictory.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Ends the campaign when the victory condition is met and it has not ended yet.

    Parameter(s):
        None

    Returns:
        Nothing
*/

if (KPLIB_endgame isEqualTo 1 || {!([] call KPLIB_fnc_campaign_isVictory)}) exitWith {};

[] call KPLIB_fnc_campaign_end;
