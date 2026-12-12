/*
    File: fn_hud_update.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Shows the overlay while the player is in the field and hides it in dialogs, Zeus, cinematics,
        HALO jumps and build mode. Updates the attack timer on every run and the slower parts on
        their own tick counts.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _showHud = alive player
    && {!dialog}
    && {isNull curatorCamera}
    && {!([] call KPLIB_fnc_player_isCinematicActive)}
    && {!([] call KPLIB_fnc_player_isHaloJumping)}
    && {!([] call KPLIB_fnc_build_isBuilding)};
private _isVisible = !isNull (uiNamespace getVariable ["KPLIB_overlay", displayNull]);
private _ticks = GVAR(ticks);

if (_showHud && {!_isVisible}) then {
    OVERLAY_LAYER cutRsc [OVERLAY_CLASS, "PLAIN", OVERLAY_FADE_TIME];
    _ticks = 0;
};

if (!_showHud && {_isVisible}) then {
    OVERLAY_LAYER cutText ["", "PLAIN"];
};

private _overlay = uiNamespace getVariable ["KPLIB_overlay", displayNull];

if (!isNull _overlay) then {
    [_overlay] call KPLIB_fnc_hud_updateAttack;
    [_overlay, _ticks % RESOURCE_TICKS == 0] call KPLIB_fnc_hud_updateResources;

    if (_ticks % SECTOR_TICKS == 0) then {
        [_overlay] call KPLIB_fnc_hud_updateActiveSectors;
        [_overlay] call KPLIB_fnc_hud_updateSector;
    };
};

_ticks = (_ticks + 1) % TICK_WRAP;

SVAR(ticks, _ticks);
