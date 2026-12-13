/*
    File: menu.hpp
    Author: KP Liberation Dev Team - https://github.com/KillahPotatoes
    Date: 2026-01-20
    Last Update: 2026-12-13
    License: MIT License - http://www.opensource.org/licenses/MIT
    
    Description:
        Build mode dialog with the item list, the cart, the resource bar and the key help.
*/
#include "defines.hpp"

// Component dimensions
#define BUTTON_WIDTH (20 * GRID_W)
#define BUTTON_HEIGHT (7 * GRID_H)
#define HEADER_HEIGHT (6 * GRID_H)
#define ROW_HEIGHT (5 * GRID_H)
#define INSET_X (1 * GRID_W)
#define INSET_Y (1 * GRID_H)
#define INNER_W (PANEL_W - 2 * INSET_X)
#define ICON_SIZE (4 * GRID_H)
#define DETAIL_HEIGHT (20 * GRID_H)
#define FOOTER_HEIGHT (18 * GRID_H)

// Panel dimensions
#define VERTICAL_OFFSET 5
#define HORIZONTAL_OFFSET 8
#define PANEL_W (80 * GRID_W)
#define PANEL_H (safeZoneH - (VERTICAL_OFFSET * 2) * GRID_H)
#define MIDDLE_X (BUILD_GROUP_X + PANEL_W + 4 * GRID_W)
#define MIDDLE_W (CART_GROUP_X - 4 * GRID_W - MIDDLE_X)

#define BUILD_GROUP_X (safeZoneX + HORIZONTAL_OFFSET * GRID_W)
#define CART_GROUP_X (safeZoneX + safeZoneW - PANEL_W - HORIZONTAL_OFFSET * GRID_W)
#define HEADER_Y (safeZoneY + VERTICAL_OFFSET * GRID_H)

#define GROUP_Y (HEADER_Y + HEADER_HEIGHT)
#define GROUP_H (PANEL_H - HEADER_HEIGHT)

// Relative positioning in group
#define COLUMN_X(FRACTION) (INSET_X + INNER_W * FRACTION)
#define COLUMN_ICON_X(FRACTION) (COLUMN_X(FRACTION) + 0.5 * GRID_W)
#define BUILD_HEADINGS_Y (2 * INSET_Y + ROW_HEIGHT)
#define BUILD_LIST_Y (BUILD_HEADINGS_Y + ROW_HEIGHT)
#define BUILD_LIST_H (GROUP_H - BUILD_LIST_Y - DETAIL_HEIGHT - INSET_Y)
#define DETAIL_Y (GROUP_H - DETAIL_HEIGHT)
#define CART_LIST_Y (INSET_Y + ROW_HEIGHT)
#define CART_AREA_H (GROUP_H - CART_LIST_Y - FOOTER_HEIGHT - ROW_HEIGHT - 2 * INSET_Y)
#define CART_LIST_H (CART_AREA_H * 0.6)
#define EDIT_HEADING_Y (CART_LIST_Y + CART_LIST_H + INSET_Y)
#define EDIT_LIST_Y (EDIT_HEADING_Y + ROW_HEIGHT)
#define EDIT_LIST_H (GROUP_H - EDIT_LIST_Y - FOOTER_HEIGHT - INSET_Y)
#define TOTAL_Y (GROUP_H - 16 * GRID_H)
#define BUTTON_Y (GROUP_H - BUTTON_HEIGHT - INSET_Y)

#define CONTROLS_W (76 * GRID_W)
#define CONTROLS_H (60 * GRID_H)
#define CONTROLS_KEYS_W (34 * GRID_W)
#define CONTROLS_X MIDDLE_X
#define CONTROLS_Y (safeZoneY + safeZoneH - (VERTICAL_OFFSET * GRID_H) - CONTROLS_H)

#define CALC_BUTTON(REL, IDX) (REL - INSET_X - (BUTTON_WIDTH * IDX) - (GRID_W * (IDX - 1)))

class RscBuildDialog
{
	idd = -1;
	movingEnable = 0;

	onLoad = "call KPLIB_fnc_build_onDisplayLoad;";
    onKeyDown = "[true, _this] call KPLIB_fnc_build_handleKeys";

