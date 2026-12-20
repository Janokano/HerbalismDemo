class_name Slot
extends Control

var amount: int
var max_stack: int = 64
var index: int
@export var slotTexture: Texture2D
@export var texture: Texture2D
@export var item_rect: TextureRect

func _ready() -> void:
	set_texture(texture)


func set_texture(new_texture):
	if item_rect.texture == new_texture and new_texture != null:
		print("WARNING: set item texture to the same texture")
	texture = new_texture
	item_rect.texture = texture

func update_data(new_texture, new_amount, new_stack):
	set_texture(new_texture)
	amount = new_amount
	max_stack = new_stack


func _get_drag_data(_at_position: Vector2) -> Variant:
	if texture != null:
		var preview := TextureRect.new()
		preview.texture = texture
		preview.scale = Vector2(0.5,0.5)
		set_drag_preview(preview)
		return self
	else:
		return

func _can_drop_data(_at_position: Vector2, data: Variant) -> bool:
	var can_drop: bool = false
	if data is Slot:
		if (data.texture == texture) or (texture == null):
			can_drop = true
	return can_drop

func _drop_data(_at_position: Vector2, data: Variant) -> void:
	global.inventory.swap_inv_items(index, data.index)
