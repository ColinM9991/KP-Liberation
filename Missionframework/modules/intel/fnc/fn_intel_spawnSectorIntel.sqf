/*
    File: fn_intel_spawnSectorIntel.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_campaign_event_sectorActivated handler on the server. Hides intel documents in the
        buildings of a military sector the first time it is activated in a session.

    Parameter(s):
        _sector - Activated sector [STRING, defaults to ""]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]]
];

if !(_sector in KPLIB_sectors_military) exitWith {};
if (_sector in GVAR(searchedSectors)) exitWith {};

GVAR(searchedSectors) pushBack _sector;

private _amount = SECTOR_INTEL_MIN + floor (random SECTOR_INTEL_RANDOM);
private _positions = [];

{
    _positions append (_x buildingPos -1);
} forEach ((nearestObjects [markerPos _sector, KPLIB_intelBuildingClasses, SECTOR_INTEL_RANGE]) select {alive _x});

if (count _positions < _amount * SECTOR_INTEL_POSITIONS_PER_ITEM) exitWith {};

for "_item" from 1 to _amount do {
    private _position = _positions deleteAt (floor (random (count _positions)));
    private _document = (selectRandom KPLIB_intelObjectClasses) createVehicle _position;

    _document setDir (random 360);
    _document setPosATL _position;
    _document allowDamage false;
};
