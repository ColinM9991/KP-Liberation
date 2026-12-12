/*
    File: fn_player_updateDeployPositions.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Rebuilds the places the player can deploy to.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _display = findDisplay DEPLOY_IDD;

if (isNull _display) exitWith {};

private _positions = [];
private _record = GVAR(record);

if (_record isNotEqualTo []) then {
    _record params ["", "", ["_savedPosition", [0, 0, 0]]];

    _positions pushBack [format ["%1 - %2", localize "STR_PLAYER_RESUME", mapGridPosition _savedPosition], ASLToATL _savedPosition, objNull, true];
};

_positions pushBack [DEPLOY_BASE_NAME, getPosATL startbase];

{
    _positions pushBack [format ["FOB %1 - %2", KPLIB_militaryAlphabet select _forEachIndex, mapGridPosition _x], _x];
} forEach ([] call KPLIB_fnc_fob_getFobs);

if (KPLIB_param_mobileRespawn && {GVAR(mobileRespawnTime) <= time}) then {
    {
        private _position = getPosATL _x;

        _positions pushBack [format ["%1 - %2", localize "STR_RESPAWN_TRUCK", mapGridPosition _position], _position, _x];
    } forEach ([] call KPLIB_fnc_logistics_getMobileRespawns);
};

private _names = _positions apply {_x select DEPLOY_ENTRY_NAME};
private _hasChanged = _names isNotEqualTo (GVAR(deployPositions) apply {_x select DEPLOY_ENTRY_NAME});

SVAR(deployPositions, _positions);

if (!_hasChanged) exitWith {
    [] call KPLIB_fnc_player_updateDeployButton;
};

private _list = _display displayCtrl DEPLOY_IDC_LIST;
private _selected = lbCurSel _list;

lbClear _list;

{
    _list lbAdd _x;
} forEach _names;

_list lbSetCurSel ((_selected max 0) min (count _names - 1));

[] call KPLIB_fnc_player_showDeployPosition;
