extends SceneTree

const PerformanceScript = preload("res://scripts/device_performance.gd")
var failures := 0

func _initialize() -> void:
	var performance = PerformanceScript.new()
	_expect(performance._detect_tier({"total_ram_mb": 3072, "available_ram_mb": 1800, "app_memory_class_mb": 256, "low_ram_device": false, "system_low_memory": false}) == 1, "3 GB device selects low quality")
	_expect(performance._detect_tier({"total_ram_mb": 4096, "available_ram_mb": 1900, "app_memory_class_mb": 384, "low_ram_device": false, "system_low_memory": false}) == 2, "4 GB device selects balanced quality")
	_expect(performance._detect_tier({"total_ram_mb": 6144, "available_ram_mb": 2500, "app_memory_class_mb": 512, "low_ram_device": false, "system_low_memory": false}) == 3, "6 GB device selects high quality")
	_expect(performance._detect_tier({"total_ram_mb": 8192, "available_ram_mb": 3500, "app_memory_class_mb": 512, "low_ram_device": false, "system_low_memory": false}) == 4, "8 GB device selects ultra quality")
	_expect(performance._detect_tier({"total_ram_mb": 8192, "available_ram_mb": 3500, "app_memory_class_mb": 512, "low_ram_device": true, "system_low_memory": false}) == 1, "Android low-RAM classification overrides total RAM")
	_expect(performance._detect_tier({"total_ram_mb": 8192, "available_ram_mb": 3500, "app_memory_class_mb": 512, "low_ram_device": false, "system_low_memory": true}) == 1, "system low-memory warning selects low quality")
	_expect(performance._detect_tier({"total_ram_mb": 4096, "available_ram_mb": 500, "app_memory_class_mb": 384, "low_ram_device": false, "system_low_memory": false}) == 1, "low available RAM lowers quality")
	_expect(performance._detect_tier({"total_ram_mb": 4096, "available_ram_mb": 1900, "app_memory_class_mb": 192, "low_ram_device": false, "system_low_memory": false}) == 1, "small application memory class lowers quality")
	if failures == 0:
		print("DEVICE PERFORMANCE TESTS: PASS")
	else:
		push_error("DEVICE PERFORMANCE TESTS: %d failure(s)" % failures)
	quit(0 if failures == 0 else 1)

func _expect(condition: bool, message: String) -> void:
	if not condition:
		failures += 1
		push_error("FAIL: " + message)
