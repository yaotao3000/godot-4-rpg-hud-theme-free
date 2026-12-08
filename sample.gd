extends Control
## Shield absorbs incoming damage. Dash spends a separate stamina pool.
const DASH_COST := 25

var health := 100
var shield := 35
var stamina := 100

func _ready() -> void:
	%Wave.pressed.connect(_hit)
	%Dash.pressed.connect(_dash)
	%Restock.pressed.connect(_restock)
	%Health.max_value = 100
	%Shield.max_value = 35
	%Stamina.max_value = 100
	_restock()
	%Wave.grab_focus()

func _hit() -> void:
	if health == 0: return
	var absorbed := mini(shield,20)
	shield -= absorbed
	var lost := mini(health,20 - absorbed)
	health -= lost
	%Feedback.text = "Wave absorbed  ·  %d shield spent" % absorbed
	if lost > 0:
		%Feedback.text = "Wave impact  ·  %d shield spent, %d health lost" % [absorbed,lost]
	if health == 0: %Feedback.text = "The watch is down. Restock at the shelter to return."
	_sync()

func _dash() -> void:
	if health == 0 or stamina < DASH_COST:
		return
	stamina -= DASH_COST
	%Feedback.text = "Dash spent %d stamina." % DASH_COST
	_sync()

func _restock() -> void:
	health = 100
	shield = 35
	stamina = 100
	%Feedback.text = "Coast road is clear."
	_sync()

func _sync() -> void:
	%Health.value = health
	%Shield.value = shield
	%Stamina.value = stamina
	%HealthValue.text = "%d / 100" % health
	%ShieldValue.text = "%d / 35" % shield
	%StaminaValue.text = "%d / 100" % stamina
	%Wave.disabled = health == 0
	%Dash.disabled = health == 0 or stamina < DASH_COST
	if %Wave.disabled: %Restock.grab_focus()
