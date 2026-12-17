/*
    File: CfgFunctions.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Functions of the civilian module.
*/

class Civilian {
    file = "modules\civilian\fnc";

    class civilian_preInit {
        preInit = 1;
    };
    class civilian_load {};
    class civilian_save {};
    class civilian_start {};
    class civilian_getReputation {};
    class civilian_getReputationTier {};
    class civilian_changeReputation {};
    class civilian_applyReputation {};
    class civilian_getGuerillaStrength {};
    class civilian_addGuerillaStrength {};
    class civilian_getResistanceTier {};
    class civilian_showMessage {};
    class civilian_handleKill {};
    class civilian_getIgnoredBuildings {};
    class civilian_countBuildings {};
    class civilian_handleCapture {};
    class civilian_rewardLiberation {};
    class civilian_spawnWounded {};
    class civilian_createWoundedMachine {};
    class civilian_healWounded {};
    class civilian_addHealAction {};
    class civilian_requestPopulation {};
    class civilian_populateSector {};
    class civilian_releaseSector {};
    class civilian_getSectorCivilianCount {};
    class civilian_spawnSectorCivilian {};
    class civilian_addWanderWaypoints {};
    class civilian_getSectorIedPlan {};
    class civilian_isSectorHot {};
    class civilian_createIedMachine {};
    class civilian_getIedSide {};
    class civilian_addIedSite {};
    class civilian_planIedSites {};
    class civilian_getIedPosition {};
    class civilian_requestIedSites {};
    class civilian_removeIedSite {};
    class civilian_placeIedCharge {};
    class civilian_spawnTriggerman {};
    class civilian_spawnIedSite {};
    class civilian_despawnIedSite {};
    class civilian_detonateIed {};
    class civilian_addIedHitHandler {};
    class civilian_handleIedHit {};
    class civilian_protectBlastBuildings {};
    class civilian_handleIedBlast {};
    class civilian_clearIedSite {};
    class civilian_updateIedSite {};
    class civilian_searchIedProp {};
    class civilian_getIedProp {};
    class civilian_addIedAction {};
    class civilian_spawnGuerillaGroup {};
    class civilian_equipGuerilla {};
    class civilian_spawnSectorGuerilla {};
    class civilian_spawnGuerillaVehicle {};
    class civilian_withdrawGuerilla {};
    class civilian_updateAmbushSectors {};
    class civilian_spawnAmbush {};
    class civilian_createAmbushMachine {};
    class civilian_launchAmbush {};
    class civilian_tryConvoyAmbush {};
    class civilian_spawnConvoyAmbush {};
    class civilian_updateConvoyAmbush {};
    class civilian_initGradCivs {};
    class civilian_addGradCivsExclusion {};
    class civilian_getTown {};
    class civilian_addQuestionAction {};
    class civilian_answerQuestion {};
    class civilian_markTip {};
    class civilian_startPatrols {};
    class civilian_createPatrol {};
    class civilian_spawnPatrol {};
    class civilian_despawnPatrol {};
    class civilian_handlePatrolDamage {};
    class civilian_retirePatrol {};
    class civilian_startInformant {};
    class civilian_spawnInformant {};
    class civilian_deliverInformant {};
    class civilian_startHvtTask {};
    class civilian_updateHvtTask {};
    class civilian_getGuerillaGroupSize {};
    class civilian_spawnGuerillaUnit {};
    class civilian_startSectorGuerilla {};
    class civilian_updateCivilAffairs {};
    class civilian_updateCells {};
    class civilian_spawnCell {};
    class civilian_despawnCell {};
    class civilian_createHostages {};
    class civilian_freeHostages {};
};
