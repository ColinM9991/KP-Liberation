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
    private _sector = _x;
    private _index = _towers findIf {(_x select 0) isEqualTo _sector};

    if (_index isEqualTo -1) then {
        _index = _towers pushBack [_sector, selectRandom KPLIB_radioTowerClassnames];
    };

    private _position = markerPos _sector;
    private _tower = createVehicle [(_towers select _index) select 1, _position, [], 0, "CAN_COLLIDE"];
    _tower setPos _position;
    _tower setVectorUp [0, 0, 1];
    _tower addEventHandler ["HandleDamage", {0}];
} forEach KPLIB_sectors_tower;
