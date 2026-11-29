extends Node

# cd ~/Library/Application\ Support/Godot/app_userdata/Witch\ Arcana
# ls -la

var preferencesSavePath = "user://preferences.json"
var hotbarSavePath = "user://hotbar.json"

var preferences := {
	"showGridCursor": 0,
	"hudScale": 0.3
}

var hotbar = {
	"item0": Items.fireling,
	"item1": Items.wateringCan,
	"item2": Items.peekradish,
	"item3": null,
	"item4": null,
	"item5": null,
	"item6": null,
	"item7": null,
	"item8": null,
	"item9": null
}

func _ready() -> void:
	#loadData()
	#resetData()
	saveData()

func saveData():
	savePreferences()
	saveHotbar()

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

func loadData():
	loadPreferences()
	loadHotbar()

func loadPreferences():
	if FileAccess.file_exists(preferencesSavePath):
		var file = FileAccess.open(preferencesSavePath, FileAccess.READ)
		var content = file.get_as_text()
		file.close()

		var loadedPreferences = JSON.parse_string(content)
		
		if typeof(loadedPreferences) == TYPE_DICTIONARY:
			preferences = loadedPreferences.get("preferences", {
					"showGridCursor": 0,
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
					"item0": null,
					"item1": null,
					"item2": null,
					"item3": null,
					"item4": null,
					"item5": null,
					"item6": null,
					"item7": null,
					"item8": null,
					"item9": null
				}
			)

func resetData():
	preferences["showGridCursor"] = true
	preferences["hudScale"] = 0.3
	
	hotbar["item0"] = null
	hotbar["item1"] = null
	hotbar["item2"] = null
	hotbar["item3"] = null
	hotbar["item4"] = null
	hotbar["item5"] = null
	hotbar["item6"] = null
	hotbar["item7"] = null
	hotbar["item8"] = null
	hotbar["item9"] = null
