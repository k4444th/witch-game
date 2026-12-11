extends Node

# cd ~/Library/Application\ Support/Godot/app_userdata/Witch\ Arcana
# ls -la

var preferencesSavePath = "user://preferences.json"
var hotbarSavePath = "user://hotbar.json"
var inventorySavePath = "user://inventory.json"

var preferences := {
	"showGridCursor": true,
	"hudScale": 0.3
}

var hotbar = {
	"item0": {},
	"item1": {},
	"item2": {},
	"item3": {},
	"item4": {},
	"item5": {},
	"item6": {},
	"item7": {},
	"item8": {},
	"item9": {}
}

var inventory = {
	"inventory": [
		Items.fireling,
		Items.peekradish,
		Items.wateringCan
	]
}

func _ready() -> void:
	#loadData()
	#resetData()
	saveData()

func saveData():
	savePreferences()
	saveHotbar()
	saveInventory()

func savePreferences():
	var newPreferences = {
		"preferences": preferences
	}
	
	var preferencesFile = FileAccess.open(preferencesSavePath, FileAccess.WRITE)
	preferencesFile.store_string(JSON.stringify(newPreferences))
	preferencesFile.close()
	
func saveHotbar():
	var newHotbar = {
		"hotbar": hotbar
	}
	
	var hotbarFile = FileAccess.open(hotbarSavePath, FileAccess.WRITE)
	hotbarFile.store_string(JSON.stringify(newHotbar))
	hotbarFile.close()

func saveInventory():
	var newInventory = {
		"inventory": inventory
	}
	
	var inventoryFile = FileAccess.open(inventorySavePath, FileAccess.WRITE)
	inventoryFile.store_string(JSON.stringify(newInventory))
	inventoryFile.close()

func loadData():
	loadPreferences()
	loadHotbar()
	loadInventory()

func loadPreferences():
	if FileAccess.file_exists(preferencesSavePath):
		var file = FileAccess.open(preferencesSavePath, FileAccess.READ)
		var content = file.get_as_text()
		file.close()

		var loadedPreferences = JSON.parse_string(content)
		
		if typeof(loadedPreferences) == TYPE_DICTIONARY:
			preferences = loadedPreferences.get("preferences", {
					"showGridCursor": true,
					"hudScale": 0.3
				}
			)
	
func loadHotbar():
	if FileAccess.file_exists(hotbarSavePath):
		var file = FileAccess.open(hotbarSavePath, FileAccess.READ)
		var content = file.get_as_text()
		file.close()

		var loadedHotbar = JSON.parse_string(content)
		
		if typeof(loadedHotbar) == TYPE_DICTIONARY:
			hotbar = loadedHotbar.get("hotbar", {
					"item0": {},
					"item1": {},
					"item2": {},
					"item3": {},
					"item4": {},
					"item5": {},
					"item6": {},
					"item7": {},
					"item8": {},
					"item9": {}
				}
			)

func loadInventory():
	if FileAccess.file_exists(inventorySavePath):
		var file = FileAccess.open(inventorySavePath, FileAccess.READ)
		var content = file.get_as_text()
		file.close()

		var loadedInventory = JSON.parse_string(content)
		
		if typeof(loadedInventory) == TYPE_DICTIONARY:
			inventory = loadedInventory.get("inventory", {
					"inventory": []
				}
			)

func resetData():
	preferences["showGridCursor"] = true
	preferences["hudScale"] = 0.3
	
	hotbar["item0"] = {}
	hotbar["item1"] = {}
	hotbar["item2"] = {}
	hotbar["item3"] = {}
	hotbar["item4"] = {}
	hotbar["item5"] = {}
	hotbar["item6"] = {}
	hotbar["item7"] = {}
	hotbar["item8"] = {}
	hotbar["item9"] = {}
	
	inventory["inventory"] = []
