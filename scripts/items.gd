extends Node

enum ItemType {
	PLANT,
	TOOL
}

var fireling := {
	"name": "Fireling",
	"itemType": ItemType.PLANT,
	"texture": "res://assets/seeds/fireling.png",
	"textureFrames": 6
}

var wateringCan := {
	"name": "Watering Can",
	"itemType": ItemType.TOOL,
	"texture": "res://assets/tools/watering_can.png",
	"textureFrames": 2
}
