extends Node2D

# Click logic
var click := false
var drag := false

# Hotbar logic
var selectedHotbarKeyId := 0
var currentHotbarItem: Dictionary = {}

# Inventory logic
var currentInventoryItem: Dictionary = {}

# Inventory logic
var inventoryOpen := false

# Nodes (onready)
@onready var mapNode := $Map
@onready var witchNode := $Witch
@onready var cameraNode := $Witch/Camera
@onready var clickTimerNode := $ClickTimer
@onready var hotbarNode = $HUD/HBox/Hotbar
@onready var inventoryNode := $Inventory
@onready var dragItemNode := $DragItem

# Preload scenes
var dragItemScene := load("res://scenes/inventory/drag_item.tscn")

func _ready() -> void:
	hotbarNode.setSelectedKey(selectedHotbarKeyId)
	hotbarNode.connect("hotbarKeyPressed", handleHotbarKeyPressed)
	inventoryNode.connect("inventorySlotPressed", handleInventorySlotPressed)
	inventoryNode.connect("startItemDrag", handleStartItemDrag)
	inventoryNode.connect("endItemDrag", handleEndItemDrag)
	
	inventoryOpen = false
	inventoryNode.visible = inventoryOpen

func _process(_delta: float) -> void:
	getKeyboardInputs()
 
func _unhandled_input(event: InputEvent) -> void:
	if event is InputEventMouseMotion:
		if not (drag or inventoryOpen):
			if Globals.preferences["showGridCursor"]:
				moveCursor()
	
	if event is InputEventMouseButton:
		if event.pressed:
			clickTimerNode.start()
			click = true
			drag = true
		elif not event.pressed:
			drag = false
			
			if click:
				handleClick()
			else:
				pass

func getKeyboardInputs():
	if Input.is_action_just_pressed("OpenInventory"):
		inventoryOpen = true
		cameraNode.canMove = not inventoryOpen
		inventoryNode.visible = inventoryOpen
		witchNode.canMove = false
	
	if Input.is_action_just_pressed("Escape"):
		inventoryOpen = false
		cameraNode.canMove = not inventoryOpen
		inventoryNode.visible = inventoryOpen
		witchNode.canMove = true

func moveCursor():
	var mousePos = mapNode.tileNode.to_local(mapNode.tileNode.get_global_mouse_position())
	
	var tileSize = Vector2(mapNode.tileNode.tile_set.tile_size)
	var tileCoords = Vector2i(
		floori((mousePos.x + tileSize.x / 2) / tileSize.x),
		floori((mousePos.y + tileSize.y / 2) / tileSize.y),
	)
	
	mapNode.cursorNode.clear()
	mapNode.cursorNode.set_cell(tileCoords, 1, Vector2i(0, 0))

func handleClick():
	if currentHotbarItem.is_empty():
		return
	
	var clickPos = mapNode.tileNode.to_local(mapNode.tileNode.get_global_mouse_position())
	
	var tileSize = Vector2(mapNode.tileNode.tile_set.tile_size)
	var tileCoords = Vector2i(
		floori((clickPos.x - tileSize.x / 2) / tileSize.x),
		floori((clickPos.y - tileSize.y / 2) / tileSize.y),
	)
	
	var tileContent = getTilesFromTileCoords(tileCoords)
	
	if currentHotbarItem == Items.wateringCan and tileContent == [mapNode.CornerType.FIELD, mapNode.CornerType.FIELD, mapNode.CornerType.FIELD, mapNode.CornerType.FIELD]:
		waterField()

func getTilesFromTileCoords(tileCoords: Vector2i) -> Array:
	var surroundingAtlasCoords := [
		mapNode.tileNode.get_cell_atlas_coords(tileCoords),
		mapNode.tileNode.get_cell_atlas_coords(tileCoords + Vector2i(1, 0)),
		mapNode.tileNode.get_cell_atlas_coords(tileCoords + Vector2i(0, 1)),
		mapNode.tileNode.get_cell_atlas_coords(tileCoords + Vector2i(1, 1))
	]
	
	
	var surroundingSourceIds := [
		mapNode.tileNode.get_cell_source_id(tileCoords) - 1,
		mapNode.tileNode.get_cell_source_id(tileCoords + Vector2i(1, 0)) - 1,
		mapNode.tileNode.get_cell_source_id(tileCoords + Vector2i(0, 1)) - 1,
		mapNode.tileNode.get_cell_source_id(tileCoords + Vector2i(1, 1)) - 1
	]
	
	var currentTile := []
	
	for i in range(4):
		var tiledata = mapNode.tiledata[surroundingSourceIds[i]]
		var atlasCoords = surroundingAtlasCoords[i]
		var tile = tiledata[atlasCoords[1]][atlasCoords[0]]
		currentTile.append(tile[floori((5.0 - i) / 2) - 1][(5 - i) % 2])
	
	return currentTile

func handleHotbarKeyPressed(id: int):
	selectedHotbarKeyId = id
	currentHotbarItem = Globals.hotbar["item" + str(selectedHotbarKeyId)]
	print("Selected Hotbar Slot with Item ", currentHotbarItem)

func handleInventorySlotPressed(currentItem: Dictionary):
	currentInventoryItem = currentItem
	print("Selected Inventory Slot with Item ", currentInventoryItem)

func handleStartItemDrag(item: Dictionary):
	var newDragItem = dragItemScene.instantiate()
	newDragItem.setItem(item)
	dragItemNode.add_child(newDragItem)

func handleEndItemDrag():
	for item in dragItemNode.get_children():
		item.queue_free()

func _on_click_timer_timeout() -> void:
	click = false

func waterField():
	print("Water field")
