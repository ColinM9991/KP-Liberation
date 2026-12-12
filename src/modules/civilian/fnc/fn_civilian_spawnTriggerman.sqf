/*
    File: fn_civilian_spawnTriggerman.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Places the triggerman of an IED site in cover with a view of the charge.

    Parameter(s):
        _site - Site [LOCATION, defaults to locationNull]

    Returns:
        Triggerman, objNull when no spot with a view was found [OBJECT]
*/

#include "..\defines.hpp"

params [
    ["_site", locationNull, [locationNull]]
];

private _position = _site getVariable "position";
private _target = (AGLToASL _position) vectorAdd [0, 0, 1];
private _spot = [];

for "_attempt" from 1 to IED_TRIGGERMAN_ATTEMPTS do {
    private _candidate = (_position getPos [IED_TRIGGERMAN_MIN + random (IED_TRIGGERMAN_MAX - IED_TRIGGERMAN_MIN), random 360]) findEmptyPosition [0, 20, "Man"];

    if (_candidate isNotEqualTo [] && {!surfaceIsWater _candidate} && {!(terrainIntersectASL [(AGLToASL _candidate) vectorAdd [0, 0, 1.5], _target])}) exitWith {
        _spot = _candidate;
    };
};

if (_spot isEqualTo []) exitWith {objNull};

private _side = _site getVariable "side";
private _group = createGroup [_side, true];
private _triggerman = if (_side isEqualTo KPLIB_side_resistance) then [{
    [_group, _spot, [] call KPLIB_fnc_civilian_getResistanceTier] call KPLIB_fnc_civilian_spawnGuerillaUnit
}, {
    [KPLIB_o_rifleman, _spot, _group] call KPLIB_fnc_core_createManagedUnit
}];

_triggerman setDir (_spot getDir _position);
_triggerman setUnitPos "MIDDLE";
_triggerman disableAI "PATH";
_group setBehaviour "STEALTH";
_group setCombatMode "GREEN";
(_site getVariable "objects") pushBack _triggerman;

private _headlessClient = [] call KPLIB_fnc_core_getLessLoadedHC;

if (!isNull _headlessClient) then {
    _group setGroupOwner (owner _headlessClient);
};

_triggerman
