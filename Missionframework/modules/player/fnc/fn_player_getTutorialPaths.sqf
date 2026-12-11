/*
    File: fn_player_getTutorialPaths.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Lists the paths of the commander tutorial that still have something to teach: "fob" until
        there is a FOB or a captured sector, "factory" until a factory is captured.

    Parameter(s):
        None

    Returns:
        Open paths [ARRAY]
*/

private _sectors = [] call KPLIB_fnc_campaign_getPlayerSectors;
private _paths = [];

if (([] call KPLIB_fnc_fob_getFobs) isEqualTo [] && {_sectors isEqualTo []}) then {
    _paths pushBack "fob";
};

if ((_sectors arrayIntersect KPLIB_sectors_factory) isEqualTo []) then {
    _paths pushBack "factory";
};

_paths
