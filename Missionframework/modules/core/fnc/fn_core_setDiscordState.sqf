/*
    File: fn_core_setDiscordState.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Updates the Discord rich presence state. Without a state, it shows the start base, the nearest FOB or the nearest sector, based on the player's location variables.

    Parameter(s):
        _state - State text [STRING, defaults to ""]

    Returns:
        Nothing
*/

params [
    ["_state", "", [""]]
];

if (_state isEqualTo "") then {
    private _fobName = player getVariable ["KPLIB_fobName", ""];
    private _nearSector = player getVariable ["KPLIB_nearSector", ""];

    _state = switch (true) do {
        case (player getVariable ["KPLIB_isNearStart", false]): {"Startbase"};
        case (_fobName isNotEqualTo ""): {_fobName};
        case (_nearSector isNotEqualTo ""): {markerText _nearSector};
        default {"In the field"};
    };
};

[
    ["UpdateState", _state]
] call (missionNamespace getVariable ["DiscordRichPresence_fnc_update", {}]);
