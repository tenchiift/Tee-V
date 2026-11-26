package com.simpleiptv.tv.data

import android.content.Context
import kotlinx.coroutines.Dispatchers
import kotlinx.coroutines.withContext
import java.io.BufferedReader
import java.io.InputStreamReader
import java.net.HttpURLConnection
import java.net.URL

object M3uParser {

    private val attrRegex = Regex("""([a-zA-Z0-9_-]+)="([^"]*)"""")

    suspend fun loadFromUrl(playlistUrl: String): List<Channel> =
        loadPlaylistFromUrl(playlistUrl).channels

    suspend fun loadPlaylistFromUrl(
        playlistUrl: String,
        deviceId: String? = null,
        context: Context? = null
    ): PlaylistLoadResult = withContext(Dispatchers.IO) {
        var currentUrl = appendDeviceIdIfNeeded(playlistUrl.trim(), deviceId)
        var connection: HttpURLConnection? = null

        for (hop in 0..5) {
            val conn = (URL(currentUrl).openConnection() as HttpURLConnection).apply {
                instanceFollowRedirects = false
                connectTimeout = 15_000
                readTimeout = 20_000
                setRequestProperty("User-Agent", "OTT Navigator/1.7.4 (Android TV)")
            }
            val code = conn.responseCode
            if (code in setOf(301, 302, 303, 307, 308)) {
                val location = conn.getHeaderField("Location")
                conn.disconnect()
                if (location.isNullOrBlank()) {
                    throw IllegalStateException("Redirect ($code) missing Location header.")
                }
                currentUrl = URL(URL(currentUrl), location).toString()
                continue
            }
            if (code == 404) {
                conn.disconnect()
                throw IllegalStateException("Playlist ID not found (HTTP 404).")
            }
            if (code >= 400) {
                conn.disconnect()
                throw IllegalStateException("Server returned HTTP $code.")
            }
            connection = conn
            break
        }

        val finalConn = connection ?: throw IllegalStateException("Too many redirects while loading playlist.")
        try {
            StreamLogger.logPlaylistFetch(context, "Playlist M3U", finalConn.url.toString())
            finalConn.inputStream.use { stream ->
                parseWithMetadata(BufferedReader(InputStreamReader(stream)))
            }
        } finally {
            finalConn.disconnect()
        }
    }

    private fun appendDeviceIdIfNeeded(rawUrl: String, deviceId: String?): String {
        if (deviceId.isNullOrBlank()) return rawUrl
        val parsed = runCatching { URL(rawUrl) }.getOrNull() ?: return rawUrl
        val isPanelLink = parsed.path.contains("/id/", ignoreCase = true)
        val hasDid = parsed.query?.contains("did=", ignoreCase = true) == true
        if (!isPanelLink || hasDid) return rawUrl
        val separator = if (rawUrl.contains('?')) "&" else "?"
        return "$rawUrl${separator}did=$deviceId"
    }

    fun loadSampleChannels(): List<Channel> = listOf(
        Channel(
            id = "sample_live_1",
            name = "Andorra TV (1080p)",
            logoUrl = null,
            group = "Live TV",
            streamUrl = "https://livesg1.rtva.hiway.media/11a6d6f4-ee13-47c7-9c27-7313cf5424e2/manifest.m3u8",
            tvgId = "AndorraTV.ad@SD"
        ),
        Channel(
            id = "sample_movies_1",
            name = "Big Buck Bunny (Mux)",
            logoUrl = null,
            group = "Movies",
            streamUrl = "https://test-streams.mux.dev/x36xhzz/x36xhzz.m3u8",
            tvgId = "sample.bbb"
        ),
        Channel(
            id = "sample_movies_2",
            name = "Tears of Steel (Mux)",
            logoUrl = null,
            group = "Movies",
            streamUrl = "https://test-streams.mux.dev/tos_ismc/main.m3u8",
            tvgId = "sample.tos.mux"
        ),
        Channel(
            id = "sample_movies_3",
            name = "Tears of Steel (Unified)",
            logoUrl = null,
            group = "Movies",
            streamUrl = "https://demo.unified-streaming.com/k8s/features/stable/video/tears-of-steel/tears-of-steel.ism/.m3u8",
            tvgId = "sample.tos.unified"
        ),
        Channel(
            id = "sample_test_1",
            name = "Apple BipBop Advanced",
            logoUrl = null,
            group = "Test Streams",
            streamUrl = "https://devstreaming-cdn.apple.com/videos/streaming/examples/img_bipbop_adv_example_fmp4/master.m3u8",
            tvgId = "sample.bipbop"
        )
    )

    fun parse(reader: BufferedReader): List<Channel> = parseWithMetadata(reader).channels

    fun parseWithMetadata(reader: BufferedReader): PlaylistLoadResult {
        val channels = mutableListOf<Channel>()
        val seenIds = HashMap<String, Int>()
        var hasPendingExtinf = false
        var currentName = ""
        var currentLogo: String? = null
        var currentGroup = "General"
        var currentTvgId = ""
        var currentHeaders = mutableMapOf<String, String>()
        var sawFirstLine = false
        var embeddedEpgUrl: String? = null

        fun addChannel(rawStreamLine: String) {
            val (cleanUrl, pipeHeaders) = splitStreamUrlAndHeaders(rawStreamLine)
            val mergedHeaders = LinkedHashMap<String, String>().apply {
                putAll(currentHeaders)
                putAll(pipeHeaders)
            }

            val baseId = "${currentGroup}_${currentName}_${cleanUrl.hashCode()}"
            val count = seenIds.getOrDefault(baseId, 0)
            seenIds[baseId] = count + 1
            val id = if (count == 0) baseId else "${baseId}_$count"

            channels.add(
                Channel(
                    id = id,
                    name = currentName.ifBlank { "Channel ${channels.size + 1}" },
                    logoUrl = currentLogo,
                    group = currentGroup,
                    streamUrl = cleanUrl,
                    tvgId = currentTvgId,
                    headers = mergedHeaders
                )
            )
            hasPendingExtinf = false
            currentName = ""
            currentLogo = null
            currentGroup = "General"
            currentTvgId = ""
            currentHeaders = mutableMapOf()
        }

        reader.forEachLine { rawLine ->
            val line = rawLine.trim()
            if (line.isEmpty()) return@forEachLine

            if (!sawFirstLine) {
                sawFirstLine = true
                if (line.startsWith("<")) {
                    throw IllegalStateException("Server returned an HTML page instead of an M3U playlist.")
                }
            }

            if (line.startsWith("#EXTM3U", ignoreCase = true)) {
                val attrs = attrRegex.findAll(line).associate {
                    it.groupValues[1].lowercase() to it.groupValues[2].trim()
                }
                val rawEpg = attrs["x-tvg-url"] ?: attrs["url-tvg"]
                if (!rawEpg.isNullOrBlank()) {
                    embeddedEpgUrl = rawEpg.split(',').firstOrNull()?.trim()?.takeIf { it.isNotBlank() }
                }
            } else if (line.startsWith("#EXTINF:", ignoreCase = true)) {
                if (hasPendingExtinf) {
                    addChannel("")
                }
                val attrs = attrRegex.findAll(line).associate {
                    it.groupValues[1].lowercase() to it.groupValues[2].trim()
                }
                currentTvgId = attrs["tvg-id"].orEmpty()
                currentLogo = attrs["tvg-logo"]?.takeIf { it.isNotBlank() }
                currentGroup = attrs["group-title"]?.takeIf { it.isNotBlank() } ?: "General"

                val commaIndex = line.lastIndexOf(',')
                val parsedTitle = if (commaIndex != -1 && commaIndex + 1 < line.length) {
                    line.substring(commaIndex + 1).trim()
                } else {
                    ""
                }
                currentName = parsedTitle.ifBlank { attrs["tvg-name"].orEmpty() }.ifBlank { "Channel" }
                hasPendingExtinf = true
            } else if (line.startsWith("#EXTVLCOPT:", ignoreCase = true)) {
                parseExtVlcOpt(line.substringAfter(":").trim(), currentHeaders)
            } else if (line.startsWith("#KODIPROP:", ignoreCase = true)) {
                parseKodiProp(line.substringAfter(":").trim(), currentHeaders)
            } else if (!line.startsWith("#") && isStreamUrl(line)) {
                addChannel(line)
            }
        }

        if (hasPendingExtinf) {
            addChannel("")
        }

        val firstChannel = channels.firstOrNull()
        val firstGroupUpper = firstChannel?.group?.uppercase()
        if (firstChannel != null && firstGroupUpper in setOf("LIMIT", "DISABLED", "EXPIRED")) {
            return PlaylistLoadResult(
                channels = emptyList(),
                epgUrl = embeddedEpgUrl,
                billboardStatus = firstGroupUpper,
                billboardMessage = firstChannel.name
            )
        }

        return PlaylistLoadResult(channels = channels, epgUrl = embeddedEpgUrl)
    }

    private fun parseExtVlcOpt(opt: String, target: MutableMap<String, String>) {
        val idx = opt.indexOf('=')
        if (idx <= 0) return
        val key = opt.substring(0, idx).trim().lowercase()
        val value = opt.substring(idx + 1).trim()
        if (value.isEmpty()) return
        when (key) {
            "http-user-agent" -> target["User-Agent"] = value
            "http-referrer", "http-referer" -> target["Referer"] = value
            "http-origin" -> target["Origin"] = value
        }
    }

    private fun parseKodiProp(prop: String, target: MutableMap<String, String>) {
        val idx = prop.indexOf('=')
        if (idx <= 0) return
        val key = prop.substring(0, idx).trim().lowercase()
        val value = prop.substring(idx + 1).trim()
        if (key == "inputstream.adaptive.stream_headers" && value.isNotEmpty()) {
            parseHeaderPairs(value, target)
        }
    }

    private fun splitStreamUrlAndHeaders(rawLine: String): Pair<String, Map<String, String>> {
        val pipeIdx = rawLine.indexOf('|')
        if (pipeIdx == -1) return rawLine to emptyMap()
        val url = rawLine.substring(0, pipeIdx).trim()
        val headerPart = rawLine.substring(pipeIdx + 1).trim()
        val headers = mutableMapOf<String, String>()
        parseHeaderPairs(headerPart, headers)
        return url to headers
    }

    private fun parseHeaderPairs(raw: String, target: MutableMap<String, String>) {
        raw.split('&').forEach { pair ->
            val eqIdx = pair.indexOf('=')
            if (eqIdx > 0) {
                val rawKey = pair.substring(0, eqIdx).trim()
                val rawVal = runCatching {
                    java.net.URLDecoder.decode(pair.substring(eqIdx + 1).trim(), "UTF-8")
                }.getOrDefault(pair.substring(eqIdx + 1).trim())
                if (rawKey.isNotEmpty() && rawVal.isNotEmpty()) {
                    val canonicalKey = when (rawKey.lowercase()) {
                        "user-agent" -> "User-Agent"
                        "referer", "referrer" -> "Referer"
                        "origin" -> "Origin"
                        "cookie" -> "Cookie"
                        else -> rawKey
                    }
                    target[canonicalKey] = rawVal
                }
            }
        }
    }

    private fun isStreamUrl(line: String): Boolean {
        val lower = line.lowercase()
        return lower.startsWith("http://") ||
            lower.startsWith("https://") ||
            lower.startsWith("rtsp://") ||
            lower.startsWith("rtmp://") ||
            lower.startsWith("udp://") ||
            lower.startsWith("rtp://") ||
            lower.startsWith("mms://")
    }
}
