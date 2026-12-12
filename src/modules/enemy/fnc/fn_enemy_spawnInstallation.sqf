/*
    File: fn_enemy_spawnInstallation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Spawn code of the installation profiles. Builds the installation and spawns its crew and guards.

    Parameter(s):
        _profile - Profile [LOCATION, defaults to locationNull]

    Returns:
        Groups of the installation [ARRAY of GROUPs]
*/

#include "..\defines.hpp"

params [
    ["_profile", locationNull, [locationNull]]
];

private _data = [_profile, "data", createHashMap] call KPLIB_fnc_profile_get;
private _position = [_profile, "position", [0, 0, 0]] call KPLIB_fnc_profile_get;
private _definition = GVAR(installationKinds) getOrDefault [_data getOrDefault ["kind", ""], createHashMap];
private _direction = _data getOrDefault ["direction", 0];
private _structureClass = _definition getOrDefault ["structure", ""];
private _structure = objNull;
private _objects = [];
private _groups = [];

if (_structureClass isNotEqualTo "") then {
    _structure = createVehicle [_structureClass, _position, [], 0, "NONE"];
    _structure setDir _direction;
    _objects pushBack _structure;
};

{
    _x params ["_class", "_distance", "_bearing", "_facing"];

    private _prop = createVehicle [_class, _position getPos [_distance, _direction + _bearing], [], 0, "CAN_COLLIDE"];

    _prop setDir (_direction + _facing);
    _objects pushBack _prop;
} forEach (_definition getOrDefault ["props", []]);

private _statics = (_definition getOrDefault ["statics", []]) select [0, _data getOrDefault ["crew", 0]];

if (_statics isNotEqualTo []) then {
    private _crew = createGroup [KPLIB_side_enemy, true];

    {
        _x params ["_variable", "_default"];

        private _static = createVehicle [
            missionNamespace getVariable [_variable, _default],
            _position getPos [INSTALLATION_SPACING * (1 + floor (_forEachIndex / 2)), _direction + 90 + 180 * _forEachIndex],
            [],
            0,
            "NONE"
        ];
        private _gunner = [KPLIB_o_rifleman, _position, _crew] call KPLIB_fnc_core_createManagedUnit;

        _static setDir _direction;
        _gunner moveInGunner _static;
        _objects pushBack _static;
    } forEach _statics;

    private _headlessClient = [] call KPLIB_fnc_core_getLessLoadedHC;

    if (!isNull _headlessClient) then {
        _crew setGroupOwner (owner _headlessClient);
    };

    _groups pushBack _crew;
};

private _guards = [];

_guards resize [_data getOrDefault ["guards", 0], [KPLIB_o_rifleman, _position, "PRIVATE", INSTALLATION_GUARD_PLACEMENT]];

if (_guards isNotEqualTo []) then {
    private _group = createGroup [KPLIB_side_enemy, true];

    [_group, _guards apply {[selectRandom KPLIB_o_inf_classes, _position, "PRIVATE", INSTALLATION_GUARD_PLACEMENT]}, {}, {
        params ["_group", "_position"];

        [_group, _position, INSTALLATION_PATROL_RADIUS, ["MOVE", "MOVE", "MOVE", "CYCLE"], ["LIMITED", "SAFE", "YELLOW"]] call KPLIB_fnc_core_addWaypoints;

        private _headlessClient = [] call KPLIB_fnc_core_getLessLoadedHC;

        if (!isNull _headlessClient) then {
            _group setGroupOwner (owner _headlessClient);
        };
    }, _position] call KPLIB_fnc_core_spawnUnits;

    _groups pushBack _group;
};

GVAR(installationObjects) set [_data getOrDefault ["sector", ""], [_structure, _objects]];

[_data getOrDefault ["sector", ""]] call KPLIB_fnc_enemy_revealInstallation;

_groups
