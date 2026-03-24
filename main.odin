package main

import rl "vendor:raylib"
import "core:math"



main :: proc() {
    rl.InitWindow(800, 600, "Box-Filler")
    defer rl.CloseWindow()

    rl.SetTargetFPS(60)

    Point_x: i32 = 250.0
    Point_y: i32 = 200.0
    angle: f32 = 45.0

    for !rl.WindowShouldClose() {

        rl.BeginDrawing()
        rl.ClearBackground(rl.BLACK)

        // box
        rl.DrawRectangle(Point_x, Point_y, 300, 200, rl.GRAY)
        rl.DrawRectangle(252, 202, 296, 196, rl.BLACK)

		dx: f32 = f32(Point_x + 50)
		angle_rad := angle * (math.PI / 180.0)
		End_y := f32(Point_y) + math.tan(angle_rad) * dx


        rl.DrawLine(Point_x, Point_y, i32(End_y), i32(dx), rl.RED)

       

        rl.EndDrawing()
    }
}
