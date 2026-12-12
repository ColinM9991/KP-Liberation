/*
    File: convoys.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Dialog to manage the supply convoys, their trucks and their routes.
*/

#define CONVOYS_W 200
#define CONVOYS_CONTENT_H 116
#define CONVOYS_X UI_CENTER_X(CONVOYS_W)
#define CONVOYS_Y UI_CENTER_Y(UI_TITLE + CONVOYS_CONTENT_H)
#define CONVOYS_BODY_Y (CONVOYS_Y + UI_H(UI_TITLE))
#define CONVOYS_BODY_BOTTOM (CONVOYS_BODY_Y + UI_H(CONVOYS_CONTENT_H))
#define CONVOYS_LIST_X (CONVOYS_X + UI_W(UI_PAD))
#define CONVOYS_LIST_W 48
#define CONVOYS_DETAIL_X (CONVOYS_X + UI_W(52))
#define CONVOYS_DETAIL_W 58
#define CONVOYS_AT(N) (CONVOYS_BODY_Y + UI_H(N))
#define CONVOYS_HALF_W ((CONVOYS_DETAIL_W - UI_GAP) / 2)
#define CONVOYS_CARGO_W ((CONVOYS_DETAIL_W - 2 * UI_GAP) / 3)
#define CONVOYS_CARGO_X(INDEX) (CONVOYS_DETAIL_X + UI_W((INDEX) * (CONVOYS_CARGO_W + UI_GAP)))

class liberation_logistic {
    idd = 75802;
    movingEnable = 0;

    class controlsBackground {
        class Title: KPLIB_ui_title {
            text = "$STR_LOGISTIC_HEADER";
            x = CONVOYS_X;
            y = CONVOYS_Y;
            w = UI_W(CONVOYS_W);
            h = UI_H(UI_TITLE);
        };
        class Background: KPLIB_ui_background {
            x = CONVOYS_X;
            y = CONVOYS_BODY_Y;
            w = UI_W(CONVOYS_W);
            h = UI_H(CONVOYS_CONTENT_H);
        };
        class ASupplyIcon: KPLIB_ui_picture {
            text = UI_ICON_SUPPLIES;
            colorText[] = UI_COLOR_SUPPLIES;
            x = CONVOYS_CARGO_X(0);
            y = CONVOYS_AT(56);
            w = UI_W(UI_ROW);
            h = UI_H(UI_ROW);
        };
        class AAmmoIcon: KPLIB_ui_picture {
            text = UI_ICON_AMMO;
            colorText[] = UI_COLOR_AMMO;
            x = CONVOYS_CARGO_X(1);
            y = CONVOYS_AT(56);
            w = UI_W(UI_ROW);
            h = UI_H(UI_ROW);
        };
        class AFuelIcon: KPLIB_ui_picture {
            text = UI_ICON_FUEL;
            colorText[] = UI_COLOR_FUEL;
            x = CONVOYS_CARGO_X(2);
            y = CONVOYS_AT(56);
            w = UI_W(UI_ROW);
            h = UI_H(UI_ROW);
        };
        class BSupplyIcon: KPLIB_ui_picture {
            text = UI_ICON_SUPPLIES;
            colorText[] = UI_COLOR_SUPPLIES;
            x = CONVOYS_CARGO_X(0);
            y = CONVOYS_AT(78);
            w = UI_W(UI_ROW);
            h = UI_H(UI_ROW);
        };
        class BAmmoIcon: KPLIB_ui_picture {
            text = UI_ICON_AMMO;
            colorText[] = UI_COLOR_AMMO;
            x = CONVOYS_CARGO_X(1);
            y = CONVOYS_AT(78);
            w = UI_W(UI_ROW);
            h = UI_H(UI_ROW);
        };
        class BFuelIcon: KPLIB_ui_picture {
            text = UI_ICON_FUEL;
            colorText[] = UI_COLOR_FUEL;
            x = CONVOYS_CARGO_X(2);
            y = CONVOYS_AT(78);
            w = UI_W(UI_ROW);
            h = UI_H(UI_ROW);
        };
    };

