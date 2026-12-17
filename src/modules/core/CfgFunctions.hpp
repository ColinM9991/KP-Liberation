/*
    File: CfgFunctions.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Functions of the core module.
*/

class Core {
    file = "modules\core\fnc";

    class core_preInit {
        preInit = 1;
    };
    class core_log {};
    class core_initSettings {};
    class core_applySettings {};
    class core_loadConfig {};
    class core_loadPresets {};
    class core_buildClassCollections {};
    class core_getUnitsCount {};
    class core_getAlivePlayers {};
    class core_getNearbyPlayers {};
    class core_isPlayerNear {};
    class core_getPlayerCount {};
    class core_secondsToTimer {};
    class core_isClassUAV {};
    class core_isRadio {};
    class core_checkClass {};
    class core_getConfigCase {};
    class core_getBuildCost {};
    class core_getLessLoadedHC {};
    class core_offloadGroup {};
    class core_handleHcDisconnect {};
    class core_updateOrphanGroups {};
    class core_initFpsMarker {};
    class core_addMissionEventHandler {};
    class core_initGroupCleanup {};
    class core_flagGroupCleanup {};
    class core_applyObjectInits {};
    class core_registerObjectInits {};
    class core_initUnitBehaviour {};
    class core_showAttackMarkers {};
    class core_createManagedUnit {};
    class core_protectObject {};
    class core_clearCargo {};
    class core_getCargo {};
    class core_setCargo {};
    class core_isAdmin {};
    class core_setDiscordState {};
    class core_spawnDefenders {};
    class core_removeDefenders {};
    class core_getAttackTimerText {};
    class core_updateAttackMarkers {};
    class core_isAttackSlotFree {};
    class core_claimAttackSlot {};
    class core_releaseAttackSlot {};
    class core_showHint {};
    class core_selectOrDefault {};
    class core_indexList {};
    class core_getEnemyCount {};
    class core_handleKill {};
    class core_isTickDue {};
    class core_addWaypoints {};
    class core_resetWaypoints {};
    class core_setSurrendered {};
    class core_releaseCaptive {};
    class core_seatCaptive {};
    class core_start {};
    class core_startPlayer {};
    class core_startServer {};
    class core_initRevive {};
    class core_startEnvironment {};
    class core_updateTimeMultiplier {};
    class core_changeWeather {};
    class core_updateWeather {};
    class core_isFlyingWeather {};
    class core_startRestartTimer {};
    class core_restartServer {};
    class core_getMachineName {};
    class core_logMissionInfo {};
    class core_logPerformance {};
    class core_getClearableObjects {};
    class core_clearTerrain {};
    class core_createPlayerCrew {};
    class core_getMilitaryId {};
    class core_runSteps {};
    class core_getSideUnits {};
    class core_countUnitsBySide {};
    class core_processWork {};
    class core_spawnUnits {};
    class core_spawnUnit {};
    class core_spawnCrew {};
    class core_finishSpawn {};
    class core_isGroupSpawning {};
    class core_cancelSpawn {};
    class core_setDiaryRecord {};
    class core_restoreDiary {};
    class core_addPlayerAction {};
    class core_runPlayerAction {};
    class core_addListRow {};
};
