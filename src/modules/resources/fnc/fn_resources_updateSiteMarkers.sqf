/*
    File: fn_resources_updateSiteMarkers.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_resources_event_productionChanged handler. Shows the facilities of every factory in its local marker text, as [SAF].

    Parameter(s):
        None

    Returns:
        Nothing
*/

#include "..\defines.hpp"

{
    _x params ["_sector", "_supplies", "_ammo", "_fuel", "_name"];

    private _facilities = (["S", "A", "F"] select {[_supplies, _ammo, _fuel] select (["S", "A", "F"] find _x)}) joinString "";
    _sector setMarkerTextLocal format ["%1 [%2]", _name, _facilities];
} forEach PGVAR(productionMarkers, []);
