/*
    File: production.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Dialog listing the production sectors with their output, stock and location.
*/

#define PRODUCTION_W 200
#define PRODUCTION_CONTENT_H 116
#define PRODUCTION_X UI_CENTER_X(PRODUCTION_W)
#define PRODUCTION_Y UI_CENTER_Y(UI_TITLE + PRODUCTION_CONTENT_H)
#define PRODUCTION_BODY_Y (PRODUCTION_Y + UI_H(UI_TITLE))
#define PRODUCTION_BODY_BOTTOM (PRODUCTION_BODY_Y + UI_H(PRODUCTION_CONTENT_H))
#define PRODUCTION_LIST_X (PRODUCTION_X + UI_W(UI_PAD))
#define PRODUCTION_LIST_W 48
#define PRODUCTION_DETAIL_X (PRODUCTION_X + UI_W(52))
#define PRODUCTION_DETAIL_W 58
#define PRODUCTION_AT(N) (PRODUCTION_BODY_Y + UI_H(N))
#define PRODUCTION_PRODUCE_W ((PRODUCTION_DETAIL_W - 2 * UI_GAP) / 3)
#define PRODUCTION_PRODUCE_X(INDEX) (PRODUCTION_DETAIL_X + UI_W((INDEX) * (PRODUCTION_PRODUCE_W + UI_GAP)))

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
        class FilterPanel: KPLIB_ui_panel {
            x = PRODUCTION_LIST_X;
            y = PRODUCTION_AT(UI_PAD);
            w = UI_W(PRODUCTION_LIST_W);
            h = UI_H(UI_ROW);
        };
        class FilterPlaceholder: KPLIB_ui_placeholder {
            idc = 758023;
            text = "$STR_UI_FILTER";
            x = PRODUCTION_LIST_X;
            y = PRODUCTION_AT(UI_PAD);
            w = UI_W(PRODUCTION_LIST_W);
            h = UI_H(UI_ROW);
        };
        class TimerLabel: KPLIB_ui_textMuted {
            text = "$STR_PRODUCTION_TIMER";
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_AT(16);
            w = UI_W(30);
            h = UI_H(UI_ROW);
        };
        class TimerTrack: KPLIB_ui_track {
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_AT(21.5);
            w = UI_W(PRODUCTION_DETAIL_W);
            h = UI_H(UI_BAR);
        };
        class StockTitle: KPLIB_ui_section {
            text = "$STR_PRODUCTION_STORAGEDETAIL";
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_AT(26);
            w = UI_W(PRODUCTION_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class SuppliesIcon: KPLIB_ui_picture {
            text = UI_ICON_SUPPLIES;
            colorText[] = UI_COLOR_SUPPLIES;
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_AT(33);
            w = UI_W(UI_ROW);
            h = UI_H(UI_ROW);
        };
        class SuppliesLabel: KPLIB_ui_text {
            text = "$STR_MANPOWER";
            x = PRODUCTION_DETAIL_X + UI_W(UI_ROW + UI_GAP);
            y = PRODUCTION_AT(33);
            w = UI_W(28);
            h = UI_H(UI_ROW);
        };
        class SuppliesTrack: KPLIB_ui_track {
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_AT(38.5);
            w = UI_W(PRODUCTION_DETAIL_W);
            h = UI_H(UI_BAR);
        };
        class SuppliesCaption: KPLIB_ui_textSmall {
            text = "$STR_MANPOWER";
            style = ST_CENTER;
            x = PRODUCTION_PRODUCE_X(0);
            y = PRODUCTION_AT(79.5);
            w = UI_W(PRODUCTION_PRODUCE_W);
            h = UI_H(UI_ROW);
        };
        class AmmoIcon: KPLIB_ui_picture {
            text = UI_ICON_AMMO;
            colorText[] = UI_COLOR_AMMO;
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_AT(41);
            w = UI_W(UI_ROW);
            h = UI_H(UI_ROW);
        };
        class AmmoLabel: KPLIB_ui_text {
            text = "$STR_AMMO";
            x = PRODUCTION_DETAIL_X + UI_W(UI_ROW + UI_GAP);
            y = PRODUCTION_AT(41);
            w = UI_W(28);
            h = UI_H(UI_ROW);
        };
        class AmmoTrack: KPLIB_ui_track {
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_AT(46.5);
            w = UI_W(PRODUCTION_DETAIL_W);
            h = UI_H(UI_BAR);
        };
        class AmmoCaption: KPLIB_ui_textSmall {
            text = "$STR_AMMO";
            style = ST_CENTER;
            x = PRODUCTION_PRODUCE_X(1);
            y = PRODUCTION_AT(79.5);
            w = UI_W(PRODUCTION_PRODUCE_W);
            h = UI_H(UI_ROW);
        };
        class FuelIcon: KPLIB_ui_picture {
            text = UI_ICON_FUEL;
            colorText[] = UI_COLOR_FUEL;
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_AT(49);
            w = UI_W(UI_ROW);
            h = UI_H(UI_ROW);
        };
        class FuelLabel: KPLIB_ui_text {
            text = "$STR_FUEL";
            x = PRODUCTION_DETAIL_X + UI_W(UI_ROW + UI_GAP);
            y = PRODUCTION_AT(49);
            w = UI_W(28);
            h = UI_H(UI_ROW);
        };
        class FuelTrack: KPLIB_ui_track {
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_AT(54.5);
            w = UI_W(PRODUCTION_DETAIL_W);
            h = UI_H(UI_BAR);
        };
        class FuelCaption: KPLIB_ui_textSmall {
            text = "$STR_FUEL";
            style = ST_CENTER;
            x = PRODUCTION_PRODUCE_X(2);
            y = PRODUCTION_AT(79.5);
            w = UI_W(PRODUCTION_PRODUCE_W);
            h = UI_H(UI_ROW);
        };
        class ProduceTitle: KPLIB_ui_section {
            text = "$STR_PRODUCTION_PRODUCE";
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_AT(58);
            w = UI_W(PRODUCTION_DETAIL_W);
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
        class Filter: KPLIB_ui_search {
            idc = 758022;
            x = PRODUCTION_LIST_X;
            y = PRODUCTION_AT(UI_PAD);
            w = UI_W(PRODUCTION_LIST_W);
            h = UI_H(UI_ROW);
        };
        class ProductionList: KPLIB_ui_listRich {
            idc = 75802;
            x = PRODUCTION_LIST_X;
            y = PRODUCTION_AT(UI_PAD + UI_ROW + UI_GAP);
            w = UI_W(PRODUCTION_LIST_W);
            h = UI_H(PRODUCTION_CONTENT_H - 2 * UI_PAD - UI_ROW - UI_GAP);
        };
        class SectorName: KPLIB_ui_textName {
            idc = 75803;
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_AT(UI_PAD);
            w = UI_W(PRODUCTION_DETAIL_W);
            h = UI_H(7);
        };
        class SectorType: KPLIB_ui_textSmall {
            idc = 75804;
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_AT(9);
            w = UI_W(PRODUCTION_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class SectorTimer: KPLIB_ui_textRight {
            idc = 75807;
            x = PRODUCTION_DETAIL_X + UI_W(30);
            y = PRODUCTION_AT(16);
            w = UI_W(PRODUCTION_DETAIL_W - 30);
            h = UI_H(UI_ROW);
        };
        class TimerBar: KPLIB_ui_progress {
            idc = 758018;
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_AT(21.5);
            w = UI_W(PRODUCTION_DETAIL_W);
            h = UI_H(UI_BAR);
        };
        class SectorStorage: KPLIB_ui_sectionRight {
            idc = 75806;
            x = PRODUCTION_DETAIL_X + UI_W(28);
            y = PRODUCTION_AT(26);
            w = UI_W(PRODUCTION_DETAIL_W - 28 - UI_GAP);
            h = UI_H(UI_ROW);
        };
        class SuppliesValue: KPLIB_ui_textRight {
            idc = 758011;
            x = PRODUCTION_DETAIL_X + UI_W(28);
            y = PRODUCTION_AT(33);
            w = UI_W(PRODUCTION_DETAIL_W - 28);
            h = UI_H(UI_ROW);
        };
        class SuppliesBar: KPLIB_ui_progress {
            idc = 758019;
            colorBar[] = UI_COLOR_SUPPLIES;
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_AT(38.5);
            w = UI_W(PRODUCTION_DETAIL_W);
            h = UI_H(UI_BAR);
        };
        class AmmoValue: KPLIB_ui_textRight {
            idc = 758012;
            x = PRODUCTION_DETAIL_X + UI_W(28);
            y = PRODUCTION_AT(41);
            w = UI_W(PRODUCTION_DETAIL_W - 28);
            h = UI_H(UI_ROW);
        };
        class AmmoBar: KPLIB_ui_progress {
            idc = 758020;
            colorBar[] = UI_COLOR_AMMO;
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_AT(46.5);
            w = UI_W(PRODUCTION_DETAIL_W);
            h = UI_H(UI_BAR);
        };
        class FuelValue: KPLIB_ui_textRight {
            idc = 758013;
            x = PRODUCTION_DETAIL_X + UI_W(28);
            y = PRODUCTION_AT(49);
            w = UI_W(PRODUCTION_DETAIL_W - 28);
            h = UI_H(UI_ROW);
        };
        class FuelBar: KPLIB_ui_progress {
            idc = 758021;
            colorBar[] = UI_COLOR_FUEL;
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_AT(54.5);
            w = UI_W(PRODUCTION_DETAIL_W);
            h = UI_H(UI_BAR);
        };
        class SuppliesButton: KPLIB_ui_buttonIcon {
            idc = 75808;
            text = UI_ICON_SUPPLIES;
            onButtonClick = "(ctrlParent (_this select 0)) setVariable ['KPLIB_resources_choice', [75808, 75809, 758010] find ctrlIDC (_this select 0)]; [] call KPLIB_fnc_resources_showProductionSite;";
            x = PRODUCTION_PRODUCE_X(0);
            y = PRODUCTION_AT(65);
            w = UI_W(PRODUCTION_PRODUCE_W);
            h = UI_H(14);
        };
        class AmmoButton: KPLIB_ui_buttonIcon {
            idc = 75809;
            text = UI_ICON_AMMO;
            onButtonClick = "(ctrlParent (_this select 0)) setVariable ['KPLIB_resources_choice', [75808, 75809, 758010] find ctrlIDC (_this select 0)]; [] call KPLIB_fnc_resources_showProductionSite;";
            x = PRODUCTION_PRODUCE_X(1);
            y = PRODUCTION_AT(65);
            w = UI_W(PRODUCTION_PRODUCE_W);
            h = UI_H(14);
        };
        class FuelButton: KPLIB_ui_buttonIcon {
            idc = 758010;
            text = UI_ICON_FUEL;
            onButtonClick = "(ctrlParent (_this select 0)) setVariable ['KPLIB_resources_choice', [75808, 75809, 758010] find ctrlIDC (_this select 0)]; [] call KPLIB_fnc_resources_showProductionSite;";
            x = PRODUCTION_PRODUCE_X(2);
            y = PRODUCTION_AT(65);
            w = UI_W(PRODUCTION_PRODUCE_W);
            h = UI_H(14);
        };
        class ProduceReason: KPLIB_ui_textSmall {
            idc = 75805;
            style = ST_MULTI + ST_NO_RECT;
            x = PRODUCTION_DETAIL_X;
            y = PRODUCTION_AT(86);
            w = UI_W(PRODUCTION_DETAIL_W);
            h = UI_H(19);
        };
        class ButtonSaveSector: KPLIB_ui_buttonPrimary {
            idc = 758015;
            text = "$STR_UI_APPLY";
            action = "[] call KPLIB_fnc_resources_requestProductionChange";
            x = PRODUCTION_DETAIL_X;
            y = UI_BTN_Y(PRODUCTION_BODY_BOTTOM);
            w = UI_W(PRODUCTION_DETAIL_W);
            h = UI_H(UI_BTN_H);
        };
        class SectorMap: KPLIB_ui_map {
            idc = 758016;
            x = PRODUCTION_X + UI_W(112);
            y = PRODUCTION_AT(UI_PAD);
            w = UI_W(PRODUCTION_W - 112 - UI_PAD);
            h = UI_H(PRODUCTION_CONTENT_H - 2 * UI_PAD);
        };
    };
};
