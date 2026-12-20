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
	"textureFrames": 2,
	"desctiption": "Lorem ipsum dolor sit amet proident utilitatis magnus agris maximas. Architecto propter ut, aut id. Enim quibusdam officii voluptatem eaque. Pariatur officii eos quod Duis. Iusto unde ullamco, et laboris. Aspexerat fugiat ut ipsa amet. Colebatur propter officia qui tempore. Magna sibi sequi, minima est. Repellat minim vero mollit odit. Qui aut ab adipisci. "
}

var fireling := {
	"name": "Fireling",
	"itemType": ItemType.PLANT,
	"texture": "res://assets/seeds/fireling.png",
	"textureFrames": 6,
	"desctiption": "Lorem ipsum dolor sit amet proident utilitatis magnus agris maximas. Architecto propter ut, aut id. Enim quibusdam officii voluptatem eaque. Pariatur officii eos quod Duis. Iusto unde ullamco, et laboris. Aspexerat fugiat ut ipsa amet. Colebatur propter officia qui tempore. Magna sibi sequi, minima est. Repellat minim vero mollit odit. Qui aut ab adipisci. "
}

var peekradish := {
	"name": "Peekradish",
	"itemType": ItemType.PLANT,
	"texture": "res://assets/seeds/peekradish.png",
	"textureFrames": 6,
	"desctiption": "Lorem ipsum dolor sit amet proident utilitatis magnus agris maximas. Architecto propter ut, aut id. Enim quibusdam officii voluptatem eaque. Pariatur officii eos quod Duis. Iusto unde ullamco, et laboris. Aspexerat fugiat ut ipsa amet. Colebatur propter officia qui tempore. Magna sibi sequi, minima est. Repellat minim vero mollit odit. Qui aut ab adipisci. "
}
