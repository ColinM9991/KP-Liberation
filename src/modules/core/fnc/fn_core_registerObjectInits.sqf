/*
    File: fn_core_registerObjectInits.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Applies the KPLIB_objectInits entries to every object of their classes, now and later, on this machine.

    Parameter(s):
        None

    Returns:
        Nothing
*/

private _registered = createHashMap;

{
    _x params ["_classes", "", ["_inheritance", false]];

    {
        private _key = [_x, _inheritance];

        if (_x isNotEqualTo "" && {!(_key in _registered)}) then {
            _registered set [_key, true];
            [_x, "InitPost", {[_this select 0] call KPLIB_fnc_core_applyObjectInits;}, _inheritance, [], true] call CBA_fnc_addClassEventHandler;
        };
    } forEach _classes;
} forEach KPLIB_objectInits;
