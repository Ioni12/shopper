extends Control
class_name InventoryGUI

@onready var items_tab: Control = $ItemsTab
@onready var item_grid: GridContainer = $ItemsTab/ItemsGrid

var player: Player
var player_inventory: PlayerInventory

const GRID_SIZE = 6
const SLOT_SIZE = Vector2(64, 64)
var item_slots: Array[Button] = []

func _ready():
	setup_item_grid()
	visible = false

func setup_item_grid():
	item_grid.columns = GRID_SIZE
	
	for i in range(GRID_SIZE * GRID_SIZE):
		var slot_button = create_item_slot()
		item_grid.add_child(slot_button)
		item_slots.append(slot_button)

func create_item_slot() -> Button:
	var slot = Button.new()
	slot.custom_minimum_size = SLOT_SIZE
	slot.flat = false
	
	var style_normal = StyleBoxFlat.new()
	style_normal.bg_color = Color(0.2, 0.2, 0.2, 0.8)
	style_normal.border_width_left = 2
	style_normal.border_width_right = 2
	style_normal.border_width_top = 2
	style_normal.border_width_bottom = 2
	style_normal.border_color = Color(0.4, 0.4, 0.4)
	
	var style_hover = StyleBoxFlat.new()
	style_hover.bg_color = Color(0.3, 0.3, 0.3, 0.9)
	style_hover.border_width_left = 2
	style_hover.border_width_right = 2
	style_hover.border_width_top = 2
	style_hover.border_width_bottom = 2
	style_hover.border_color = Color(0.6, 0.6, 0.6)
	
	slot.add_theme_stylebox_override("normal", style_normal)
	slot.add_theme_stylebox_override("hover", style_hover)
	slot.add_theme_stylebox_override("pressed", style_hover)
	
	return slot

func setup(inventory: PlayerInventory, player_ref: Player):
	player_inventory = inventory
	player = player_ref
	
	player_inventory.inventory_changed.connect(refresh_display)
	
	refresh_display()

func refresh_display():
	if not player_inventory:
		return
	
	update_item_grid()

func update_item_grid():
	for slot in item_slots:
			clear_slot(slot)
	
	var slot_index = 0
	for i in range(player_inventory.items.size()):
		var item = player_inventory.items[i]
		
		if item.quantity > 0 and slot_index < item_slots.size():
			setup_slot_with_item(item_slots[slot_index], item)
			slot_index += 1
		else:
			print("  -> Skipped (quantity: ", item.quantity, " | slot_index: ", slot_index, ")")

func setup_slot_with_item(slot: Button, item: Item):
	var display_name = item.name
	
	if len(display_name) > 8:
		display_name = display_name.substr(0, 6) + ".."
	
	if item.quantity > 1:
		slot.text = "%s\nx%d" % [display_name, item.quantity]
	else:
		slot.text = "%s\nx1" % display_name

func clear_slot(slot: Button):
	slot.text = ""
	slot.icon = null
	slot.modulate = Color.WHITE
	
	var style_normal = StyleBoxFlat.new()
	style_normal.bg_color = Color(0.2, 0.2, 0.2, 0.8)
	style_normal.border_width_left = 2
	style_normal.border_width_right = 2
	style_normal.border_width_top = 2
	style_normal.border_width_bottom = 2
	style_normal.border_color = Color(0.4, 0.4, 0.4)
	slot.add_theme_stylebox_override("normal", style_normal)

func _input(event):
	if event.is_action_pressed("toggle_inventory"):
		toggle_inventory()

func toggle_inventory():
	visible = !visible
