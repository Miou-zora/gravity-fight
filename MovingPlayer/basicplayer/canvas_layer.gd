extends Control

var inventory_items = []

func add_item(item_texture):
	var slot = $InventoryContainer.get_child(inventory_items.size())
	slot.texture = item_texture
	inventory_items.append(item_texture)

func remove_item(index):
	if index < inventory_items.size():
		var slot = $InventoryContainer.get_child(index)
		slot.texture = null
		inventory_items.remove_at(index)
