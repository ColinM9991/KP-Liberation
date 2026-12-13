/*
    File: fn_build_end.sqf
    Author: KP Liberation Dev Team - https://github.com/KillahPotatoes
    Date: 2026-01-24
    Last Update: 2026-12-13
    License: MIT License - http://www.opensource.org/licenses/MIT
    
    Description:
        No description added yet.
    
    Parameter(s):
        _localVariable - Description [DATATYPE, defaults to DEFAULTVALUE]
    
    Returns:
        Function reached the end [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_confirmed", false, [false]]
];

private _camera = GVAR(camera);
private _drawHandler = GVAR(drawHandler);
private _spheres = GVAR(borderSpheres);
private _buildCart = GVAR(buildCart);
private _display = GVAR(display);

removeMissionEventHandler ["Draw3D", _drawHandler];

if (!(isNull _camera)) then {
    camUseNVG false;
	_camera cameraEffect ["terminate","back"];
    camDestroy _camera;
};

private _objectsToClean = [];

if (_spheres isNotEqualTo []) then {
    _objectsToClean = _objectsToClean + _spheres;
};

if (_buildCart isNotEqualTo []) then {
    _objectsToClean = _objectsToClean + _buildCart;
};

if (GVAR(isBuilding)) then {
    _objectsToClean pushBack GVAR(cursorObject);
};

{
    private _source = _x getVariable ["KPLIB_build_source", objNull];
    if (!isNull _source) then {
        _source hideObject false;
    };

    _objectsToClean pushBack _x;
} forEach GVAR(editCart);

{
	deleteVehicle _x;
} forEach _objectsToClean;

if (!(isNull _display)) then {
    _display closeDisplay 1;
};

["KPLIB_build_event_ended", _confirmed] call CBA_fnc_localEvent;

KPLIB_buildLogic call CBA_fnc_deleteNamespace;

KPLIB_isBuilding = false;