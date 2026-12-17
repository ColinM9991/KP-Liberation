/*
    File: fn_civilian_handleIedHit.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-17
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sets off an armed IED charge that took enough gunfire or an explosive hit.

    Parameter(s):
        _charge - Charge that was hit [OBJECT, defaults to objNull]
        _damage - Hit value of the projectiles [NUMBER, defaults to 0]
        _isExplosive - An explosive projectile hit it [BOOL, defaults to false]

    Returns:
        Nothing
*/

#include "..\defines.hpp"

params [
    ["_charge", objNull, [objNull]],
    ["_damage", 0, [0]],
    ["_isExplosive", false, [false]]
];

if (isNull _charge || {!(_charge getVariable ["KPLIB_civilian_iedProp", false])}) exitWith {};

private _site = _charge getVariable ["KPLIB_civilian_iedSite", locationNull];

if (isNull _site || {!(_charge in (_site getVariable ["charges", []]))}) exitWith {};

private _total = (_charge getVariable ["KPLIB_civilian_iedDamage", 0]) + _damage;

_charge setVariable ["KPLIB_civilian_iedDamage", _total];

if (_isExplosive || {_total >= IED_SHOT_THRESHOLD}) then {
    [_site, _charge] call KPLIB_fnc_civilian_detonateIed;
};
