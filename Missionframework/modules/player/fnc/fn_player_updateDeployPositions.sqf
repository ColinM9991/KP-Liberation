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
private _getTown = {
    private _town = (nearestLocations [_this, DEPLOY_TOWN_TYPES, DEPLOY_TOWN_RADIUS]) param [0, locationNull];

    if (isNull _town) exitWith {["", ""]};

    [text _town, format ["%1 km", ((_this distance2D locationPosition _town) / 1000) toFixed 1]]
};

if (_record isNotEqualTo []) then {
    _record params ["", "", ["_savedPosition", [0, 0, 0]]];

    private _position = ASLToATL _savedPosition;

    _positions pushBack [format ["resume %1", mapGridPosition _position], _position, objNull, true, localize "STR_PLAYER_RESUME", localize "STR_DEPLOY_RESUME_SUB", UI_ICON_USER];
};

_positions pushBack [DEPLOY_BASE_NAME, getPosATL startbase, objNull, false, DEPLOY_BASE_NAME, "", UI_ICON_BASE];

{
    private _name = format ["FOB %1", KPLIB_militaryAlphabet select _forEachIndex];

    _positions pushBack [_name, _x, objNull, false, _name, "", UI_ICON_FOB];
} forEach ([] call KPLIB_fnc_fob_getFobs);

if (KPLIB_param_mobileRespawn && {GVAR(mobileRespawnTime) <= time}) then {
    {
        private _position = getPosATL _x;

        _positions pushBack [format ["truck %1", mapGridPosition _position], _position, _x, false, localize "STR_RESPAWN_TRUCK", getText (configOf _x >> "displayName"), UI_ICON_TRUCK];
    } forEach ([] call KPLIB_fnc_logistics_getMobileRespawns);
};

private _names = _positions apply {_x select DEPLOY_ENTRY_NAME};
private _hasChanged = _names isNotEqualTo (GVAR(deployPositions) apply {_x select DEPLOY_ENTRY_NAME});

SVAR(deployPositions, _positions);

if (!_hasChanged) exitWith {
    [] call KPLIB_fnc_player_updateDeployButton;
};

private _list = _display displayCtrl DEPLOY_IDC_LIST;
private _selected = lnbCurSelRow _list;

lnbClear _list;

{
    _x params ["", "_position", "", "", "_label", "_sub", "_icon"];

    private _town = _position call _getTown;
    private _color = [UI_RGBA_WHITE, UI_RGBA_INTEL] select (_icon isEqualTo UI_ICON_FOB);

    [_list, _label, [_sub, _town select 0] select (_sub isEqualTo ""), _town select 1, _icon, _color] call KPLIB_fnc_core_addListRow;
} forEach _positions;

_list lnbSetCurSelRow ((_selected max 0) min (count _positions - 1));

[] call KPLIB_fnc_player_showDeployPosition;
