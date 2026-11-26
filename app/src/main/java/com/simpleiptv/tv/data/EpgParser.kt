package com.simpleiptv.tv.data

import android.util.Xml
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import org.xmlpull.v1.XmlPullParser
import java.io.BufferedInputStream
import java.io.InputStream
import java.net.HttpURLConnection
import java.net.URL
import java.text.SimpleDateFormat
import java.util.Locale
import java.util.zip.GZIPInputStream

object EpgParser {

    private val xmltvFormatWithTz = SimpleDateFormat("yyyyMMddHHmmss Z", Locale.US)
    private val xmltvFormatNoTz = SimpleDateFormat("yyyyMMddHHmmss", Locale.US)

    suspend fun loadFromUrl(epgUrl: String): Map<String, List<EpgProgram>> = withContext(Dispatchers.IO) {
        if (epgUrl.isBlank()) return@withContext emptyMap()

        val connection = (URL(epgUrl).openConnection() as HttpURLConnection).apply {
            instanceFollowRedirects = true
            connectTimeout = 15_000
            readTimeout = 30_000
            setRequestProperty("User-Agent", "OTT Navigator/1.7.4 (Android TV)")
        }

        connection.inputStream.use { rawStream ->
            val buffered = BufferedInputStream(rawStream)
            buffered.mark(2)
            val b0 = buffered.read()
            val b1 = buffered.read()
            buffered.reset()

            val isGzip = (b0 == 0x1F && b1 == 0x8B)
            val stream: InputStream = if (isGzip) GZIPInputStream(buffered) else buffered
            parseXmlTv(stream)
        }
    }

    fun getNowNext(
        epgMap: Map<String, List<EpgProgram>>,
        channel: Channel,
        nowMs: Long = System.currentTimeMillis()
    ): NowNextInfo {
        val key = channel.tvgId.takeIf { it.isNotBlank() } ?: return NowNextInfo()
        val programs = epgMap[key]
            ?: epgMap.entries.firstOrNull { it.key.equals(key, ignoreCase = true) }?.value
            ?: return NowNextInfo()

        val current = programs.firstOrNull { nowMs in it.startTimeMs until it.endTimeMs }
        val next = programs.firstOrNull { it.startTimeMs >= (current?.endTimeMs ?: nowMs) }
        return NowNextInfo(now = current, next = next)
    }

    private fun parseXmlTv(stream: InputStream): Map<String, List<EpgProgram>> {
        val result = mutableMapOf<String, MutableList<EpgProgram>>()
        val nowMs = System.currentTimeMillis()
        val windowStartMs = nowMs - 2 * 3_600_000L
        val windowEndMs = nowMs + 48 * 3_600_000L

        val parser = Xml.newPullParser().apply {
            setFeature(XmlPullParser.FEATURE_PROCESS_NAMESPACES, false)
            setInput(stream, null)
        }

        var currentChannelId = ""
        var currentStartMs = 0L
        var currentEndMs = 0L
        var currentTitle = ""
        var insideProgramme = false

        var eventType = parser.eventType
        while (eventType != XmlPullParser.END_DOCUMENT) {
            when (eventType) {
                XmlPullParser.START_TAG -> {
                    when (parser.name) {
                        "programme" -> {
                            insideProgramme = true
                            currentChannelId = parser.getAttributeValue(null, "channel").orEmpty()
                            currentStartMs = parseXmlTvDate(parser.getAttributeValue(null, "start"))
                            currentEndMs = parseXmlTvDate(parser.getAttributeValue(null, "stop"))
                            currentTitle = ""
                        }
                        "title" -> if (insideProgramme) {
                            currentTitle = parser.nextText().trim()
                        }
                    }
                }
                XmlPullParser.END_TAG -> {
                    if (parser.name == "programme" && insideProgramme) {
                        if (currentChannelId.isNotBlank() &&
                            currentTitle.isNotBlank() &&
                            currentEndMs > currentStartMs &&
                            currentEndMs >= windowStartMs &&
                            currentStartMs <= windowEndMs
                        ) {
                            result.getOrPut(currentChannelId) { mutableListOf() }
                                .add(EpgProgram(currentChannelId, currentTitle, currentStartMs, currentEndMs))
                        }
                        insideProgramme = false
                    }
                }
            }
            eventType = parser.next()
        }

        result.values.forEach { list -> list.sortBy { it.startTimeMs } }
        return result
    }

    private fun parseXmlTvDate(raw: String?): Long {
        if (raw.isNullOrBlank()) return 0L
        val trimmed = raw.trim()
        return try {
            if (trimmed.contains(" ") || trimmed.contains("+") || trimmed.contains("-")) {
                xmltvFormatWithTz.parse(trimmed)?.time ?: 0L
            } else {
                xmltvFormatNoTz.parse(trimmed)?.time ?: 0L
            }
        } catch (_: Exception) {
            0L
        }
    }
}
