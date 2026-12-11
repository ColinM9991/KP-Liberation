/*
    File: fn_core_buildClassCollections.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Builds the derived classname collections from the loaded presets.
        Classnames are lowercased so that `in` checks, which are case sensitive, match.

    Parameter(s):
        None

    Returns:
        Nothing
*/

private _lower = {_this apply {toLower _x}};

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

KPLIB_b_inf_classes = KPLIB_b_infantry apply {toLower (_x select 0)};
KPLIB_b_light_classes = KPLIB_b_vehLight apply {toLower (_x select 0)};
KPLIB_b_heavy_classes = KPLIB_b_vehHeavy apply {toLower (_x select 0)};
KPLIB_b_air_classes = KPLIB_b_vehAir apply {toLower (_x select 0)};
KPLIB_b_static_classes = KPLIB_b_vehStatic apply {toLower (_x select 0)};
KPLIB_b_deco_classes = KPLIB_b_objectsDeco apply {toLower (_x select 0)};
KPLIB_b_support_classes = KPLIB_b_vehSupport apply {toLower (_x select 0)};
KPLIB_transport_classes = KPLIB_transportConfigs apply {toLower (_x select 0)};

KPLIB_b_inf_classes append ((KPLIB_b_squadLight + KPLIB_b_squadInf + KPLIB_b_squadAT + KPLIB_b_squadAA + KPLIB_b_squadRecon + KPLIB_b_squadPara) call _lower);
KPLIB_b_inf_classes = KPLIB_b_inf_classes arrayIntersect KPLIB_b_inf_classes;

KPLIB_o_squadStd = [KPLIB_o_squadLeader, KPLIB_o_medic, KPLIB_o_machinegunner, KPLIB_o_heavyGunner, KPLIB_o_medic, KPLIB_o_marksman, KPLIB_o_grenadier, KPLIB_o_riflemanLAT];
KPLIB_o_squadInf = [KPLIB_o_squadLeader, KPLIB_o_medic, KPLIB_o_machinegunner, KPLIB_o_heavyGunner, KPLIB_o_heavyGunner, KPLIB_o_marksman, KPLIB_o_sharpshooter, KPLIB_o_sniper];
KPLIB_o_squadTank = [KPLIB_o_squadLeader, KPLIB_o_medic, KPLIB_o_machinegunner, KPLIB_o_riflemanLAT, KPLIB_o_riflemanLAT, KPLIB_o_atSpecialist, KPLIB_o_atSpecialist, KPLIB_o_atSpecialist];
KPLIB_o_squadAir = [KPLIB_o_squadLeader, KPLIB_o_medic, KPLIB_o_machinegunner, KPLIB_o_riflemanLAT, KPLIB_o_riflemanLAT, KPLIB_o_aaSpecialist, KPLIB_o_aaSpecialist, KPLIB_o_aaSpecialist];

KPLIB_buildList = [KPLIB_b_infantry, KPLIB_b_vehLight, KPLIB_b_vehHeavy, KPLIB_b_vehAir, KPLIB_b_vehStatic, KPLIB_b_objectsDeco, KPLIB_b_vehSupport, KPLIB_b_allSquads];
KPLIB_crates = [KPLIB_b_crateSupply, KPLIB_b_crateAmmo, KPLIB_b_crateFuel] call _lower;
KPLIB_airSlots = [KPLIB_b_slotHeli, KPLIB_b_slotPlane] call _lower;
KPLIB_storageBuildings = [KPLIB_b_smallStorage, KPLIB_b_largeStorage] call _lower;
KPLIB_upgradeBuildings = [KPLIB_b_logiStation, KPLIB_b_airControl, KPLIB_b_slotHeli, KPLIB_b_slotPlane] call _lower;
KPLIB_aiResupplySources = (KPLIB_aiResupplySources + [KPLIB_b_mobileRespawn, KPLIB_b_potato01, KPLIB_b_arsenal]) call _lower;

private _potatoIsAir = KPLIB_b_potato01 isKindOf "Air";
private _opforLandVehicles = (
    KPLIB_o_militiaVehicles
    + KPLIB_o_armyVehicles
    + KPLIB_o_armyVehiclesLight
    + KPLIB_o_battleGrpVehicles
    + KPLIB_o_battleGrpVehiclesLight
    + KPLIB_o_troopTransports
) call _lower;
private _opforAirVehicles = (KPLIB_o_helicopters + KPLIB_o_planes) call _lower;

KPLIB_allLandVeh_classes = ([[], [KPLIB_b_potato01]] select _potatoIsAir)
    + _opforLandVehicles
    + KPLIB_b_light_classes
    + KPLIB_b_heavy_classes
    + (KPLIB_b_support_classes select {_x isKindOf "Car" || {_x isKindOf "Tank"}});
KPLIB_allLandVeh_classes = KPLIB_allLandVeh_classes arrayIntersect KPLIB_allLandVeh_classes;

KPLIB_allAirVeh_classes = ([[], [KPLIB_b_potato01]] select _potatoIsAir)
    + _opforAirVehicles
    + KPLIB_b_air_classes
    + (KPLIB_b_support_classes select {_x isKindOf "Air"});

KPLIB_b_allVeh_classes = KPLIB_b_light_classes + KPLIB_b_heavy_classes + KPLIB_b_air_classes + KPLIB_b_static_classes + KPLIB_b_support_classes;

KPLIB_o_allVeh_classes = _opforLandVehicles + _opforAirVehicles;
KPLIB_o_allVeh_classes = KPLIB_o_allVeh_classes arrayIntersect KPLIB_o_allVeh_classes;

KPLIB_o_inf_classes = [
    KPLIB_o_sentry, KPLIB_o_rifleman, KPLIB_o_grenadier, KPLIB_o_squadLeader, KPLIB_o_teamLeader, KPLIB_o_marksman, KPLIB_o_machinegunner, KPLIB_o_heavyGunner,
    KPLIB_o_medic, KPLIB_o_riflemanLAT, KPLIB_o_atSpecialist, KPLIB_o_aaSpecialist, KPLIB_o_officer, KPLIB_o_sharpshooter, KPLIB_o_sniper, KPLIB_o_engineer
] call _lower;

KPLIB_typeLightClasses = +KPLIB_b_light_classes;
KPLIB_typeHeavyClasses = +KPLIB_b_heavy_classes;
KPLIB_typeAirClasses = +KPLIB_b_air_classes;
{
    switch (true) do {
        case (_x isKindOf "Tank"): {KPLIB_typeHeavyClasses pushBack _x;};
        case (_x isKindOf "Air"): {KPLIB_typeAirClasses pushBack _x;};
        default {KPLIB_typeLightClasses pushBack _x;};
    };
} forEach (KPLIB_b_support_classes + [toLower KPLIB_b_potato01]);

KPLIB_militaryAlphabet = ["Alpha", "Bravo", "Charlie", "Delta", "Echo", "Foxtrot", "Golf", "Hotel", "India", "Juliet", "Kilo", "Lima", "Mike", "November", "Oscar", "Papa", "Quebec", "Romeo", "Sierra", "Tango", "Uniform", "Victor", "Whiskey", "X-Ray", "Yankee", "Zulu"];

markers_reset = [99999, 99999, 0];
zeropos = [0, 0, 0];
KPLIB_sarWreck = "Land_Wreck_Heli_Attack_01_F";
KPLIB_sarFire = "test_EmptyObjectForFireBig";
