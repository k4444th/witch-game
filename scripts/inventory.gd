extends CanvasLayer

# Static variables
var rows := 6
var cols := 7

# Tetxure related variables
var slotSize := Vector2(175, 175)

# Selection management
var selectedSlot: int = 0
var currentItem: Dictionary = {}

# State variables
var currentSection = -1
var currentItems = []

# Nodes (onready)
@onready var scrollBarNode := $Control/Panel/ScrollBar
@onready var slotsNode := $Control/Panel/ScrollBar/VBoxContainer/Slots
@onready var emptyLabelNode := $EmptyLabel
@onready var inventorySectionSelectorNode := $Control/InventorySectionSelector
@onready var sectionNodes := [
	$Control/VBoxContainer/InventorySectionMaterials,
	$Control/VBoxContainer/InventorySectionPotions,
	$Control/VBoxContainer/InventorySectionSpells,
	$Control/VBoxContainer/InventorySectionPlants,
	$Control/VBoxContainer/InventorySectionTools,
	$Control/VBoxContainer/InventorySectionMisc
]
@onready var previewImage := $ItemPreview/PreviewImage
@onready var previewTitle := $ItemPreview/PreviewTitle
@onready var previewDescription := $ItemPreview/ScrollBar/VBoxContainer/HBoxContainer/PreviewDescription

# Preload scenes
var inventorySlotScene := load("res://scenes/inventory/inventory_slot.tscn")

# Signals
signal inventorySlotPressed(currentItem: Dictionary)
signal startItemDrag(item: Dictionary)
signal endItemDrag()

func _ready() -> void:
	for section in sectionNodes:
		section.connect("sectionSelected", handleSectionSelected)
	
	handleSectionSelected(Items.ItemType.MATERIAL)
	setPreview()

func handleSectionSelected(sectionId: int):
	if currentSection == sectionId:
		return
	
	currentSection = sectionId
	currentItem = {}
	
	clearInventorySlots()
	createInventorySlots()
	setInventorySectionSelector()
	setPreview()
	
	scrollBarNode.scroll_vertical = 0

func handleStartItemDrag(item: Dictionary):
	startItemDrag.emit(item)

func handleEndItemDrag():
	endItemDrag.emit()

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
			newInventorySlot.connect("startItemDrag", handleStartItemDrag)
			newInventorySlot.connect("endItemDrag", handleEndItemDrag)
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

	var i = 0
	for item in Globals.inventory.inventory:
		if item.itemType == currentSection:
			if i == selectedSlot:
				currentItem = item
				setPreview()
				inventorySlotPressed.emit(currentItem)
				return
			i += 1

func setPreview():
	if currentItem:
		previewTitle.text = currentItem.name
		previewDescription.text = currentItem.desctiption
		
		previewImage.texture = load(currentItem.texture)
		
		var customScale = 125.0 / float(previewImage.texture.get_height()) * 0.7
		previewImage.scale = Vector2(customScale, customScale)
		previewImage.hframes = currentItem.textureFrames
		
		if currentItem.itemType == Items.ItemType.PLANT:
			previewImage.frame = currentItem.textureFrames - 1
	
		if currentItem.itemType == Items.ItemType.TOOL:
			previewImage.frame = 0
	else:
		previewTitle.text = ""
		previewDescription.text = ""
		previewImage.texture = null

func setInventorySectionSelector():
	inventorySectionSelectorNode.global_position = sectionNodes[currentSection].global_position
	inventorySectionSelectorNode.global_position.x += (sectionNodes[currentSection].get_parent().size.x * sectionNodes[currentSection].get_parent().scale.x) / 2
	inventorySectionSelectorNode.global_position.y += (sectionNodes[currentSection].texture_normal.get_size().y * sectionNodes[currentSection].scale.y) / 9
