/*
    File: CfgFunctions.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Functions of the player module.
*/

class Player {
    file = "modules\player\fnc";

    class player_preInit {
        preInit = 1;
    };
    class player_init {};
    class player_handleSpawn {};
    class player_updateState {};
    class player_startIntro {};
    class player_openMenu {};
    class player_closeMenu {};
    class player_finishIntro {};
    class player_openHowToPlay {};
    class player_isCinematicActive {};
    class player_isHaloJumping {};
    class player_startCinematic {};
    class player_stopCinematic {};
    class player_getCinematicShots {};
    class player_getCinematicPositions {};
    class player_nextCinematicShot {};
    class player_showCinematicInfo {};
    class player_requestRedeploy {};
    class player_awaitDeploy {};
    class player_getSavedLoadouts {};
    class player_applySavedLoadout {};
    class player_openDeploy {};
    class player_updateDeployPositions {};
    class player_updateDeployButton {};
    class player_showDeployPosition {};
    class player_showOptionsTab {};
    class player_deploy {};
    class player_closeDeploy {};
    class player_showDeployInfo {};
    class player_playDeployCamera {};
    class player_moveDeployCamera {};
    class player_openHalo {};
    class player_haloJump {};
    class player_addActions {};
    class player_checkGear {};
    class player_checkWeaponCargo {};
    class player_getUnitName {};
    class player_getNameTag {};
    class player_openArsenal {};
    class player_openArsenalEditor {};
    class player_updateLoadoutList {};
    class player_loadArsenalLoadout {};
    class player_editLoadout {};
    class player_saveRespawnLoadout {};
    class player_copyPlayerLoadout {};
    class player_openSquad {};
    class player_updateSquad {};
    class player_showSquadMember {};
    class player_canManageSquadMember {};
    class player_updateSquadButtons {};
    class player_requestSquadAction {};
    class player_confirmSquadAction {};
    class player_resupplySquadMember {};
    class player_deployOnSquadMember {};
    class player_closeSquad {};
    class player_initArsenal {};
    class player_startTutorial {};
    class player_stepHowToPlay {};
    class player_createTutorialMachine {};
    class player_getTutorialPaths {};
    class player_createTutorialTask {};
    class player_enterTutorialState {};
    class player_updateTutorialTasks {};
    class player_getGroupIcon {};
    class player_getHealthColor {};
    class player_updateGroupIcons {};
    class player_broadcastTeamColors {};
    class player_getUnitPositionId {};
    class player_crawlItems {};
    class player_showEndScreen {};
    class player_updateEndScreen {};
    class player_initOptions {};
    class player_loadOptions {};
    class player_getLegacyOptions {};
    class player_applyOptions {};
    class player_applyViewDistance {};
    class player_handleVehicleChange {};
    class player_toggleViewFactor {};
    class player_updateViewFactor {};
    class player_toggleUnitMarkers {};
    class player_updateUnitMarkers {};
    class player_refreshUnitMarkers {};
    class player_styleUnitMarker {};
    class player_toggleOverlay {};
    class player_updateOverlayUnits {};
    class player_drawOverlay {};
    class player_drawGroupIcon {};
    class player_drawNameTag {};
    class player_openOptions {};
    class player_showRankData {};
    class player_updateOptionsGroups {};
    class player_joinGroup {};
    class player_createGroup {};
    class player_renameGroup {};
    class player_selectGroupLeader {};
    class player_saveOptions {};
    class player_getRecordKey {};
    class player_getClockHours {};
    class player_deleteRecord {};
    class player_saveRecord {};
    class player_saveRecords {};
    class player_handleDisconnect {};
    class player_loadRecords {};
    class player_sendRecord {};
    class player_receiveRecord {};
    class player_resume {};
    class player_getRadioMod {};
    class player_assignChannel {};
    class player_getNetText {};
    class player_getCommsText {};
    class player_updateComms {};
    class player_applyRadioPlan {};
};
