/*
    File: production.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Dialog listing the production sectors with their output, storage and location.
*/

#define PRODUCTION_W 200
#define PRODUCTION_CONTENT_H 100
#define PRODUCTION_X UI_CENTER_X(PRODUCTION_W)
#define PRODUCTION_Y UI_CENTER_Y(UI_TITLE + PRODUCTION_CONTENT_H + UI_FOOTER)
#define PRODUCTION_BODY_Y (PRODUCTION_Y + UI_H(UI_TITLE))
#define PRODUCTION_FOOTER_Y (PRODUCTION_BODY_Y + UI_H(PRODUCTION_CONTENT_H))
#define PRODUCTION_DETAIL_X (PRODUCTION_X + UI_W(52))
#define PRODUCTION_DETAIL_W 60
#define PRODUCTION_VALUE_X (PRODUCTION_DETAIL_X + UI_W(28))
#define PRODUCTION_VALUE_W 32
#define PRODUCTION_ROW(INDEX) (PRODUCTION_BODY_Y + UI_H(UI_PAD + (INDEX) * 6))

class liberation_production {
    idd = 75801;
    movingEnable = 0;

    class controlsBackground {
        class Title: KPLIB_ui_title {
            text = "$STR_PRODUCTION_HEADER";
            x = PRODUCTION_X;
            y = PRODUCTION_Y;
            w = UI_W(PRODUCTION_W);
            h = UI_H(UI_TITLE);
        };
        class Background: KPLIB_ui_background {
            x = PRODUCTION_X;
            y = PRODUCTION_BODY_Y;
            w = UI_W(PRODUCTION_W);
            h = UI_H(PRODUCTION_CONTENT_H);
        };
        class Footer: KPLIB_ui_footer {
            x = PRODUCTION_X;
            y = PRODUCTION_FOOTER_Y;
            w = UI_W(PRODUCTION_W);
            h = UI_H(UI_FOOTER);
        };
        class FacilitiesTitle: KPLIB_ui_section {
            text = "$STR_PRODUCTION_FACILITIES";
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_ROW(5);
            w = UI_W(PRODUCTION_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class StorageTitle: KPLIB_ui_section {
            text = "$STR_PRODUCTION_STORAGEDETAIL";
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_ROW(9);
            w = UI_W(PRODUCTION_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class ProduceTitle: KPLIB_ui_section {
            text = "$STR_PRODUCTION_PRODUCE";
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_ROW(13);
            w = UI_W(PRODUCTION_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class SectorTypeLabel: KPLIB_ui_textMuted {
            text = "$STR_PRODUCTION_TYPE";
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_ROW(1);
            w = UI_W(28);
            h = UI_H(UI_ROW);
        };
        class SectorProdLabel: KPLIB_ui_textMuted {
            text = "$STR_PRODUCTION_PRODUCING";
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_ROW(2);
            w = UI_W(28);
            h = UI_H(UI_ROW);
        };
        class SectorStorageLabel: KPLIB_ui_textMuted {
            text = "$STR_PRODUCTION_STORAGE";
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_ROW(3);
            w = UI_W(28);
            h = UI_H(UI_ROW);
        };
        class SectorTimerLabel: KPLIB_ui_textMuted {
            text = "$STR_PRODUCTION_TIMER";
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_ROW(4);
            w = UI_W(28);
            h = UI_H(UI_ROW);
        };
        class StorageSupplyLabel: KPLIB_ui_textMuted {
            text = "$STR_MANPOWER";
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_ROW(10);
            w = UI_W(28);
            h = UI_H(UI_ROW);
        };
        class StorageAmmoLabel: KPLIB_ui_textMuted {
            text = "$STR_AMMO";
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_ROW(11);
            w = UI_W(28);
            h = UI_H(UI_ROW);
        };
        class StorageFuelLabel: KPLIB_ui_textMuted {
            text = "$STR_FUEL";
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_ROW(12);
            w = UI_W(28);
            h = UI_H(UI_ROW);
        };
    };

    class controls {
        class CloseCross: KPLIB_ui_buttonClose {
            x = PRODUCTION_X + UI_W(PRODUCTION_W - UI_TITLE);
            y = PRODUCTION_Y;
            w = UI_W(UI_TITLE);
            h = UI_H(UI_TITLE);
        };
        class ProductionList: KPLIB_ui_listbox {
            idc = 75802;
            x = PRODUCTION_X + UI_W(UI_PAD);
            y = PRODUCTION_BODY_Y + UI_H(UI_PAD);
            w = UI_W(48);
            h = UI_H(PRODUCTION_CONTENT_H - 2 * UI_PAD);
        };
        class SectorName: KPLIB_ui_section {
            idc = 75803;
            font = UI_FONT_TITLE;
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_ROW(0);
            w = UI_W(PRODUCTION_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class SectorType: KPLIB_ui_textRight {
            idc = 75804;
            x = PRODUCTION_VALUE_X;
            y = PRODUCTION_ROW(1);
            w = UI_W(PRODUCTION_VALUE_W);
            h = UI_H(UI_ROW);
        };
        class SectorProd: KPLIB_ui_textRight {
            idc = 75805;
            x = PRODUCTION_VALUE_X;
            y = PRODUCTION_ROW(2);
            w = UI_W(PRODUCTION_VALUE_W);
            h = UI_H(UI_ROW);
        };
        class SectorStorage: KPLIB_ui_textRight {
            idc = 75806;
            x = PRODUCTION_VALUE_X;
            y = PRODUCTION_ROW(3);
            w = UI_W(PRODUCTION_VALUE_W);
            h = UI_H(UI_ROW);
        };
        class SectorTimer: KPLIB_ui_textRight {
            idc = 75807;
            x = PRODUCTION_VALUE_X;
            y = PRODUCTION_ROW(4);
            w = UI_W(PRODUCTION_VALUE_W);
            h = UI_H(UI_ROW);
        };
        class FacilitiesSupply: KPLIB_ui_text {
            idc = 75808;
            text = "$STR_MANPOWER";
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_ROW(6);
            w = UI_W(PRODUCTION_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class FacilitiesAmmo: KPLIB_ui_text {
            idc = 75809;
            text = "$STR_AMMO";
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_ROW(7);
            w = UI_W(PRODUCTION_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class FacilitiesFuel: KPLIB_ui_text {
            idc = 758010;
            text = "$STR_FUEL";
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_ROW(8);
            w = UI_W(PRODUCTION_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class StorageSupply: KPLIB_ui_textRight {
            idc = 758011;
            x = PRODUCTION_VALUE_X;
            y = PRODUCTION_ROW(10);
            w = UI_W(PRODUCTION_VALUE_W);
            h = UI_H(UI_ROW);
        };
        class StorageAmmo: KPLIB_ui_textRight {
            idc = 758012;
            x = PRODUCTION_VALUE_X;
            y = PRODUCTION_ROW(11);
            w = UI_W(PRODUCTION_VALUE_W);
            h = UI_H(UI_ROW);
        };
        class StorageFuel: KPLIB_ui_textRight {
            idc = 758013;
            x = PRODUCTION_VALUE_X;
            y = PRODUCTION_ROW(12);
            w = UI_W(PRODUCTION_VALUE_W);
            h = UI_H(UI_ROW);
        };
        class ProduceToolBox: KPLIB_ui_toolbox {
            idc = 758014;
            rows = 1;
            columns = 3;
            strings[] = {"$STR_MANPOWER", "$STR_AMMO", "$STR_FUEL"};
            values[] = {0, 1, 2};
            onToolBoxSelChanged = "(ctrlParent (_this select 0)) setVariable ['KPLIB_resources_choice', _this select 1]";
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_ROW(14);
            w = UI_W(PRODUCTION_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class ButtonSaveSector: KPLIB_ui_buttonPrimary {
            idc = 758015;
            text = "$STR_CONFIRM";
            action = "[] call KPLIB_fnc_resources_requestProductionChange";
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_ROW(15);
            w = UI_W(PRODUCTION_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class SectorMap: KPLIB_ui_map {
            idc = 758016;
            x = PRODUCTION_X + UI_W(114);
            y = PRODUCTION_BODY_Y + UI_H(UI_PAD);
            w = UI_W(PRODUCTION_W - 114 - UI_PAD);
            h = UI_H(PRODUCTION_CONTENT_H - 2 * UI_PAD);
        };
        class ButtonClose2: KPLIB_ui_button {
            idc = 758017;
            text = "$STR_CLOSE";
            action = "closeDialog 0";
            x = PRODUCTION_X + UI_W(PRODUCTION_W - UI_BUTTON - UI_GAP);
            y = PRODUCTION_FOOTER_Y + UI_H(UI_GAP);
            w = UI_W(UI_BUTTON);
            h = UI_H(UI_ROW);
        };
    };
};
