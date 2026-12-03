package com.example.path_provider_master

import android.content.Context
import android.os.Build
import android.os.Environment
import io.flutter.embedding.engine.plugins.FlutterPlugin

/** PathProviderMasterPlugin */
class PathProviderMasterPlugin : FlutterPlugin, PathProviderMasterPluginApi {
    private lateinit var context: Context

    override fun onAttachedToEngine(flutterPluginBinding: FlutterPlugin.FlutterPluginBinding) {
        context = flutterPluginBinding.applicationContext
        PathProviderMasterPluginApi.setUp(flutterPluginBinding.binaryMessenger, this)
    }

    override fun onDetachedFromEngine(binding: FlutterPlugin.FlutterPluginBinding) {
        PathProviderMasterPluginApi.setUp(binding.binaryMessenger, null)
    }

    override fun getPlatformVersion(): String = "Android ${Build.VERSION.RELEASE}"

    override fun getTemporaryDirectory(): String? {
        return context.cacheDir.absolutePath
    }

    override fun getApplicationSupportDirectory(): String? {
        return context.filesDir.absolutePath
    }

    override fun getLibraryDirectory(): String? {
        return null
    }

    override fun getApplicationDocumentsDirectory(): String? {
        val dir = context.getDir("documents", Context.MODE_PRIVATE)
        return dir.absolutePath
    }

    override fun getExternalStorageDirectory(): String? {
        val dir = context.getExternalFilesDir(null)
        return dir?.absolutePath
    }

    override fun getExternalCacheDirectories(): List<String?>? {
        val dirs = context.externalCacheDirs
        return dirs?.mapNotNull { it?.absolutePath }
    }

    override fun getExternalStorageDirectories(): List<String?>? {
        val dirs = context.getExternalFilesDirs(null)
        return dirs?.mapNotNull { it?.absolutePath }
    }

    override fun getDownloadsDirectory(): String? {
        val dir = context.getExternalFilesDir(Environment.DIRECTORY_DOWNLOADS)
        return dir?.absolutePath
    }

    override fun getPublicPicturesDirectory(): String? {
        val dir = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_PICTURES)
        return dir?.absolutePath
    }

    override fun getPublicVideosDirectory(): String? {
        val dir = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_MOVIES)
        return dir?.absolutePath
    }

    override fun getPublicMusicDirectory(): String? {
        val dir = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_MUSIC)
        return dir?.absolutePath
    }

    override fun getPublicDownloadsDirectory(): String? {
        val dir = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS)
        return dir?.absolutePath
    }

    override fun getPublicDocumentsDirectory(): String? {
        val dir = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOCUMENTS)
        return dir?.absolutePath
    }

    override fun getPublicDCIMDirectory(): String? {
        val dir = Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DCIM)
        return dir?.absolutePath
    }

    override fun getStorageRootDirectory(): String? {
        val dir = Environment.getExternalStorageDirectory()
        return dir.absolutePath
    }
}
