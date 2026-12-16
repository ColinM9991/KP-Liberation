/*
    File: fn_build_buildItem.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-01-24
    Last Update: 2026-12-16
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Creates an individual recruit or a placed object on the server and announces successful creation.

    Parameter(s):
        _className - Preset class [STRING, defaults to ""]
        _position - World position [ARRAY, defaults to []]
        _orientation - Direction and up vectors [ARRAY, defaults to []]
        _group - Destination group for individual recruits [GROUP, defaults to grpNull]

    Returns:
        Created object or objNull on failure [OBJECT]
*/

params [
    ["_className", "", [""]],
    ["_position", [], [[]], 3],
    ["_orientation", [], [[]], 2],
    ["_group", grpNull, [grpNull]]
];

if (_className isEqualTo "" || {_position isEqualTo []} || {_orientation isEqualTo []}) exitWith {objNull};

private _isRecruit = _className isKindOf "Man";
private _object = if (_isRecruit) then [{
    if (isNull _group) exitWith {objNull};

    [_className, ASLToAGL _position, _group] call KPLIB_fnc_core_createManagedUnit
}, {
    createVehicle [_className, [0, 0, 0], [], 0, "CAN_COLLIDE"]
}];

if (isNull _object) exitWith {objNull};

if (!_isRecruit) then {
    _object setVectorDirAndUp _orientation;
    _object setPosWorld _position;

    if (_className in KPLIB_storageBuildings) then {
        _object setVariable ["KPLIB_storage_type", 0, true];
    };

    [_object] call KPLIB_fnc_core_clearCargo;

    if (unitIsUAV _object) then {
        [_object] call KPLIB_fnc_core_createPlayerCrew;
    };
};

["KPLIB_build_event_itemBuilt", _object] call CBA_fnc_localEvent;

_object
