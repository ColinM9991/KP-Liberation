/*
    File: fn_civilian_spawnConvoyAmbush.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Stages an ambushed logistics convoy: wrecked trucks, the cargo as crates scattered around
        them and the guerillas that did it. Players can win the crates back.

    Parameter(s):
        _trucks - Number of trucks of the convoy [NUMBER, defaults to 0]
        _cargo - Cargo as [supplies, ammo, fuel] [ARRAY, defaults to [0, 0, 0]]
        _road - Road segment the convoy was ambushed on [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_trucks", 0, [0]],
    ["_cargo", [0, 0, 0], [[]], 3],
    ["_road", objNull, [objNull]]
];

private _position = getPosATL _road;

["KPLIB_core_event_notificationRequested", ["lib_asymm_convoy_ambush", [markerText ([10000, _position] call KPLIB_fnc_campaign_getNearestSector)]]] call CBA_fnc_globalEvent;

private _marker = createMarker [CONVOY_AMBUSH_MARKER, _position];
_marker setMarkerTypeLocal "hd_ambush";
_marker setMarkerColorLocal "ColorIndependent";
_marker setMarkerDir (random 360);

for "_index" from 1 to _trucks do {
    private _truck = createVehicle [KPLIB_b_logiTruck, _position, [], 50, "NONE"];
    _truck setDir (getDir _road);

    {
        _truck setHitPointDamage [_x, ((random 0.6) + ([0.3, 0.6] select ("Wheel" in _x))) min 1];
    } forEach ((getAllHitPointsDamage _truck) select 0);

    (createVehicle [KPLIB_b_crewUnit, getPosATL _truck, [], 12, "NONE"]) setDamage 1;
};

private _crates = [];

{
    _x params ["_class", "_amount"];

    for "_remaining" from _amount to 1 step -CONVOY_AMBUSH_CRATE_SIZE do {
        private _crate = [_class, _remaining min CONVOY_AMBUSH_CRATE_SIZE, _position] call KPLIB_fnc_resources_createCrate;

        _crate setPos (_crate getPos [random CONVOY_AMBUSH_CRATE_SPREAD, random 360]);
        _crates pushBack _crate;
    };
} forEach [
    [KPLIB_b_crateSupply, _cargo select 0],
    [KPLIB_b_crateAmmo, _cargo select 1],
    [KPLIB_b_crateFuel, _cargo select 2]
];

private _group = [_position] call KPLIB_fnc_civilian_spawnGuerillaGroup;

[_group, _position, 150, ["SAD", "SAD", "SAD", "CYCLE"], ["UNCHANGED", "UNCHANGED", "NO CHANGE", 10]] call KPLIB_fnc_core_addWaypoints;

[KPLIB_fnc_civilian_updateConvoyAmbush, 1, [_group, _crates, _position, KPLIB_convoy_ambush_duration]] call CBA_fnc_addPerFrameHandler;
