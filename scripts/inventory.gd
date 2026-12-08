extends CanvasLayer

# Static variables
var rows := 6
var cols := 7

# Tetxure related variables
var slotSize := Vector2(175, 175)

# State variables
var currentSection = Sections.MATERIALS

# Nodes (onready)
@onready var slotsNode := $Control/Inventory/Slots
@onready var sectionNodes := [
	$Control/Inventory/VBoxContainer/InventorySectionMaterials,
	$Control/Inventory/VBoxContainer/InventorySectionPotions,
	$Control/Inventory/VBoxContainer/InventorySectionSpells,
	$Control/Inventory/VBoxContainer/InventorySectionPlants,
	$Control/Inventory/VBoxContainer/InventorySectionTools,
	$Control/Inventory/VBoxContainer/InventorySectionMisc
]

# Preload scenes
var inventorySlotScene := load("res://scenes/inventory/inventory_slot.tscn")

# Enums
enum Sections {
	MATERIALS = 0,
	POTIONS = 1,
	SPELLS = 2,
	PLANTS = 3,
	TOOLS = 4,
	MISC = 5
}

func _ready() -> void:
	for section in sectionNodes:
		section.connect("sectionSelected", handleSectionSelected)
	
	createInventorySlots()

func handleSectionSelected(sectionId: int):
	currentSection = sectionId
	print(currentSection)

func createInventorySlots():
	for row in rows:
		for col in cols:
			var newInventorySlot = inventorySlotScene.instantiate()
			newInventorySlot.id = row * cols + col
			
			var xPos := slotSize.x * col
			var yPos := slotSize.y * row
			newInventorySlot.position = Vector2(xPos, yPos)
			slotsNode.add_child(newInventorySlot)
