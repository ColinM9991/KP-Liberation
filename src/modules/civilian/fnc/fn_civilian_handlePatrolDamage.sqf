/*
    File: fn_civilian_handlePatrolDamage.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        HandleDamage handler of civilian traffic. Only players and the enemy can hurt it, accidents can not.

    Parameter(s):
        _unit - Damaged unit or vehicle [OBJECT]
        _selection - Damaged selection [STRING]
        _damage - New damage of the selection [NUMBER]
        _source - Unit that caused the damage [OBJECT]

    Returns:
        Damage to apply [NUMBER]
*/

params ["", "", "_damage", "_source"];

if !((side _source) in [KPLIB_side_player, KPLIB_side_enemy]) exitWith {0};

_damage
