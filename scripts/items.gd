extends Node

enum ItemType {
	MATERIAL,
	POTION,
	SPELL,
	PLANT,
	TOOL,
	MISC
}

var wateringCan := {
	"name": "Watering Can",
	"itemType": ItemType.TOOL,
	"texture": "res://assets/tools/watering_can.png",
	"textureFrames": 2
}

var fireling := {
	"name": "Fireling",
	"itemType": ItemType.PLANT,
	"texture": "res://assets/seeds/fireling.png",
	"textureFrames": 6
}

var peekradish := {
	"name": "Peekradish",
	"itemType": ItemType.PLANT,
	"texture": "res://assets/seeds/peekradish.png",
	"textureFrames": 6
}
