/*
    File: fn_civilian_addIedHitHandler.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-17
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Reports hits on a command IED or VBIED to the server so it can be set off by gunfire.

    Parameter(s):
        _charge - Charge [OBJECT, defaults to objNull]

    Returns:
        Nothing
*/

params [
    ["_charge", objNull, [objNull]]
];

if (isNull _charge || {(_charge getVariable ["KPLIB_civilian_iedHitHandler", -1]) isNotEqualTo -1}) exitWith {};

private _handler = _charge addEventHandler ["HitPart", {
    private _damage = 0;
    private _isExplosive = false;

    {
        _x params ["", "", "", "", "", "", ["_ammo", [], [[]]]];
        _ammo params [["_hit", 0, [0]], "", "", ["_explosive", 0, [0]]];

        _damage = _damage + _hit;

        if (_explosive > 0) then {
            _isExplosive = true;
        };
    } forEach _this;

    private _target = (_this select 0) param [0, objNull];

    ["KPLIB_civilian_event_iedHit", [_target, _damage, _isExplosive]] call CBA_fnc_serverEvent;
}];

_charge setVariable ["KPLIB_civilian_iedHitHandler", _handler];
