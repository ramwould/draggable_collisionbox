tool
extends ScrollContainer

onready var scroll_obj = $"%Scroll"

var plugin:EditorPlugin
func set_plugin(script):
	plugin = script
			
func get_settings(init=false)->Dictionary:
	var dic = {}
	if not init:
		save_settings()
		
	else:
		for node in scroll_obj.get_children():
			if node is CheckBox:
				var nodeName :String= node.name
				nodeName = nodeName.trim_prefix("show")
				nodeName = nodeName.to_lower()
#				node.pressed = plugin.saved_settings.get_project_metadata("draggable_hitboxes", nodeName, true)
				node.set("pressed", plugin.saved_settings.get_project_metadata("draggable_hitboxes", nodeName, true))

			if node is SpinBox:
				var nodeName :String= node.name
				nodeName = nodeName.trim_prefix("edit")
				nodeName = nodeName.to_lower()
#				node.value = plugin.saved_settings.get_project_metadata("draggable_hitboxes", nodeName, 0.5)
				node.set("value", plugin.saved_settings.get_project_metadata("draggable_hitboxes", nodeName, 0.5))
		property_list_changed_notify()
	
	for node in scroll_obj.get_children():
		if node is CheckBox:
			var nodeName :String= node.name
			nodeName = nodeName.trim_prefix("show")
			nodeName = nodeName.to_lower()
			dic[nodeName] = plugin.saved_settings.get_project_metadata("draggable_hitboxes", nodeName, true)
			
		if node is SpinBox:
			var nodeName :String= node.name
			nodeName = nodeName.trim_prefix("edit")
			nodeName = nodeName.to_lower()
			dic[nodeName] = plugin.saved_settings.get_project_metadata("draggable_hitboxes", nodeName, 0.5)
	return dic
	
	
func save_settings():
	for node in scroll_obj.get_children():
		if node is CheckBox:
			var nodeName :String= node.name
			nodeName = nodeName.trim_prefix("show")
			nodeName = nodeName.to_lower()
			plugin.saved_settings.set_project_metadata("draggable_hitboxes", nodeName, node.pressed)
			
		if node is SpinBox:
			var nodeName :String= node.name
			nodeName = nodeName.trim_prefix("edit")
			nodeName = nodeName.to_lower()
			plugin.saved_settings.set_project_metadata("draggable_hitboxes", nodeName, node.value)

