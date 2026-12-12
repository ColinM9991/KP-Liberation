/*
    File: CfgFunctions.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Functions of the resources module.
*/

class Resources {
    file = "modules\resources\fnc";

    class resources_preInit {
        preInit = 1;
    };
    class resources_load {};
    class resources_save {};
    class resources_start {};
    class resources_update {};
    class resources_updateCounts {};
    class resources_updateProduction {};
    class resources_produce {};
    class resources_setProduction {};
    class resources_addProductionSite {};
    class resources_removeProductionSite {};
    class resources_changeProduction {};
    class resources_buildFacility {};
    class resources_getStorageValues {};
    class resources_getSectorStorage {};
    class resources_updateSiteMarkers {};
    class resources_getProduction {};
    class resources_getProductionMarkers {};
    class resources_getAllFobResources {};
    class resources_getFobResources {};
    class resources_getTotals {};
    class resources_getUnitCount {};
    class resources_getHeliCount {};
    class resources_getPlaneCount {};
    class resources_getHeliSlots {};
    class resources_getPlaneSlots {};
    class resources_getUnitCap {};
    class resources_getStorageSpace {};
    class resources_storeResources {};
    class resources_takeResources {};
    class resources_getFobStorages {};
    class resources_isProducing {};
    class resources_openProduction {};
    class resources_updateProductionDialog {};
    class resources_showProductionSite {};
    class resources_requestProductionChange {};
    class resources_spawnSectorCrates {};
};
