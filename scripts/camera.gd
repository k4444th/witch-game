extends Camera2D

# prevent movement logic
var canMove := true

# Map zoom logic
var zoomStep := 0.02
var minZoom := 0.05
var maxZoom := 1.0
var targetZoom := Vector2.ONE
var zoomSpeed := 8.0

func _ready():
	targetZoom = zoom

func _process(delta):
	if canMove:
		zoom = zoom.lerp(targetZoom, zoomSpeed * delta)

func _input(event: InputEvent) -> void:
	if event is InputEventMouseButton:
		if event.button_index == MOUSE_BUTTON_WHEEL_DOWN:
			zoomAtMouse (1 - zoomStep)
		elif event.button_index == MOUSE_BUTTON_WHEEL_UP:
			zoomAtMouse (1 + zoomStep)
	
	if event is InputEventPanGesture:
		zoomAtMouse(1 + zoomStep if event.delta.y > 0 else 1 - zoomStep)

func zoomAtMouse(factor: float) -> void:
	var newZoom := targetZoom * factor
	newZoom.x = clamp(newZoom.x, minZoom, maxZoom)
	newZoom.y = newZoom.x
	targetZoom = newZoom
