extends Control

var item: ItemData
var amount: int
@export var itemTextureRect: TextureRect

func _ready() -> void:
	if item:
		itemTextureRect.texture = item.item_texture 