    class controls {
        class CloseCross: KPLIB_ui_buttonClose {
            x = CONVOYS_X + UI_W(CONVOYS_W - UI_TITLE);
            y = CONVOYS_Y;
            w = UI_W(UI_TITLE);
            h = UI_H(UI_TITLE);
        };
        class LogisticList: KPLIB_ui_listRich {
            idc = 75802;
            x = CONVOYS_LIST_X;
            y = CONVOYS_AT(UI_PAD);
            w = UI_W(CONVOYS_LIST_W);
            h = UI_H(CONVOYS_CONTENT_H - 3 * UI_PAD - UI_BTN_H);
        };
        class ButtonCreateLogisticGroup: KPLIB_ui_button {
            idc = 75803;
            text = "$STR_ADD";
            action = "['add'] call KPLIB_fnc_logistics_requestConvoyChange";
            x = CONVOYS_LIST_X;
            y = UI_BTN_Y(CONVOYS_BODY_BOTTOM);
            w = UI_W((CONVOYS_LIST_W - UI_GAP) / 2);
            h = UI_H(UI_BTN_H);
        };
        class ButtonDeleteLogisticGroup: ButtonCreateLogisticGroup {
            idc = 75804;
            text = "$STR_DEL";
            action = "['remove'] call KPLIB_fnc_logistics_requestConvoyChange";
            x = CONVOYS_LIST_X + UI_W((CONVOYS_LIST_W + UI_GAP) / 2);
        };
        class LogisticName: KPLIB_ui_textName {
            idc = 75805;
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_AT(UI_PAD);
            w = UI_W(CONVOYS_DETAIL_W);
            h = UI_H(7);
        };
        class Status: KPLIB_ui_textSmall {
            idc = 75807;
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_AT(9);
            w = UI_W(CONVOYS_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class TimeLabel: KPLIB_ui_textMuted {
            idc = 75808;
            text = "$STR_PRODUCTION_TIMER";
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_AT(15);
            w = UI_W(24);
            h = UI_H(UI_ROW);
        };
        class Time: KPLIB_ui_textRight {
            idc = 75809;
            x = CONVOYS_DETAIL_X + UI_W(24);
            y = CONVOYS_AT(15);
            w = UI_W(CONVOYS_DETAIL_W - 24);
            h = UI_H(UI_ROW);
        };
        class TimeTrack: KPLIB_ui_track {
            idc = 758010;
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_AT(20.5);
            w = UI_W(CONVOYS_DETAIL_W);
            h = UI_H(UI_BAR);
        };
        class TimeBar: KPLIB_ui_progress {
            idc = 758011;
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_AT(20.5);
            w = UI_W(CONVOYS_DETAIL_W);
            h = UI_H(UI_BAR);
        };
        class TrucksTitle: KPLIB_ui_section {
            idc = 758012;
            text = "$STR_LOGISTIC_TRUCKCOUNT";
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_AT(25);
            w = UI_W(CONVOYS_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class ButtonSellTruck: KPLIB_ui_button {
            idc = 758022;
            text = "-";
            tooltip = "$STR_LOGSTIC_SELLTRUCK";
            action = "['sell'] call KPLIB_fnc_logistics_requestConvoyChange";
            x = CONVOYS_DETAIL_X + UI_W(CONVOYS_DETAIL_W - 20);
            y = CONVOYS_AT(25);
            w = UI_W(UI_ROW);
            h = UI_H(UI_ROW);
        };
        class TruckCount: KPLIB_ui_textCenter {
            idc = 758014;
            font = UI_FONT_NUMBER;
            x = CONVOYS_DETAIL_X + UI_W(CONVOYS_DETAIL_W - 15);
            y = CONVOYS_AT(25);
            w = UI_W(10);
            h = UI_H(UI_ROW);
        };
        class ButtonBuyTruck: ButtonSellTruck {
            idc = 758021;
            text = "+";
            tooltip = "$STR_LOGSTIC_BUYTRUCK";
            action = "['buy'] call KPLIB_fnc_logistics_requestConvoyChange";
            x = CONVOYS_DETAIL_X + UI_W(CONVOYS_DETAIL_W - UI_ROW);
        };
        class LoadedLabel: KPLIB_ui_textMuted {
            idc = 758013;
            text = "$STR_LOGISTIC_LOADEDDETAIL";
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_AT(31);
            w = UI_W(CONVOYS_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class LoadedSupplyIcon: KPLIB_ui_picture {
            idc = 758015;
            text = UI_ICON_SUPPLIES;
            colorText[] = UI_COLOR_SUPPLIES;
            x = CONVOYS_CARGO_X(0);
            y = CONVOYS_AT(37);
            w = UI_W(UI_ROW);
            h = UI_H(UI_ROW);
        };
        class LoadedSupply: KPLIB_ui_textNumber {
            idc = 758016;
            x = CONVOYS_CARGO_X(0) + UI_W(UI_ROW);
            y = CONVOYS_AT(37);
            w = UI_W(CONVOYS_CARGO_W - UI_ROW);
            h = UI_H(UI_ROW);
        };
        class LoadedAmmoIcon: KPLIB_ui_picture {
            idc = 758017;
            text = UI_ICON_AMMO;
            colorText[] = UI_COLOR_AMMO;
            x = CONVOYS_CARGO_X(1);
            y = CONVOYS_AT(37);
            w = UI_W(UI_ROW);
            h = UI_H(UI_ROW);
        };
        class LoadedAmmo: KPLIB_ui_textNumber {
            idc = 758018;
            x = CONVOYS_CARGO_X(1) + UI_W(UI_ROW);
            y = CONVOYS_AT(37);
            w = UI_W(CONVOYS_CARGO_W - UI_ROW);
            h = UI_H(UI_ROW);
        };
        class LoadedFuelIcon: KPLIB_ui_picture {
            idc = 758019;
            text = UI_ICON_FUEL;
            colorText[] = UI_COLOR_FUEL;
            x = CONVOYS_CARGO_X(2);
            y = CONVOYS_AT(37);
            w = UI_W(UI_ROW);
            h = UI_H(UI_ROW);
        };
        class LoadedFuel: KPLIB_ui_textNumber {
            idc = 758020;
            x = CONVOYS_CARGO_X(2) + UI_W(UI_ROW);
            y = CONVOYS_AT(37);
            w = UI_W(CONVOYS_CARGO_W - UI_ROW);
            h = UI_H(UI_ROW);
        };
        class ATitle: KPLIB_ui_section {
            idc = 758023;
            text = "$STR_LOGISTIC_LABELA";
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_AT(44);
            w = UI_W(CONVOYS_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class ACombo: KPLIB_ui_combo {
            idc = 758024;
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_AT(50);
            w = UI_W(CONVOYS_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class ALabel: KPLIB_ui_text {
            idc = 758033;
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_AT(50);
            w = UI_W(CONVOYS_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class ASupply: KPLIB_ui_edit {
            idc = 758025;
            text = "0";
            style = ST_RIGHT;
            x = CONVOYS_CARGO_X(0) + UI_W(UI_ROW);
            y = CONVOYS_AT(56);
            w = UI_W(CONVOYS_CARGO_W - UI_ROW);
            h = UI_H(UI_ROW);
        };
        class AAmmo: KPLIB_ui_edit {
            idc = 758026;
            text = "0";
            style = ST_RIGHT;
            x = CONVOYS_CARGO_X(1) + UI_W(UI_ROW);
            y = CONVOYS_AT(56);
            w = UI_W(CONVOYS_CARGO_W - UI_ROW);
            h = UI_H(UI_ROW);
        };
        class AFuel: KPLIB_ui_edit {
            idc = 758027;
            text = "0";
            style = ST_RIGHT;
            x = CONVOYS_CARGO_X(2) + UI_W(UI_ROW);
            y = CONVOYS_AT(56);
            w = UI_W(CONVOYS_CARGO_W - UI_ROW);
            h = UI_H(UI_ROW);
        };
        class BTitle: KPLIB_ui_section {
            idc = 758028;
            text = "$STR_LOGISTIC_LABELB";
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_AT(66);
            w = UI_W(CONVOYS_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class BCombo: KPLIB_ui_combo {
            idc = 758029;
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_AT(72);
            w = UI_W(CONVOYS_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class BLabel: KPLIB_ui_text {
            idc = 758034;
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_AT(72);
            w = UI_W(CONVOYS_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class BSupply: KPLIB_ui_edit {
            idc = 758030;
            text = "0";
            style = ST_RIGHT;
            x = CONVOYS_CARGO_X(0) + UI_W(UI_ROW);
            y = CONVOYS_AT(78);
            w = UI_W(CONVOYS_CARGO_W - UI_ROW);
            h = UI_H(UI_ROW);
        };
        class BAmmo: KPLIB_ui_edit {
            idc = 758031;
            text = "0";
            style = ST_RIGHT;
            x = CONVOYS_CARGO_X(1) + UI_W(UI_ROW);
            y = CONVOYS_AT(78);
            w = UI_W(CONVOYS_CARGO_W - UI_ROW);
            h = UI_H(UI_ROW);
        };
        class BFuel: KPLIB_ui_edit {
            idc = 758032;
            text = "0";
            style = ST_RIGHT;
            x = CONVOYS_CARGO_X(2) + UI_W(UI_ROW);
            y = CONVOYS_AT(78);
            w = UI_W(CONVOYS_CARGO_W - UI_ROW);
            h = UI_H(UI_ROW);
        };
        class ButtonAbortLogistic: KPLIB_ui_button {
            idc = 758081;
            text = "$STR_LOGISTIC_CANCEL";
            action = "['abort'] call KPLIB_fnc_logistics_requestConvoyChange";
            x = CONVOYS_DETAIL_X;
            y = UI_BTN_Y(CONVOYS_BODY_BOTTOM);
            w = UI_W(CONVOYS_HALF_W);
            h = UI_H(UI_BTN_H);
        };
        class ButtonSaveLogistic: KPLIB_ui_buttonPrimary {
            idc = 758080;
            text = "$STR_LOGISTIC_CONFIRM";
            action = "['save'] call KPLIB_fnc_logistics_requestConvoyChange";
            x = CONVOYS_DETAIL_X + UI_W(CONVOYS_HALF_W + UI_GAP);
            y = UI_BTN_Y(CONVOYS_BODY_BOTTOM);
            w = UI_W(CONVOYS_HALF_W);
            h = UI_H(UI_BTN_H);
        };
        class LogisticMap: KPLIB_ui_map {
            idc = 758098;
            x = CONVOYS_X + UI_W(112);
            y = CONVOYS_AT(UI_PAD);
            w = UI_W(CONVOYS_W - 112 - UI_PAD);
            h = UI_H(CONVOYS_CONTENT_H - 2 * UI_PAD);
        };
    };
};
