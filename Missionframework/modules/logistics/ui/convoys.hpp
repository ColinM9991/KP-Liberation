/*
    File: convoys.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Dialog to manage logistic convoys, their trucks, routes and cargo.
*/

#define CONVOYS_W 200
#define CONVOYS_CONTENT_H 106
#define CONVOYS_X UI_CENTER_X(CONVOYS_W)
#define CONVOYS_Y UI_CENTER_Y(UI_TITLE + CONVOYS_CONTENT_H + UI_FOOTER)
#define CONVOYS_BODY_Y (CONVOYS_Y + UI_H(UI_TITLE))
#define CONVOYS_FOOTER_Y (CONVOYS_BODY_Y + UI_H(CONVOYS_CONTENT_H))
#define CONVOYS_LIST_W 48
#define CONVOYS_DETAIL_X (CONVOYS_X + UI_W(52))
#define CONVOYS_DETAIL_W 60
#define CONVOYS_HALF_W 29.5
#define CONVOYS_THIRD_W 19
#define CONVOYS_VALUE_X (CONVOYS_DETAIL_X + UI_W(28))
#define CONVOYS_VALUE_W 32
#define CONVOYS_ROW(INDEX) (CONVOYS_BODY_Y + UI_H(UI_PAD + (INDEX) * 6))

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
        class Footer: KPLIB_ui_footer {
            x = CONVOYS_X;
            y = CONVOYS_FOOTER_Y;
            w = UI_W(CONVOYS_W);
            h = UI_H(UI_FOOTER);
        };
    };

    class controls {
        class CloseCross: KPLIB_ui_buttonClose {
            x = CONVOYS_X + UI_W(CONVOYS_W - UI_TITLE);
            y = CONVOYS_Y;
            w = UI_W(UI_TITLE);
            h = UI_H(UI_TITLE);
        };
        class LogisticList: KPLIB_ui_listbox {
            idc = 75802;
            x = CONVOYS_X + UI_W(UI_PAD);
            y = CONVOYS_BODY_Y + UI_H(UI_PAD);
            w = UI_W(CONVOYS_LIST_W);
            h = UI_H(CONVOYS_CONTENT_H - 2 * UI_PAD - UI_ROW - UI_GAP);
        };
        class ButtonCreateLogisticGroup: KPLIB_ui_button {
            idc = 75803;
            text = "$STR_ADD";
            action = "['add'] call KPLIB_fnc_logistics_requestConvoyChange";
            x = CONVOYS_X + UI_W(UI_PAD);
            y = CONVOYS_BODY_Y + UI_H(CONVOYS_CONTENT_H - UI_PAD - UI_ROW);
            w = UI_W((CONVOYS_LIST_W - UI_GAP) / 2);
            h = UI_H(UI_ROW);
        };
        class ButtonDeleteLogisticGroup: ButtonCreateLogisticGroup {
            idc = 75804;
            text = "$STR_DEL";
            action = "['remove'] call KPLIB_fnc_logistics_requestConvoyChange";
            x = CONVOYS_X + UI_W(UI_PAD + (CONVOYS_LIST_W + UI_GAP) / 2);
        };
        class LogisticName: KPLIB_ui_section {
            idc = 75805;
            font = UI_FONT_TITLE;
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_ROW(0);
            w = UI_W(CONVOYS_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class StatusLabel: KPLIB_ui_textMuted {
            idc = 75806;
            text = "$STR_LOGISTIC_STATUS";
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_ROW(1);
            w = UI_W(28);
            h = UI_H(UI_ROW);
        };
        class Status: KPLIB_ui_textRight {
            idc = 75807;
            x = CONVOYS_VALUE_X;
            y = CONVOYS_ROW(1);
            w = UI_W(CONVOYS_VALUE_W);
            h = UI_H(UI_ROW);
        };
        class TimeLabel: KPLIB_ui_textMuted {
            idc = 75808;
            text = "$STR_PRODUCTION_TIMER";
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_ROW(2);
            w = UI_W(28);
            h = UI_H(UI_ROW);
        };
        class Time: KPLIB_ui_textRight {
            idc = 75809;
            x = CONVOYS_VALUE_X;
            y = CONVOYS_ROW(2);
            w = UI_W(CONVOYS_VALUE_W);
            h = UI_H(UI_ROW);
        };
        class DestinationLabel: KPLIB_ui_textMuted {
            idc = 758010;
            text = "$STR_LOGISTIC_DESTINATION";
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_ROW(3);
            w = UI_W(28);
            h = UI_H(UI_ROW);
        };
        class Destination: KPLIB_ui_textRight {
            idc = 758011;
            x = CONVOYS_VALUE_X;
            y = CONVOYS_ROW(3);
            w = UI_W(CONVOYS_VALUE_W);
            h = UI_H(UI_ROW);
        };
        class LoadedTitle: KPLIB_ui_section {
            idc = 758012;
            text = "$STR_LOGISTIC_LOADEDDETAIL";
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_ROW(4);
            w = UI_W(CONVOYS_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class TruckCountLabel: KPLIB_ui_textMuted {
            idc = 758013;
            text = "$STR_LOGISTIC_TRUCKCOUNT";
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_ROW(5);
            w = UI_W(28);
            h = UI_H(UI_ROW);
        };
        class TruckCount: KPLIB_ui_textRight {
            idc = 758014;
            x = CONVOYS_VALUE_X;
            y = CONVOYS_ROW(5);
            w = UI_W(CONVOYS_VALUE_W);
            h = UI_H(UI_ROW);
        };
        class LoadedSupplyLabel: KPLIB_ui_textMuted {
            idc = 758015;
            text = "$STR_MANPOWER";
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_ROW(6);
            w = UI_W(28);
            h = UI_H(UI_ROW);
        };
        class LoadedSupply: KPLIB_ui_textRight {
            idc = 758016;
            x = CONVOYS_VALUE_X;
            y = CONVOYS_ROW(6);
            w = UI_W(CONVOYS_VALUE_W);
            h = UI_H(UI_ROW);
        };
        class LoadedAmmoLabel: KPLIB_ui_textMuted {
            idc = 758017;
            text = "$STR_AMMO";
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_ROW(7);
            w = UI_W(28);
            h = UI_H(UI_ROW);
        };
        class LoadedAmmo: KPLIB_ui_textRight {
            idc = 758018;
            x = CONVOYS_VALUE_X;
            y = CONVOYS_ROW(7);
            w = UI_W(CONVOYS_VALUE_W);
            h = UI_H(UI_ROW);
        };
        class LoadedFuelLabel: KPLIB_ui_textMuted {
            idc = 758019;
            text = "$STR_FUEL";
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_ROW(8);
            w = UI_W(28);
            h = UI_H(UI_ROW);
        };
        class LoadedFuel: KPLIB_ui_textRight {
            idc = 758020;
            x = CONVOYS_VALUE_X;
            y = CONVOYS_ROW(8);
            w = UI_W(CONVOYS_VALUE_W);
            h = UI_H(UI_ROW);
        };
        class ButtonBuyTruck: KPLIB_ui_button {
            idc = 758021;
            text = "$STR_LOGSTIC_BUYTRUCK";
            action = "['buy'] call KPLIB_fnc_logistics_requestConvoyChange";
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_ROW(9);
            w = UI_W(CONVOYS_HALF_W);
            h = UI_H(UI_ROW);
        };
        class ButtonSellTruck: KPLIB_ui_button {
            idc = 758022;
            text = "$STR_LOGSTIC_SELLTRUCK";
            action = "['sell'] call KPLIB_fnc_logistics_requestConvoyChange";
            x = CONVOYS_DETAIL_X + UI_W(CONVOYS_DETAIL_W - CONVOYS_HALF_W);
            y = CONVOYS_ROW(9);
            w = UI_W(CONVOYS_HALF_W);
            h = UI_H(UI_ROW);
        };
        class ATitle: KPLIB_ui_section {
            idc = 758023;
            text = "$STR_LOGISTIC_LABELA";
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_ROW(10);
            w = UI_W(CONVOYS_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class ACombo: KPLIB_ui_combo {
            idc = 758024;
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_ROW(11);
            w = UI_W(CONVOYS_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class ALabel: KPLIB_ui_textCenter {
            idc = 758033;
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_ROW(11);
            w = UI_W(CONVOYS_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class ASupp: KPLIB_ui_edit {
            idc = 758025;
            tooltip = "$STR_LOGISTIC_TT_SUPPLY";
            x = CONVOYS_DETAIL_X + UI_W(0 * (CONVOYS_THIRD_W + 1.5));
            y = CONVOYS_ROW(12);
            w = UI_W(CONVOYS_THIRD_W);
            h = UI_H(UI_ROW);
        };
        class AAmmo: KPLIB_ui_edit {
            idc = 758026;
            tooltip = "$STR_LOGISTIC_TT_AMMO";
            x = CONVOYS_DETAIL_X + UI_W(1 * (CONVOYS_THIRD_W + 1.5));
            y = CONVOYS_ROW(12);
            w = UI_W(CONVOYS_THIRD_W);
            h = UI_H(UI_ROW);
        };
        class AFuel: KPLIB_ui_edit {
            idc = 758027;
            tooltip = "$STR_LOGISTIC_TT_FUEL";
            x = CONVOYS_DETAIL_X + UI_W(2 * (CONVOYS_THIRD_W + 1.5));
            y = CONVOYS_ROW(12);
            w = UI_W(CONVOYS_THIRD_W);
            h = UI_H(UI_ROW);
        };
        class BTitle: KPLIB_ui_section {
            idc = 758028;
            text = "$STR_LOGISTIC_LABELB";
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_ROW(13);
            w = UI_W(CONVOYS_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class BCombo: KPLIB_ui_combo {
            idc = 758029;
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_ROW(14);
            w = UI_W(CONVOYS_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class BLabel: KPLIB_ui_textCenter {
            idc = 758034;
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_ROW(14);
            w = UI_W(CONVOYS_DETAIL_W);
            h = UI_H(UI_ROW);
        };
        class BSupp: KPLIB_ui_edit {
            idc = 758030;
            tooltip = "$STR_LOGISTIC_TT_SUPPLY";
            x = CONVOYS_DETAIL_X + UI_W(0 * (CONVOYS_THIRD_W + 1.5));
            y = CONVOYS_ROW(15);
            w = UI_W(CONVOYS_THIRD_W);
            h = UI_H(UI_ROW);
        };
        class BAmmo: KPLIB_ui_edit {
            idc = 758031;
            tooltip = "$STR_LOGISTIC_TT_AMMO";
            x = CONVOYS_DETAIL_X + UI_W(1 * (CONVOYS_THIRD_W + 1.5));
            y = CONVOYS_ROW(15);
            w = UI_W(CONVOYS_THIRD_W);
            h = UI_H(UI_ROW);
        };
        class BFuel: KPLIB_ui_edit {
            idc = 758032;
            tooltip = "$STR_LOGISTIC_TT_FUEL";
            x = CONVOYS_DETAIL_X + UI_W(2 * (CONVOYS_THIRD_W + 1.5));
            y = CONVOYS_ROW(15);
            w = UI_W(CONVOYS_THIRD_W);
            h = UI_H(UI_ROW);
        };
        class ButtonAbortLogistic: KPLIB_ui_button {
            idc = 758081;
            text = "$STR_LOGISTIC_CANCEL";
            action = "['abort'] call KPLIB_fnc_logistics_requestConvoyChange";
            x = CONVOYS_DETAIL_X;
            y = CONVOYS_ROW(16);
            w = UI_W(CONVOYS_HALF_W);
            h = UI_H(UI_ROW);
        };
        class ButtonSaveLogistic: KPLIB_ui_buttonPrimary {
            idc = 758080;
            text = "$STR_LOGISTIC_CONFIRM";
            action = "['save'] call KPLIB_fnc_logistics_requestConvoyChange";
            x = CONVOYS_DETAIL_X + UI_W(CONVOYS_DETAIL_W - CONVOYS_HALF_W);
            y = CONVOYS_ROW(16);
            w = UI_W(CONVOYS_HALF_W);
            h = UI_H(UI_ROW);
        };
        class LogisticMap: KPLIB_ui_map {
            idc = 758098;
            x = CONVOYS_X + UI_W(114);
            y = CONVOYS_BODY_Y + UI_H(UI_PAD);
            w = UI_W(CONVOYS_W - 114 - UI_PAD);
            h = UI_H(CONVOYS_CONTENT_H - 2 * UI_PAD);
        };
        class ButtonClose2: KPLIB_ui_button {
            idc = 758099;
            text = "$STR_CLOSE";
            action = "closeDialog 0";
            x = CONVOYS_X + UI_W(CONVOYS_W - UI_BUTTON - UI_GAP);
            y = CONVOYS_FOOTER_Y + UI_H(UI_GAP);
            w = UI_W(UI_BUTTON);
            h = UI_H(UI_ROW);
        };
    };
};