	class controlsBackground
	{
		class MouseHandler : RscStructuredText
		{
			idc = -1;
			x = safeZoneX;
			y = safeZoneY;
			w = safeZoneW;
			h = safeZoneH;
			onMouseMoving = "['onMouseMoving', _this] call KPLIB_fnc_build_handleMouse;";
			onMouseButtonDown = "['onMouseButtonDown', _this] call KPLIB_fnc_build_handleMouse;";
			onMouseButtonUp = "['onMouseButtonUp', _this] call KPLIB_fnc_build_handleMouse;";
			onMouseEnter = "['onMouseEnter', _this] call KPLIB_fnc_build_handleMouse;";
			onMouseExit = "['onMouseExit', _this] call KPLIB_fnc_build_handleMouse;";
			colorBackground[] = {0, 0, 0, 0};
		};

		class ResourcesInformation : KPLIB_ui_structuredText {
			idc = BUILD_HEADER_RESOURCES;
			x = MIDDLE_X;
			y = HEADER_Y;
			w = MIDDLE_W;
			h = HEADER_HEIGHT;
			size = UI_TEXT_M;
			colorBackground[] = UI_COLOR_HUD_CARD;

			class Attributes {
				align = "center";
				valign = "middle";
			};
		};

		class ControlsBackground : KPLIB_ui_background {
			idc = BUILD_CONTROLS_BACKGROUND;
			x = CONTROLS_X;
			y = CONTROLS_Y;
			w = CONTROLS_W;
			h = CONTROLS_H;
			colorBackground[] = UI_COLOR_HUD_CARD;
		};

		class ControlsInformation : KPLIB_ui_structuredText {
			idc = BUILD_CONTROLS_INFORMATION;
			x = CONTROLS_X + INSET_X;
			y = CONTROLS_Y;
			w = CONTROLS_KEYS_W;
			h = CONTROLS_H;
			size = UI_TEXT_S;
		};

		class ControlsLabels : ControlsInformation {
			idc = BUILD_CONTROLS_LABELS;
			x = CONTROLS_X + INSET_X + CONTROLS_KEYS_W;
			w = CONTROLS_W - CONTROLS_KEYS_W - 2 * INSET_X;
		};

		class LeftPanelHeaderBackground : KPLIB_ui_marker
		{
			idc = BUILD_PANEL_LEFT_HEADER_BACKGROUND;
			x = BUILD_GROUP_X;
			y = HEADER_Y;
			w = PANEL_W;
			h = HEADER_HEIGHT;
		};

		class LeftPanelHeaderContext : KPLIB_ui_textRight
		{
			idc = BUILD_PANEL_LEFT_CONTEXT;
			x = BUILD_GROUP_X;
			y = HEADER_Y;
			w = PANEL_W - INSET_X;
			h = HEADER_HEIGHT;
			sizeEx = UI_TEXT_S;
			colorText[] = {1, 1, 1, 0.85};
		};

		class RightPanelHeaderBackground : LeftPanelHeaderBackground
		{
			idc = BUILD_PANEL_RIGHT_HEADER_BACKGROUND;
			x = CART_GROUP_X;
		};

		class RightPanelHeaderContext : LeftPanelHeaderContext
		{
			idc = BUILD_PANEL_RIGHT_CONTEXT;
			x = CART_GROUP_X;
		};
	};

	class controls
	{
		class LeftPanelHeader : KPLIB_ui_buttonOverlay
		{
			idc = BUILD_PANEL_LEFT_HEADER;
			text = "$STR_BUILD_PANEL_BUILD";
			style = ST_LEFT;
			x = BUILD_GROUP_X + INSET_X;
			y = HEADER_Y;
			w = PANEL_W - INSET_X;
			h = HEADER_HEIGHT;
			font = UI_FONT_TITLE;
			sizeEx = UI_TEXT_L;
			onButtonClick = "[_this select 0, 3000] call KPLIB_fnc_build_togglePanel;";
		};

		class RightPanelHeader : LeftPanelHeader
		{
			idc = BUILD_PANEL_RIGHT_HEADER;
			text = "$STR_BUILD_PANEL_CART";
			x = CART_GROUP_X + INSET_X;
			onButtonClick = "[_this select 0, 4000] call KPLIB_fnc_build_togglePanel;";
		};

		class LeftPanel : RscControlsGroupNoScrollbars
		{
			idc = BUILD_PANEL_LEFT;
			x = BUILD_GROUP_X;
			y = GROUP_Y;
			w = PANEL_W;
			h = GROUP_H;

