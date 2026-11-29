extends Node

signal profile_changed(profile: Dictionary)

enum QualityMode { AUTO, LOW, BALANCED, HIGH, ULTRA }

const PROFILES := {
	QualityMode.LOW: {
		"name": "Bajo",
		"fps": 30,
		"render_scale": 0.65,
		"max_crowd": 40,
		"texture_variant": "low",
		"texture_max_edge": 512,
		"lod_bias": 1.5,
		"max_particles": 40,
		"dynamic_shadows": false,
		"target_frame_ms": 33.3
	},
	QualityMode.BALANCED: {
		"name": "Equilibrado",
		"fps": 45,
		"render_scale": 0.80,
		"max_crowd": 140,
		"texture_variant": "balanced",
		"texture_max_edge": 1024,
		"lod_bias": 1.0,
		"max_particles": 100,
		"dynamic_shadows": false,
		"target_frame_ms": 22.2
	},
	QualityMode.HIGH: {
		"name": "Alto",
		"fps": 60,
		"render_scale": 0.90,
		"max_crowd": 350,
		"texture_variant": "high",
		"texture_max_edge": 2048,
		"lod_bias": 0.6,
		"max_particles": 240,
		"dynamic_shadows": true,
		"target_frame_ms": 16.7
	},
	QualityMode.ULTRA: {
		"name": "Ultra",
		"fps": 60,
		"render_scale": 1.0,
		"max_crowd": 700,
		"texture_variant": "ultra",
		"texture_max_edge": 4096,
		"lod_bias": 0.3,
		"max_particles": 500,
		"dynamic_shadows": true,
		"target_frame_ms": 16.7
	}
}

const SETTINGS_PATH := "user://graphics_settings.cfg"
const LOW_MEMORY_AVAILABLE_MB := 850
const CRITICAL_MEMORY_AVAILABLE_MB := 550
const MONITOR_INTERVAL_SECONDS := 5.0

var selected_mode: int = QualityMode.AUTO
var detected_tier: int = QualityMode.LOW
var current_profile: Dictionary = {}
var device_info: Dictionary = {}
var _monitor_elapsed := 0.0
var _slow_samples := 0
var _stable_samples := 0

func _ready() -> void:
	_load_settings()
	device_info = _read_device_memory()
	detected_tier = _detect_tier(device_info)
	_apply_selected_profile()
	print("Béisbol Cuba 360 — memoria del dispositivo: ", device_info)
	print("Béisbol Cuba 360 — perfil gráfico: ", current_profile.get("name", "Bajo"))

func _process(delta: float) -> void:
	_monitor_elapsed += delta
	if _monitor_elapsed < MONITOR_INTERVAL_SECONDS:
		return
	_monitor_elapsed = 0.0
	_adapt_to_runtime_performance()
	_check_memory_pressure()

func set_quality_mode(mode: int) -> void:
	if mode < QualityMode.AUTO or mode > QualityMode.ULTRA:
		push_warning("Modo gráfico desconocido.")
		return
	selected_mode = mode
	_save_settings()
	_apply_selected_profile()

func set_automatic_quality() -> void:
	selected_mode = QualityMode.AUTO
	device_info = _read_device_memory()
	detected_tier = _detect_tier(device_info)
	_save_settings()
	_apply_selected_profile()

func get_device_report() -> Dictionary:
	var report := device_info.duplicate(true)
	report["selected_mode"] = selected_mode
	report["detected_tier"] = detected_tier
	report["active_profile"] = current_profile.duplicate(true)
	return report

func _read_device_memory() -> Dictionary:
	var info := {
		"total_ram_mb": 0,
		"available_ram_mb": 0,
		"app_memory_class_mb": 0,
		"low_ram_device": false,
		"system_low_memory": false,
		"source": "fallback_estimate"
	}
	if OS.has_feature("android") and Engine.has_singleton("DeviceMemoryPlugin"):
		var plugin: Object = Engine.get_singleton("DeviceMemoryPlugin")
		info["total_ram_mb"] = int(plugin.getTotalRamMb())
		info["available_ram_mb"] = int(plugin.getAvailableRamMb())
		info["app_memory_class_mb"] = int(plugin.getMemoryClassMb())
		info["low_ram_device"] = bool(plugin.isLowRamDevice())
		info["system_low_memory"] = bool(plugin.isSystemLowMemory())
		info["source"] = "Android ActivityManager"
	return info

