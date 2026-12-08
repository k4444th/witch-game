extends TextureButton

# Export variables
@export var sectionId: int
@export var sectionName: String

# Nodes (onready)
@onready var labelNode := $Label

# Signals
signal sectionSelected(sectionId: int)

func _ready() -> void:
	labelNode.visible = false
	labelNode.text = sectionName

func _on_pressed() -> void:
	sectionSelected.emit(sectionId)

func _on_mouse_entered() -> void:
	labelNode.visible = true

func _on_mouse_exited() -> void:
	labelNode.visible = false
