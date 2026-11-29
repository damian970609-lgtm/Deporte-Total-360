@tool
extends EditorPlugin

var export_plugin: AndroidMemoryExportPlugin

func _enter_tree() -> void:
	export_plugin = AndroidMemoryExportPlugin.new()
	add_export_plugin(export_plugin)

func _exit_tree() -> void:
	if export_plugin != null:
		remove_export_plugin(export_plugin)
		export_plugin = null

class AndroidMemoryExportPlugin extends EditorExportPlugin:
	var _plugin_name := "DeviceMemoryPlugin"

	func _supports_platform(platform: EditorExportPlatform) -> bool:
		return platform is EditorExportPlatformAndroid

	func _get_android_libraries(_platform: EditorExportPlatform, debug: bool) -> PackedStringArray:
		var build_type := "debug" if debug else "release"
		return PackedStringArray([
			"DeviceMemoryPlugin/bin/%s/DeviceMemoryPlugin-%s.aar" % [build_type, build_type]
		])

	func _get_name() -> String:
		return _plugin_name
