/*
    File: fn_core_loadPresets.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Loads the selected player, enemy, resistance and civilian presets and removes classnames of mods that are not loaded.

    Parameter(s):
        None

    Returns:
        Nothing
*/

private _start = diag_tickTime;

private _presets = [
    ["players", KPLIB_presetPlayer, [
        "custom", "apex", "baf_mtp", "baf_des", "bwmod", "bwmod_des", "rhs_usaf_wdl", "rhs_usaf_des", "rhs_afrf", "gm_west",
        "gm_west_win", "gm_east", "gm_east_win", "csat", "csat_apex", "unsung", "cup_baf_desert", "cup_baf_woodland", "cup_usmc_desert", "cup_usmc_woodland",
        "cup_usa_desert", "cup_usa_woodland", "cup_cdf", "cup_acr_desert", "cup_acr_woodland", "cup_chdkz", "cup_sla", "cup_takistan", "sfp_wdl", "sfp_des",
        "enoch"
    ]],
    ["enemies", KPLIB_presetEnemy, [
        "custom", "apex", "rhs_afrf", "takistan", "islamic_state", "sla", "aaf", "nato", "gm_west", "gm_west_win",
        "gm_east", "gm_east_win", "unsung", "cup_sla", "cup_takistan", "cup_chdkz", "cup_afrf_msv", "cup_afrf_msv_modern", "cup_cdf", "cup_baf_desert",
        "cup_baf_woodland"
    ]],
    ["resistance", KPLIB_presetResistance, [
        "custom", "apex", "rhs_gref", "middle_eastern", "racs", "germany", "unsung", "cup_takistan", "cup_napa"
    ]],
    ["civilians", KPLIB_presetCivilians, [
        "custom", "apex", "middle_eastern", "rds_civ", "germany", "unsung", "cup_takistan", "cup_cherno"
    ]]
];

{
    _x params ["_folder", "_index", "_files"];

    private _file = format ["presets\%1\%2.sqf", _folder, [_files, _index, "custom"] call KPLIB_fnc_core_selectOrDefault];
    [format ["Loading %1", _file], "PRESETS"] call KPLIB_fnc_core_log;
    [] call compileScript [_file];
} forEach _presets;

["KPLIB_core_event_presetsLoaded", []] call CBA_fnc_localEvent;

{
    private _variable = _x;
    private _entries = (missionNamespace getVariable _variable) select {[_x select 0] call KPLIB_fnc_core_checkClass};

    {
        _x set [0, [_x select 0] call KPLIB_fnc_core_getConfigCase];
    } forEach _entries;

    missionNamespace setVariable [_variable, _entries];
} forEach [
    "KPLIB_b_infantry",
    "KPLIB_b_vehLight",
    "KPLIB_b_vehHeavy",
    "KPLIB_b_vehAir",
    "KPLIB_b_vehStatic",
    "KPLIB_b_objectsDeco",
    "KPLIB_b_vehSupport",
    "KPLIB_transportConfigs"
];

{
    private _variable = _x;
    private _classes = (missionNamespace getVariable _variable) select {[_x] call KPLIB_fnc_core_checkClass};

    missionNamespace setVariable [_variable, _classes apply {[_x] call KPLIB_fnc_core_getConfigCase}];
} forEach [
    "KPLIB_b_squadLight",
    "KPLIB_b_squadInf",
    "KPLIB_b_squadAT",
    "KPLIB_b_squadAA",
    "KPLIB_b_squadRecon",
    "KPLIB_b_squadPara",
    "KPLIB_b_vehToUnlock",
    "KPLIB_o_militiaInfantry",
    "KPLIB_o_militiaVehicles",
    "KPLIB_o_armyVehicles",
    "KPLIB_o_armyVehiclesLight",
    "KPLIB_o_battleGrpVehicles",
    "KPLIB_o_battleGrpVehiclesLight",
    "KPLIB_o_troopTransports",
    "KPLIB_o_helicopters",
    "KPLIB_o_planes",
    "KPLIB_r_units",
    "KPLIB_r_vehicles",
    "KPLIB_c_units",
    "KPLIB_c_vehicles",
    "KPLIB_aiResupplySources"
];

{
    missionNamespace setVariable [_x, [missionNamespace getVariable [_x, ""]] call KPLIB_fnc_core_getConfigCase];
} forEach [
    "KPLIB_b_fobBuilding", "KPLIB_b_fobBox", "KPLIB_b_fobTruck", "KPLIB_b_arsenal", "KPLIB_b_mobileRespawn", "KPLIB_b_potato01",
    "KPLIB_b_smallStorage", "KPLIB_b_largeStorage", "KPLIB_b_logiStation", "KPLIB_b_airControl", "KPLIB_b_slotHeli", "KPLIB_b_slotPlane",
    "KPLIB_b_crateSupply", "KPLIB_b_crateAmmo", "KPLIB_b_crateFuel",
    "KPLIB_o_officer", "KPLIB_o_squadLeader", "KPLIB_o_teamLeader", "KPLIB_o_sentry", "KPLIB_o_rifleman", "KPLIB_o_riflemanLAT",
    "KPLIB_o_grenadier", "KPLIB_o_machinegunner", "KPLIB_o_heavyGunner", "KPLIB_o_marksman", "KPLIB_o_sharpshooter", "KPLIB_o_sniper",
    "KPLIB_o_atSpecialist", "KPLIB_o_aaSpecialist", "KPLIB_o_medic", "KPLIB_o_engineer"
];

{
    _x params ["_variable", "_fallback"];

    if ((missionNamespace getVariable [_variable, []]) isEqualTo []) then {
        missionNamespace setVariable [_variable, _fallback];
        [format ["%1 is empty, using %2", _variable, _fallback], "PRESETS"] call KPLIB_fnc_core_log;
    };
} forEach [
    ["KPLIB_o_armyVehiclesLight", KPLIB_o_armyVehicles],
    ["KPLIB_o_militiaVehicles", KPLIB_o_armyVehiclesLight],
    ["KPLIB_o_militiaInfantry", [KPLIB_o_rifleman, KPLIB_o_riflemanLAT, KPLIB_o_grenadier, KPLIB_o_machinegunner] select {_x isNotEqualTo ""}]
];

[] call KPLIB_fnc_core_buildClassCollections;

[format ["Presets loaded in %1 seconds", diag_tickTime - _start], "PRESETS"] call KPLIB_fnc_core_log;