			class controls {
				class LeftPanel : KPLIB_ui_background
				{
					idc = BUILD_PANEL_LEFT_BACKGROUND;
					x = 0;
					y = 0;
					w = PANEL_W;
					h = GROUP_H;
					colorBackground[] = UI_COLOR_HUD_CARD;
				};

				class BuildMenuType : KPLIB_ui_combo
				{
					idc = BUILD_CATEGORY_IDC;
					x = INSET_X;
					y = INSET_Y;
					w = INNER_W;
					h = ROW_HEIGHT;
				};

				class NameHeading : KPLIB_ui_textSmall
				{
					idc = -1;
					text = "$STR_BUILD_NAME";
					x = INSET_X;
					y = BUILD_HEADINGS_Y;
					w = INNER_W * 0.61;
					h = ROW_HEIGHT;
				};

				class SuppliesHeading : KPLIB_ui_picture
				{
					idc = -1;
					text = UI_ICON_SUPPLIES;
					colorText[] = UI_COLOR_SUPPLIES;
					x = COLUMN_ICON_X(0.61);
					y = BUILD_HEADINGS_Y + 0.5 * GRID_H;
					w = ICON_SIZE;
					h = ICON_SIZE;
				};

				class AmmoHeading : SuppliesHeading
				{
					text = UI_ICON_AMMO;
					colorText[] = UI_COLOR_AMMO;
					x = COLUMN_ICON_X(0.74);
				};

				class FuelHeading : SuppliesHeading
				{
					text = UI_ICON_FUEL;
					colorText[] = UI_COLOR_FUEL;
					x = COLUMN_ICON_X(0.87);
				};

				class BuildItemsList : KPLIB_ui_listNBox
				{
					idc = BUILD_LIST_IDC;
					x = INSET_X;
					y = BUILD_LIST_Y;
					w = INNER_W;
					h = BUILD_LIST_H;
					colorBackground[] = {0, 0, 0, 0};
					colorSelectBackground[] = UI_COLOR_ACTIVE;
					colorSelectBackground2[] = UI_COLOR_ACTIVE;
					drawSideArrows = 0;
					idcLeft = 999; // Bug with ListNBox which hides controls if this IDC matches any other control IDC
					idcRight = 999; // Bug with ListNBox which hides controls if this IDC matches any other control IDC
					columns[] = {0, 0.61, 0.74, 0.87};
				};

				class DetailName : KPLIB_ui_section
				{
					idc = BUILD_PANEL_LEFT_DETAIL_NAME;
					x = INSET_X;
					y = DETAIL_Y;
					w = INNER_W;
					h = ROW_HEIGHT + GRID_H;
				};

				class DetailInfo : KPLIB_ui_textSmallRight
				{
					idc = BUILD_PANEL_LEFT_DETAIL_INFO;
					x = INSET_X;
					y = DETAIL_Y;
					w = INNER_W - INSET_X;
					h = ROW_HEIGHT + GRID_H;
				};

				class SectorText : KPLIB_ui_structuredText {
					idc = BUILD_PANEL_LEFT_SECTOR_INFORMATION;
					x = INSET_X;
					y = DETAIL_Y + ROW_HEIGHT + 2 * GRID_H;
					w = INNER_W;
					h = DETAIL_HEIGHT - ROW_HEIGHT - 3 * GRID_H;
					size = UI_TEXT_S;
				};
			};
		};

		class RightPanel : RscControlsGroupNoScrollbars
		{
			idc = BUILD_PANEL_RIGHT;
			x = CART_GROUP_X;
			y = GROUP_Y;
			w = PANEL_W;
			h = GROUP_H;

			class controls {
				class RightPanel : KPLIB_ui_background
				{
					idc = BUILD_PANEL_RIGHT_BACKGROUND;
					x = 0;
					y = 0;
					w = PANEL_W;
					h = GROUP_H;
					colorBackground[] = UI_COLOR_HUD_CARD;
				};

				class NameHeading : KPLIB_ui_textSmall
				{
					idc = -1;
					text = "$STR_BUILD_NAME";
					x = INSET_X;
					y = INSET_Y;
					w = INNER_W * 0.61;
					h = ROW_HEIGHT;
				};

				class SuppliesHeading : KPLIB_ui_picture
				{
					idc = -1;
					text = UI_ICON_SUPPLIES;
					colorText[] = UI_COLOR_SUPPLIES;
					x = COLUMN_ICON_X(0.61);
					y = INSET_Y + 0.5 * GRID_H;
					w = ICON_SIZE;
					h = ICON_SIZE;
				};

