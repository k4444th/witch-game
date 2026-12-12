extends CanvasLayer

# Static variables
var rows := 6
var cols := 7

# Tetxure related variables
var slotSize := Vector2(175, 175)

# Selection management
var selectedSlot: int = 0

# State variables
var currentSection = -1
var currentItems = []

# Nodes (onready)
@onready var scrollBarNode := $Control/Panel/ScrollBar
@onready var slotsNode := $Control/Panel/ScrollBar/VBoxContainer/Slots
@onready var emptyLabelNode := $EmptyLabel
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

# Signals
signal inventorySlotPressed(sectionId: Items.ItemType, slotId: int)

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
	
	emptyLabelNode.visible = false
	var i = 0
	for item in Globals.inventory.inventory:
		if item.itemType == currentSection:
			currentItems.append(item)
			var newInventorySlot = inventorySlotScene.instantiate()
			newInventorySlot.id = i
			slotsNode.add_child(newInventorySlot)
			newInventorySlot.setItem(item)
			newInventorySlot.connect("inventorySlotPressed", handleInventorySlotPressed)
			i += 1
	
	if i == 0:
		emptyLabelNode.visible = true
	else:
		emptyLabelNode.visible = false

func setSelectedSlot(id: int) -> void:
	if id < 0 or id >= slotsNode.get_child_count():
		return
	selectedSlot = id

	for i in range(slotsNode.get_child_count()):
		slotsNode.get_child(i).setSelected(i == selectedSlot)

func handleInventorySlotPressed(id: int):
	setSelectedSlot(id)
	inventorySlotPressed.emit(currentSection, selectedSlot)
