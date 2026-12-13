/*
    File: CfgFunctions.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Functions of the campaign module.
*/

class Campaign {
    file = "modules\campaign\fnc";

    class campaign_preInit {
        preInit = 1;
    };
    class campaign_initSectors {};
    class campaign_getSectorType {};
    class campaign_load {};
    class campaign_save {};
    class campaign_start {};
    class campaign_createSectorMachine {};
    class campaign_getScanSectors {};
    class campaign_enterState {};
    class campaign_scanEnemySector {};
    class campaign_scanActiveSector {};
    class campaign_scanHeldSector {};
    class campaign_getActivationDelay {};
    class campaign_setSectorActive {};
    class campaign_setSectorAttacked {};
    class campaign_captureSector {};
    class campaign_loseSector {};
    class campaign_spawnDefenders {};
    class campaign_getPlayerGarrison {};
    class campaign_setPlayerGarrison {};
    class campaign_spawnPlayerGarrison {};
    class campaign_storePlayerGarrison {};
    class campaign_isVictory {};
    class campaign_checkVictory {};
    class campaign_end {};
    class campaign_getPlayerSectors {};
    class campaign_getEnemySectors {};
    class campaign_isPlayerSector {};
    class campaign_setPlayerSectors {};
    class campaign_getActiveSectors {};
    class campaign_getAttacks {};
    class campaign_initMarkers {};
    class campaign_showAttackMarkers {};
    class campaign_updateSectorMarkers {};
    class campaign_recordKill {};
    class campaign_isCapitalActive {};
    class campaign_getNearestTower {};
    class campaign_getPlayerRatio {};
    class campaign_addStat {};
    class campaign_getStats {};
    class campaign_getVehicleUnlocks {};
    class campaign_assignVehicleUnlocks {};
    class campaign_spawnTowers {};
    class campaign_getSectorsInRange {};
    class campaign_getNearestSector {};
    class campaign_getAreaOwner {};
    class campaign_getOwnerByCounts {};
    class campaign_getActivationRange {};
    class campaign_addJournalEntry {};
    class campaign_sendJournal {};
    class campaign_receiveJournal {};
    class campaign_appendJournal {};
    class campaign_showJournal {};
    class campaign_createObjectives {};
    class campaign_countObjectives {};
    class campaign_removeObjectives {};
    class campaign_secureObjective {};
    class campaign_getNearObjective {};
    class campaign_addObjectiveAction {};
    class campaign_registerObjective {};
    class campaign_isObjectiveOpen {};
    class campaign_completeObjective {};
    class campaign_updateObjectives {};
    class campaign_registerObjectiveKinds {};
};
