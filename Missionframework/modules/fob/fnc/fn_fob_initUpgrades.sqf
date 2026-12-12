/*
    File: fn_fob_initUpgrades.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_core_event_presetsLoaded handler. Resolves the building class of every registered upgrade and offers default buildings in the build menu.

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

private _classes = UPGRADE_CLASSES;

{
    _y params ["_variable", "", "_defaultClass", "_defaultCost"];

    if (isNil _variable && {_defaultClass isNotEqualTo ""}) then {
        missionNamespace setVariable [_variable, _defaultClass];
        KPLIB_b_objectsDeco = KPLIB_b_objectsDeco select {(_x select 0) isNotEqualTo _defaultClass};

        if ((KPLIB_b_vehSupport findIf {(_x select 0) isEqualTo _defaultClass}) isEqualTo -1) then {
            KPLIB_b_vehSupport pushBack ([_defaultClass] + _defaultCost);
        };
    };

    private _class = missionNamespace getVariable [_variable, ""];

    if (_class isNotEqualTo "") then {
        _classes set [[_class] call KPLIB_fnc_core_getConfigCase, _x];
    };
} forEach UPGRADE_TYPES;
