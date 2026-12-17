/*
    File: CfgFunctions.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-17
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Functions of the logistics module.
*/

class Logistics {
    file = "modules\logistics\fnc";

    class logistics_preInit {
        preInit = 1;
    };
    class logistics_initPlayer {};
    class logistics_handleGetIn {};
    class logistics_seizeVehicle {};
    class logistics_captureVehicle {};
    class logistics_logVehicleTaken {};
    class logistics_consumeFuel {};
    class logistics_resupply {};
    class logistics_getTarget {};
    class logistics_canUnflip {};
    class logistics_unflip {};
    class logistics_canRecycle {};
    class logistics_getRecycleValue {};
    class logistics_openRecycle {};
    class logistics_confirmRecycle {};
    class logistics_recycle {};
    class logistics_getCrateCount {};
    class logistics_loadCrate {};
    class logistics_unloadTruck {};
    class logistics_unloadCrate {};
    class logistics_carryCrate {};
    class logistics_dropCrate {};
    class logistics_addPlayerActions {};
    class logistics_addViVActions {};
    class logistics_getNearestViVTransport {};
    class logistics_load {};
    class logistics_save {};
    class logistics_start {};
    class logistics_getConvoys {};
    class logistics_setConvoys {};
    class logistics_getFobStorages {};
    class logistics_getTravelTime {};
    class logistics_getLoadingTime {};
    class logistics_resetConvoy {};
    class logistics_updateConvoys {};
    class logistics_processStop {};
    class logistics_unloadConvoy {};
    class logistics_loadConvoy {};
    class logistics_processTravel {};
    class logistics_processAbort {};
    class logistics_addConvoy {};
    class logistics_removeConvoy {};
    class logistics_buyTruck {};
    class logistics_sellTruck {};
    class logistics_setRoute {};
    class logistics_abortConvoy {};
    class logistics_getDestinations {};
    class logistics_openConvoys {};
    class logistics_updateConvoyList {};
    class logistics_showConvoy {};
    class logistics_requestConvoyChange {};
    class logistics_canBeAmbushed {};
    class logistics_getConvoyPosition {};
    class logistics_ambushConvoy {};
    class logistics_placeVehicle {};
    class logistics_spawnStartVehicles {};
    class logistics_getPotato {};
    class logistics_registerPotato {};
    class logistics_spawnPotato {};
    class logistics_checkPotato {};
    class logistics_cleanVehicles {};
    class logistics_getMobileRespawns {};
    class logistics_updateVehicleMarkers {};
    class logistics_updateRespawnMarkers {};
    class logistics_updateMarkers {};
    class logistics_syncVehicleMarkers {};
    class logistics_isMobileRespawn {};
};
