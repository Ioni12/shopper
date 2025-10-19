extends Node
class_name PlayerInventory

var items: Array[Item] = []
var gold: int = 0

signal inventory_changed()

func add_item(item: Item, quantity: int = 1) -> void:
	for existing_item in items:
		if existing_item.can_stack_with(item):
			var space_availabe = existing_item.max_stack - existing_item.quantity
			var amount_to_add = min(quantity, space_availabe)
			existing_item.quantity += amount_to_add
			quantity -= amount_to_add
			
			if quantity <= 0:
				inventory_changed.emit()
				return
	
	if quantity > 0:
		var new_item = item.clone()
		new_item.quantity = min(quantity, item.max_stack)
		items.append(new_item)
	
	inventory_changed.emit()

func remove_item(item_name: String, quantity: int = 1) -> bool:
	for i in range(items.size() - 1, -1, -1):
		var item = items[i]
		if item.name == item_name:
			if item.quantity >= quantity:
				item.quantity -= quantity
				
				if item.quantity <= 0:
					items.remove_at(i)
				
				inventory_changed.emit()
				return true
	return false

func add_gold(amount: int) -> void:
	gold += amount
	print("Gained %d gold (total: %d)" % [amount, gold])
	inventory_changed.emit()

func spend_gold(amount: int) -> bool:
	if gold >= amount:
		gold -= amount
		print("Spent %d gold (remaining: %d)" % [amount, gold])
		inventory_changed.emit()
		return true
	else:
		print("Not enough gold! Need %d, have %d" % [amount, gold])
		return false

func add_starter_items() -> void:
	var ring = Item.create_item("ring", 23)
	ring.quantity = 20
	
	add_item(ring)
