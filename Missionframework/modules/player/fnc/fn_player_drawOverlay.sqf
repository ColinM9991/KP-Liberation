/*
    File: fn_player_drawOverlay.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Draws the group icons and name tags of the 3D overlay for the current frame.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"


{
    [_x] call KPLIB_fnc_player_drawGroupIcon;
} forEach GVAR(overlayGroups);

{
    [_x] call KPLIB_fnc_player_drawNameTag;
} forEach GVAR(overlayUnits);
