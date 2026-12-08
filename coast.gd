extends Node2D

# A placeholder skyline made from lines and polygons. The HUD has no art imports.
func _draw() -> void:
	draw_rect(Rect2(0, 0, 960, 282), Color("#d6e6df"))
	draw_circle(Vector2(768, 74), 39, Color("#edbd77"), true, -1.0, true)
	draw_colored_polygon(PackedVector2Array([
		Vector2(0, 153), Vector2(126, 112), Vector2(235, 161),
		Vector2(416, 108), Vector2(560, 149), Vector2(688, 130),
		Vector2(960, 163), Vector2(960, 282), Vector2(0, 282),
	]), Color("#8eada6"))
	draw_rect(Rect2(0, 179, 960, 103), Color("#477985"))
	for y in [197, 218, 242]:
		draw_line(Vector2(0, y), Vector2(960, y), Color("#75a1a6"), 2.0)
	draw_colored_polygon(PackedVector2Array([
		Vector2(0, 282), Vector2(205, 282), Vector2(468, 177), Vector2(397, 177),
	]), Color("#253e43"))
	for post in [Vector2(399, 164), Vector2(455, 164)]:
		draw_rect(Rect2(post, Vector2(6, 24)), Color("#253e43"))
