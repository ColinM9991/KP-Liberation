/*
    File: fn_campaign_isCapitalActive.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Tells whether a capital sector is currently active.

    Parameter(s):
        None

    Returns:
        A capital is active [BOOL]
*/

(([] call KPLIB_fnc_campaign_getActiveSectors) findIf {(KPLIB_sectors_types getOrDefault [_x, ""]) isEqualTo "capital"}) > -1
