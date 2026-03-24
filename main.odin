package main

import rl "vendor:raylib"
import "core:math"

main :: proc() {
    rl.InitWindow(800, 600, "Box Filler - Tangent Sweep")
    defer rl.CloseWindow()

    rl.SetTargetFPS(60)

    // Box parameters
    box_x: i32 = 250
    box_y: i32 = 200
    box_w: i32 = 300
    box_h: i32 = 200

    // Sweep parameters
    start_x: i32 = box_x          // ray origin
    start_y: i32 = box_y
    angle: f32 = 0.0              // start angle in degrees
    angle_step: f32 = 1.0         // increment per frame

    // Draw once and keep the lines for filling
    rl.ClearBackground(rl.BLACK)

    for !rl.WindowShouldClose() {

        rl.BeginDrawing()

        // Draw the box frame
        rl.DrawRectangleLines(box_x, box_y, box_w, box_h, rl.GRAY)

        // Convert angle to radians
        angle_rad := angle * (math.PI / 180.0)
        max_angle_rad: f32 = 90.0 * (math.PI / 180.0)  // maximum sweep in radians (example: 120°)	

		if angle_rad <= max_angle_rad {
        
        // Direction vector
        dir_x : f32 = math.cos(angle_rad)
        dir_y : f32 = math.sin(angle_rad)

        // Calculate t values for intersection with each box side
        t_right  : f32 = (f32(box_x + box_w) - f32(start_x)) / dir_x
        t_left   : f32 = (f32(box_x)         - f32(start_x)) / dir_x
        t_bottom : f32 = (f32(box_y + box_h) - f32(start_y)) / dir_y
        t_top    : f32 = (f32(box_y)         - f32(start_y)) / dir_y

        // Find nearest positive t
        t : f32 = 1e9
        if t_right  > 0.0 do t = math.min(t, t_right)
        if t_left   > 0.0 do t = math.min(t, t_left)
        if t_bottom > 0.0 do t = math.min(t, t_bottom)
        if t_top    > 0.0 do t = math.min(t, t_top)

        // Compute endpoint
        end_x : f32 = f32(start_x) + dir_x * t
        end_y : f32 = f32(start_y) + dir_y * t

        // Draw line in red
        rl.DrawLine(start_x, start_y, i32(end_x), i32(end_y), rl.RED)
		}


        // Increment angle for next frame
        angle += angle_step
        if angle >= 360.0 do angle = 0.0

        rl.EndDrawing()
    }
}
