class KPLIB {
    #include "modules\core\CfgFunctions.hpp"
    #include "modules\persistence\CfgFunctions.hpp"
    #include "modules\campaign\CfgFunctions.hpp"
    #include "modules\fob\CfgFunctions.hpp"
    #include "modules\resources\CfgFunctions.hpp"
    #include "modules\command\CfgFunctions.hpp"
    #include "modules\build\CfgFunctions.hpp"
    #include "modules\logistics\CfgFunctions.hpp"
    #include "modules\player\CfgFunctions.hpp"
    #include "modules\enemy\CfgFunctions.hpp"

    class functions {
        file = "functions";

        class applySaveData             {};
        class allowCrewInImmobile       {};
        class checkCrateValue           {};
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
        class getCrateHeight            {};
        class getGroupType              {};
        class getLocationName           {};
        class getMilitaryId             {};
        class getMobileRespawns         {};
        class getNearestSector          {};
        class getResistanceTier         {};
        class getSectorOwnership        {};
        class getSectorRange            {};
        class getStoragePositions       {};
        class getUnitPositionId         {};
        class getWeaponComponents       {};
        class potatoScan                {};
        class setFobMass                {};
        class sortStorage               {};
        class spawnCivilians            {};
        class spawnGuerillaGroup        {};
        class spawnSavedObjects         {};
    };
    class functions_ui {
        file = "functions\ui";

        class overlayUpdateResources    {};
    };
    #include "scripts\server\CfgFunctions.hpp"
};
