extends Node2D

var player: Player
var inventory_gui: InventoryGUI

func _ready() -> void:
	setup_game()
	

func setup_game():
	player = Player.new()
	add_child(player)
	
	await get_tree().process_frame
	
	var ui_layer = CanvasLayer.new()
	add_child(ui_layer)
	
	var gui_scene = preload("res://Inventory/Inventory.tscn")
	inventory_gui = gui_scene.instantiate()
	ui_layer.add_child(inventory_gui)
	
	# Wait for the GUI to calculate its size
	await get_tree().process_frame
	
	var viewport_size = get_viewport_rect().size
	var gui_size = inventory_gui.size
	
	# Center-right positioning
	inventory_gui.position = Vector2(
		viewport_size.x - gui_size.x - 20,  # Right side minus width minus padding
		(viewport_size.y - gui_size.y) / 2   # Vertically centered
	)
	
	inventory_gui.setup(player.inventory, player)
	
	print("Game setup complete!")
