/*
    File: fn_build_confirmBuildServer.sqf
    Author: KP Liberation Dev Team - https://github.com/KillahPotatoes
    Date: 2026-01-25
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT
    
    Description:
        No description added yet.
    
    Parameter(s):
        _localVariable - Description [DATATYPE, defaults to DEFAULTVALUE]
    
    Returns:
        Function reached the end [BOOL]
*/
params [
	["_buildParams", [], [[]]],
	["_player", objNull, [objNull]],
	["_singleBuildEvent", [], [[]]]
];

if (isNull _player || {_buildParams isEqualTo []}) exitWith {};

private _toKey = {
    if (_this isEqualType "") then [{toLower _this}, {_this apply {toLower _x}}]
};

if (_singleBuildEvent isNotEqualTo []) exitWith {
    _singleBuildEvent params [["_eventName", "", [""]], ["_eventArgs", []]];
    (_buildParams select 0) params [
        ["_className", "", [""]],
        ["_position", [], [[]]],
        ["_vectorDirAndUp", [], [[]]]
    ];

    if (isNil "BUILD_cache_singleBuilds") then {
        BUILD_cache_singleBuilds = createHashMapFromArray [
            ["KPLIB_build_event_fobCreated", toLower KPLIB_b_fobBuilding],
            ["KPLIB_build_event_sectorStorageCreated", toLower KPLIB_b_smallStorage]
        ];
    };

    if ((BUILD_cache_singleBuilds getOrDefault [_eventName, ""]) isNotEqualTo (toLower _className)) exitWith {
        [format ["Rejected single build of %1 for %2 from %3", _className, _eventName, name _player], "BUILD"] call KPLIB_fnc_core_log;
    };

    private _vehicle = [_className, _position, _vectorDirAndUp] call KPLIB_fnc_build_buildItem;
    [_eventName, [_vehicle, _eventArgs, _player]] call CBA_fnc_localEvent;
};

private _fob = [getPosATL _player] call KPLIB_fnc_fob_getNearest;
if (_fob isEqualTo [] || {(_player distance2D _fob) > KPLIB_range_fob}) exitWith {};

if (isNil "BUILD_cache_prices") then {
    BUILD_cache_prices = createHashMap;
    {
        {
            BUILD_cache_prices set [(_x select 0) call _toKey, _x select [1, 3]];
        } forEach _x;
    } forEach KPLIB_buildList;
};

([_fob] call KPLIB_fnc_resources_getFobResources) params ["", "_supplies", "_ammo", "_fuel"];

private _unitCap = [] call KPLIB_fnc_resources_getUnitCap;
private _unitCount = ([] call KPLIB_fnc_resources_getUnitCount);
private _heliCount = ([] call KPLIB_fnc_resources_getHeliCount);
private _planeCount = ([] call KPLIB_fnc_resources_getPlaneCount);
private _totalSupplies = 0;
private _totalAmmo = 0;
private _totalFuel = 0;
private _skipped = 0;

{
    _x params [
        ["_className", "", ["", []]],
        ["_position", [], [[]]],
        ["_vectorDirAndUp", [], [[]]]
    ];

    private _price = BUILD_cache_prices getOrDefault [_className call _toKey, []];
    _price params [["_supplyCost", 0], ["_ammoCost", 0], ["_fuelCost", 0]];

    private _isSquad = _className isEqualType [];
    private _isUnit = _isSquad || {_className isKindOf "Man"};
    private _isAir = !_isSquad && {_className in KPLIB_b_air_classes} && {!([_className] call KPLIB_fnc_core_isClassUAV)};
    private _isPlane = _isAir && {_className isKindOf "Plane"};
    private _isHeli = _isAir && {_className isKindOf "Helicopter"};

    private _canBuild = !(
        _price isEqualTo []
        || {!(_position inArea [_fob, KPLIB_range_fob, KPLIB_range_fob])}
        || {([_className] call KPLIB_fnc_build_isSectorLocked) select 1}
        || {(_supplyCost > 0 && {(_totalSupplies + _supplyCost) > _supplies})
            || {_ammoCost > 0 && {(_totalAmmo + _ammoCost) > _ammo}}
            || {_fuelCost > 0 && {(_totalFuel + _fuelCost) > _fuel}}}
        || {_isUnit && {_unitCount >= _unitCap}}
        || {_isUnit && {!_isSquad} && {(count units group _player) >= KPLIB_param_maxSquadSize}}
        || {_isPlane && {_planeCount >= ([] call KPLIB_fnc_resources_getPlaneSlots)}}
        || {_isHeli && {_heliCount >= ([] call KPLIB_fnc_resources_getHeliSlots)}}
    );

    if (!_canBuild) then {
        _skipped = _skipped + 1;
        continue;
    };

    switch (true) do {
        case _isSquad: {
            private _group = createGroup [KPLIB_side_player, true];
            private _units = _className select [0, _unitCap - _unitCount];

            private _spawnPosition = ASLToAGL _position;

            [_group, _units apply {[_x, _spawnPosition]}, {
                params ["_unit"];

                ["KPLIB_build_event_itemBuilt", _unit] call CBA_fnc_localEvent;
            }, {
                [] call KPLIB_fnc_resources_updateCounts;
            }] call KPLIB_fnc_core_spawnUnits;

            _unitCount = _unitCount + count _units;
        };
        case _isUnit: {
            private _unit = [_className, ASLToAGL _position, group _player] call KPLIB_fnc_core_createManagedUnit;
            ["KPLIB_build_event_itemBuilt", _unit] call CBA_fnc_localEvent;

            _unitCount = _unitCount + 1;
        };
        default {
            [_className, _position, _vectorDirAndUp] call KPLIB_fnc_build_buildItem;

            if (_isPlane) then {_planeCount = _planeCount + 1};
            if (_isHeli) then {_heliCount = _heliCount + 1};
        };
    };

    _totalSupplies = _totalSupplies + _supplyCost;
    _totalAmmo = _totalAmmo + _ammoCost;
    _totalFuel = _totalFuel + _fuelCost;
} forEach _buildParams;

if (_totalSupplies > 0 || {_totalAmmo > 0} || {_totalFuel > 0}) then {
    [_fob, _totalSupplies, _totalAmmo, _totalFuel] call KPLIB_fnc_resources_consume;
} else {
    [] call KPLIB_fnc_resources_update;
};

[] call KPLIB_fnc_resources_updateCounts;

if (_skipped > 0) then {
    [format [localize "STR_BUILD_ITEMS_SKIPPED", _skipped]] remoteExecCall ["CBA_fnc_notify", _player];
};