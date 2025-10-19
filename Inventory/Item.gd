extends Resource
class_name Item

var name: String = ""
var quantity: int = 1
var value: float = 1
var max_stack: int = 99

func _init(item_name: String = ""):
	name = item_name

func get_total_value() -> float:
	return value * quantity

static func create_item(item_name: String, gold_value: int = 1) -> Item:
	var item = Item.new(item_name)
	item.value = gold_value
	return item

func can_stack_with(other_item: Item) -> bool:
	return name == other_item.name

func clone() -> Item:
	var new_item = Item.new(name)
	new_item.value = value
	new_item.max_stack = max_stack
	return new_item
