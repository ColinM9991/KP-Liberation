/*
    File: fn_build_confirmBuild.sqf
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

private _editCart = GVAR(editCart);
private _validEdits = _editCart select { _x getVariable ["KPLIB_build_validPlacement", true]; };

private _invalidEditCount = (count _editCart) - (count _validEdits);
if (_invalidEditCount > 0) then {
    (format [localize "STR_BUILD_EDITS_OUTSIDE_AREA", _invalidEditCount]) call CBA_fnc_notify;
};

private _unhide = {
    params ["_source"];

    if (!isNull _source) then {
        _source hideObject false;
    };
};

private _moves = [];
private _removals = [];
private _pendingEdits = [];

{
    private _source = _x getVariable ["KPLIB_build_source", objNull];
    private _position = getPosWorld _x;
    private _vectorDirAndUp = [vectorDir _x, vectorUp _x];
    private _isRemoval = (_x getVariable ["KPLIB_build_editAction", "move"]) isEqualTo "remove";
    private _isUnchanged = ((getPosWorld _source) vectorDistance _position) < 0.01 && {[vectorDir _source, vectorUp _source] isEqualTo _vectorDirAndUp};

    if (isNull _source || {!_isRemoval && _isUnchanged}) then {
        continue;
    };

    if (_isRemoval) then {
        _removals pushBack _source;
        _position = [];
    } else {
        _moves pushBack [_source, _position, _vectorDirAndUp];
    };

    _pendingEdits pushBack _x;

    [
        {
            params ["_source", "_position"];

            isNull _source || {_position isNotEqualTo [] && {((getPosWorld _source) vectorDistance _position) < 0.1}}
        },
        _unhide,
        [_source, _position],
        BUILD_EDIT_UNHIDE_TIMEOUT,
        _unhide
    ] call CBA_fnc_waitUntilAndExecute;
} forEach _validEdits;

{
    _editCart deleteAt (_editCart find _x);
    deleteVehicle _x;
} forEach _pendingEdits;

[
    {
        _this params ["_buildItems", "_singleBuildEvent", "_moves", "_removals"];

        private _hasEdits = _moves isNotEqualTo [] || {_removals isNotEqualTo []};

        if (_buildItems isNotEqualTo []) then {
            ["KPLIB_build_event_buildConfirmed", [_buildItems, player, _singleBuildEvent]] call CBA_fnc_serverEvent;
        };

        if (_hasEdits) then {
            ["KPLIB_build_event_editsConfirmed", [_moves, _removals, player]] call CBA_fnc_serverEvent;
        };

        [_buildItems isNotEqualTo [] || _hasEdits] call KPLIB_fnc_build_end;
    },
    [_buildItems, _singleBuildEvent, _moves, _removals],
    5
] call CBA_fnc_execAfterNFrames;