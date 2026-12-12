/*
    File: CfgFunctions.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Functions of the intel module.
*/

class Intel {
    file = "modules\intel\fnc";

    class intel_preInit {
        preInit = 1;
    };
    class intel_load {};
    class intel_save {};
    class intel_getIntel {};
    class intel_addIntel {};
    class intel_addActions {};
    class intel_getActionTarget {};
    class intel_takeDocument {};
    class intel_spawnSectorIntel {};
    class intel_addPrisoner {};
    class intel_createPrisonerMachine {};
    class intel_rewardPrisoner {};
    class intel_escapePrisoner {};
    class intel_openMissions {};
    class intel_showMission {};
    class intel_updateMissionsDialog {};
    class intel_requestMission {};
    class intel_startMission {};
    class intel_markMission {};
    class intel_finishMission {};
    class intel_registerTask {};
    class intel_getTaskCost {};
    class intel_offerTask {};
    class intel_isTaskRunning {};
    class intel_applyRewards {};
    class intel_warnOperation {};
    class intel_canIntercept {};
    class intel_markInstallation {};
    class intel_reportInstallation {};
    class intel_endWarning {};
    class intel_rewardDefence {};
    class intel_getFobTemplates {};
    class intel_startFobHunt {};
    class intel_checkFobHunt {};
    class intel_startConvoyHijack {};
    class intel_updateConvoyHijack {};
    class intel_startRescue {};
    class intel_updateRescue {};
    class intel_getRoute {};
    class intel_markRoute {};
    class intel_startCourier {};
    class intel_updateCourier {};
    class intel_dropCourierDocuments {};
    class intel_rewardCourier {};
    class intel_startRoadblock {};
    class intel_updateRoadblock {};
    class intel_spawnRoadblockCar {};
    class intel_releaseRoadblockCar {};
    class intel_searchRoadblockCar {};
    class intel_attackRoadblock {};
};
