/*
    File: fn_civilian_requestPopulation.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        KPLIB_campaign_event_sectorActivated handler on the server. Asks a headless client or the server to populate the sector.

    Parameter(s):
        _sector - Activated sector [STRING, defaults to ""]

    Returns:
        Nothing
*/

params [
    ["_sector", "", [""]]
];

private _headlessClient = [] call KPLIB_fnc_core_getLessLoadedHC;

if (isNull _headlessClient) exitWith {
    ["KPLIB_civilian_event_populationRequested", [_sector]] call CBA_fnc_localEvent;
};

["KPLIB_civilian_event_populationRequested", [_sector], _headlessClient] call CBA_fnc_targetEvent;
