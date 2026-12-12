/*
    File: fn_player_moveDeployCamera.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Moves the deploy camera along the rest of its path, one step after the other, and removes it at
        the end.

    Parameter(s):
        _camera - Deploy camera [OBJECT, defaults to objNull]
        _path - Remaining steps as [position relative to the player, seconds] [ARRAY, defaults to []]

    Returns:
        Nothing
*/

params [
    ["_camera", objNull, [objNull]],
    ["_path", [], [[]]]
];

if (_path isEqualTo []) exitWith {
    _camera cameraEffect ["Terminate", "back"];
    camDestroy _camera;
    camUseNVG false;
};

(_path select 0) params ["_position", "_time"];

_camera camSetRelPos _position;
_camera camCommit _time;

[
    {camCommitted (_this select 0)},
    {_this call KPLIB_fnc_player_moveDeployCamera;},
    [_camera, _path select [1]]
] call CBA_fnc_waitUntilAndExecute;
