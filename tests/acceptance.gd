extends SceneTree

var failed := false

func _initialize() -> void:
	call_deferred("run_checks")

func check(passed: bool, label: String) -> void:
	if not passed:
		push_error(label)
		failed = true

func run_checks() -> void:
	var hud: Control = load("res://sample.tscn").instantiate()
	root.add_child(hud)
	var health: ProgressBar = hud.get_node("%Health")
	var shield: ProgressBar = hud.get_node("%Shield")
	var stamina: ProgressBar = hud.get_node("%Stamina")
	var wave: Button = hud.get_node("%Wave")
	var dash: Button = hud.get_node("%Dash")
	var restock: Button = hud.get_node("%Restock")
	check(health.value == 100 and shield.value == 35 and stamina.value == 100, "Initial meters")
	wave.pressed.emit()
	check(health.value == 100 and shield.value == 15, "Shield-only damage")
	wave.pressed.emit()
	check(health.value == 95 and shield.value == 0, "Overflow damage")
	for i in range(4):
		dash.pressed.emit()
	check(stamina.value == 0 and dash.disabled and health.value == 95, "Dash spends only stamina")
	for i in range(5):
		wave.pressed.emit()
	check(health.value == 0 and wave.disabled and dash.disabled, "Downed controls")
	restock.pressed.emit()
	check(health.value == 100 and shield.value == 35 and stamina.value == 100, "Restock resets meters")
	check(not wave.disabled and not dash.disabled, "Restock restores controls")
	check(health.get_theme_stylebox("fill") != shield.get_theme_stylebox("fill"), "Distinct health and shield theme styles")
	print("T017 HUD: 8 checks completed")
	quit(int(failed))