				class AmmoHeading : SuppliesHeading
				{
					text = UI_ICON_AMMO;
					colorText[] = UI_COLOR_AMMO;
					x = COLUMN_ICON_X(0.74);
				};

				class FuelHeading : SuppliesHeading
				{
					text = UI_ICON_FUEL;
					colorText[] = UI_COLOR_FUEL;
					x = COLUMN_ICON_X(0.87);
				};

				class CartItemsList : KPLIB_ui_listNBox
				{
					idc = BUILD_CART_IDC;
					x = INSET_X;
					y = CART_LIST_Y;
					w = INNER_W;
					h = CART_LIST_H;
					colorBackground[] = {0, 0, 0, 0};
					colorSelectBackground[] = UI_COLOR_ACTIVE;
					colorSelectBackground2[] = UI_COLOR_ACTIVE;
					drawSideArrows = 0;
					idcLeft = 999; // Bug with ListNBox which hides controls if this IDC matches any other control IDC
					idcRight = 999; // Bug with ListNBox which hides controls if this IDC matches any other control IDC
					columns[] = {0, 0.61, 0.74, 0.87};
				};

				class EditLine : KPLIB_ui_line
				{
					idc = -1;
					x = INSET_X;
					y = EDIT_HEADING_Y;
					w = INNER_W;
					h = pixelH;
				};

				class EditHeading : KPLIB_ui_textSmall
				{
					idc = -1;
					text = "$STR_BUILD_PANEL_EXISTING";
					x = INSET_X;
					y = EDIT_HEADING_Y;
					w = INNER_W * 0.61;
					h = ROW_HEIGHT;
				};

				class EditActionHeading : KPLIB_ui_textSmall
				{
					idc = -1;
					text = "$STR_BUILD_EDIT_ACTION";
					x = COLUMN_X(0.61);
					y = EDIT_HEADING_Y;
					w = INNER_W * 0.39;
					h = ROW_HEIGHT;
				};

				class EditItemsList : CartItemsList
				{
					idc = BUILD_EDIT_IDC;
					y = EDIT_LIST_Y;
					h = EDIT_LIST_H;
					columns[] = {0, 0.61};
				};

				class TotalLine : KPLIB_ui_line
				{
					idc = -1;
					x = INSET_X;
					y = TOTAL_Y;
					w = INNER_W;
					h = pixelH;
				};

				class TotalLabel : KPLIB_ui_textMuted
				{
					idc = -1;
					text = "$STR_BUILD_TOTAL";
					x = INSET_X;
					y = TOTAL_Y;
					w = INNER_W * 0.61;
					h = ROW_HEIGHT + GRID_H;
				};

				class TotalSupplies : KPLIB_ui_text
				{
					idc = BUILD_CART_TOTAL_SUPPLIES;
					x = COLUMN_X(0.61);
					y = TOTAL_Y;
					w = INNER_W * 0.13;
					h = ROW_HEIGHT + GRID_H;
				};

				class TotalAmmo : TotalSupplies
				{
					idc = BUILD_CART_TOTAL_AMMO;
					x = COLUMN_X(0.74);
				};

				class TotalFuel : TotalSupplies
				{
					idc = BUILD_CART_TOTAL_FUEL;
					x = COLUMN_X(0.87);
				};

				class ButtonCancel : KPLIB_ui_button
				{
					idc = BUILD_BUTTON_CANCEL;
					text = "$STR_DISP_CANCEL";
					x = CALC_BUTTON(PANEL_W, 2);
					y = BUTTON_Y;
					w = BUTTON_WIDTH;
					h = BUTTON_HEIGHT;
					onButtonClick = "[] call KPLIB_fnc_build_end;";
				};

				class ButtonConfirm : KPLIB_ui_buttonPrimary
				{
					idc = BUILD_BUTTON_CONFIRM;
					default = 0;
					x = CALC_BUTTON(PANEL_W, 1);
					y = BUTTON_Y;
					w = BUTTON_WIDTH;
					h = BUTTON_HEIGHT;
					text = "$STR_BUILD_CONFIRM";
					onButtonClick = "[] call KPLIB_fnc_build_confirmBuild;";
				};
			};
		};
	};
};
