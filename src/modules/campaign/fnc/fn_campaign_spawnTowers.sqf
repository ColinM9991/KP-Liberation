/*
    File: fn_campaign_spawnTowers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawns an indestructible radio tower at every tower sector. A sector keeps the tower type it
        got when the campaign started.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _towers = GVAR(towers);

{
    private _position = markerPos _x;
    private _tower = createVehicle [_towers getOrDefaultCall [_x, {selectRandom KPLIB_radioTowerClassnames}, true], _position, [], 0, "CAN_COLLIDE"];
    _tower setPos _position;
    _tower setVectorUp [0, 0, 1];
    _tower addEventHandler ["HandleDamage", {0}];
} forEach KPLIB_sectors_tower;
