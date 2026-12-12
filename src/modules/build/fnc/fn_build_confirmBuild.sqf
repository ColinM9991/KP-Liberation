/*
    File: fn_build_confirmBuild.sqf
    Author: KP Liberation Dev Team - https://github.com/KillahPotatoes
    Date: 2026-01-24
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT
    
    Description:
        No description added yet.
    
    Parameter(s):
        _localVariable - Description [DATATYPE, defaults to DEFAULTVALUE]
    
    Returns:
        Function reached the end [BOOL]
*/

#include "..\defines.hpp"

private _buildCart = GVAR(buildCart);
private _isSingleBuild = GVAR(isSingleBuild);
private _singleBuildEvent = GVAR(singleBuildEvent);

if (_isSingleBuild && {_buildCart isEqualTo []} && {GVAR(isBuilding)}) then {
    _buildCart pushBack GVAR(cursorObject);
    SVAR(cursorObject, objNull);
    SVAR(isBuilding, false);
};

private _validItems = _buildCart select { _x getVariable ["KPLIB_build_validPlacement", true]; };

if (_isSingleBuild && {_validItems isEqualTo []}) exitWith {
    (localize "STR_BUILD_INVALID_PLACEMENT") call CBA_fnc_notify;
};

private _invalidCount = (count _buildCart) - (count _validItems);
if (_invalidCount > 0) then {
    (format [localize "STR_BUILD_ITEMS_OUTSIDE_AREA", _invalidCount]) call CBA_fnc_notify;
};

private _buildItems = _validItems apply {
    private _data = [_x getVariable ["KPLIB_build_className", typeOf _x], getPosWorld _x, [vectorDir _x, vectorUp _x]];

	deleteVehicle _x;

    _data
};

[
    {
        _this params ["_buildItems", "_singleBuildEvent"];

        if (_buildItems isNotEqualTo []) then {
            ["KPLIB_build_event_buildConfirmed", [_buildItems, player, _singleBuildEvent]] call CBA_fnc_serverEvent;
        };

        [_buildItems isNotEqualTo []] call KPLIB_fnc_build_end;
    },
    [_buildItems, _singleBuildEvent],
    5
] call CBA_fnc_execAfterNFrames;