/*
    File: overlay.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Always-on overlay with the resource strip, the sector card, the attack card and the active sectors.
*/

#define HUD_MARGIN 2
#define HUD_RSC_W 30
#define HUD_RSC_ROW 5
#define HUD_RSC_X UI_RIGHT_X(HUD_RSC_W, HUD_MARGIN)
#define HUD_RSC_Y (safeZoneY + safeZoneH * 0.39)
#define HUD_RSC_H 55
#define HUD_RSC_AT(N) (HUD_RSC_Y + UI_H(N))
#define HUD_CARD_W 64
#define HUD_CARD_X UI_RIGHT_X(HUD_CARD_W, HUD_MARGIN)
#define HUD_SECTOR_H 17
#define HUD_SECTOR_Y (HUD_RSC_Y - UI_H(HUD_SECTOR_H + UI_PAD))
#define HUD_ATTACK_H 13
#define HUD_ATTACK_Y (HUD_SECTOR_Y - UI_H(HUD_ATTACK_H + UI_PAD))
#define HUD_ACTIVE_Y (HUD_RSC_Y + UI_H(HUD_RSC_H + UI_PAD))
#define HUD_ACTIVE_H 40
#define HUD_CARD_INNER_W (HUD_CARD_W - 2 * UI_PAD)

class KPLIB_overlay {
    idd = 6666;
    duration = 1e6;
    fadeIn = 0;
    fadeOut = 0;
    movingEnable = 0;
    onLoad = "uiNamespace setVariable ['KPLIB_overlay', _this select 0];";

