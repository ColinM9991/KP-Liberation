/*
    File: fn_core_clearTerrain.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Hides the trees, bushes and rocks around a position for every machine. Runs on the server.

    Parameter(s):
        _position  - Center of the clearance [POSITION, defaults to [0, 0, 0]]
        _radius    - Radius of the clearance [NUMBER, defaults to 0]

    Returns:
        Nothing
*/

{
    _x switchLight "OFF";
    _x hideObjectGlobal true;
    _x allowDamage false;
} forEach (_this call KPLIB_fnc_core_getClearableObjects);
