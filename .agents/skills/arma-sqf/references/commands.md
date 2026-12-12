# Engine commands

593 commands: the ones this mission uses, plus some useful ones it does not. Source: [wiki command data](https://github.com/acemod/arma3-wiki/tree/dist) for game version 2.22, read 2026-12-12.

- **Args** and **Effect** are the locality of the arguments and of the result. Empty means the wiki does not state it.
- **Since** is the Arma 3 version that added the command. 0.50 means it was there from the start. A version after a syntax is when that form was added.
- The first syntax is the main one. Array arguments are usually optional from the right. Check the full entry, as described in `SKILL.md`, for types and defaults.

## AI Behaviour

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| disableAI | `unit disableAI feature` | Local | Global | 0.50 |
| enableAI | `unit enableAI skilltype` | Local | Global | 0.50 |

## Animations

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| animateSource | `object animateSource [source, phase, speed]` | Global | Global | 1.58 |
| playMove | `unitName playMove moveName` | Local | Global | 0.50 |
| switchMove | `person switchMove moveName`<br>`person switchMove [moveName, time, blendFactor, resetAim]` (2.18) | Local | Global | 0.50 |

## Arrays

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| append | `array1 append array2` |  |  | 1.40 |
| apply | `array apply code`<br>`hashmap apply code` (2.04) |  |  | 1.56 |
| arrayIntersect | `array1 arrayIntersect array2` |  |  | 1.48 |
| count | `count value`<br>`condition count array` |  |  | 0.50 |
| deleteAt | `array deleteAt index`<br>`hashMap deleteAt key` (2.02)<br>`array deleteAt indexes` (2.18) |  |  | 1.32 |
| deleteRange | `array deleteRange [from, count]` |  |  | 1.32 |
| findAny | `searchIn findAny toFind` |  |  | 2.10 |
| findIf | `array findIf code` |  |  | 1.82 |
| flatten | `flatten array` |  |  | 2.02 |
| pushBack | `array pushBack element` |  |  | 1.26 |
| pushBackUnique | `array pushBackUnique element` |  |  | 1.56 |
| resize | `array resize count`<br>`array resize [count, fill]` (2.10) |  |  | 0.50 |
| reverse | `reverse array`<br>`reverse string` (2.02) |  |  | 1.24 |
| select | `array select index`<br>`array select boolean`<br>`config select index`<br>`string select [start, length]` (1.28)<br>`array select [start, count]` (1.32)<br>`array select expression` (1.56) |  |  | 0.50 |
| selectMax | `selectMax array` |  |  | 1.66 |
| selectMin | `selectMin array` |  |  | 1.66 |
| selectRandom | `selectRandom array` |  |  | 1.56 |
| selectRandomWeighted | `selectRandomWeighted valuesAndWeights`<br>`values selectRandomWeighted weights` |  |  | 1.76 |
| set | `array set [index, value]`<br>`hashMap set [key, value, insertOnly]` (2.02) |  |  | 0.50 |
| sort | `array sort order` |  |  | 1.44 |
| toArray | `toArray string`<br>`toArray hashMap` (2.04)<br>`hashMap toArray splitArrays` (2.04) |  |  | 0.50 |

## Briefing

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| createDiaryRecord | `player createDiaryRecord [subject, textInfo, task, taskState, showTitle]` | Local | Local | 0.50 |
| createDiarySubject | `player createDiarySubject [subject, displayName, picture]` | Local | Local | 0.50 |
| diaryRecordNull | `diaryRecordNull` |  |  | 2.00 |
| diarySubjectExists | `player diarySubjectExists name` | Local |  | 0.50 |
| setDiaryRecordText | `unit setDiaryRecordText [[subject, diaryRecord], [title, text, icon]]` |  |  | 1.96 |

## Broken Commands

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| addPublicVariableEventHandler | `varName addPublicVariableEventHandler code`<br>`varName addPublicVariableEventHandler [target, code]` (1.46) | Global | Local | 0.50 |

## Camera Control

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| camCommand | `camera camCommand command` | Local | Local | 0.50 |
| camCommit | `camera camCommit time` | Local | Local | 0.50 |
| camCommitted | `camCommitted camera` |  |  | 0.50 |
| camCreate | `type camCreate position` |  | Local | 0.50 |
| camDestroy | `camDestroy object` | Local | Local | 0.50 |
| cameraEffect | `camera cameraEffect [effectName, effectPosition, r2tName]` | Local | Local | 0.50 |
| cameraEffectEnableHUD | `cameraEffectEnableHUD enable` |  |  | 0.50 |
| camSetFov | `camera camSetFov level` | Local | Local | 0.50 |
| camSetPos | `camera camSetPos position` | Local | Local | 0.50 |
| camSetRelPos | `camera camSetRelPos position` | Local | Local | 0.50 |
| camSetTarget | `camera camSetTarget target`<br>`camera camSetTarget position` | Local | Local | 0.50 |
| camUseNVG | `camUseNVG set` |  |  | 0.50 |
| setPiPEffect | `name setPiPEffect [effect, optionalParam1, optionalParam2, ...]` |  |  | 0.50 |
| showCinemaBorder | `showCinemaBorder show` |  |  | 0.50 |
| switchCamera | `target switchCamera mode`<br>`switchCamera target` (1.66) |  |  | 0.50 |

## Config

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| configClasses | `condition configClasses config`<br>`configClasses [config, depth, includeInherited, allSubclasses, classNames]` (2.22) |  |  | 1.24 |
| configFile | `configFile` |  |  | 0.50 |
| configName | `configName config` |  |  | 0.50 |
| configOf | `configOf object` | Global |  | 2.00 |
| configProperties | `configProperties [config, condition, inherit]` |  |  | 1.36 |
| getNumber | `getNumber config` |  |  | 0.50 |
| getText | `getText config` |  |  | 0.50 |
| isClass | `isClass config` |  |  | 0.50 |
| isText | `isText config` |  |  | 0.50 |
| missionConfigFile | `missionConfigFile` |  |  | 0.50 |

## Containers

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| addBackpack | `unit addBackpack backpackClassName` | Local | Global | 0.50 |
| addItemToBackpack | `unit addItemToBackpack item` | Global | Global | 1.04 |
| addWeaponCargoGlobal | `vehicleName addWeaponCargoGlobal [weaponName, count]` | Global | Global | 0.50 |
| backpack | `backpack unit` |  |  | 0.50 |
| backpackContainer | `backpackContainer unit` |  |  | 1.04 |
| backpackItems | `backpackItems unit` |  |  | 0.50 |
| clearAllItemsFromBackpack | `clearAllItemsFromBackpack unit` |  |  | 0.50 |
| clearBackpackCargoGlobal | `clearBackpackCargoGlobal unit` | Global | Global | 0.50 |
| clearItemCargoGlobal | `clearItemCargoGlobal box` | Global | Global | 0.50 |
| clearMagazineCargoGlobal | `clearMagazineCargoGlobal object` | Global | Global | 0.50 |
| clearWeaponCargoGlobal | `clearWeaponCargoGlobal unit` | Global | Global | 0.50 |
| forceAddUniform | `unit forceAddUniform type` | Global | Global | 1.22 |
| removeBackpack | `removeBackpack unit` | Local | Global | 0.50 |
| removeUniform | `removeUniform unit` | Global | Global | 0.50 |
| removeVest | `removeVest unit` | Global | Global | 0.50 |
| uniform | `uniform unit` | Global |  | 0.50 |
| uniformContainer | `uniformContainer unit` |  |  | 1.04 |
| vest | `vest unit` | Global |  | 0.50 |
| vestContainer | `vestContainer unit` |  |  | 1.04 |
| weaponsItemsCargo | `weaponsItemsCargo vehicle`<br>`weaponsItemsCargo [vehicle, extended]` (2.14) |  |  | 1.22 |

## Curator

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| addCuratorAddons | `curatorObj addCuratorAddons addons` |  |  | 1.16 |
| addCuratorEditableObjects | `curatorObj addCuratorEditableObjects [objects, addCrew]` |  |  | 1.16 |
| allCurators | `allCurators` |  |  | 1.16 |
| assignCurator | `player assignCurator curatorObj` |  |  | 1.16 |
| curatorCamera | `curatorCamera` |  |  | 1.16 |
| curatorEditableObjects | `curatorEditableObjects curatorObj` | Global |  | 1.16 |
| getAssignedCuratorLogic | `getAssignedCuratorLogic player` | Global |  | 1.16 |
| getAssignedCuratorUnit | `getAssignedCuratorUnit curatorObj` |  |  | 1.16 |
| removeAllCuratorAddons | `removeAllCuratorAddons curatorObj` |  |  | 1.16 |
| removeCuratorEditableObjects | `curatorObj removeCuratorEditableObjects [objects, removeCrew]` |  |  | 1.16 |
| setCuratorCoef | `curatorObj setCuratorCoef [action, coef]` |  |  | 1.16 |
| unassignCurator | `unassignCurator curatorObj` |  |  | 1.16 |

## Diagnostic

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| diag_activeScripts | `diag_activeScripts` |  |  | 1.64 |
| diag_codePerformance | `diag_codePerformance [code, arguments, cycles]` |  |  | 1.58 |
| diag_fps | `diag_fps` |  |  | 0.50 |
| diag_log | `diag_log output` |  |  | 0.50 |
| diag_tickTime | `diag_tickTime` |  |  | 0.50 |

## Difficulty

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| difficultyOption | `difficultyOption optionName`<br>`difficultyOption array` (2.14) |  |  | 1.58 |

## Environment

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| date | `date` |  | Local | 0.50 |
| dayTime | `dayTime` |  |  | 0.50 |
| forceWeatherChange | `forceWeatherChange` |  |  | 1.16 |
| setFog | `time setFog fog`<br>`time setFog [fogValue, fogDecay, fogBase]` |  | Global | 0.50 |
| setOvercast | `time setOvercast overcast` |  | Local | 0.50 |

## Event Handlers

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| addEventHandler | `target addEventHandler [type, code]` | Global | Local | 0.50 |
| addMissionEventHandler | `addMissionEventHandler [event, expression, arguments]` |  | Local | 0.50 |
| removeEventHandler | `target removeEventHandler [type, index]` |  |  | 0.50 |
| removeMissionEventHandler | `removeMissionEventHandler [type, index]` |  | Local | 0.50 |

## Flags

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| setFlagTexture | `flag setFlagTexture texture` | Local | Global | 0.50 |

## GUI Control

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| cbChecked | `cbChecked control` |  |  | 1.12 |
| cbSetChecked | `control cbSetChecked state` |  |  | 1.12 |
| closeDialog | `closeDialog exitcode` | Local | Local | 0.50 |
| closeDisplay | `display closeDisplay exitCode` |  |  | 0.50 |
| controlNull | `controlNull` |  |  | 0.50 |
| controlsGroupCtrl | `ctrlgrp controlsGroupCtrl idc` |  |  | 1.42 |
| createDialog | `createDialog dialogName`<br>`createDialog [dialogName, forceOnTop]` (2.08) |  | Local | 0.50 |
| createDisplay | `parent createDisplay resourceName` |  |  | 0.50 |
| ctrlCommit | `control ctrlCommit time` |  |  | 0.50 |
| ctrlCreate | `display ctrlCreate [class, idc, controlsGroup]` |  |  | 1.26 |
| ctrlDelete | `ctrlDelete control` |  |  | 1.26 |
| ctrlEnable | `ctrlEnable [idc, enable]`<br>`controlName ctrlEnable enable` | Local | Local | 0.50 |
| ctrlEnabled | `ctrlEnabled idc`<br>`ctrlEnabled controlName` | Local |  | 0.50 |
| ctrlFontHeight | `ctrlFontHeight control` |  |  | 2.02 |
| ctrlParent | `ctrlParent control` |  |  | 0.50 |
| ctrlParentControlsGroup | `ctrlParentControlsGroup ctrl` |  |  | 1.58 |
| ctrlSetBackgroundColor | `control ctrlSetBackgroundColor color` |  |  | 0.50 |
| ctrlSetFocus | `ctrlSetFocus control` |  |  | 0.50 |
| ctrlSetStructuredText | `control ctrlSetStructuredText structuredText` |  |  | 0.50 |
| ctrlSetText | `ctrlSetText [idc, text]`<br>`control ctrlSetText text` | Local | Local | 0.50 |
| ctrlSetTextColor | `control ctrlSetTextColor color` |  |  | 0.50 |
| ctrlSetTooltip | `control ctrlSetTooltip text` |  |  | 0.50 |
| ctrlShow | `ctrlShow [idc, show]`<br>`control ctrlShow show` | Local | Local | 0.50 |
| ctrlShown | `ctrlShown controlName` |  |  | 0.50 |
| ctrlText | `ctrlText idc`<br>`ctrlText controlName` |  |  | 0.50 |
| ctrlTextHeight | `ctrlTextHeight control` |  |  | 0.50 |
| cutRsc | `cutRsc [class, effect, speed, showInMap, drawOverHUD]`<br>`layer cutRsc [class, effect, speed, showInMap, drawOverHUD]` |  | Local | 0.50 |
| cutText | `cutText [text, type, speed, showInMap, isStructuredText, drawOverHUD]`<br>`layer cutText [text, type, speed, showInMap, isStructuredText, drawOverHUD]` (1.58) |  | Local | 0.50 |
| dialog | `dialog` |  |  | 0.50 |
| displayCtrl | `display displayCtrl idc`<br>`displayCtrl idc` (2.06) |  |  | 0.50 |
| displayNull | `displayNull` |  |  | 0.50 |
| findDisplay | `findDisplay idd`<br>`findDisplay displayName` (2.12) |  |  | 0.50 |
| getTextWidth | `text getTextWidth [font, size]` |  |  | 1.98 |
| progressSetPosition | `control progressSetPosition progress` |  |  | 0.50 |
| sliderPosition | `sliderPosition idc`<br>`sliderPosition control` |  |  | 0.50 |
| sliderSetPosition | `sliderSetPosition [idc, pos]`<br>`control sliderSetPosition pos` |  |  | 0.50 |
| sliderSetRange | `sliderSetRange [idc, min, max]`<br>`control sliderSetRange [min, max]` |  |  | 0.50 |
| sliderSetSpeed | `sliderSetSpeed [idc, line, page, step]`<br>`control sliderSetSpeed [line, page, step]` |  |  | 0.50 |
| titleText | `titleText [text, type, speed, showInMap, isStructuredText]` |  | Local | 0.50 |

## GUI Control - Event Handlers

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| ctrlAddEventHandler | `control ctrlAddEventHandler [handler, function]` |  |  | 0.50 |
| displayAddEventHandler | `display displayAddEventHandler [eventName, code]` |  |  | 0.50 |

## GUI Control - HTML

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| ctrlSetFontHeight | `control ctrlSetFontHeight size` |  |  | 0.50 |

## GUI Control - ListBox

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| lbAdd | `lbAdd [idc, text]`<br>`control lbAdd text` | Local | Local | 0.50 |
| lbClear | `lbClear idc`<br>`lbClear control` | Local | Local | 0.50 |
| lbCurSel | `lbCurSel idc`<br>`lbCurSel control` |  |  | 0.50 |
| lbSetCurSel | `lbSetCurSel [idc, index]`<br>`control lbSetCurSel index` |  |  | 0.50 |
| lbSetTextRight | `control lbSetTextRight [row, name]` |  |  | 0.50 |

## GUI Control - ListNBox

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| lnbAddRow | `lnbAddRow [ctrl, data]`<br>`ctrl lnbAddRow data` | Local | Local | 0.50 |
| lnbClear | `lnbClear idc`<br>`lnbClear ctrl` |  |  | 0.50 |
| lnbCurSelRow | `lnbCurSelRow idc`<br>`lnbCurSelRow ctrl` |  |  | 0.50 |
| lnbData | `lnbData [idc, [row, column]]`<br>`ctrl lnbData [row, column]` | Local | Local | 0.50 |
| lnbDeleteRow | `_ctrl lnbDeleteRow row`<br>`lnbDeleteRow [idc, row]` |  |  | 0.50 |
| lnbGetColumnsPosition | `lnbGetColumnsPosition _ctrl`<br>`lnbGetColumnsPosition idc` | Local | Local | 0.50 |
| lnbSetColor | `lnbSetColor [idc, [row, column], color]`<br>`ctrl lnbSetColor [[row, column], color]` | Local | Local | 0.50 |
| lnbSetColorRight | `lnbSetColorRight [idc, [row, column], color]`<br>`ctrl lnbSetColorRight [[row, column], color]` |  |  | 1.00 |
| lnbSetCurSelRow | `lnbSetCurSelRow [idc, index]`<br>`ctrl lnbSetCurSelRow index` |  |  | 0.50 |
| lnbSetData | `lnbSetData [idc, [row, column], data]`<br>`ctrl lnbSetData [[row, column], data]` |  |  | 0.50 |
| lnbSetPicture | `lnbSetPicture [idc, [row, column], picturePathOrName]`<br>`ctrl lnbSetPicture [[row, column], picturePathOrName]` |  |  | 0.50 |
| lnbSetPictureColor | `lnbSetPictureColor [idc, [row, column], colour]`<br>`ctrl lnbSetPictureColor [[row, column], colour]` |  |  | 1.42 |
| lnbSetPictureColorSelected | `lnbSetPictureColorSelected [idc, [row, column], colour]`<br>`ctrl lnbSetPictureColorSelected [[row, column], colour]` |  |  | 1.00 |
| lnbSetTextRight | `lnbSetTextRight [idc, [row, column], text]`<br>`ctrl lnbSetTextRight [[row, column], text]` |  |  | 1.00 |
| lnbSize | `lnbSize controlOrIDC` |  |  | 0.50 |
| lnbText | `control lnbText [row, column]`<br>`lnbText [idc, [row, column]]` | Local | Local | 0.50 |

## GUI Control - Map

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| ctrlMapAnimAdd | `map ctrlMapAnimAdd [time, zoom, position]` | Local | Local | 0.50 |
| ctrlMapAnimClear | `ctrlMapAnimClear controlName` | Local | Local | 0.50 |
| ctrlMapAnimCommit | `ctrlMapAnimCommit mapControl` | Local | Local | 0.50 |
| drawIcon | `map drawIcon [texture, color, position, width, height, angle, text, shadow, textSize, font, align]` |  | Local | 0.50 |
| drawLine | `map drawLine [from, to, color, width]` |  |  | 0.50 |

## GUI Control - Positioning

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| ctrlPosition | `ctrlPosition controlName` |  |  | 0.50 |
| ctrlSetPosition | `controlName ctrlSetPosition [x, y]`<br>`controlName ctrlSetPosition [x, y, w, h]`<br>`controlName ctrlSetPosition [x, z, y]` |  |  | 0.50 |
| ctrlSetPositionH | `control ctrlSetPositionH h` |  |  | 1.92 |
| ctrlSetPositionY | `control ctrlSetPositionY y` |  |  | 1.92 |
| pixelGrid | `pixelGrid` |  |  | 1.60 |
| pixelW | `pixelW` |  |  | 1.60 |

## Groups

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| allGroups | `allGroups` |  |  | 0.50 |
| createGroup | `createGroup side`<br>`createGroup [side, deleteWhenEmpty]` (1.68) |  | Global | 0.50 |
| deleteGroup | `deleteGroup group` | Local | Global | 0.50 |
| deleteGroupWhenEmpty | `group deleteGroupWhenEmpty delete` | Local | Global | 1.68 |
| formationMembers | `formationMembers person` |  |  | 0.50 |
| group | `group object` | Global |  | 0.50 |
| groupId | `groupId group`<br>`groupId unit` (2.12) | Global |  | 0.50 |
| groups | `groups side` |  |  | 2.12 |
| grpNull | `grpNull` |  |  | 0.50 |
| isFormationLeader | `isFormationLeader unit` |  |  | 0.50 |
| isGroupDeletedWhenEmpty | `isGroupDeletedWhenEmpty group` |  |  | 1.68 |
| join | `unitArray join group` | Global | Global | 0.50 |
| joinSilent | `unitArray joinSilent group` | Global | Global | 0.50 |
| leader | `leader unitOrGroup` | Global |  | 0.50 |
| selectLeader | `group selectLeader unitName` | Local | Global | 0.50 |
| setBehaviour | `groupOrUnit setBehaviour behaviour` | Local | Global | 0.50 |
| setCombatMode | `group setCombatMode mode` | Local | Global | 0.50 |
| setFormation | `group setFormation formation` | Local | Global | 0.50 |
| setGroupIdGlobal | `group setGroupIdGlobal [format, keyword1, keyword2, ...]` | Global | Global | 1.48 |
| setSpeedMode | `groupName setSpeedMode mode` | Local | Global | 0.50 |
| units | `units type` |  |  | 0.50 |

## HashMap

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| createHashMap | `createHashMap` |  |  | 2.02 |
| createHashMapFromArray | `createHashMapFromArray [[key1, value1], [key2, value2], ...]`<br>`keys createHashMapFromArray values` (2.04) |  |  | 2.02 |
| createHashMapObject | `createHashMapObject [classDefinition, constructorArguments]` |  |  | 2.14 |
| get | `hashMap get key` |  |  | 2.02 |
| getOrDefault | `hashMap getOrDefault [key, defaultValue, setDefault]` |  |  | 2.02 |
| getOrDefaultCall | `hashMap getOrDefaultCall [key, code, set]` |  |  | 2.12 |
| insert | `array insert [index, valuesToInsert, onlyIfUnique]`<br>`string insert [index, substring]`<br>`hashMap insert [[key1, value1], [key2, value2], ...]` (2.04)<br>`hashMap insert [splitArray, [keysAndValues]]` (2.04) |  |  | 2.02 |
| keys | `keys hashMap` |  |  | 2.02 |
| merge | `hashMap1 merge hashMap2`<br>`hashMap1 merge [hashMap2, overwriteExisting]` |  |  | 2.02 |
| values | `values hashmap` |  |  | 2.04 |

## High Command

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| addGroupIcon | `group addGroupIcon [iconClass, offset]` | Global | Local | 0.50 |
| clearGroupIcons | `clearGroupIcons group` |  |  | 0.50 |
| hcAllGroups | `hcAllGroups unit` |  |  | 0.50 |
| hcRemoveGroup | `unit hcRemoveGroup group` |  |  | 0.50 |
| hcSetGroup | `unit hcSetGroup [group, groupName, team]` |  |  | 0.50 |
| setGroupIconParams | `group setGroupIconParams properties` | Global | Local | 0.50 |
| setGroupIconsVisible | `setGroupIconsVisible [showOnMap, showOnHUD]` |  | Local | 0.50 |

## Interaction

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| addAction | `object addAction [title, script, arguments, priority, showWindow, hideOnUse, shortcut, condition, radius, unconscious, selection, memoryPoint]` | Global | Local | 0.50 |
| drawIcon3D | `drawIcon3D [texture, color, position, width, height, angle, text, shadow, textSize, font, textAlign, drawSideArrows, offsetX, offsetY]`<br>`drawIcon3D icon` (2.22) |  | Local | 0.50 |
| drawLine3D | `drawLine3D [start, end, color, width]` |  | Local | 0.50 |
| hint | `hint message` |  | Local | 0.50 |
| hintSilent | `hintSilent text` |  | Local | 0.50 |
| removeAllActions | `removeAllActions obj` | Global | Local | 0.50 |

## Lights

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| switchLight | `lamp switchLight mode` |  | Local | 0.50 |

## Locations

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| locationNull | `locationNull` |  |  | 0.50 |
| locationPosition | `locationPosition location` |  |  | 0.50 |
| nearestLocations | `nearestLocations [centre, locationTypes, radius, sortPosition]` |  |  | 0.50 |
| text | `text string`<br>`text location` |  |  | 0.50 |

## Map

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| visibleMap | `visibleMap` |  |  | 0.50 |

## Markers

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| allMapMarkers | `allMapMarkers` |  |  | 0.50 |
| createMarker | `createMarker [name, position, channel, creator]` |  | Global | 0.50 |
| createMarkerLocal | `createMarkerLocal [name, position, channel, creator]` |  | Local | 0.50 |
| deleteMarker | `deleteMarker name` |  | Global | 0.50 |
| deleteMarkerLocal | `deleteMarkerLocal markerName` |  | Local | 0.50 |
| getMarkerPos | `getMarkerPos markerName`<br>`getMarkerPos [markerName, preserveElevation]` (1.94) |  | Local | 0.50 |
| markerAlpha | `markerAlpha markerName` | Global |  | 0.50 |
| markerPos | `markerPos markerName`<br>`markerPos [markerName, preserveElevation]` (1.94) |  |  | 0.50 |
| markerText | `markerText markerName` | Global |  | 0.50 |
| setMarkerAlpha | `marker setMarkerAlpha alpha` |  | Global | 0.50 |
| setMarkerAlphaLocal | `marker setMarkerAlphaLocal alpha` |  | Local | 0.50 |
| setMarkerBrushLocal | `markerName setMarkerBrushLocal brush` |  | Local | 0.50 |
| setMarkerColor | `markerName setMarkerColor colour` |  | Global | 0.50 |
| setMarkerColorLocal | `markerName setMarkerColorLocal colour` | Global | Local | 0.50 |
| setMarkerDir | `markerName setMarkerDir angle` |  | Global | 0.50 |
| setMarkerDirLocal | `markerName setMarkerDirLocal angle` |  | Local | 0.50 |
| setMarkerPos | `markerName setMarkerPos position` |  | Global | 0.50 |
| setMarkerPosLocal | `markerName setMarkerPosLocal position` |  | Local | 0.50 |
| setMarkerShapeLocal | `markerName setMarkerShapeLocal shape` |  | Local | 0.50 |
| setMarkerSize | `markerName setMarkerSize [a-axis, b-axis]` |  | Global | 0.50 |
| setMarkerSizeLocal | `markerName setMarkerSizeLocal [axisA, axisB]` |  | Local | 0.50 |
| setMarkerText | `markerName setMarkerText text` |  | Global | 0.50 |
| setMarkerTextLocal | `markerName setMarkerTextLocal text` |  | Local | 0.50 |
| setMarkerTypeLocal | `markerName setMarkerTypeLocal type` |  | Local | 0.50 |

## Math

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| abs | `abs x` |  |  | 0.50 |
| ceil | `ceil x` |  |  | 0.50 |
| false | `false` |  |  | 0.50 |
| floor | `floor num` |  |  | 0.50 |
| linearConversion | `linearConversion [minFrom, maxFrom, value, minTo, maxTo, clip]` |  |  | 0.50 |
| max | `a max b` |  |  | 0.50 |
| min | `a min b` |  |  | 0.50 |
| mod | `a mod b` |  |  | 0.50 |
| random | `random x`<br>`random [min, mid, max]` (1.56)<br>`seed random x` (1.68)<br>`seed random [x, y]` (1.68) |  |  | 0.50 |
| round | `round value` |  |  | 0.50 |
| sqrt | `sqrt x` |  |  | 0.50 |
| toFixed | `number toFixed decimals`<br>`toFixed decimals` (1.72) |  |  | 1.66 |
| true | `true` |  |  | 0.50 |

## Math - Geometry

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| cos | `cos x` |  |  | 0.50 |
| distance | `param1 distance param2`<br>`location1 distance location2`<br>`a distance b` (2.18) | Global |  | 0.50 |
| distance2D | `from distance2D to` | Global |  | 1.50 |
| distanceSqr | `var1 distanceSqr var2`<br>`location1 distanceSqr location2`<br>`a distanceSqr b` (2.18) |  |  | 0.50 |
| lineIntersectsSurfaces | `lineIntersectsSurfaces [begPosASL, endPosASL, ignoreObj1, ignoreObj2, sortMode, maxResults, LOD1, LOD2, returnUnique]`<br>`lineIntersectsSurfaces [[element1, element2, ...]]` (2.20) | Global |  | 1.50 |
| sin | `sin x` |  |  | 0.50 |
| terrainIntersect | `terrainIntersect [start, end]` |  |  | 0.50 |

## Math - Vectors

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| setVectorDirAndUp | `vehicle setVectorDirAndUp [vectorDir, vectorUp]` | Local | Global | 0.50 |
| setVectorUp | `object setVectorUp vectorUp` | Local | Global | 0.50 |
| vectorAdd | `vector1 vectorAdd vector2` |  |  | 1.22 |
| vectorDiff | `vector1 vectorDiff vector2` |  |  | 1.22 |
| vectorDir | `vectorDir object` | Global |  | 0.50 |
| vectorDirVisual | `vectorDirVisual object` | Global |  | 1.32 |
| vectorMultiply | `numArray vectorMultiply multiplier` |  |  | 1.22 |
| vectorUp | `vectorUp object` | Global |  | 0.50 |
| vectorUpVisual | `vectorUpVisual object` | Global |  | 1.32 |

## Mines

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| allMines | `allMines` |  |  | 1.24 |
| createMine | `createMine [type, position, markers, placement]` |  |  | 0.50 |
| mineActive | `mineActive obj` | Global |  | 0.50 |
| mineDetectedBy | `mine mineDetectedBy side` |  |  | 1.24 |
| revealMine | `side revealMine mine` |  |  | 0.50 |

## Mission Information

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| enableSaving | `enableSaving enable`<br>`enableSaving [enable, save]` |  |  | 0.50 |
| endMission | `endMission endType` | Local | Local | 0.50 |
| setDate | `setDate date` |  | Local | 0.50 |
| worldName | `worldName` |  |  | 0.50 |

## Multiplayer

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| allPlayers | `allPlayers` |  |  | 1.48 |
| clientOwner | `clientOwner` |  |  | 1.56 |
| didJIP | `didJIP` |  |  | 1.50 |
| getPlayerUID | `getPlayerUID unit` | Global |  | 0.50 |
| groupOwner | `groupOwner group` | Global |  | 1.40 |
| hasInterface | `hasInterface` |  |  | 0.50 |
| isDedicated | `isDedicated` |  |  | 0.50 |
| isPlayer | `isPlayer unit`<br>`isPlayer [person]` (2.06) | Global |  | 0.50 |
| isServer | `isServer` |  |  | 0.50 |
| local | `local object` | Global |  | 0.50 |
| owner | `owner object` | Global |  | 0.50 |
| publicVariable | `publicVariable varName` | Local | Global | 0.50 |
| remoteExec | `params remoteExec [order, targets, JIP]`<br>`remoteExec [functionName, targets, JIP]` |  |  | 1.50 |
| remoteExecCall | `params remoteExecCall [order, targets, JIP]`<br>`remoteExecCall [functionName, targets, JIP]` |  |  | 1.50 |
| serverCommand | `serverCommand command`<br>`password serverCommand command` (1.40) |  |  | 0.50 |
| serverCommandAvailable | `serverCommandAvailable command` |  |  | 0.50 |
| setGroupOwner | `group setGroupOwner clientID` |  |  | 1.40 |
| setOwner | `object setOwner clientID` | Global |  | 0.50 |
| switchableUnits | `switchableUnits` |  | Local | 0.50 |

## Namespaces

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| missionNamespace | `missionNamespace` |  |  | 0.50 |
| missionProfileNamespace | `missionProfileNamespace` |  |  | 2.10 |
| profileNamespace | `profileNamespace` |  |  | 0.50 |
| saveMissionProfileNamespace | `saveMissionProfileNamespace` |  | Local | 2.10 |
| saveProfileNamespace | `saveProfileNamespace` |  |  | 0.50 |
| uiNamespace | `uiNamespace` |  |  | 0.50 |

## Object Detection

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| allUnits | `allUnits` |  |  | 0.50 |
| cursorObject | `cursorObject` |  |  | 1.56 |
| entities | `entities type`<br>`entities [typesInclude, typesExclude, includeCrews, excludeDead]` (1.66) |  |  | 0.50 |
| nearEntities | `position nearEntities radius`<br>`position nearEntities [type, radius]`<br>`area nearEntities [types, matchExactType, aliveOnly, includeCrew]` (2.18) | Global |  | 0.50 |
| nearestObject | `nearestObject [position, type]`<br>`nearestObject position`<br>`position nearestObject typeOrId`<br>`position nearestObject id` |  |  | 0.50 |
| nearestObjects | `nearestObjects [position, types, radius, 2Dmode]` |  |  | 0.50 |
| nearestTerrainObjects | `nearestTerrainObjects [position, types, radius, sort, 2Dmode]` |  |  | 1.54 |
| nearObjects | `position nearObjects radius`<br>`position nearObjects [typeName, radius]` |  |  | 0.50 |
| vehicles | `vehicles` |  | Local | 0.50 |

## Object Manipulation

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| addVehicle | `groupName addVehicle vehicleName` | Local |  | 0.50 |
| alive | `alive object` | Global |  | 0.50 |
| allowCrewInImmobile | `vehicle allowCrewInImmobile allow`<br>`vehicle allowCrewInImmobile [brokenWheels, upsideDown]` (2.10) | Local | Global | 0.50 |
| allowDamage | `entity allowDamage allow` | Local | Global | 0.50 |
| allowFleeing | `unitOrGroup allowFleeing cowardice` | Local | Global | 0.50 |
| allowGetIn | `unitArray allowGetIn allow` | Global | Global | 0.50 |
| assignedTarget | `assignedTarget vehicleName` | Local |  | 0.50 |
| assignedTeam | `assignedTeam unitName` | Global |  | 0.50 |
| assignedVehicle | `assignedVehicle unit` | Local |  | 0.50 |
| attachedObjects | `attachedObjects obj` |  |  | 1.14 |
| attachedTo | `attachedTo obj` | Global |  | 1.14 |
| attachTo | `object1 attachTo [object2, offset, memPoint, followBoneRotation]` | Global | Global | 0.50 |
| boundingBoxReal | `boundingBoxReal object`<br>`clippingType boundingBoxReal object` (1.92)<br>`boundingBoxReal [object, LOD]` (2.14) | Global |  | 0.50 |
| canMove | `canMove vehicle` | Global |  | 0.50 |
| captive | `captive object` | Global |  | 0.50 |
| commander | `commander vehicle` | Global |  | 0.50 |
| createSimpleObject | `createSimpleObject [shapeName, positionWorld, local]`<br>`createSimpleObject [className, positionASL, local]` |  | Global | 1.58 |
| createUnit | `group createUnit [type, position, markers, placement, special]`<br>`type createUnit [position, group, init, skill, rank]` | Local | Global | 0.50 |
| createVehicle | `type createVehicle position`<br>`createVehicle [type, position, markers, placement, special]` |  | Global | 0.50 |
| createVehicleCrew | `createVehicleCrew vehicle`<br>`group createVehicleCrew vehicle` (2.14)<br>`side createVehicleCrew vehicle` (2.14) | Global | Global | 0.76 |
| createVehicleLocal | `type createVehicleLocal position`<br>`createVehicleLocal [type, position, markers, placement, special]` (2.14) |  | Local | 0.50 |
| crew | `crew vehicleName` | Global |  | 0.50 |
| damage | `damage object` | Global |  | 0.50 |
| deleteVehicle | `deleteVehicle object`<br>`deleteVehicle objects` (2.18) | Global | Global | 0.50 |
| deleteVehicleCrew | `vehicle deleteVehicleCrew unit`<br>`deleteVehicleCrew vehicle` (2.06) | Global | Global | 1.32 |
| detach | `detach object` | Global | Global | 0.50 |
| disableCollisionWith | `vehicle1 disableCollisionWith vehicle2` | Local | Global | 0.50 |
| driver | `driver vehicle` | Global |  | 0.50 |
| enableSimulation | `entity enableSimulation state` | Global | Local | 0.50 |
| enableSimulationGlobal | `entity enableSimulationGlobal enable` | Global | Global | 1.12 |
| flyInHeight | `aircraft flyInHeight altitude`<br>`aircraft flyInHeight [altitude, forced]` (2.14) | Local | Global | 0.50 |
| fuel | `fuel vehicle` | Global |  | 0.50 |
| getAllHitPointsDamage | `getAllHitPointsDamage entity` | Global |  | 1.50 |
| getCargoIndex | `vehicle getCargoIndex unit` | Global |  | 1.26 |
| getDir | `getDir object`<br>`pos1 getDir pos2` (1.56) | Global |  | 0.50 |
| getHitPointDamage | `vehicle getHitPointDamage hitPointName` | Global |  | 0.50 |
| getObjectType | `getObjectType object` |  |  | 1.50 |
| getPosASLVisual | `getPosASLVisual object` | Global |  | 1.32 |
| gunner | `gunner vehicle` | Global |  | 0.50 |
| hideBody | `hideBody unit` | Local | Global | 0.50 |
| hideObject | `hideObject object`<br>`object hideObject hidden` | Global | Local | 0.50 |
| hideObjectGlobal | `hideObjectGlobal object`<br>`object hideObjectGlobal hidden` | Global | Global | 1.12 |
| isEngineOn | `isEngineOn vehicle` | Global |  | 0.50 |
| isKindOf | `object isKindOf typeName`<br>`class1 isKindOf class2`<br>`class1 isKindOf [class2, targetConfig]` (1.48) |  |  | 0.50 |
| isTouchingGround | `isTouchingGround object` | Global |  | 0.50 |
| knowsAbout | `who knowsAbout target` | Local |  | 0.50 |
| lifeState | `lifeState unit` | Global |  | 0.50 |
| lock | `vehicleName lock locked`<br>`vehicleName lock lockstate` | Local | Global | 0.50 |
| lockDriver | `vehicle lockDriver lock` | Local | Global | 0.50 |
| locked | `locked vehicle` | Global |  | 0.50 |
| modelToWorldVisual | `object modelToWorldVisual modelPos` |  |  | 1.32 |
| objectParent | `objectParent object` |  |  | 1.50 |
| player | `player` |  |  | 0.50 |
| setCaptive | `unitName setCaptive status`<br>`unitName setCaptive statusNumber` | Local | Global | 0.50 |
| setDamage | `object setDamage damage`<br>`object setDamage [damage, useEffects, killer, instigator, allowResurrection]` (1.68) | Global | Global | 0.50 |
| setDir | `object setDir heading` | Local | Global | 0.50 |
| setFuel | `vehicle setFuel amount` | Local | Global | 0.50 |
| setHitPointDamage | `vehicle setHitPointDamage [hitPointName, damage, useEffects, killer, instigator, breakRotor]` | Local | Global | 0.50 |
| setVehicleLock | `vehicleName setVehicleLock lockState` | Local | Global | 0.50 |
| setVehicleVarName | `object setVehicleVarName name` | Global | Local | 0.50 |
| setVelocity | `object setVelocity vector` | Local | Global | 0.50 |
| sizeOf | `sizeOf classname` |  |  | 0.50 |
| speed | `speed object` |  |  | 0.50 |
| squadParams | `squadParams unit` | Global |  | 1.18 |
| synchronizedObjects | `synchronizedObjects unit` | Local |  | 0.50 |
| synchronizeObjectsAdd | `unit synchronizeObjectsAdd objects` | Global | Global | 0.50 |
| synchronizeObjectsRemove | `unit synchronizeObjectsRemove objects` | Global | Global | 0.50 |
| typeOf | `typeOf target` |  |  | 0.50 |
| unassignVehicle | `unassignVehicle unitName` | Local | Global | 0.50 |
| unitAimPositionVisual | `unitAimPositionVisual unit` | Global |  | 1.64 |
| vehicle | `vehicle unitName` | Global |  | 0.50 |
| vehicleVarName | `vehicleVarName object` | Global |  | 0.50 |

## PhysX

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| awake | `object awake awake` | Global | Local | 2.08 |
| setMass | `myObject setMass mass`<br>`myObject setMass [mass, time]` | Local | Global | 1.02 |

## Positions

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| AGLToASL | `AGLToASL posAGL` |  |  | 1.50 |
| ASLToAGL | `ASLToAGL posASL` |  |  | 1.50 |
| ASLToATL | `ASLToATL pos` |  |  | 0.50 |
| buildingPos | `building buildingPos index` | Global |  | 0.50 |
| eyePos | `eyePos object` | Global |  | 0.50 |
| findEmptyPosition | `center findEmptyPosition [areaRadius, maxDistance, vehicleType]` |  |  | 0.50 |
| getPos | `getPos object`<br>`getPos location`<br>`origin getPos [distance, heading]` (1.56) | Global |  | 0.50 |
| getPosASL | `getPosASL object` | Global |  | 0.50 |
| getPosATL | `getPosATL object` | Global |  | 0.50 |
| getPosWorld | `getPosWorld object` | Global |  | 1.32 |
| getRelPos | `object getRelPos [distance, direction]`<br>`obj1 getRelPos obj2` (2.14) | Global |  | 1.56 |
| getTerrainHeightASL | `getTerrainHeightASL position` |  |  | 0.50 |
| mapGridPosition | `mapGridPosition param` |  |  | 0.50 |
| position | `position object`<br>`position location` |  |  | 0.50 |
| screenToWorld | `screenToWorld screen`<br>`camera screenToWorld position` (2.18) |  |  | 0.50 |
| setPos | `object setPos pos` | Global | Global | 0.50 |
| setPosASL | `object setPosASL pos` | Global | Global | 0.50 |
| setPosATL | `object setPosATL pos` | Global | Global | 0.50 |
| setPosWorld | `object setPosWorld position` | Global | Global | 1.32 |
| setVehiclePosition | `object setVehiclePosition [position, markers, placement, special]` | Global | Global | 0.50 |
| surfaceIsWater | `surfaceIsWater position` |  |  | 0.50 |
| surfaceNormal | `surfaceNormal position` |  |  | 0.50 |
| worldToScreen | `worldToScreen position`<br>`camera worldToScreen position` (2.18) |  |  | 0.50 |

## Program Flow

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| break | `break` |  |  | 2.02 |
| call | `call code`<br>`args call code`<br>`hashMapObj call [methodName, arguments]` (2.14) |  |  | 0.50 |
| canSuspend | `canSuspend` |  |  | 1.58 |
| case | `case b` |  |  | 0.50 |
| continue | `continue` |  |  | 2.02 |
| default | `default a` |  |  | 0.50 |
| do | `construct do code` |  |  | 0.50 |
| else | `thenCode else elseCode` |  |  | 0.50 |
| exitWith | `ifType exitWith code` |  |  | 0.50 |
| fileExists | `fileExists path` |  |  | 2.02 |
| for | `for arguments`<br>`for [init, condition, codeToExecute]` |  |  | 0.50 |
| forEach | `code forEach array`<br>`code forEach hashMap` (2.02) |  |  | 0.50 |
| forEachReversed | `code forEachReversed array` |  |  | 2.14 |
| from | `for from b` |  |  | 0.50 |
| if | `if condition` |  |  | 0.50 |
| sleep | `sleep delay` |  |  | 0.50 |
| spawn | `arguments spawn code`<br>`spawn code` (2.22)<br>`spawn name` (2.22) |  |  | 0.50 |
| step | `for step stepSize` |  |  | 0.50 |
| switch | `switch value` |  |  | 0.50 |
| then | `ifType then thenCode` |  |  | 0.50 |
| to | `forType to b` |  |  | 0.50 |
| uiSleep | `uiSleep delay` |  |  | 0.50 |
| waitUntil | `waitUntil condition`<br>`waitUntil [condition, timeout, interval]` (2.22)<br>`waitUntil scriptHandle` (2.22)<br>`waitUntil [scriptHandle, timeout]` (2.22) |  |  | 0.50 |
| while | `while condition` |  |  | 0.50 |

## Radio and Chat

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| enableRadio | `enableRadio state` |  | Local | 0.50 |
| systemChat | `systemChat text` |  | Local | 0.50 |

## Remote Control

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| allUnitsUAV | `allUnitsUAV` |  |  | 0.76 |
| connectTerminalToUAV | `person connectTerminalToUAV uav` | Global | Global | 0.76 |
| unitIsUAV | `unitIsUAV object` |  |  | 1.64 |

## Roads and Airports

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| nearRoads | `pos nearRoads radius` |  |  | 0.50 |

## Ropes and Sling Loading

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| enableRopeAttach | `entity enableRopeAttach enable` | Local | Global | 1.34 |
| ropeAttachEnabled | `ropeAttachEnabled entity` |  |  | 1.34 |

## Sensors

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| setVehicleRadar | `vehicle setVehicleRadar rule` |  |  | 1.70 |

## Sides

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| civilian | `civilian` |  |  | 0.50 |
| countSide | `side countSide array` | Global |  | 0.50 |
| east | `east` |  |  | 0.50 |
| getFriend | `side1 getFriend side2` | Global |  | 0.50 |
| resistance | `resistance` |  |  | 0.50 |
| setFriend | `side1 setFriend [side2, value]` |  | Global | 0.50 |
| side | `side target` | Global |  | 0.50 |
| sideEmpty | `sideEmpty` |  |  | 1.58 |
| sideLogic | `sideLogic` |  |  | 0.50 |
| sideUnknown | `sideUnknown` |  |  | 0.50 |
| west | `west` |  |  | 0.50 |

## Sounds

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| fadeRadio | `time fadeRadio volume` |  | Local | 0.50 |
| fadeSound | `time fadeSound volume` |  | Local | 0.50 |
| playSound | `playSound soundName`<br>`playSound [soundName, isSpeech, offset]` |  | Local | 0.50 |

## Stamina System

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| enableStamina | `unit enableStamina enabled` | Local | Global | 1.54 |
| setCustomAimCoef | `unit setCustomAimCoef coef` | Local | Local | 1.54 |

## Strings

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| compile | `compile expression` |  |  | 0.50 |
| compileFinal | `compileFinal expression` |  |  | 0.56 |
| find | `array find element`<br>`string find substring` (1.28)<br>`string find [substring, indexStart]` (2.02) |  |  | 0.50 |
| format | `format [formatString, var1, var2, ...]` |  |  | 0.50 |
| in | `value in array`<br>`unit in vehicle`<br>`position in location`<br>`needle in haystack` (1.96)<br>`key in hashMap` (2.02) |  |  | 0.50 |
| joinString | `array joinString separator` |  |  | 1.50 |
| localize | `localize stringName` |  |  | 0.50 |
| parseNumber | `parseNumber value` |  |  | 0.50 |
| parseSimpleArray | `parseSimpleArray stringArray` |  |  | 1.68 |
| parseText | `parseText text` |  |  | 0.50 |
| splitString | `str splitString delimiters` |  |  | 1.50 |
| str | `str value` |  |  | 0.50 |
| toLower | `toLower string` |  |  | 0.50 |
| toLowerANSI | `toLowerANSI string` |  |  | 1.96 |
| toString | `toString array`<br>`toString code` (2.02) |  |  | 0.50 |
| toUpper | `toUpper string` |  |  | 0.50 |
| trim | `trim stringValue`<br>`string trim [chars, where]` |  |  | 2.02 |

## Strings - Regular Expression

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| regexFind | `haystack regexFind [pattern, startOffset]` |  |  | 2.06 |
| regexMatch | `haystack regexMatch pattern` |  |  | 2.06 |
| regexReplace | `haystack regexReplace [pattern, replaceString]` |  |  | 2.06 |

## System

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| compileScript | `compileScript [path, final, prefixHeader]` |  |  | 2.02 |
| keyName | `keyName dikCode` |  |  | 0.50 |
| productVersion | `productVersion` |  |  | 0.50 |
| setObjectViewDistance | `setObjectViewDistance objectDistance`<br>`setObjectViewDistance [objectDistance, shadowDistance]` |  | Local | 0.50 |
| setTerrainGrid | `setTerrainGrid grid` |  | Local | 0.50 |
| setViewDistance | `setViewDistance distance` |  | Local | 0.50 |
| viewDistance | `viewDistance` |  |  | 0.50 |

## Time

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| serverTime | `serverTime` |  | Global | 0.50 |
| setTimeMultiplier | `setTimeMultiplier value` |  | Global | 1.26 |
| systemTime | `systemTime` |  |  | 2.00 |
| systemTimeUTC | `systemTimeUTC` |  |  | 2.00 |
| time | `time` |  |  | 0.50 |
| timeMultiplier | `timeMultiplier` |  |  | 1.26 |

## Triggers

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| inArea | `position inArea area`<br>`position inArea [center, a, b, angle, isRectangle, c, usePosWorld]` |  |  | 1.58 |
| inAreaArray | `positions inAreaArray area`<br>`positions inAreaArray [centre, a, b, angle, isRectangle, c, usePosWorld]`<br>`positions inAreaArray [pos1, pos2, pos3, ...]` (2.20) |  |  | 1.66 |
| setTriggerInterval | `trigger setTriggerInterval interval` | Global | Local | 1.98 |

## Unit Control

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| doFollow | `unit doFollow unitLead` | Local | Global | 0.50 |
| doStop | `doStop unit(s)` | Global | Global | 0.50 |
| effectiveCommander | `effectiveCommander vehicle` |  |  | 0.50 |
| leaveVehicle | `group leaveVehicle vehicle` | Local | Local | 0.50 |
| moveInCargo | `unit moveInCargo vehicle`<br>`unit moveInCargo [vehicle, cargoIndex, canReassign]` | Local | Global | 0.50 |
| moveInCommander | `unitName moveInCommander vehicle` | Local | Global | 0.50 |
| moveInDriver | `unit moveInDriver vehicle` | Local | Global | 0.50 |
| moveInGunner | `unitName moveInGunner vehicle` | Local | Global | 0.50 |
| moveOut | `moveOut soldier`<br>`soldier moveOut vehicle` (2.06) | Global | Global | 0.50 |
| setUnitPos | `unit setUnitPos mode` | Local | Global | 0.50 |

## Unit Identity

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| name | `name object`<br>`name location`<br>`name namespace` (2.18)<br>`name scriptHandle` (2.22) |  |  | 0.50 |
| rank | `rank unit` | Global |  | 0.50 |
| rankId | `rankId unit` | Global |  | 0.50 |
| setRank | `unitName setRank rank` | Local | Global | 0.50 |

## Unit Inventory

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| addGoggles | `unit addGoggles type` |  |  | 0.50 |
| addHeadgear | `unit addHeadgear item` | Global | Global | 0.50 |
| addItemToUniform | `unit addItemToUniform item` | Global | Global | 1.04 |
| addItemToVest | `unit addItemToVest item` | Global | Global | 1.04 |
| addPrimaryWeaponItem | `unit addPrimaryWeaponItem item` | Local | Global | 0.50 |
| addVest | `unit addVest type` | Global | Global | 0.50 |
| addWeapon | `object addWeapon weapon`<br>`object addWeapon [weapon, autoselect]` (2.20) | Local | Global | 0.50 |
| assignedItems | `assignedItems unit`<br>`assignedItems [unit, allItems, includeBinocs]` (2.14) |  |  | 0.50 |
| getUnitLoadout | `getUnitLoadout unit`<br>`getUnitLoadout [unit, fullMagazines]`<br>`getUnitLoadout name`<br>`getUnitLoadout config` |  |  | 1.58 |
| goggles | `goggles unit` | Global |  | 0.50 |
| handgunItems | `handgunItems unit` | Global |  | 0.50 |
| handgunMagazine | `handgunMagazine unit` | Global |  | 0.70 |
| headgear | `headgear unit` | Global |  | 0.50 |
| hmd | `hmd unit` | Global |  | 1.12 |
| linkItem | `unit linkItem item` | Global | Global | 0.50 |
| magazines | `magazines vehicle`<br>`magazines [vehicle, includeEmpty]` (2.00) |  |  | 0.50 |
| magazinesAmmo | `magazinesAmmo vehicle`<br>`magazinesAmmo [vehicle, includeEmpty]` (2.00) |  |  | 0.76 |
| primaryWeapon | `primaryWeapon unit` | Global |  | 0.50 |
| primaryWeaponItems | `primaryWeaponItems unit` | Global |  | 0.50 |
| primaryWeaponMagazine | `primaryWeaponMagazine unit` |  |  | 0.70 |
| removeAllAssignedItems | `removeAllAssignedItems unit`<br>`removeAllAssignedItems [unit, allItems, includeBinocs]` (2.14) | Local | Global | 0.50 |
| removeAllItems | `removeAllItems unit` | Local | Global | 0.50 |
| removeAllWeapons | `removeAllWeapons unit` | Local | Global | 0.50 |
| removeGoggles | `removeGoggles unit` | Global | Global | 0.50 |
| removeHandgunItem | `unit removeHandgunItem item` | Local | Global | 0.70 |
| removeHeadgear | `removeHeadgear unit` | Global | Global | 0.50 |
| removeItem | `unit removeItem item` | Global | Global | 0.50 |
| removeItems | `unit removeItems item` | Global | Global | 0.50 |
| removeMagazines | `unitName removeMagazines magazineName` | Local | Global | 0.50 |
| removePrimaryWeaponItem | `unit removePrimaryWeaponItem item` | Local | Global | 0.70 |
| removeSecondaryWeaponItem | `unit removeSecondaryWeaponItem item` | Local | Global | 1.38 |
| removeWeapon | `unit removeWeapon weapon`<br>`object removeWeapon [weapon, autoselect]` (2.20) | Local | Global | 0.50 |
| secondaryWeapon | `secondaryWeapon unit` |  |  | 0.50 |
| secondaryWeaponItems | `secondaryWeaponItems unit` |  |  | 0.50 |
| secondaryWeaponMagazine | `secondaryWeaponMagazine unit` |  |  | 0.70 |
| setUnitLoadout | `unit setUnitLoadout loadout`<br>`unit setUnitLoadout [loadout, fullMagazines]`<br>`unit setUnitLoadout name`<br>`unit setUnitLoadout config` | Global | Global | 1.58 |
| unassignItem | `unit unassignItem item` | Global | Global | 0.50 |
| uniformItems | `uniformItems unit` |  |  | 0.50 |
| unlinkItem | `unit unlinkItem item` | Global | Global | 1.00 |
| vestItems | `vestItems unit` |  |  | 0.50 |
| weapons | `weapons unit` |  |  | 0.50 |

## Variables

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| getVariable | `varspace getVariable name`<br>`varspace getVariable [name, defaultValue]` | Global |  | 0.50 |
| isEqualRef | `val1 isEqualRef val2` |  |  | 2.12 |
| isEqualTo | `val1 isEqualTo val2` |  |  | 1.16 |
| isEqualType | `val1 isEqualType val2` |  |  | 1.54 |
| isEqualTypeParams | `input isEqualTypeParams template` |  |  | 1.54 |
| isNil | `isNil variableName`<br>`isNil code`<br>`namespace isNil variableName` (2.18) |  |  | 0.50 |
| isNotEqualTo | `val1 isNotEqualTo val2` |  |  | 2.02 |
| isNull | `isNull entity` | Global |  | 0.50 |
| nil | `nil` |  |  | 0.50 |
| objNull | `objNull` |  |  | 0.50 |
| param | `param [index, defaultValue, expectedDataTypes, expectedArrayCount]`<br>`argument param [index, defaultValue, expectedDataTypes, expectedArrayCount]` |  |  | 1.48 |
| params | `params [element1, element2, ...]`<br>`argument params [element1, element2, ...]` |  |  | 1.48 |
| private | `private variableName`<br>`private variableNameList` |  |  | 0.50 |
| setVariable | `varspace setVariable [name, value, public]` | Global | Local | 0.50 |

## Vehicle Inventory

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| addItemCargoGlobal | `box addItemCargoGlobal [item, count]` | Global | Global | 0.50 |
| addMagazineAmmoCargo | `cargospace addMagazineAmmoCargo [magazine, quantity, ammocount]` | Global | Global | 1.32 |
| getItemCargo | `getItemCargo box` | Global |  | 0.50 |
| getMagazineCargo | `getMagazineCargo object` | Global |  | 0.50 |

## Vehicle in Vehicle Transport

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| canVehicleCargo | `vehicle canVehicleCargo cargo` |  |  | 1.62 |
| setVehicleCargo | `vehicle setVehicleCargo cargo` |  | Global | 1.62 |

## Waypoints

| Command | Syntax | Args | Effect | Since |
| --- | --- | --- | --- | --- |
| addWaypoint | `groupName addWaypoint [center, radius, index, name]` | Global | Global | 0.50 |
| deleteWaypoint | `deleteWaypoint [group, index]` | Global | Global | 0.50 |
| setCurrentWaypoint | `groupName setCurrentWaypoint waypoint` | Local |  | 0.50 |
| setWaypointBehaviour | `waypoint setWaypointBehaviour mode` |  | Global | 0.50 |
| setWaypointCombatMode | `waypoint setWaypointCombatMode mode` |  |  | 0.50 |
| setWaypointCompletionRadius | `waypoint setWaypointCompletionRadius radius` |  |  | 0.50 |
| setWaypointPosition | `waypoint setWaypointPosition [center, radius]` |  |  | 0.50 |
| setWaypointSpeed | `waypoint setWaypointSpeed mode` |  | Global | 0.50 |
| setWaypointType | `waypoint setWaypointType type` |  |  | 0.50 |
| synchronizeWaypoint | `triggerOrWaypoint synchronizeWaypoint waypoints` |  |  | 0.50 |
| waypoints | `waypoints groupName` | Global |  | 0.50 |
