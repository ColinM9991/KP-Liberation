/*
    File: fn_resources_isProducing.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Tells if the production site of a sector has been set to produce a resource.

    Parameter(s):
        _sector - Sector marker [STRING, defaults to ""]

    Returns:
        Sector produces a resource [BOOL]
*/

#include "..\defines.hpp"

params [
    ["_sector", "", [""]]
];

private _production = [] call KPLIB_fnc_resources_getProduction;
private _index = _production findIf {(_x select PRODUCTION_SECTOR) isEqualTo _sector};

_index > -1 && {((_production select _index) select PRODUCTION_RESOURCE) < PRODUCTION_RESOURCE_NONE}
