/*
    File: overlay.hpp
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-12
    Last Update: 2026-12-12
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Mission overlay with the resource column, sector capture bar, attack warning and active sectors.
*/

#define HUD_MARGIN 2
#define HUD_RSC_W 34
#define HUD_RSC_ROW 5
#define HUD_RSC_X UI_RIGHT_X(HUD_RSC_W, HUD_MARGIN)
#define HUD_RSC_Y (safeZoneY + safeZoneH * 0.4)
#define HUD_RSC_ROW_Y(INDEX) (HUD_RSC_Y + UI_H(1 + (INDEX) * HUD_RSC_ROW))
#define HUD_BLOCK_W 60
#define HUD_BLOCK_H 12
#define HUD_BLOCK_X UI_RIGHT_X(HUD_BLOCK_W, HUD_MARGIN)
#define HUD_SECTOR_Y (HUD_RSC_Y - UI_H(HUD_BLOCK_H + UI_PAD))
#define HUD_ATTACK_Y (HUD_SECTOR_Y - UI_H(HUD_BLOCK_H + UI_PAD))
#define HUD_BAR_W 56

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
            h = UI_H(2 + 10 * HUD_RSC_ROW);
        };
        class ResourcePicture: KPLIB_ui_picture {
            x = HUD_RSC_X + UI_W(HUD_RSC_W - 5);
            w = UI_W(4);
            h = UI_H(4);
        };
        class ResourceLabel: KPLIB_ui_textRight {
            font = UI_FONT_NUMBER;
            shadow = 1;
            x = HUD_RSC_X + UI_W(1);
            w = UI_W(HUD_RSC_W - 7);
            h = UI_H(HUD_RSC_ROW);
        };
        class PictureFOB: ResourcePicture {
            idc = 758002;
            text = UI_ICON_FOB;
            colorText[] = UI_COLOR_IGUI_TEXT;
            y = HUD_RSC_ROW_Y(0) + UI_H(0.5);
        };
        class LabelFOB: ResourceLabel {
            idc = 758004;
            colorText[] = UI_COLOR_IGUI_TEXT;
            y = HUD_RSC_ROW_Y(0);
        };
        class PictureSupplies: ResourcePicture {
            idc = 758005;
            text = UI_ICON_SUPPLIES;
            colorText[] = UI_COLOR_SUPPLIES;
            y = HUD_RSC_ROW_Y(1) + UI_H(0.5);
        };
        class LabelSupplies: ResourceLabel {
            idc = 758007;
            colorText[] = UI_COLOR_SUPPLIES;
            y = HUD_RSC_ROW_Y(1);
        };
        class PictureAmmo: ResourcePicture {
            idc = 758008;
            text = UI_ICON_AMMO;
            colorText[] = UI_COLOR_AMMO;
            y = HUD_RSC_ROW_Y(2) + UI_H(0.5);
        };
        class LabelAmmo: ResourceLabel {
            idc = 758010;
            colorText[] = UI_COLOR_AMMO;
            y = HUD_RSC_ROW_Y(2);
        };
        class PictureFuel: ResourcePicture {
            idc = 758011;
            text = UI_ICON_FUEL;
            colorText[] = UI_COLOR_FUEL;
            y = HUD_RSC_ROW_Y(3) + UI_H(0.5);
        };
        class LabelFuel: ResourceLabel {
            idc = 758013;
            colorText[] = UI_COLOR_FUEL;
            y = HUD_RSC_ROW_Y(3);
        };
        class PictureCap: ResourcePicture {
            idc = 758014;
            text = UI_ICON_UNITS;
            colorText[] = UI_COLOR_IGUI_TEXT;
            y = HUD_RSC_ROW_Y(4) + UI_H(0.5);
        };
        class LabelCap: ResourceLabel {
            idc = 758016;
            colorText[] = UI_COLOR_IGUI_TEXT;
            y = HUD_RSC_ROW_Y(4);
        };
        class PictureHeli: ResourcePicture {
            idc = 758017;
            text = UI_ICON_HELI;
            colorText[] = UI_COLOR_IGUI_TEXT;
            y = HUD_RSC_ROW_Y(5) + UI_H(0.5);
        };
        class LabelHeli: ResourceLabel {
            idc = 758019;
            colorText[] = UI_COLOR_IGUI_TEXT;
            y = HUD_RSC_ROW_Y(5);
        };
        class PicturePlane: ResourcePicture {
            idc = 758020;
            text = UI_ICON_PLANE;
            colorText[] = UI_COLOR_IGUI_TEXT;
            y = HUD_RSC_ROW_Y(6) + UI_H(0.5);
        };
        class LabelPlane: ResourceLabel {
            idc = 758022;
            colorText[] = UI_COLOR_IGUI_TEXT;
            y = HUD_RSC_ROW_Y(6);
        };
        class PictureCombatReadiness: ResourcePicture {
            idc = 758023;
            text = UI_ICON_ALERT;
            colorText[] = UI_COLOR_IGUI_TEXT;
            y = HUD_RSC_ROW_Y(7) + UI_H(0.5);
        };
        class LabelCombatReadiness: ResourceLabel {
            idc = 758025;
            colorText[] = UI_COLOR_IGUI_TEXT;
            y = HUD_RSC_ROW_Y(7);
        };
        class PictureCivRep: ResourcePicture {
            idc = 758026;
            text = UI_ICON_CIVILIANS;
            colorText[] = UI_COLOR_IGUI_TEXT;
            y = HUD_RSC_ROW_Y(8) + UI_H(0.5);
        };
        class LabelCivRep: ResourceLabel {
            idc = 758028;
            colorText[] = UI_COLOR_IGUI_TEXT;
            y = HUD_RSC_ROW_Y(8);
        };
        class PictureIntel: ResourcePicture {
            idc = 758029;
            text = UI_ICON_INTEL;
            colorText[] = UI_COLOR_INTEL;
            y = HUD_RSC_ROW_Y(9) + UI_H(0.5);
        };
        class LabelIntel: ResourceLabel {
            idc = 758031;
            colorText[] = UI_COLOR_INTEL;
            y = HUD_RSC_ROW_Y(9);
        };
        class BGPictureSector: ctrlStatic {
            idc = 201;
            colorBackground[] = UI_COLOR_HUD_PANEL;
            x = HUD_BLOCK_X;
            y = HUD_SECTOR_Y;
            w = UI_W(HUD_BLOCK_W);
            h = UI_H(HUD_BLOCK_H);
        };
        class LabelPoint: KPLIB_ui_textRight {
            idc = 205;
            font = UI_FONT_TITLE;
            shadow = 1;
            x = HUD_BLOCK_X + UI_W(UI_PAD);
            y = HUD_SECTOR_Y + UI_H(1);
            w = UI_W(HUD_BAR_W);
            h = UI_H(UI_ROW);
        };
        class CaptureFrame: ctrlStatic {
            idc = 202;
            colorBackground[] = {0, 0, 0, 0.6};
            x = HUD_BLOCK_X + UI_W(UI_PAD - 0.5);
            y = HUD_SECTOR_Y + UI_H(7.5);
            w = UI_W(HUD_BAR_W + 1);
            h = UI_H(3);
        };
        class CaptureFrame_OPFOR: ctrlStatic {
            idc = 203;
            colorBackground[] = {0.75, 0.15, 0.1, 1};
            x = HUD_BLOCK_X + UI_W(UI_PAD);
            y = HUD_SECTOR_Y + UI_H(8);
            w = UI_W(HUD_BAR_W);
            h = UI_H(2);
        };
        class CaptureFrame_BLUFOR: CaptureFrame_OPFOR {
            idc = 244;
            colorBackground[] = {0.15, 0.45, 0.9, 1};
        };
        class AlertBGPicture: ctrlStatic {
            idc = 401;
            colorBackground[] = UI_COLOR_HUD_PANEL;
            x = HUD_BLOCK_X;
            y = HUD_ATTACK_Y;
            w = UI_W(HUD_BLOCK_W);
            h = UI_H(HUD_BLOCK_H);
        };
        class AlertLabel: KPLIB_ui_textCenter {
            idc = 402;
            font = UI_FONT_TITLE;
            colorText[] = UI_COLOR_IGUI_ERROR;
            shadow = 1;
            x = HUD_BLOCK_X;
            y = HUD_ATTACK_Y + UI_H(1);
            w = UI_W(HUD_BLOCK_W);
            h = UI_H(UI_ROW);
        };
        class AlertTimer: AlertLabel {
            idc = 403;
            font = UI_FONT_NUMBER;
            sizeEx = UI_TEXT_L;
            y = HUD_ATTACK_Y + UI_H(6);
        };
        class BGPictureActiveSectors: ctrlStatic {
            idc = 517;
            colorBackground[] = UI_COLOR_HUD_PANEL;
            x = UI_RIGHT_X(HUD_BLOCK_W, HUD_MARGIN);
            y = safeZoneY + safeZoneH * 0.8;
            w = UI_W(HUD_BLOCK_W);
            h = safeZoneH * 0.18;
        };
        class ActiveSectors: KPLIB_ui_structuredText {
            idc = 516;
            size = UI_TEXT_S;
            shadow = 1;
            x = UI_RIGHT_X(HUD_BLOCK_W - UI_PAD, HUD_MARGIN + UI_PAD);
            y = safeZoneY + safeZoneH * 0.8 + UI_H(1);
            w = UI_W(HUD_BLOCK_W - 2 * UI_PAD);
            h = safeZoneH * 0.18 - UI_H(2);
        };
    };
};
