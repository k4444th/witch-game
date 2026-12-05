extends CanvasLayer

# Static variables
var rows := 6
var cols := 7

# Tetxure related variables
var slotSize := Vector2(175, 175)

# Nodes (onready)
@onready var slotsNode := $Control/Inventory/Slots

# Preload scenes
var inventorySlotScene := load("res://scenes/inventory/inventory_slot.tscn")

func _ready() -> void:
	createInventorySlots()

func createInventorySlots():
	for row in rows:
		for col in cols:
			var newInventorySlot = inventorySlotScene.instantiate()
			newInventorySlot.id = row * cols + col
			
			var xPos := slotSize.x * col
			var yPos := slotSize.y * row
			newInventorySlot.position = Vector2(xPos, yPos)
			slotsNode.add_child(newInventorySlot)
