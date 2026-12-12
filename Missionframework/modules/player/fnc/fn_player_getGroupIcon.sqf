/*
    File: fn_player_getGroupIcon.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Gets the map icon for a group of the player side, by the vehicle its members crew.

    Parameter(s):
        _group - Group to get the icon for [GROUP, defaults to grpNull]

    Returns:
        Group icon classname [STRING]
*/

params [
    ["_group", grpNull, [grpNull]]
];

private _crewIndex = (units _group) findIf {
    private _vehicle = objectParent _x;

    !isNull _vehicle && {_x in [driver _vehicle, gunner _vehicle, commander _vehicle]}
};

if (_crewIndex isEqualTo -1) exitWith {"b_inf"};

private _class = typeOf (objectParent ((units _group) select _crewIndex));
private _lowerClass = toLower _class;

switch (true) do {
    case (_lowerClass in KPLIB_b_light_classes): {"b_motor_inf"};
    case (_lowerClass in KPLIB_b_heavy_classes): {"b_armor"};
    case (_lowerClass in KPLIB_b_air_classes): {"b_air"};
    case (_lowerClass in KPLIB_b_static_classes): {"b_mortar"};
    case (_lowerClass in KPLIB_b_support_classes): {"b_maint"};
    case ([_class] call KPLIB_fnc_core_isClassUAV): {"b_uav"};
    default {"b_inf"};
}
