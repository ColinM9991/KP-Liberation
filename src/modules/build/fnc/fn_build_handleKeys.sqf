/*
    File: fn_build_handleKeys.sqf
    Author: KP Liberation Dev Team - https://github.com/KillahPotatoes
    Date: 2026-01-23
    Last Update: 2026-12-13
    License: MIT License - http://www.opensource.org/licenses/MIT
    
    Description:
        No description added yet.
    
    Parameter(s):
        _localVariable - Description [DATATYPE, defaults to DEFAULTVALUE]
    
    Returns:
        Function reached the end [BOOL]
*/

#include "..\ui\defines.hpp"
#include "..\defines.hpp"

params [
	["_isKeyDownEvent", false, [false]],
	["_args", [], [], 5]
];

_args params ["_displayOrControl", "_key", "_shift", "_ctrl", "_alt"];

if (!_isKeyDownEvent) exitWith {};

switch (_key) do {
    case BUILD_KEY_CONFIRM;
    case BUILD_KEY_CONFIRM_ALT: {
        if (!GVAR(isSingleBuild)) exitWith {false};

        [] call KPLIB_fnc_build_confirmBuild;

        true
    };
    case BUILD_KEY_NVG: { // NVGs
        private _value = !GVAR(cameraUseNvg);
        camUseNVG _value;

        SVAR(cameraUseNvg, _value);

        true
    };
    case BUILD_KEY_REMOVE: { // Cancel build for currently selected build item, or delete existing item
        if (GVAR(isSingleBuild)) exitWith {false};
        if (_ctrl && {GVAR(isBuilding)}) exitWith {false};

        private _cursorObject = GVAR(cursorObject);
        if (isNull _cursorObject) then {
            private _cartRow = lnbCurSelRow (GVAR(display) displayCtrl BUILD_CART_IDC);
            _cursorObject = [GVAR(buildCart), _cartRow, objNull] call KPLIB_fnc_core_selectOrDefault;
        };
        if (isNull _cursorObject) then {
            private _editRow = lnbCurSelRow (GVAR(display) displayCtrl BUILD_EDIT_IDC);
            _cursorObject = [GVAR(editCart), _editRow, objNull] call KPLIB_fnc_core_selectOrDefault;
        };
        if (isNull _cursorObject) exitWith {false};

        if (!(GVAR(isBuilding))) then {
            // Clone an existing object
            if (_ctrl) exitWith {
                private _className = _cursorObject getVariable ["KPLIB_build_className", typeOf _cursorObject];
                private _itemData = [_className] + (_cursorObject getVariable ["KPLIB_buildPrice", [_className] call KPLIB_fnc_core_getBuildCost]);
                if (!(_itemData call KPLIB_fnc_build_canBuildItem)) exitWith {};

                private _object = _itemData call KPLIB_fnc_build_createObject;
                _object setVectorDirAndUp [vectorDir _cursorObject, vectorUp _cursorObject];
                
                SVAR(isBuilding, true);
                SVAR(cursorObject, vehicle _object);

                true
            };

            if (_cursorObject in GVAR(editableObjects)) exitWith {
                [_cursorObject, "remove"] call KPLIB_fnc_build_editObject;
                SVAR(cursorObject, objNull);
            };

            if (_cursorObject in GVAR(editCart)) exitWith {
                [_cursorObject] call KPLIB_fnc_build_revertEdit;
            };

            ["KPLIB_build_event_objectRemoved", _cursorObject] call CBA_fnc_localEvent;

            deleteVehicle _cursorObject;
        } else {
            deleteVehicle _cursorObject;

            SVAR(isBuilding, false);
            SVAR(cursorObject, objNull);
        };

        true
    };
    case BUILD_KEY_VECTOR: {
        private _isVectorEnabled = !GVAR(isVectorMode);
        private _content = localize (if(_isVectorEnabled) then [{"STR_BUILD_VECTOR_MODE_ENABLED"}, {"STR_BUILD_VECTOR_MODE_DISABLED"}]);

        SVAR(isVectorMode, _isVectorEnabled);

        _content call CBA_fnc_notify;
        true
    };
    case BUILD_KEY_CANCEL: {
        [] call KPLIB_fnc_build_end;

        true
    };
    default {
        false
    };
}