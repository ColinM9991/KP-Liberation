/*
    File: fn_player_resume.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Puts the player back where their persistence record says they left: position, loadout and wounds.
        When the floor they stood on is gone they are set on the ground below.

    Parameter(s):
        _record - Persistence record of this player [ARRAY, defaults to []]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_record", [], [[]]]
];

_record params [
    "",
    ["_loadout", []],
    ["_savedPosition", [0, 0, 0]],
    ["_direction", 0],
    "",
    ["_aceState", ""],
    ["_wounds", [[], []]]
];

private _position = +_savedPosition;
private _floor = lineIntersectsSurfaces [
    _position vectorAdd [0, 0, RESUME_FLOOR_ABOVE],
    _position vectorAdd [0, 0, -RESUME_FLOOR_BELOW],
    player
];

if (_floor isEqualTo []) then {
    _position set [2, (getTerrainHeightASL _position) max 0];
};

player setDir _direction;
player setPosASL _position;

if (_loadout isNotEqualTo []) then {
    player setUnitLoadout [_loadout, false];
};

private _hasAce = !isNil "ace_medical_fnc_deserializeState";

if (_hasAce && {_aceState isNotEqualTo ""}) then {
    [player, _aceState] call ace_medical_fnc_deserializeState;
};

if (!_hasAce) then {
    _wounds params [["_hitPoints", []], ["_damages", []]];

    {
        player setHitPointDamage [_x, _damages param [_forEachIndex, 0]];
    } forEach _hitPoints;
};

if (KPLIB_param_useArsenalPreset) then {
    [backpack player] call KPLIB_fnc_player_checkGear;
};
