/*
    File: fn_core_buildClassCollections.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Builds the derived classname collections from the loaded presets.

    Parameter(s):
        None

    Returns:
        Nothing
*/

private _toSet = {createHashMapFromArray (_this apply {[_x, true]})};

KPLIB_b_allSquads = [
    [KPLIB_b_squadLight, 200, 0, 0],
    [KPLIB_b_squadInf, 300, 0, 0],
    [KPLIB_b_squadAT, 200, 250, 0],
    [KPLIB_b_squadAA, 200, 250, 0],
    [KPLIB_b_squadRecon, 250, 0, 0],
    [KPLIB_b_squadPara, 200, 0, 0]
];

KPLIB_b_squadNames = [
    "STR_LIGHT_RIFLE_SQUAD",
    "STR_RIFLE_SQUAD",
    "STR_AT_SQUAD",
    "STR_AA_SQUAD",
    "STR_RECON_SQUAD",
    "STR_PARA_SQUAD"
] apply {localize _x};

private _lightClasses = KPLIB_b_vehLight apply {_x select 0};
private _heavyClasses = KPLIB_b_vehHeavy apply {_x select 0};
private _airClasses = KPLIB_b_vehAir apply {_x select 0};
private _staticClasses = KPLIB_b_vehStatic apply {_x select 0};
private _supportClasses = KPLIB_b_vehSupport apply {_x select 0};

KPLIB_b_light_classes = _lightClasses call _toSet;
KPLIB_b_heavy_classes = _heavyClasses call _toSet;
KPLIB_b_air_classes = _airClasses call _toSet;
KPLIB_b_static_classes = _staticClasses call _toSet;
KPLIB_b_support_classes = _supportClasses call _toSet;
KPLIB_b_deco_classes = (KPLIB_b_objectsDeco apply {_x select 0}) call _toSet;
KPLIB_b_allVeh_classes = (_lightClasses + _heavyClasses + _airClasses + _staticClasses + _supportClasses) call _toSet;
KPLIB_transport_classes = KPLIB_transportConfigs apply {_x select 0};
KPLIB_transportConfigMap = createHashMapFromArray (KPLIB_transportConfigs apply {[_x select 0, _x]});

KPLIB_o_squadStd = [KPLIB_o_squadLeader, KPLIB_o_medic, KPLIB_o_machinegunner, KPLIB_o_heavyGunner, KPLIB_o_medic, KPLIB_o_marksman, KPLIB_o_grenadier, KPLIB_o_riflemanLAT];
KPLIB_o_squadInf = [KPLIB_o_squadLeader, KPLIB_o_medic, KPLIB_o_machinegunner, KPLIB_o_heavyGunner, KPLIB_o_heavyGunner, KPLIB_o_marksman, KPLIB_o_sharpshooter, KPLIB_o_sniper];
KPLIB_o_squadTank = [KPLIB_o_squadLeader, KPLIB_o_medic, KPLIB_o_machinegunner, KPLIB_o_riflemanLAT, KPLIB_o_riflemanLAT, KPLIB_o_atSpecialist, KPLIB_o_atSpecialist, KPLIB_o_atSpecialist];
KPLIB_o_squadAir = [KPLIB_o_squadLeader, KPLIB_o_medic, KPLIB_o_machinegunner, KPLIB_o_riflemanLAT, KPLIB_o_riflemanLAT, KPLIB_o_aaSpecialist, KPLIB_o_aaSpecialist, KPLIB_o_aaSpecialist];

KPLIB_buildList = [KPLIB_b_infantry, KPLIB_b_vehLight, KPLIB_b_vehHeavy, KPLIB_b_vehAir, KPLIB_b_vehStatic, KPLIB_b_objectsDeco, KPLIB_b_vehSupport, KPLIB_b_allSquads];
KPLIB_crates = [KPLIB_b_crateSupply, KPLIB_b_crateAmmo, KPLIB_b_crateFuel];
KPLIB_airSlots = [KPLIB_b_slotHeli, KPLIB_b_slotPlane];
KPLIB_storageBuildings = [KPLIB_b_smallStorage, KPLIB_b_largeStorage];
KPLIB_upgradeBuildings = [KPLIB_b_logiStation, KPLIB_b_airControl, KPLIB_b_slotHeli, KPLIB_b_slotPlane];
KPLIB_aiResupplySources = KPLIB_aiResupplySources + [KPLIB_b_mobileRespawn, KPLIB_b_potato01, KPLIB_b_arsenal];

private _potatoIsAir = KPLIB_b_potato01 isKindOf "Air";
private _opforLandVehicles = KPLIB_o_militiaVehicles
    + KPLIB_o_armyVehicles
    + KPLIB_o_armyVehiclesLight
    + KPLIB_o_battleGrpVehicles
    + KPLIB_o_battleGrpVehiclesLight
    + KPLIB_o_troopTransports;
private _opforAirVehicles = KPLIB_o_helicopters + KPLIB_o_planes;

KPLIB_allLandVeh_classes = (
    ([[], [KPLIB_b_potato01]] select _potatoIsAir)
    + _opforLandVehicles
    + _lightClasses
    + _heavyClasses
    + (_supportClasses select {_x isKindOf "Car" || {_x isKindOf "Tank"}})
) call _toSet;

KPLIB_allAirVeh_classes = (
    ([[], [KPLIB_b_potato01]] select _potatoIsAir)
    + _opforAirVehicles
    + _airClasses
    + (_supportClasses select {_x isKindOf "Air"})
) call _toSet;

KPLIB_o_allVeh_classes = (_opforLandVehicles + _opforAirVehicles) call _toSet;

KPLIB_o_inf_classes = [
    KPLIB_o_sentry, KPLIB_o_rifleman, KPLIB_o_grenadier, KPLIB_o_squadLeader, KPLIB_o_teamLeader, KPLIB_o_marksman, KPLIB_o_machinegunner, KPLIB_o_heavyGunner,
    KPLIB_o_medic, KPLIB_o_riflemanLAT, KPLIB_o_atSpecialist, KPLIB_o_aaSpecialist, KPLIB_o_officer, KPLIB_o_sharpshooter, KPLIB_o_sniper, KPLIB_o_engineer
];

KPLIB_militaryAlphabet = ["Alpha", "Bravo", "Charlie", "Delta", "Echo", "Foxtrot", "Golf", "Hotel", "India", "Juliet", "Kilo", "Lima", "Mike", "November", "Oscar", "Papa", "Quebec", "Romeo", "Sierra", "Tango", "Uniform", "Victor", "Whiskey", "X-Ray", "Yankee", "Zulu"];

markers_reset = [99999, 99999, 0];
zeropos = [0, 0, 0];
KPLIB_sarWreck = "Land_Wreck_Heli_Attack_01_F";
KPLIB_sarFire = "test_EmptyObjectForFireBig";
