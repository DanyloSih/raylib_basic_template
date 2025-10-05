#include "raylib.h"

const int SCREEN_WIDTH = 800;
const int SCREEN_HEIGHT = 500;
const int HALF_SCREEN_WIDTH = SCREEN_WIDTH / 2;
const int HALF_SCREEN_HEIGHT = SCREEN_HEIGHT / 2;

int main(void) {
	InitWindow(SCREEN_WIDTH, SCREEN_HEIGHT, "Raylib Linux Example");

	SetTargetFPS(60);

	while (!WindowShouldClose()) {
		BeginDrawing();
		ClearBackground(RAYWHITE);
		DrawFPS(0, 0);
		EndDrawing();
	}

	CloseWindow();
	return 0;
}
