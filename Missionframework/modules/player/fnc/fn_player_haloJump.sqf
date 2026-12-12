/*
    File: fn_player_haloJump.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts the HALO jump to the drop point picked in the HALO dialog. The player gets a parachute
        for the jump and their own backpack back after landing.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (GVAR(haloPosition) isEqualTo []) exitWith {};

closeDialog 0;

private _position = GVAR(haloPosition) getPos [random HALO_SCATTER, random 360];

_position set [2, KPLIB_height_halo + random HALO_HEIGHT_SCATTER];

SVAR(lastHaloJump, time);
SVAR(haloJumping, true);

cutRsc ["fasttravel", "PLAIN", 1];
playSound "parasound";

[{
    params ["_position"];

    private _backpack = backpack player;
    private _items = backpackItems player;
    private _hasOwnBackpack = !(_backpack in ["", HALO_PARACHUTE]);

    if (_hasOwnBackpack) then {
        removeBackpack player;
    };

    player addBackpack HALO_PARACHUTE;
    player setPos _position;

    [{SVAR(haloJumping, false);}, [], HALO_HUD_DELAY] call CBA_fnc_waitAndExecute;

    if (!_hasOwnBackpack) exitWith {};

    [
        {!alive player || {isTouchingGround player}},
        {
            [{
                params ["_backpack", "_items"];

                player addBackpack _backpack;
                clearAllItemsFromBackpack player;

                {
                    player addItemToBackpack _x;
                } forEach _items;
            }, _this, HALO_BACKPACK_DELAY] call CBA_fnc_waitAndExecute;
        },
        [_backpack, _items]
    ] call CBA_fnc_waitUntilAndExecute;
}, [_position], HALO_JUMP_DELAY] call CBA_fnc_waitAndExecute;
