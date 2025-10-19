extends Node2D
class_name Player

var inventory: PlayerInventory;

func _ready():
	_setup_component("PlayerInventory", PlayerInventory)
	
	setup_inventory()

func _setup_component(node_name: String, component_class):
	if not has_node(node_name):
		var component_node = component_class.new()
		component_node.name = node_name
		add_child(component_node)
		
		match node_name:
			"PlayerInventory":
				inventory = component_node

func setup_inventory():
	if inventory:
		inventory.add_starter_items()
