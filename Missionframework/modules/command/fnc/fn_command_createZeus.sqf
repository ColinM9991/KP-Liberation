/*
    File: fn_command_createZeus.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Assigns a Zeus module to a player. The module of an earlier request is reused when it has the same limits.
        A limited Zeus can not place, edit or destroy objects.

    Parameter(s):
        _player - Player who becomes Zeus [OBJECT, defaults to objNull]
        _limited - True for a limited Zeus [BOOL, defaults to false]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_player", objNull, [objNull]],
    ["_limited", false, [true]]
];

if (isNull _player) exitWith {};

private _uid = getPlayerUID _player;
private _zeus = GVAR(zeusByUid) getOrDefault [_uid, objNull];

if (isNull _zeus || {(_zeus getVariable ["KPLIB_limited", false]) isNotEqualTo _limited}) then {
    private _previousZeus = getAssignedCuratorLogic _player;
    unassignCurator _previousZeus;
    deleteVehicle _previousZeus;

    _zeus = (createGroup [sideLogic, true]) createUnit ["ModuleCurator_F", ZEUS_MODULE_POSITION, [], 0, "NONE"];
    _zeus setVariable ["KPLIB_limited", _limited];
    _zeus setVariable ["BIS_fnc_initModules_disableAutoActivation", false];
    _zeus setCuratorCoef ["Delete", 0];

    if (_limited) then {
        _zeus setVariable ["Addons", 0, true];
        _zeus setCuratorCoef ["Place", ZEUS_COEF_BLOCKED];
        _zeus setCuratorCoef ["Edit", ZEUS_COEF_BLOCKED];
        _zeus setCuratorCoef ["Destroy", ZEUS_COEF_BLOCKED];
    } else {
        _zeus setVariable ["Addons", 3, true];
        _zeus setCuratorCoef ["Place", 0];
        removeAllCuratorAddons _zeus;
    };

    GVAR(zeusByUid) set [_uid, _zeus];
};

_player assignCurator _zeus;

["KPLIB_command_event_zeusAssigned", [_zeus, _limited], _player] call CBA_fnc_targetEvent;
