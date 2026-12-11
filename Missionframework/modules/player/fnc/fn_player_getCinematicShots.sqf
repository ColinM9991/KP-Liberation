/*
    File: fn_player_getCinematicShots.sqf
    Author: ColinM - https://github.com/ColinM9991/KP-Liberation
    Date: 2026-12-11
    Last Update: 2026-12-11
    License: MIT License - http://www.opensource.org/licenses/MIT

    Description:
        Lists the camera moves of the cinematic camera. Each one is [start offset, end offset, start
        field of view, end field of view, direction, pitch]. Offsets are relative to the target on the
        ground with an absolute height. Moves with a direction and pitch look that way and do not
        follow the target.

    Parameter(s):
        None

    Returns:
        Camera moves [ARRAY]
*/

[
    [[-30, -50, 15], [-30, 50, 15], 0.8, 0.8],
    [[5, -100, 1], [5, 100, 40], 0.8, 0.55],
    [[50, -50, 100], [50, 50, 100], 0.5, 0.3],
    [[50, -80, 2], [50, 80, 20], 0.8, 0.8],
    [[-400, 400, 50], [400, 400, 50], 0.25, 0.25],
    [[300, -100, 15], [-300, -120, 15], 0.8, 0.8],
    [[100, -100, 1], [100, -100, 50], 0.8, 0.8],
    [[50, -50, 150], [20, -20, 5], 0.6, 0.9],
    [[-300, -80, 20], [300, 120, 20], 0.55, 0.55],
    [[-80, -300, 30], [120, 300, 30], 0.65, 0.65],
    [[-5, 30, 5], [-25, -30, 150], 0.8, 0.8],
    [[2, -200, 25], [2, 200, 25], 0.8, 0.8, 0, -30],
    [[302, 300, 50], [-198, -200, 50], 0.8, 0.8, 225, -25],
    [[-80, 150, 20], [-80, -150, 20], 0.8, 0.8, 90, -15],
    [[-50, 2, 30], [150, -2, 30], 0.55, 0.55, 270, -20],
    [[-150, 5, 250], [150, 5, 250], 0.3, 0.3, 0, -88]
]
