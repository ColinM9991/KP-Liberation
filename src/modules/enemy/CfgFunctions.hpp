/*
    File: CfgFunctions.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Functions of the enemy module.
*/

class Enemy {
    file = "modules\enemy\fnc";

    class enemy_preInit {
        preInit = 1;
    };
    class enemy_requestGarrison {};
    class enemy_getGarrisonComposition {};
    class enemy_spawnGarrison {};
    class enemy_removeGarrison {};
    class enemy_deleteGarrison {};
    class enemy_reactToCapture {};
    class enemy_surrenderUnits {};
    class enemy_getReadiness {};
    class enemy_addReadiness {};
    class enemy_scaleReadiness {};
    class enemy_getWeights {};
    class enemy_load {};
    class enemy_save {};
    class enemy_start {};
    class enemy_updateReadiness {};
    class enemy_handleKill {};
    class enemy_getStrengthFactor {};
    class enemy_getAdaptiveVehicle {};
    class enemy_getSquadComposition {};
    class enemy_getSpawnPoint {};
    class enemy_getNearestObjective {};
    class enemy_cleanVehicle {};
    class enemy_enableLambsReinforcements {};
    class enemy_spawnMilitiaCrew {};
    class enemy_spawnVehicle {};
    class enemy_directBattlegroup {};
    class enemy_redirectBattlegroups {};
    class enemy_registerOperation {};
    class enemy_getOperations {};
    class enemy_getRaidOperation {};
    class enemy_getCounterAttackOperation {};
    class enemy_getAirStrikeOperation {};
    class enemy_getIncome {};
    class enemy_getBudget {};
    class enemy_addBudget {};
    class enemy_updateCommander {};
    class enemy_planOperation {};
    class enemy_launchOperation {};
    class enemy_spawnBattlegroup {};
    class enemy_createBattlegroup {};
    class enemy_despawnBattlegroup {};
    class enemy_isBattlegroupActive {};
    class enemy_spawnBattlegroupVehicle {};
    class enemy_spawnAirWing {};
    class enemy_transportTroops {};
    class enemy_unloadTroops {};
    class enemy_sendParatroopers {};
    class enemy_dropParatroopers {};
    class enemy_showBattlegroup {};
    class enemy_showIncoming {};
    class enemy_addDefenceWaypoints {};
    class enemy_engageDefenders {};
    class enemy_addDefender {};
    class enemy_createDefenderMachine {};
    class enemy_isDefenderThreatened {};
    class enemy_getDefenderRange {};
    class enemy_startPatrols {};
    class enemy_createPatrolMachine {};
    class enemy_createPatrol {};
    class enemy_getPatrolRoute {};
    class enemy_spawnPatrol {};
    class enemy_despawnPatrol {};
    class enemy_retirePatrol {};
    class enemy_routePatrol {};
    class enemy_routePatrols {};
    class enemy_watchGarrison {};
    class enemy_createReinforcementMachine {};
    class enemy_planReinforcements {};
    class enemy_sendReinforcements {};
    class enemy_surrenderUnit {};
    class enemy_reserveSpawnPoint {};
    class enemy_initMarkers {};
    class enemy_updateSightings {};
    class enemy_spawnGroupUnit {};
    class enemy_findSquadPosition {};
    class enemy_startGarrisonSquad {};
    class enemy_startBattlegroupSquad {};
    class enemy_spawnBuildingUnit {};
    class enemy_spawnPostUnit {};
    class enemy_spawnGarrisonVehicle {};
    class enemy_getTargetPosition {};
    class enemy_getFortification {};
    class enemy_getFortifyOperation {};
    class enemy_publishPatrols {};
    class enemy_getProfileStrength {};
    class enemy_weakenProfile {};
    class enemy_scanSightings {};
    class enemy_addSightings {};
    class enemy_isSighted {};
    class enemy_isFobKnown {};
    class enemy_updateKnowledge {};
    class enemy_getReconOperation {};
    class enemy_registerInstallation {};
    class enemy_getInstallations {};
    class enemy_getInstallationTitle {};
    class enemy_createInstallation {};
    class enemy_spawnInstallation {};
    class enemy_despawnInstallation {};
    class enemy_isInstallationAlive {};
    class enemy_destroyInstallation {};
    class enemy_weakenInstallation {};
    class enemy_revealInstallation {};
    class enemy_updateInstallations {};
    class enemy_fireMortar {};
    class enemy_isJammed {};
    class enemy_getInstallationOperation {};
    class enemy_getPlantIedsOperation {};
    class enemy_registerObjectives {};
    class enemy_createCourier {};
    class enemy_spawnCourier {};
    class enemy_despawnCourier {};
    class enemy_createConvoy {};
    class enemy_spawnConvoy {};
    class enemy_despawnConvoy {};
    class enemy_alertConvoy {};
    class enemy_dismountConvoy {};
};
