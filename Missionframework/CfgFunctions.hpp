class KPLIB {
    #include "modules\core\CfgFunctions.hpp"
    #include "modules\persistence\CfgFunctions.hpp"
    #include "modules\campaign\CfgFunctions.hpp"
    #include "modules\fob\CfgFunctions.hpp"
    #include "modules\resources\CfgFunctions.hpp"
    #include "modules\enemy\CfgFunctions.hpp"

    class functions {
        file = "functions";

        class addActionsFob             {};
        class addActionsPlayer          {};
        class addRopeAttachEh           {};
        class applySaveData             {};
        class allowCrewInImmobile       {};
        class checkCrateValue           {};
        class checkGear                 {};
        class checkWeaponCargo          {};
        class cleanOpforVehicle         {};
        class consumeFobResources       {};
        class crAddAceAction            {};
        class crateFromStorage          {};
        class crateToStorage            {};
        class collectSaveData           {};
        class crawlAllItems             {};
        class createClearance           {};
        class createClearanceConfirm    {};
        class createCrate               {};
        class crGetMulti                {};
        class crGlobalMsg               {};
        class fillStorage               {};
        class forceBluforCrew           {};
        class getAdaptiveVehicle        {};
        class getBluforRatio            {};
        class getCommander              {};
        class getCrateHeight            {};
        class getGroupType              {};
        class getLoadout                {};
        class getLocationName           {};
        class getMilitaryId             {};
        class getMobileRespawns         {};
        class getNearestBluforObjective {};
        class getNearestFob             {};
        class getNearestSector          {};
        class getNearestTower           {};
        class getNearestViVTransport    {};
        class getOpforCap               {};
        class getOpforFactor            {};
        class getOpforSpawnPoint        {};
        class getResistanceTier         {};
        class getSectorOwnership        {};
        class getSectorRange            {};
        class getSquadComp              {};
        class getStoragePositions       {};
        class getUnitPositionId         {};
        class getWeaponComponents       {};
        class handlePlacedZeusObject    {};
        class hasPermission             {};
        class isCapitalActive           {};
        class lambs_enableReinforcements{};
        class potatoScan                {};
        class setFobMass                {};
        class setLoadableViV            {};
        class setLoadout                {};
        class setVehicleCaptured        {};
        class setVehicleSeized          {};
        class sortStorage               {};
        class spawnBuildingSquad        {};
        class spawnCivilians            {};
        class spawnGuerillaGroup        {};
        class spawnMilitaryPostSquad    {};
        class spawnMilitiaCrew          {};
        class spawnRegularSquad         {};
        class spawnSavedObjects         {};
        class spawnVehicle              {};
        class swapInventory             {};
    };
    class functions_curator {
        file = "functions\curator";

        class initCuratorHandlers       {
            postInit = 1;
        };
        class requestZeus               {};
    };
    class functions_ui {
        file = "functions\ui";

        class overlayUpdateResources    {};
    };
    #include "scripts\client\CfgFunctions.hpp"
    #include "scripts\client\build\CfgFunctions.hpp"
    #include "scripts\server\CfgFunctions.hpp"
};
