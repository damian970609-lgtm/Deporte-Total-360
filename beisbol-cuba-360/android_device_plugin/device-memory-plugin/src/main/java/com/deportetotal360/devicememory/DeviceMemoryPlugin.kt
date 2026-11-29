package com.deportetotal360.devicememory

import android.app.ActivityManager
import android.content.Context
import android.os.Build
import org.godotengine.godot.Godot
import org.godotengine.godot.plugin.GodotPlugin
import org.godotengine.godot.plugin.UsedByGodot

/**
 * Exposes Android's public ActivityManager memory information to GDScript.
 * It reads device memory metadata only; it does not request storage or
 * personal-data permissions.
 */
class DeviceMemoryPlugin(godot: Godot) : GodotPlugin(godot) {

    override fun getPluginName(): String = "DeviceMemoryPlugin"

    private fun activityManager(): ActivityManager? {
        val currentActivity = getActivity() ?: return null
        return currentActivity.getSystemService(Context.ACTIVITY_SERVICE) as? ActivityManager
    }

    @UsedByGodot
    fun getTotalRamMb(): Int {
        val manager = activityManager() ?: return 0L
        val memoryInfo = ActivityManager.MemoryInfo()
        manager.getMemoryInfo(memoryInfo)
        return (memoryInfo.totalMem / (1024L * 1024L)).toInt()
    }

    @UsedByGodot
    fun getAvailableRamMb(): Int {
        val manager = activityManager() ?: return 0L
        val memoryInfo = ActivityManager.MemoryInfo()
        manager.getMemoryInfo(memoryInfo)
        return (memoryInfo.availMem / (1024L * 1024L)).toInt()
    }

    @UsedByGodot
    fun getMemoryClassMb(): Int {
        return activityManager()?.memoryClass ?: 0
    }

    @UsedByGodot
    fun isLowRamDevice(): Boolean {
        val manager = activityManager() ?: return false
        return Build.VERSION.SDK_INT >= Build.VERSION_CODES.KITKAT && manager.isLowRamDevice
    }

    @UsedByGodot
    fun isSystemLowMemory(): Boolean {
        val manager = activityManager() ?: return false
        val memoryInfo = ActivityManager.MemoryInfo()
        manager.getMemoryInfo(memoryInfo)
        return memoryInfo.lowMemory
    }
}
