/*
    File: fn_campaign_initSectors.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Sorts the sector and spawn point markers of the map into the sector registry.

    Parameter(s):
        None

    Returns:
        Nothing
*/

KPLIB_sectors_airSpawn = [];
KPLIB_sectors_all = [];
KPLIB_sectors_byPosition = createHashMap;
KPLIB_sectors_capital = [];
KPLIB_sectors_city = [];
KPLIB_sectors_factory = [];
KPLIB_sectors_military = [];
KPLIB_sectors_positions = [];
KPLIB_sectors_spawn = [];
KPLIB_sectors_tower = [];
KPLIB_sectors_types = createHashMap;

{
    switch (true) do {
        case (_x find "bigtown" == 0): {KPLIB_sectors_capital pushBack _x;};
        case (_x find "capture" == 0): {KPLIB_sectors_city pushBack _x;};
        case (_x find "factory" == 0): {KPLIB_sectors_factory pushBack _x;};
        case (_x find "military" == 0): {KPLIB_sectors_military pushBack _x;};
        case (_x find "tower" == 0): {KPLIB_sectors_tower pushBack _x;};
        case (_x find "opfor_airspawn" == 0): {KPLIB_sectors_airSpawn pushBack _x;};
        case (_x find "opfor_point" == 0): {KPLIB_sectors_spawn pushBack _x;};
    };
} forEach allMapMarkers;

KPLIB_sectors_all = KPLIB_sectors_capital + KPLIB_sectors_city + KPLIB_sectors_factory + KPLIB_sectors_military + KPLIB_sectors_tower;
KPLIB_sectors_byPosition = createHashMapFromArray (KPLIB_sectors_all apply {[markerPos _x, _x]});
KPLIB_sectors_positions = keys KPLIB_sectors_byPosition;

{
    _x params ["_type", "_sectors"];

    {
        KPLIB_sectors_types set [_x, _type];
    } forEach _sectors;
} forEach [
    ["capital", KPLIB_sectors_capital],
    ["city", KPLIB_sectors_city],
    ["factory", KPLIB_sectors_factory],
    ["military", KPLIB_sectors_military],
    ["tower", KPLIB_sectors_tower]
];

if (isServer) then {
    {
        _x setMarkerText format ["%1 %2", markerText _x, mapGridPosition (markerPos _x)];
    } forEach KPLIB_sectors_tower;
};
