extends CanvasLayer

# Static variables
var rows := 6
var cols := 7

# Tetxure related variables
var slotSize := Vector2(175, 175)

# State variables
var currentSection = -1
var currentItems = []

# Nodes (onready)
@onready var scrollBarNode := $Control/Panel/ScrollBar
@onready var slotsNode := $Control/Panel/ScrollBar/VBoxContainer/Slots
@onready var sectionNodes := [
	$Control/VBoxContainer/InventorySectionMaterials,
	$Control/VBoxContainer/InventorySectionPotions,
	$Control/VBoxContainer/InventorySectionSpells,
	$Control/VBoxContainer/InventorySectionPlants,
	$Control/VBoxContainer/InventorySectionTools,
	$Control/VBoxContainer/InventorySectionMisc
]

# Preload scenes
var inventorySlotScene := load("res://scenes/inventory/inventory_slot.tscn")

func _ready() -> void:
	for section in sectionNodes:
		section.connect("sectionSelected", handleSectionSelected)
	
	handleSectionSelected(Items.ItemType.MATERIAL)

func handleSectionSelected(sectionId: int):
	if currentSection == sectionId:
		return
	
	currentSection = sectionId
	
	clearInventorySlots()
	createInventorySlots()
	
	scrollBarNode.scroll_vertical = 0

func clearInventorySlots():
	for child in slotsNode.get_children():
		child.queue_free()

func createInventorySlots():
	currentItems.clear()
	
	var i = 0
	for item in Globals.inventory.inventory:
		if item.itemType == currentSection:
			currentItems.append(item)
			var newInventorySlot = inventorySlotScene.instantiate()
			newInventorySlot.id = i
			slotsNode.add_child(newInventorySlot)
			i += 1
	
	for bla in range(100):
		var newInventorySlot = inventorySlotScene.instantiate()
		slotsNode.add_child(newInventorySlot)
