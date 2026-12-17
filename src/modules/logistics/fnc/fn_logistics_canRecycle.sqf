/*
    File: fn_logistics_canRecycle.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Checks if the player and object are eligible for recycling at the same FOB.

    Parameter(s):
        _object - Object to check [OBJECT, defaults to objNull]
        _player - Requesting player [OBJECT, defaults to objNull]
        _fob - Nearest FOB position [ARRAY, defaults to []]

    Returns:
        Object can be recycled [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_object", objNull, [objNull]],
    ["_player", objNull, [objNull]],
    ["_fob", [], [[]]]
];

if (
    !alive _player
    || {!isNull objectParent _player}
    || {_fob isEqualTo []}
    || {(_player distance2D _fob) >= KPLIB_range_fob}
    || {(_object distance2D _fob) >= KPLIB_range_fob}
) exitWith {false};

private _vehicleClasses = GVAR(recyclableVehicles);

if (isNil "_vehicleClasses") then {
    _vehicleClasses = createHashMap;
    _vehicleClasses merge KPLIB_b_allVeh_classes;
    _vehicleClasses merge KPLIB_o_allVeh_classes;
    SVAR(recyclableVehicles, _vehicleClasses);
};

private _type = typeOf _object;

alive _object
&& {!(_object getVariable ["KPLIB_logistics_recycled", false])}
&& {(getObjectType _object) >= 8}
&& {
    (
        _type in _vehicleClasses
        && {((crew _object) findIf {alive _x}) isEqualTo -1 || {unitIsUAV _object}}
        && {(locked _object) in [0, 1]}
    )
    || {_type in KPLIB_b_deco_classes}
    || {_type in KPLIB_storageBuildings && {(_object getVariable ["KPLIB_storage_type", -1]) isEqualTo 0}}
    || {_type in KPLIB_upgradeBuildings}
    || {_type in KPLIB_ace_crates}
}
&& {
    ((attachedObjects _object) findIf {!isNull _x}) isEqualTo -1
    || {_type isEqualTo RECYCLE_ATTACHMENT_EXEMPT_CLASS}
}
&& {(_object distance2D startbase) > STARTBASE_SAFE_RADIUS}
