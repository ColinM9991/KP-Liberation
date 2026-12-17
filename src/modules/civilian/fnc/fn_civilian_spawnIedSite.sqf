/*
    File: fn_civilian_spawnIedSite.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Places an IED site in the world: its charges, decoys, triggerman or bomber.

    Parameter(s):
        _site - Site [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_site", locationNull, [locationNull]]
];

private _position = _site getVariable "position";
private _trigger = _site getVariable "trigger";
private _variant = _site getVariable "variant";

_site setVariable ["objects", []];
_site setVariable ["mines", []];
_site setVariable ["charges", []];
_site setVariable ["triggerman", objNull];
_site setVariable ["bomber", objNull];

if (_variant isEqualTo "bomber" && {KPLIB_c_units isEqualTo []}) exitWith {
    _site setVariable ["isSpent", true];
};

if (_variant isEqualTo "bomber") exitWith {
    private _group = createGroup [KPLIB_side_resistance, true];
    private _bomber = [selectRandom KPLIB_c_units, _position, _group] call KPLIB_fnc_core_createManagedUnit;

    _group setBehaviour "CARELESS";
    _site setVariable ["bomber", _bomber];
    (_site getVariable "objects") pushBack _bomber;
};

if (_variant isEqualTo "vbied") then {
    private _car = createVehicle [selectRandom KPLIB_c_vehicles, _position, [], 0, "NONE"];

    _car lock 2;
    _car setVariable ["KPLIB_civilian_iedProp", true, true];
    _car setVariable ["KPLIB_civilian_iedSite", _site];
    ["KPLIB_civilian_event_iedArmed", [_car], _car] call CBA_fnc_globalEventJIP;
    (_site getVariable "charges") pushBack _car;
    (_site getVariable "objects") pushBack _car;
} else {
    [_site, _position, _trigger] call KPLIB_fnc_civilian_placeIedCharge;
};

private _road = [_position nearRoads IED_CHAIN_ROAD_SEARCH, 0, objNull] call KPLIB_fnc_core_selectOrDefault;
private _along = [random 360, getDir _road] select (!isNull _road);

if (_variant isEqualTo "chain") then {
    {
        [_site, _position getPos [IED_CHAIN_SPACING * _x, _along], _trigger] call KPLIB_fnc_civilian_placeIedCharge;
    } forEach [1, -1];
};

if (_variant isEqualTo "secondary") then {
    [_site, _position getPos [IED_SECONDARY_DISTANCE, random 360], "pressure"] call KPLIB_fnc_civilian_placeIedCharge;
};

for "_decoy" from 1 to (IED_DECOYS_MIN + floor (random IED_DECOYS_RANDOM)) do {
    private _decoyPosition = _position getPos [10 + random IED_DECOY_RANGE, random 360];

    if (isOnRoad _decoyPosition || {surfaceIsWater _decoyPosition}) then {
        continue;
    };

    private _prop = createVehicle [selectRandom IED_DISGUISE_CLASSES, _decoyPosition, [], 0, "NONE"];

    _prop setDir (random 360);
    _prop setVariable ["KPLIB_civilian_iedProp", true, true];
    (_site getVariable "objects") pushBack _prop;
};

if ((_site getVariable "charges") isNotEqualTo []) then {
    private _triggerman = [_site] call KPLIB_fnc_civilian_spawnTriggerman;

    if (isNull _triggerman) exitWith {
        private _charges = _site getVariable "charges";
        private _objects = _site getVariable "objects";

        _site setVariable ["trigger", "pressure"];
        _site setVariable ["charges", []];

        if (_variant isEqualTo "vbied") then {
            _site setVariable ["variant", "single"];
        };

        {
            private _chargePosition = getPosATL _x;

            _objects deleteAt (_objects find _x);
            deleteVehicle _x;
            [_site, _chargePosition, "pressure"] call KPLIB_fnc_civilian_placeIedCharge;
        } forEach _charges;
    };

    _site setVariable ["triggerman", _triggerman];
};
