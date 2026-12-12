/*
    File: fn_logistics_canRecycle.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks if the local player may recycle the given object.

    Parameter(s):
        _object - Object to check [OBJECT, defaults to objNull]

    Returns:
        Object can be recycled [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_object", objNull, [objNull]]
];

private _vehicleClasses = GVAR(recyclableVehicles);

if (isNil "_vehicleClasses") then {
    _vehicleClasses = createHashMap;
    _vehicleClasses merge KPLIB_b_allVeh_classes;
    _vehicleClasses merge KPLIB_o_allVeh_classes;
    SVAR(recyclableVehicles, _vehicleClasses);
};

private _type = typeOf _object;

alive _object
&& {(getObjectType _object) >= 8}
&& {(player getVariable ["KPLIB_fobDist", 99999]) < KPLIB_range_fob}
&& {
    (
        _type in _vehicleClasses
        && {((crew _object) findIf {alive _x}) == -1 || {unitIsUAV _object}}
        && {(locked _object) in [0, 1]}
    )
    || {_type in KPLIB_b_deco_classes}
    || {_type in KPLIB_storageBuildings && {(_object getVariable ["KPLIB_storage_type", -1]) == 0}}
    || {_type in KPLIB_upgradeBuildings}
    || {_type in KPLIB_ace_crates}
}
&& {
    ((attachedObjects _object) findIf {!isNull _x}) == -1
    || {_type == RECYCLE_ATTACHMENT_EXEMPT_CLASS}
}
&& {(_object distance2D startbase) > STARTBASE_SAFE_RADIUS}
&& {(_object distance2D ([] call KPLIB_fnc_fob_getNearest)) < KPLIB_range_fob}
