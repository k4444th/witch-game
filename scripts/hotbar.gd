
extends Node2D

# Nodes (onready)
@onready var keyNodes := [
	$HotbarKey0,
	$HotbarKey1,
	$HotbarKey2,
	$HotbarKey3,
	$HotbarKey4,
	$HotbarKey5,
	$HotbarKey6,
	$HotbarKey7,
	$HotbarKey8,
	$HotbarKey9,
]

# Signals
signal hotbarKeyPressed(id: int)

# Selection management
var selectedKey: int = 0

func _ready() -> void:
	for key in keyNodes:
		key.connect("hotbarKeyPressed", handleHotbarKeyPressed)

	setSelectedKey(0)

func setSelectedKey(id: int) -> void:
	if id < 0 or id >= keyNodes.size():
		return
	selectedKey = id

	for i in range(keyNodes.size()):
		keyNodes[i].setSelected(i == selectedKey)

func handleHotbarKeyPressed(id: int):
	setSelectedKey(id)
	hotbarKeyPressed.emit(id)
