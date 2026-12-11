/*
    File: fn_logistics_canRecycle.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks if the local player may recycle the given object: a built or enemy vehicle without crew,
        a decoration, a FOB storage area, an upgrade building or an ACE crate that stands in a FOB away
        from the start base and has nothing attached to it.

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
    _vehicleClasses = createHashMapFromArray ((
        KPLIB_b_light_classes + KPLIB_b_heavy_classes + KPLIB_b_air_classes
        + KPLIB_b_static_classes + KPLIB_b_support_classes + KPLIB_o_allVeh_classes
    ) apply {[_x, true]});
    SVAR(recyclableVehicles, _vehicleClasses);
};

private _type = toLower typeOf _object;

alive _object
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
    || {(typeOf _object) in KPLIB_ace_crates}
}
&& {
    ((attachedObjects _object) findIf {!isNull _x}) == -1
    || {(typeOf _object) == RECYCLE_ATTACHMENT_EXEMPT_CLASS}
}
&& {(_object distance2D startbase) > STARTBASE_SAFE_RADIUS}
&& {(_object distance2D ([] call KPLIB_fnc_fob_getNearest)) < KPLIB_range_fob}
&& {(getObjectType _object) >= 8}
