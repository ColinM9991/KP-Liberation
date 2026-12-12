/*
    File: fn_campaign_getSectorsInRange.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the sectors within a radius of a position, nearest first. Uses the sector positions
        cached by KPLIB_fnc_campaign_initSectors, so the search itself runs in the engine.

    Parameter(s):
        _position - Position to look from [ARRAY, defaults to [0, 0, 0]]
        _radius - Radius to look in [NUMBER, defaults to 1000]

    Returns:
        Sector markers, nearest first [ARRAY of STRINGs]
*/

params [
    ["_position", [0, 0, 0], [[]], [2, 3]],
    ["_radius", 1000, [0]]
];

private _sectors = (KPLIB_sectors_positions inAreaArray [_position, _radius, _radius]) apply {
    [_x distance2D _position, KPLIB_sectors_byPosition get _x]
};

_sectors sort true;

_sectors apply {_x select 1}
