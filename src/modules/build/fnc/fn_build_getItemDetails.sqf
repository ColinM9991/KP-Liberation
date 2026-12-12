/*
    File: fn_build_getItemDetails.sqf
    Author: KP Liberation Dev Team - https://github.com/KillahPotatoes
    Date: 2026-01-20
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT
    
    Description:
        No description added yet.
    
    Parameter(s):
        _localVariable - Description [DATATYPE, defaults to DEFAULTVALUE]
    
    Returns:
        Function reached the end [BOOL]
*/

params[
    ["_className", "", [[], ""]],
    ["_itemIndex", -1, [-1]]    
];

private _getItemDisplayName = {
    switch (_className) do {
        case KPLIB_b_fobBox: {localize "STR_FOBBOX";};
        case KPLIB_b_arsenal: {if (KPLIB_param_mobileArsenal) then [{localize "STR_ARSENAL_BOX"}, {getText (configFile >> "cfgVehicles" >> _className >> "displayName")}];};
        case KPLIB_b_mobileRespawn: {if (KPLIB_param_mobileRespawn) then [{localize "STR_RESPAWN_TRUCK"}, {getText (configFile >> "cfgVehicles" >> _className >> "displayName")}];};
        case KPLIB_b_fobTruck: {localize "STR_FOBTRUCK";};
        case "Flag_White_F": {localize "STR_INDIV_FLAG";};
        case KPLIB_b_smallStorage: {localize "STR_SMALL_STORAGE";};
        case KPLIB_b_largeStorage: {localize "STR_LARGE_STORAGE";};
        case KPLIB_b_slotHeli: {localize "STR_HELI_SLOT";};
        case KPLIB_b_slotPlane: {localize "STR_PLANE_SLOT";};
        default {
            private _upgradeTitle = [_className] call KPLIB_fnc_fob_getUpgradeTitle;

            [_upgradeTitle, getText (configFile >> "cfgVehicles" >> _className >> "displayName")] select (_upgradeTitle isEqualTo "")
        };
    };
};

private _displayName = "";
private _icon = "";

if(_className isEqualType []) then { 
    if (_itemIndex isEqualTo -1) then {
        _itemIndex = KPLIB_b_allSquads findIf {(_x select 0) isEqualTo _className};
    };
    _displayName = KPLIB_b_squadNames select _itemIndex;
} else {
    _displayName = [_className] call _getItemDisplayName;
    _icon = getText (configFile >> "CfgVehicles" >> _className >> "icon");
    if (isText (configFile >> "CfgVehicleIcons" >> _icon)) then 
    {
        _icon = getText (configFile >> "CfgVehicleIcons" >> _icon);
    };
};

[_displayName, _icon]