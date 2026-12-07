extends Control

@onready var status: Label = $Center/VBox/Status
@onready var button: Button = $Center/VBox/TestButton
var taps: int = 0

func _ready() -> void:
	button.pressed.connect(_on_test_pressed)

func _on_test_pressed() -> void:
	taps += 1
	status.text = "Touch works! Taps: %d" % taps
