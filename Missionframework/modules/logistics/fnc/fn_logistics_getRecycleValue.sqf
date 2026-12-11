/*
    File: fn_logistics_getRecycleValue.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Works out the resources that recycling the given object returns. Vehicles lose value with engine
        and hull damage, used ammunition and used fuel.

    Parameter(s):
        _object - Object to value [OBJECT, defaults to objNull]

    Returns:
        [supplies, ammo, fuel] [ARRAY]
*/

#include "..\defines.hpp"

params [
    ["_object", objNull, [objNull]]
];

private _type = typeOf _object;
private _typeLower = toLower _type;
private _ratios = [RECYCLE_DEFAULT_RATIO, RECYCLE_DEFAULT_RATIO, RECYCLE_DEFAULT_RATIO];

if !(
    _typeLower in KPLIB_b_deco_classes
    || {_typeLower in KPLIB_storageBuildings}
    || {_typeLower in KPLIB_upgradeBuildings}
    || {_type in KPLIB_ace_crates}
    || {_type in RECYCLE_FIXED_RATIO_CLASSES}
) then {
    private _getHealth = {
        private _damage = _object getHitPointDamage _this;

        if (isNil "_damage") then {1} else {1 - _damage}
    };
    private _health = "HitEngine" call _getHealth;

    if !(_type in boats_names) then {
        _health = _health * ("HitHull" call _getHealth);
    };

    private _rounds = 0;
    private _capacity = 0;

    {
        _x params ["_magazine", "_magazineRounds"];

        _rounds = _rounds + _magazineRounds;
        _capacity = _capacity + getNumber (configFile >> "CfgMagazines" >> _magazine >> "count");
    } forEach magazinesAmmo _object;

    _ratios = [_health, _rounds / (_capacity max 1), fuel _object];
};

private _value = [0, 0, 0];

if (_typeLower in KPLIB_o_allVeh_classes) then {
    _value = switch (true) do {
        case (_object isKindOf "Air"): {RECYCLE_VALUE_ENEMY_AIR};
        case (_object isKindOf "Tank"): {RECYCLE_VALUE_ENEMY_TANK};
        case (_object isKindOf "Car"): {RECYCLE_VALUE_ENEMY_CAR};
        default {[0, 0, 0]};
    };
} else {
    private _buildables = KPLIB_b_vehLight + KPLIB_b_vehHeavy + KPLIB_b_vehAir + KPLIB_b_vehStatic + KPLIB_b_vehSupport + KPLIB_b_objectsDeco;

    ([_buildables, _buildables findIf {(_x select 0) == _type}, []] call KPLIB_fnc_core_selectOrDefault) params ["", ["_supplies", 0], ["_ammo", 0], ["_fuel", 0]];
    _value = [_supplies, _ammo, _fuel] apply {_x * KPLIB_recycling_percentage};
};

[0, 1, 2] apply {round ((_value select _x) * (_ratios select _x))}