    class controls {
        class BGPicture: ctrlStatic {
            idc = 758001;
            colorBackground[] = UI_COLOR_HUD_PANEL;
            x = HUD_RSC_X;
            y = HUD_RSC_Y;
            w = UI_W(HUD_RSC_W);
            h = UI_H(HUD_RSC_H);
        };
        class ResourcePicture: KPLIB_ui_picture {
            x = HUD_RSC_X + UI_W(1.5);
            w = UI_W(4);
            h = UI_H(4);
        };
        class ResourceLabel: KPLIB_ui_textRight {
            font = UI_FONT_NUMBER;
            colorText[] = {1, 1, 1, 1};
            shadow = 0;
            x = HUD_RSC_X + UI_W(6);
            w = UI_W(HUD_RSC_W - 7.5);
            h = UI_H(HUD_RSC_ROW);
        };
        class ResourceTrack: KPLIB_ui_track {
            x = HUD_RSC_X + UI_W(6);
            w = UI_W(HUD_RSC_W - 7.5);
            h = UI_H(0.6);
        };
        class ResourceBar: KPLIB_ui_progress {
            colorBar[] = {1, 1, 1, 0.9};
            x = HUD_RSC_X + UI_W(6);
            w = UI_W(HUD_RSC_W - 7.5);
            h = UI_H(0.6);
        };
        class ResourceSeparator: KPLIB_ui_line {
            x = HUD_RSC_X + UI_W(1.5);
            w = UI_W(HUD_RSC_W - 3);
            h = UI_H(0.2);
        };
        class PictureFOB: ResourcePicture {
            idc = 758002;
            text = UI_ICON_FOB;
            colorText[] = {1, 1, 1, 1};
            y = HUD_RSC_AT(1.5);
        };
        class LabelFOB: ResourceLabel {
            idc = 758004;
            y = HUD_RSC_AT(1);
            font = UI_FONT_TITLE;
            sizeEx = UI_TEXT_S;
        };
        class SeparatorFOB: ResourceSeparator {
            idc = 758032;
            y = HUD_RSC_AT(6.4);
        };
        class PictureSupplies: ResourcePicture {
            idc = 758005;
            text = UI_ICON_SUPPLIES;
            colorText[] = UI_COLOR_SUPPLIES;
            y = HUD_RSC_AT(7.5);
        };
        class LabelSupplies: ResourceLabel {
            idc = 758007;
            y = HUD_RSC_AT(7);
        };
        class PictureAmmo: ResourcePicture {
            idc = 758008;
            text = UI_ICON_AMMO;
            colorText[] = UI_COLOR_AMMO;
            y = HUD_RSC_AT(12.5);
        };
        class LabelAmmo: ResourceLabel {
            idc = 758010;
            y = HUD_RSC_AT(12);
        };
        class PictureFuel: ResourcePicture {
            idc = 758011;
            text = UI_ICON_FUEL;
            colorText[] = UI_COLOR_FUEL;
            y = HUD_RSC_AT(17.5);
        };
        class LabelFuel: ResourceLabel {
            idc = 758013;
            y = HUD_RSC_AT(17);
        };
        class SeparatorFuel: ResourceSeparator {
            idc = 758033;
            y = HUD_RSC_AT(22.4);
        };
        class PictureCap: ResourcePicture {
            idc = 758014;
            text = UI_ICON_UNITS;
            colorText[] = {1, 1, 1, 1};
            y = HUD_RSC_AT(23.5);
        };
        class LabelCap: ResourceLabel {
            idc = 758016;
            y = HUD_RSC_AT(23);
        };
        class TrackCap: ResourceTrack {
            idc = 758003;
            y = HUD_RSC_AT(27.4);
        };
        class BarCap: ResourceBar {
            idc = 758015;
            y = HUD_RSC_AT(27.4);
        };
        class PictureHeli: ResourcePicture {
            idc = 758017;
            text = UI_ICON_HELI;
            colorText[] = {1, 1, 1, 1};
            y = HUD_RSC_AT(28.5);
        };
        class LabelHeli: ResourceLabel {
            idc = 758019;
            y = HUD_RSC_AT(28);
        };
        class PicturePlane: ResourcePicture {
            idc = 758020;
            text = UI_ICON_PLANE;
            colorText[] = {1, 1, 1, 1};
            y = HUD_RSC_AT(33.5);
        };
        class LabelPlane: ResourceLabel {
            idc = 758022;
            y = HUD_RSC_AT(33);
        };
        class SeparatorPlane: ResourceSeparator {
            idc = 758034;
            y = HUD_RSC_AT(38.4);
        };
        class PictureCombatReadiness: ResourcePicture {
            idc = 758023;
            text = UI_ICON_ALERT;
            colorText[] = UI_COLOR_FUEL;
            y = HUD_RSC_AT(39.5);
        };
        class LabelCombatReadiness: ResourceLabel {
            idc = 758025;
            y = HUD_RSC_AT(39);
        };
        class TrackCombatReadiness: ResourceTrack {
            idc = 758006;
            y = HUD_RSC_AT(43.4);
        };
        class BarCombatReadiness: ResourceBar {
            idc = 758024;
            y = HUD_RSC_AT(43.4);
        };
        class PictureCivRep: ResourcePicture {
            idc = 758026;
            text = UI_ICON_CIVILIANS;
            colorText[] = {1, 1, 1, 1};
            y = HUD_RSC_AT(44.5);
        };
        class LabelCivRep: ResourceLabel {
            idc = 758028;
            y = HUD_RSC_AT(44);
        };
        class PictureIntel: ResourcePicture {
            idc = 758029;
            text = UI_ICON_INTEL;
            colorText[] = UI_COLOR_INTEL;
            y = HUD_RSC_AT(49.5);
        };
        class LabelIntel: ResourceLabel {
            idc = 758031;
            y = HUD_RSC_AT(49);
        };
        class BGPictureSector: ctrlStatic {
            idc = 201;
            colorBackground[] = UI_COLOR_HUD_CARD;
            x = HUD_CARD_X;
            y = HUD_SECTOR_Y;
            w = UI_W(HUD_CARD_W);
            h = UI_H(HUD_SECTOR_H);
        };
        class LabelPoint: KPLIB_ui_text {
            idc = 205;
            font = UI_FONT_TITLE;
            sizeEx = UI_TEXT_L;
            x = HUD_CARD_X + UI_W(UI_PAD);
            y = HUD_SECTOR_Y + UI_H(1);
            w = UI_W(HUD_CARD_INNER_W);
            h = UI_H(UI_ROW);
        };
        class LabelSectorState: KPLIB_ui_textSmallRight {
            idc = 206;
            x = HUD_CARD_X + UI_W(UI_PAD);
            y = HUD_SECTOR_Y + UI_H(1);
            w = UI_W(HUD_CARD_INNER_W);
            h = UI_H(UI_ROW);
        };
        class CaptureFrame: ctrlStatic {
            idc = 202;
            colorBackground[] = UI_COLOR_TRACK;
            x = HUD_CARD_X + UI_W(UI_PAD);
            y = HUD_SECTOR_Y + UI_H(7);
            w = UI_W(HUD_CARD_INNER_W);
            h = UI_H(1.6);
        };
        class CaptureFrame_OPFOR: ctrlStatic {
            idc = 203;
            colorBackground[] = {0.75, 0.15, 0.1, 1};
            x = HUD_CARD_X + UI_W(UI_PAD);
            y = HUD_SECTOR_Y + UI_H(7);
            w = UI_W(HUD_CARD_INNER_W);
            h = UI_H(1.6);
        };
        class CaptureFrame_BLUFOR: CaptureFrame_OPFOR {
            idc = 244;
            colorBackground[] = {0.15, 0.45, 0.9, 1};
        };
        class LabelShare: KPLIB_ui_textSmall {
            idc = 207;
            x = HUD_CARD_X + UI_W(UI_PAD);
            y = HUD_SECTOR_Y + UI_H(10);
            w = UI_W(HUD_CARD_INNER_W);
            h = UI_H(UI_ROW);
        };
        class LabelEnemies: KPLIB_ui_textSmallRight {
            idc = 208;
            x = HUD_CARD_X + UI_W(UI_PAD);
            y = HUD_SECTOR_Y + UI_H(10);
            w = UI_W(HUD_CARD_INNER_W);
            h = UI_H(UI_ROW);
        };
        class AlertBGPicture: ctrlStatic {
            idc = 401;
            colorBackground[] = UI_COLOR_HUD_CARD;
            x = HUD_CARD_X;
            y = HUD_ATTACK_Y;
            w = UI_W(HUD_CARD_W);
            h = UI_H(HUD_ATTACK_H);
        };
        class AlertEdge: ctrlStatic {
            idc = 404;
            colorBackground[] = UI_COLOR_IGUI_ERROR;
            x = HUD_CARD_X;
            y = HUD_ATTACK_Y;
            w = UI_W(0.8);
            h = UI_H(HUD_ATTACK_H);
        };
        class AlertLabel: KPLIB_ui_text {
            idc = 402;
            sizeEx = UI_TEXT_S;
            colorText[] = UI_COLOR_IGUI_ERROR;
            x = HUD_CARD_X + UI_W(UI_PAD + 0.8);
            y = HUD_ATTACK_Y + UI_H(1);
            w = UI_W(HUD_CARD_INNER_W);
            h = UI_H(4);
        };
        class AlertTimer: KPLIB_ui_text {
            idc = 403;
            font = UI_FONT_NUMBER;
            sizeEx = UI_TEXT_XL;
            x = HUD_CARD_X + UI_W(UI_PAD + 0.8);
            y = HUD_ATTACK_Y + UI_H(5);
            w = UI_W(HUD_CARD_INNER_W);
            h = UI_H(7);
        };
        class BGPictureActiveSectors: ctrlStatic {
            idc = 517;
            colorBackground[] = UI_COLOR_HUD_PANEL;
            x = HUD_CARD_X;
            y = HUD_ACTIVE_Y;
            w = UI_W(HUD_CARD_W);
            h = UI_H(HUD_ACTIVE_H);
        };
        class ActiveSectorsTitle: KPLIB_ui_textSmall {
            idc = 518;
            text = "$STR_ACTIVE_SECTORS";
            x = HUD_CARD_X + UI_W(UI_PAD);
            y = HUD_ACTIVE_Y + UI_H(1);
            w = UI_W(HUD_CARD_INNER_W);
            h = UI_H(UI_ROW);
        };
        class ActiveSectors: KPLIB_ui_structuredText {
            idc = 516;
            size = UI_TEXT_S;
            shadow = 0;
            x = HUD_CARD_X + UI_W(UI_PAD);
            y = HUD_ACTIVE_Y + UI_H(6);
            w = UI_W(HUD_CARD_INNER_W);
            h = UI_H(HUD_ACTIVE_H - 7);
        };
    };
};
