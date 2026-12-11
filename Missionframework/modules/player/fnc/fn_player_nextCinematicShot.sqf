/*
    File: fn_player_nextCinematicShot.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Starts the next move of the cinematic camera and waits for it to finish. The first move shows
        the start base. Later ones pick a random place and prefer a player or unit there as target.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

if (!GVAR(cinematicActive)) exitWith {};

private _camera = GVAR(cinematicCamera);
private _pointer = GVAR(cinematicPointer);
private _isFirstShot = GVAR(cinematicFirstShot);
private _position = getPos startbase;
private _target = startbase;
private _shot = CINEMATIC_FIRST_SHOT;

camUseNVG false;

if (!_isFirstShot) then {
    private _shots = [] call KPLIB_fnc_player_getCinematicShots;
    private _shotIndices = [];

    {
        if (_forEachIndex != GVAR(cinematicLastShot)) then {
            _shotIndices pushBack _forEachIndex;
        };
    } forEach _shots;

    private _shotIndex = selectRandom _shotIndices;

    _position = selectRandom (([] call KPLIB_fnc_player_getCinematicPositions) - [GVAR(cinematicLastPosition)]);

    private _units = (_position nearEntities ["Man", CINEMATIC_TARGET_RADIUS]) select {alive _x};

    _target = switch (true) do {
        case ((_units findIf {isPlayer _x}) != -1): {selectRandom (_units select {isPlayer _x})};
        case (_units isNotEqualTo []): {selectRandom _units};
        default {_pointer};
    };
    _shot = _shots select _shotIndex;

    SVAR(cinematicLastShot, _shotIndex);
    SVAR(cinematicLastPosition, _position);
};

_pointer setPos (_position vectorAdd [0, 0, CINEMATIC_POINTER_HEIGHT]);

_shot params ["_startOffset", "_endOffset", "_startFov", "_endFov", ["_direction", -1], ["_pitch", 0]];

if (_direction < 0) then {
    _camera camSetTarget _target;
} else {
    _camera cameraEffect ["Terminate", "back"];
    camDestroy _camera;
    _camera = "camera" camCreate [0, 0, 0];
    _camera cameraEffect ["internal", "back"];
    _camera camCommit 0;
    _camera setDir _direction;
    [_camera, _pitch, 0] call BIS_fnc_setPitchBank;

    SVAR(cinematicCamera, _camera);
};

private _targetPosition = getPos _target;
private _toWorld = {
    [(_targetPosition select 0) + (_this select 0), (_targetPosition select 1) + (_this select 1), _this select 2]
};
private _start = _startOffset call _toWorld;
private _end = _endOffset call _toWorld;

if (surfaceIsWater _position) then {
    _start = _start vectorAdd [0, 0, CINEMATIC_WATER_LIFT];
    _end = _end vectorAdd [0, 0, CINEMATIC_WATER_LIFT];
};

while {terrainIntersect [_start, _end]} do {
    _start = _start vectorAdd [0, 0, CINEMATIC_TERRAIN_LIFT];
    _end = _end vectorAdd [0, 0, CINEMATIC_TERRAIN_LIFT];
};

_camera camSetPos _start;
_camera camSetFov _startFov;
_camera camCommit 0;
_camera camSetPos _end;
_camera camSetFov _endFov;
_camera camCommit (switch (true) do {
    case _isFirstShot: {CINEMATIC_FIRST_SHOT_TIME};
    case (GVAR(howToPlay)): {CINEMATIC_SHOT_TIME_HOWTO};
    default {CINEMATIC_SHOT_TIME};
});

SVAR(cinematicFirstShot, false);

if (!GVAR(howToPlay)) then {
    [_position, _target] call KPLIB_fnc_player_showCinematicInfo;
};

[
    {!GVAR(cinematicActive) || {camCommitted GVAR(cinematicCamera)}},
    {[] call KPLIB_fnc_player_nextCinematicShot;}
] call CBA_fnc_waitUntilAndExecute;
