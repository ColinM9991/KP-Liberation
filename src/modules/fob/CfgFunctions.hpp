/*
    File: CfgFunctions.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Functions of the fob module.
*/

class Fob {
    file = "modules\fob\fnc";

    class fob_preInit {
        preInit = 1;
    };
    class fob_load {};
    class fob_save {};
    class fob_getVehicleState {};
    class fob_applyVehicleState {};
    class fob_start {};
    class fob_isPlacing {};
    class fob_getPlacement {};
    class fob_checkPlacement {};
    class fob_beginPlacement {};
    class fob_endPlacement {};
    class fob_confirmPlacement {};
    class fob_addSite {};
    class fob_createAttackMachine {};
    class fob_enterState {};
    class fob_scanSite {};
    class fob_setAttacked {};
    class fob_create {};
    class fob_remove {};
    class fob_destroy {};
    class fob_lose {};
    class fob_getFobs {};
    class fob_getAttacks {};
    class fob_isUnderAttack {};
    class fob_getName {};
    class fob_initMarkers {};
    class fob_getNearest {};
    class fob_addRepackageAction {};
    class fob_requestRepackage {};
    class fob_repackage {};
    class fob_startFirstFob {};
    class fob_spawnBox {};
    class fob_handleStartBoxRemoved {};
    class fob_setBoxMass {};
    class fob_getLocationName {};
    class fob_addClearance {};
    class fob_confirmClearance {};
    class fob_isSavedObject {};
    class fob_trackObject {};
    class fob_saveObjects {};
    class fob_loadObjects {};
    class fob_updateMarkers {};
    class fob_registerUpgrade {};
    class fob_initUpgrades {};
    class fob_updateUpgrades {};
    class fob_hasUpgrade {};
    class fob_getUpgradeTitle {};
};
