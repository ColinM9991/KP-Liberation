/*
    File: fn_civilian_spawnInformant.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Lets the informant appear, with some luck, in a building of a random player town, where he
        surrenders and waits. Tells the players roughly where he is.

    Parameter(s):
        _informant - Informant state [LOCATION, defaults to locationNull]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_informant", locationNull, [locationNull]]
];

_informant setVariable ["unit", objNull];

if ((random 100) > KPLIB_civinfo_chance || {KPLIB_endgame != 0} || {KPLIB_c_units isEqualTo []}) exitWith {};

private _towns = ([] call KPLIB_fnc_campaign_getPlayerSectors) select {([_x] call KPLIB_fnc_campaign_getSectorType) in ["city", "capital"]};

if (_towns isEqualTo []) exitWith {};

private _center = markerPos (selectRandom _towns);
private _searchCenter = _center vectorAdd [(random (2 * INFORMANT_HOUSE_RADIUS)) - INFORMANT_HOUSE_RADIUS, (random (2 * INFORMANT_HOUSE_RADIUS)) - INFORMANT_HOUSE_RADIUS, 0];
private _houses = _searchCenter nearObjects ["Building", INFORMANT_HOUSE_RADIUS];
private _index = _houses findIf {(_x buildingPos -1) isNotEqualTo []};

if (_index == -1) exitWith {};

private _unit = [selectRandom KPLIB_c_units, _center, createGroup [KPLIB_side_civilian, true]] call KPLIB_fnc_core_createManagedUnit;

_unit setPos (selectRandom ((_houses select _index) buildingPos -1));
_unit setUnitPos "UP";

[KPLIB_fnc_core_setSurrendered, [_unit, true], 1] call CBA_fnc_waitAndExecute;

_informant setVariable ["unit", _unit];
_informant setVariable ["remaining", KPLIB_civinfo_duration];

private _position = (getPosATL _unit) vectorAdd [INFORMANT_MARKER_OFFSET - random (2 * INFORMANT_MARKER_OFFSET), INFORMANT_MARKER_OFFSET - random (2 * INFORMANT_MARKER_OFFSET), 0];
private _marker = createMarker [INFORMANT_MARKER, _position];
_marker setMarkerShapeLocal "ELLIPSE";
_marker setMarkerBrushLocal "FDiagonal";
_marker setMarkerSizeLocal [INFORMANT_MARKER_SIZE, INFORMANT_MARKER_SIZE];
_marker setMarkerColor "ColorCIV";

["KPLIB_core_event_notificationRequested", ["lib_civ_informant_start", [markerText ([10000, _position] call KPLIB_fnc_campaign_getNearestSector)]]] call CBA_fnc_globalEvent;

if (KPLIB_civinfo_debug) then {
    [format ["Informant %1 spawned at %2", name _unit, getPosATL _unit], "CIVINFO"] call KPLIB_fnc_core_log;
};
