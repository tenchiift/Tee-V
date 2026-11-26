package com.simpleiptv.tv.data

import android.content.Context
import android.util.Log
import kotlinx.coroutines.flow.MutableStateFlow
import kotlinx.coroutines.flow.StateFlow
import kotlinx.coroutines.flow.asStateFlow
import java.io.File
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

data class StreamLogEntry(
    val timestamp: String,
    val label: String,
    val group: String,
    val url: String,
    val status: String
)

object StreamLogger {
    private const val TAG = "SimpleIPTV_M3U"
    private const val LOG_TXT_FILE = "SimpleIPTV_M3U_Logs.txt"
    private const val MAX_ENTRIES = 200
    private val timeFmt = SimpleDateFormat("HH:mm:ss", Locale.getDefault())

    private val _logs = MutableStateFlow<List<StreamLogEntry>>(emptyList())
    val logs: StateFlow<List<StreamLogEntry>> = _logs.asStateFlow()

    fun getLogFilePath(context: Context): String {
        val outDir = context.getExternalFilesDir(null) ?: context.filesDir
        return File(outDir, LOG_TXT_FILE).absolutePath
    }

    fun logPlaylistFetch(context: Context?, label: String, url: String, status: String = "FETCHED") {
        record(context, label = label, group = "Playlist", url = url, status = status)
    }

    fun logChannelStream(
        context: Context?,
        channelName: String,
        group: String,
        streamUrl: String,
        status: String = "LIVE"
    ) {
        if (streamUrl.isBlank()) return
        record(context, label = channelName, group = group, url = streamUrl, status = status)
    }

    private fun record(
        context: Context?,
        label: String,
        group: String,
        url: String,
        status: String
    ) {
        val cleanLabel = label.ifBlank { "Unknown" }
        val cleanUrl = url.trim()
        if (cleanUrl.isBlank()) return

        val now = timeFmt.format(Date())
        Log.d(TAG, "[$status] [$cleanLabel] ($group) -> $cleanUrl")

        val current = _logs.value
        val alreadyLoggedSame = current.firstOrNull()?.let {
            it.label == cleanLabel && it.url == cleanUrl && it.status == status
        } == true
        if (alreadyLoggedSame) return

        val entry = StreamLogEntry(
            timestamp = now,
            label = cleanLabel,
            group = group,
            url = cleanUrl,
            status = status
        )
        _logs.value = (listOf(entry) + current).take(MAX_ENTRIES)

        if (context != null) {
            runCatching {
                val outDir = context.getExternalFilesDir(null) ?: context.filesDir
                val txtFile = File(outDir, LOG_TXT_FILE)
                txtFile.appendText(
                    "[$now] [$status] $cleanLabel ($group)\nURL: $cleanUrl\n----------------------------------------\n"
                )
            }
        }
    }

    fun clear(context: Context?) {
        _logs.value = emptyList()
        if (context != null) {
            runCatching {
                val outDir = context.getExternalFilesDir(null) ?: context.filesDir
                File(outDir, LOG_TXT_FILE).delete()
                File(outDir, "m3u_stream_log.m3u").delete()
            }
        }
    }
}