func _detect_tier(info: Dictionary) -> int:
	var total_ram := int(info.get("total_ram_mb", 0))
	var available_ram := int(info.get("available_ram_mb", 0))
	var app_class := int(info.get("app_memory_class_mb", 0))
	var low_ram_device := bool(info.get("low_ram_device", false))
	var system_low_memory := bool(info.get("system_low_memory", false))
	var tier := QualityMode.LOW

	if total_ram >= 8192:
		tier = QualityMode.ULTRA
	elif total_ram >= 6144:
		tier = QualityMode.HIGH
	elif total_ram >= 4096:
		tier = QualityMode.BALANCED
	elif total_ram >= 3072:
		tier = QualityMode.LOW
	else:
		tier = QualityMode.LOW

	# Fallback only estimates performance; it never pretends to know physical RAM.
	if total_ram <= 0:
		var cores := OS.get_processor_count()
		var screen_area := DisplayServer.screen_get_size().x * DisplayServer.screen_get_size().y
		tier = QualityMode.BALANCED if cores >= 8 and screen_area >= 2073600 else QualityMode.LOW

	if app_class > 0 and app_class < 256:
		tier = mini(tier, QualityMode.LOW)
	elif app_class > 0 and app_class < 384:
		tier = mini(tier, QualityMode.BALANCED)

	if low_ram_device:
		tier = mini(tier, QualityMode.LOW)
	if system_low_memory:
		tier = QualityMode.LOW
	if available_ram > 0 and available_ram < LOW_MEMORY_AVAILABLE_MB:
		tier = maxi(QualityMode.LOW, tier - 1)
	return tier

func _apply_selected_profile() -> void:
	var tier := detected_tier if selected_mode == QualityMode.AUTO else selected_mode
	current_profile = PROFILES[tier].duplicate(true)
	_apply_profile_values()

func _apply_profile_values() -> void:
	if current_profile.is_empty():
		return
	Engine.max_fps = int(current_profile["fps"])
	var viewport := get_viewport()
	if viewport != null:
		viewport.scaling_3d_scale = float(current_profile["render_scale"])
	_apply_shadow_policy(bool(current_profile["dynamic_shadows"]))
	_apply_crowd_limit(int(current_profile["max_crowd"]))
	profile_changed.emit(current_profile.duplicate(true))

func _apply_shadow_policy(enabled: bool) -> void:
	for node in get_tree().get_nodes_in_group("dynamic_shadow_light"):
		if node is DirectionalLight3D or node is OmniLight3D or node is SpotLight3D:
			node.shadow_enabled = enabled

func _apply_crowd_limit(max_visible: int) -> void:
	var crowd := get_tree().get_nodes_in_group("crowd_visual")
	for index in range(crowd.size()):
		var node: Node = crowd[index]
		if node is Node3D or node is CanvasItem:
			node.visible = index < max_visible

func _adapt_to_runtime_performance() -> void:
	if current_profile.is_empty():
		return
	var fps := Engine.get_frames_per_second()
	var target_fps := float(current_profile["fps"])
	if fps < target_fps * 0.78:
		_slow_samples += 1
		_stable_samples = 0
	elif fps >= target_fps * 0.95:
		_stable_samples += 1
		_slow_samples = maxi(0, _slow_samples - 1)
	else:
		_slow_samples = maxi(0, _slow_samples - 1)
		_stable_samples = 0

	if _slow_samples >= 2:
		_lower_render_scale()
		_slow_samples = 0
	elif _stable_samples >= 8:
		_raise_render_scale()
		_stable_samples = 0

func _lower_render_scale() -> void:
	var scale := float(current_profile.get("render_scale", 1.0))
	var new_scale := maxf(0.55, scale - 0.05)
	if new_scale < scale:
		current_profile["render_scale"] = new_scale
		get_viewport().scaling_3d_scale = new_scale
		print("Ajuste automático: escala 3D reducida a ", new_scale)

func _raise_render_scale() -> void:
	var tier := detected_tier if selected_mode == QualityMode.AUTO else selected_mode
	var ceiling := float(PROFILES[tier]["render_scale"])
	var scale := float(current_profile.get("render_scale", ceiling))
	var new_scale := minf(ceiling, scale + 0.025)
	if new_scale > scale:
		current_profile["render_scale"] = new_scale
		get_viewport().scaling_3d_scale = new_scale
		print("Ajuste automático: escala 3D restaurada a ", new_scale)

func _check_memory_pressure() -> void:
	if not OS.has_feature("android") or not Engine.has_singleton("DeviceMemoryPlugin"):
		return
	device_info = _read_device_memory()
	var available := int(device_info.get("available_ram_mb", 0))
	var low_memory := bool(device_info.get("system_low_memory", false))
	if low_memory or (available > 0 and available < CRITICAL_MEMORY_AVAILABLE_MB):
		if selected_mode == QualityMode.AUTO:
			detected_tier = QualityMode.LOW
			_apply_selected_profile()
		_lower_render_scale()

func _load_settings() -> void:
	var config := ConfigFile.new()
	if config.load(SETTINGS_PATH) != OK:
		selected_mode = QualityMode.AUTO
		return
	selected_mode = int(config.get_value("graphics", "quality_mode", QualityMode.AUTO))
	if selected_mode < QualityMode.AUTO or selected_mode > QualityMode.ULTRA:
		selected_mode = QualityMode.AUTO

func _save_settings() -> void:
	var config := ConfigFile.new()
	config.set_value("graphics", "quality_mode", selected_mode)
	var error := config.save(SETTINGS_PATH)
	if error != OK:
		push_warning("No se pudo guardar el perfil gráfico: " + str(error))
