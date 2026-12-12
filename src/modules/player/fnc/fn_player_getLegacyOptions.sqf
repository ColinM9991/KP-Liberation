/*
    File: fn_player_getLegacyOptions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Reads the settings a player saved with the KP player menu or the GREUH extended options,
        so they carry over to the player options.

    Parameter(s):
        None

    Returns:
        Option name and value pairs, empty when nothing was saved [ARRAY]
*/

#include "..\defines.hpp"


private _saved = profileNamespace getVariable [OPTIONS_LEGACY_KEY_KP, []];

if (_saved isEqualType [] && {count _saved >= 7}) exitWith {
    _saved params ["_viewFoot", "_viewVehicle", "_viewAir", "_terrain", "_thirdPerson", "_radio", "_vehicleVolume"];

    [
        ["viewFoot", _viewFoot],
        ["viewVehicle", _viewVehicle],
        ["viewAir", _viewAir],
        ["terrain", _terrain],
        ["thirdPerson", _thirdPerson],
        ["radio", _radio],
        ["vehicleVolume", _vehicleVolume]
    ]
};

_saved = profileNamespace getVariable [OPTIONS_LEGACY_KEY_GREUH, []];

if (_saved isEqualType [] && {count _saved >= 5}) exitWith {
    _saved params [
        "_viewFoot",
        "_viewVehicle",
        "_objectView",
        "_mapMarkers",
        "_groupOverlay",
        ["_vehicleVolume", 100, [0]],
        ["_nameTags", false, [false]],
        ["_targetFps", 0, [0]]
    ];

    [
        ["viewFoot", _viewFoot],
        ["viewVehicle", _viewVehicle],
        ["viewAir", _viewVehicle],
        ["objectView", _objectView],
        ["mapMarkers", _mapMarkers],
        ["groupOverlay", _groupOverlay],
        ["vehicleVolume", _vehicleVolume / 100],
        ["nameTags", _nameTags],
        ["targetFps", _targetFps]
    ]
};

[]
