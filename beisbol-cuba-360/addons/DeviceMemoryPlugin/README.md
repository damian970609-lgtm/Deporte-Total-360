# DeviceMemoryPlugin

Godot Android plugin v2. It exposes public Android ActivityManager memory data to GDScript:

- total system RAM in MB;
- currently available system RAM in MB;
- Android application memory class in MB;
- Android low-RAM device classification;
- Android global low-memory state.

## Build

The CI workflow builds the Android library with Gradle and copies the release AAR to:

`bin/release/DeviceMemoryPlugin-release.aar`

Debug export expects:

`bin/debug/DeviceMemoryPlugin-debug.aar`

The AAR files are generated build outputs and are not committed to source control.

## GDScript

```gdscript
if Engine.has_singleton("DeviceMemoryPlugin"):
    var memory_api = Engine.get_singleton("DeviceMemoryPlugin")
    print("Total RAM MB: ", memory_api.getTotalRamMb())
    print("Available RAM MB: ", memory_api.getAvailableRamMb())
```
