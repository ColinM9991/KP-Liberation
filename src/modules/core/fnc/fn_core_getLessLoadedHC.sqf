/*
    File: fn_core_getLessLoadedHC.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the headless client that currently owns the fewest units.

    Parameter(s):
        None

    Returns:
        Headless client, or objNull when none is connected [OBJECT]
*/

private _headlessClients = entities "HeadlessClient_F";

if (_headlessClients isEqualTo []) exitWith {objNull};

private _loads = _headlessClients apply {
    private _owner = owner _x;
    {(owner _x) isEqualTo _owner} count allUnits
};

_headlessClients select (_loads find (selectMin _loads))
