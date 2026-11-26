package com.simpleiptv.tv.data

data class Channel(
    val id: String,
    val name: String,
    val logoUrl: String?,
    val group: String,
    val streamUrl: String,
    val tvgId: String = "",
    val headers: Map<String, String> = emptyMap()
)

data class EpgProgram(
    val channelId: String,
    val title: String,
    val startTimeMs: Long,
    val endTimeMs: Long
)

data class NowNextInfo(
    val now: EpgProgram? = null,
    val next: EpgProgram? = null
)

data class CustomFolder(
    val id: String,
    val name: String,
    val iconKey: String,
    val channelIds: Set<String>
)

data class PlaylistLoadResult(
    val channels: List<Channel>,
    val epgUrl: String? = null,
    val billboardStatus: String? = null,
    val billboardMessage: String? = null
)
