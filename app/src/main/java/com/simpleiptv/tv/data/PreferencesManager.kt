package com.simpleiptv.tv.data

import android.content.Context
import androidx.datastore.preferences.core.booleanPreferencesKey
import androidx.datastore.preferences.core.edit
import androidx.datastore.preferences.core.stringPreferencesKey
import androidx.datastore.preferences.core.stringSetPreferencesKey
import androidx.datastore.preferences.preferencesDataStore
import kotlinx.coroutines.flow.Flow
import kotlinx.coroutines.flow.first
import kotlinx.coroutines.flow.map
import org.json.JSONArray
import org.json.JSONObject
import java.util.UUID

private val Context.dataStore by preferencesDataStore(name = "simple_iptv_prefs")

class PreferencesManager(private val context: Context) {

    companion object {
        const val DEFAULT_EPG_URL = "https://raw.githubusercontent.com/AqFad2811/epg/refs/heads/main/epg.xml"

        private val PLAYLIST_URL = stringPreferencesKey("playlist_url")
        private val EPG_URL = stringPreferencesKey("epg_url")
        private val FAVORITE_IDS = stringSetPreferencesKey("favorite_ids")
        private val LAST_CHANNEL_URL = stringPreferencesKey("last_channel_url")
        private val AUTO_PLAY_LAST = booleanPreferencesKey("auto_play_last")
        private val CUSTOM_FOLDERS_JSON = stringPreferencesKey("custom_folders_json")
        private val CUSTOM_CHANNEL_URLS_JSON = stringPreferencesKey("custom_channel_urls_json")
        private val PINNED_FOLDER_IDS_JSON = stringPreferencesKey("pinned_folder_ids_json")
        private val DEVICE_ID = stringPreferencesKey("device_id")
    }

    val playlistUrl: Flow<String> = context.dataStore.data.map { it[PLAYLIST_URL] ?: "" }
    val epgUrl: Flow<String> = context.dataStore.data.map { it[EPG_URL] ?: "" }
    val favoriteIds: Flow<Set<String>> = context.dataStore.data.map { it[FAVORITE_IDS] ?: emptySet() }
    val lastChannelUrl: Flow<String?> = context.dataStore.data.map { it[LAST_CHANNEL_URL] }
    val autoPlayLast: Flow<Boolean> = context.dataStore.data.map { it[AUTO_PLAY_LAST] ?: false }
    val customFolders: Flow<List<CustomFolder>> = context.dataStore.data.map { prefs ->
        parseFolders(prefs[CUSTOM_FOLDERS_JSON])
    }
    val customChannelUrls: Flow<Map<String, String>> = context.dataStore.data.map { prefs ->
        parseCustomChannelUrls(prefs[CUSTOM_CHANNEL_URLS_JSON])
    }
    val pinnedFolderIds: Flow<List<String>> = context.dataStore.data.map { prefs ->
        parseStringList(prefs[PINNED_FOLDER_IDS_JSON])
    }

    suspend fun saveProviderUrls(playlist: String, epg: String) {
        context.dataStore.edit { prefs ->
            prefs[PLAYLIST_URL] = playlist.trim()
            prefs[EPG_URL] = epg.trim()
        }
    }

    suspend fun resetAll() {
        context.dataStore.edit { prefs ->
            prefs.remove(PLAYLIST_URL)
            prefs.remove(EPG_URL)
            prefs.remove(FAVORITE_IDS)
            prefs.remove(LAST_CHANNEL_URL)
            prefs.remove(AUTO_PLAY_LAST)
            prefs.remove(CUSTOM_FOLDERS_JSON)
            prefs.remove(CUSTOM_CHANNEL_URLS_JSON)
            prefs.remove(PINNED_FOLDER_IDS_JSON)
        }
        clearCachedPlaylist()
    }

    fun saveCachedPlaylist(url: String, channels: List<Channel>, epgUrl: String?) {
        runCatching {
            val arr = JSONArray()
            channels.forEach { ch ->
                arr.put(
                    JSONObject().apply {
                        put("id", ch.id)
                        put("name", ch.name)
                        put("logoUrl", ch.logoUrl ?: "")
                        put("group", ch.group)
                        put("streamUrl", ch.streamUrl)
                        put("tvgId", ch.tvgId)
                        if (ch.headers.isNotEmpty()) {
                            put("headers", JSONObject(ch.headers))
                        }
                    }
                )
            }
            val root = JSONObject().apply {
                put("url", url.trim())
                put("epgUrl", epgUrl ?: "")
                put("savedAtMs", System.currentTimeMillis())
                put("channels", arr)
            }
            java.io.File(context.filesDir, "cached_playlist.json").writeText(root.toString())
        }
    }

    fun loadCachedPlaylist(expectedUrl: String): Triple<List<Channel>, String?, Long>? {
        return runCatching {
            val file = java.io.File(context.filesDir, "cached_playlist.json")
            if (!file.exists()) return null
            val root = JSONObject(file.readText())
            if (root.optString("url") != expectedUrl.trim()) return null
            val savedAtMs = root.optLong("savedAtMs", 0L)
            val epg = root.optString("epgUrl").takeIf { it.isNotBlank() }
            val arr = root.getJSONArray("channels")
            val list = buildList {
                for (i in 0 until arr.length()) {
                    val obj = arr.getJSONObject(i)
                    val hdrsObj = obj.optJSONObject("headers")
                    val hdrs = buildMap {
                        if (hdrsObj != null) {
                            val keys = hdrsObj.keys()
                            while (keys.hasNext()) {
                                val k = keys.next()
                                put(k, hdrsObj.optString(k))
                            }
                        }
                    }
                    add(
                        Channel(
                            id = obj.getString("id"),
                            name = obj.getString("name"),
                            logoUrl = obj.optString("logoUrl").takeIf { it.isNotBlank() },
                            group = obj.optString("group", "General"),
                            streamUrl = obj.getString("streamUrl"),
                            tvgId = obj.optString("tvgId", ""),
                            headers = hdrs
                        )
                    )
                }
            }
            if (list.isEmpty()) null else Triple(list, epg, savedAtMs)
        }.getOrNull()
    }

    fun clearCachedPlaylist() {
        runCatching {
            java.io.File(context.filesDir, "cached_playlist.json").delete()
        }
    }

    suspend fun getOrCreateDeviceId(): String {
        val existing = context.dataStore.data.first()[DEVICE_ID]
        if (!existing.isNullOrBlank()) return existing
        val created = UUID.randomUUID().toString()
        context.dataStore.edit { prefs ->
            prefs[DEVICE_ID] = created
        }
        return created
    }

    suspend fun toggleFavorite(channelId: String) {
        context.dataStore.edit { prefs ->
            val current = prefs[FAVORITE_IDS] ?: emptySet()
            prefs[FAVORITE_IDS] = if (channelId in current) current - channelId else current + channelId
        }
    }

    suspend fun saveLastChannelUrl(url: String) {
        context.dataStore.edit { prefs ->
            prefs[LAST_CHANNEL_URL] = url
        }
    }

    suspend fun setAutoPlayLast(enabled: Boolean) {
        context.dataStore.edit { prefs ->
            prefs[AUTO_PLAY_LAST] = enabled
        }
    }

    suspend fun createCustomFolder(name: String, iconKey: String, channelIds: Set<String>) {
        val cleanName = name.trim()
        if (cleanName.isEmpty()) return
        context.dataStore.edit { prefs ->
            val existing = parseFolders(prefs[CUSTOM_FOLDERS_JSON]).toMutableList()
            existing.add(
                CustomFolder(
                    id = "custom_${System.currentTimeMillis()}",
                    name = cleanName,
                    iconKey = iconKey,
                    channelIds = channelIds
                )
            )
            prefs[CUSTOM_FOLDERS_JSON] = serializeFolders(existing)
        }
    }

    suspend fun updateCustomFolder(folderId: String, newName: String, newChannelIds: Set<String>) {
        val cleanName = newName.trim()
        if (cleanName.isEmpty()) return
        context.dataStore.edit { prefs ->
            val updated = parseFolders(prefs[CUSTOM_FOLDERS_JSON]).map { folder ->
                if (folder.id == folderId) {
                    folder.copy(name = cleanName, channelIds = newChannelIds)
                } else {
                    folder
                }
            }
            prefs[CUSTOM_FOLDERS_JSON] = serializeFolders(updated)
        }
    }

    suspend fun deleteCustomFolder(folderId: String) {
        context.dataStore.edit { prefs ->
            val updated = parseFolders(prefs[CUSTOM_FOLDERS_JSON]).filterNot { it.id == folderId }
            prefs[CUSTOM_FOLDERS_JSON] = serializeFolders(updated)
            val updatedPins = parseStringList(prefs[PINNED_FOLDER_IDS_JSON]).filterNot { it == folderId }
            prefs[PINNED_FOLDER_IDS_JSON] = serializeStringList(updatedPins)
        }
    }

    suspend fun addChannelToFolder(folderId: String, channelId: String) {
        context.dataStore.edit { prefs ->
            val updated = parseFolders(prefs[CUSTOM_FOLDERS_JSON]).map { folder ->
                if (folder.id == folderId) {
                    folder.copy(channelIds = folder.channelIds + channelId)
                } else {
                    folder
                }
            }
            prefs[CUSTOM_FOLDERS_JSON] = serializeFolders(updated)
        }
    }

    suspend fun setCustomChannelUrl(channelId: String, customUrl: String) {
        val cleanUrl = customUrl.trim()
        context.dataStore.edit { prefs ->
            val map = parseCustomChannelUrls(prefs[CUSTOM_CHANNEL_URLS_JSON]).toMutableMap()
            if (cleanUrl.isEmpty()) {
                map.remove(channelId)
            } else {
                map[channelId] = cleanUrl
            }
            prefs[CUSTOM_CHANNEL_URLS_JSON] = JSONObject(map as Map<*, *>).toString()
        }
    }

    suspend fun togglePinFolder(folderId: String) {
        if (folderId == "__favorites__") return
        context.dataStore.edit { prefs ->
            val current = parseStringList(prefs[PINNED_FOLDER_IDS_JSON]).toMutableList()
            if (folderId in current) {
                current.remove(folderId)
            } else {
                current.add(folderId)
            }
            prefs[PINNED_FOLDER_IDS_JSON] = serializeStringList(current)
        }
    }

    suspend fun savePinnedFolderOrder(orderedIds: List<String>) {
        context.dataStore.edit { prefs ->
            prefs[PINNED_FOLDER_IDS_JSON] = serializeStringList(orderedIds.distinct())
        }
    }

    private fun parseCustomChannelUrls(raw: String?): Map<String, String> {
        if (raw.isNullOrBlank()) return emptyMap()
        return runCatching {
            val obj = JSONObject(raw)
            buildMap {
                val keys = obj.keys()
                while (keys.hasNext()) {
                    val k = keys.next()
                    val v = obj.optString(k)
                    if (v.isNotBlank()) put(k, v)
                }
            }
        }.getOrDefault(emptyMap())
    }

    private fun parseStringList(raw: String?): List<String> {
        if (raw.isNullOrBlank()) return emptyList()
        return runCatching {
            val arr = JSONArray(raw)
            buildList {
                for (i in 0 until arr.length()) {
                    val item = arr.optString(i)
                    if (item.isNotBlank()) add(item)
                }
            }
        }.getOrDefault(emptyList())
    }

    private fun serializeStringList(items: List<String>): String {
        return JSONArray(items).toString()
    }

    private fun parseFolders(raw: String?): List<CustomFolder> {
        if (raw.isNullOrBlank()) return emptyList()
        return runCatching {
            val arr = JSONArray(raw)
            buildList {
                for (i in 0 until arr.length()) {
                    val obj = arr.getJSONObject(i)
                    val idsArr = obj.optJSONArray("channelIds") ?: JSONArray()
                    val ids = buildSet {
                        for (j in 0 until idsArr.length()) {
                            add(idsArr.getString(j))
                        }
                    }
                    add(
                        CustomFolder(
                            id = obj.getString("id"),
                            name = obj.getString("name"),
                            iconKey = obj.optString("iconKey", "folder"),
                            channelIds = ids
                        )
                    )
                }
            }
        }.getOrDefault(emptyList())
    }

    private fun serializeFolders(folders: List<CustomFolder>): String {
        val arr = JSONArray()
        folders.forEach { folder ->
            val obj = JSONObject().apply {
                put("id", folder.id)
                put("name", folder.name)
                put("iconKey", folder.iconKey)
                put("channelIds", JSONArray(folder.channelIds.toList()))
            }
            arr.put(obj)
        }
        return arr.toString()
    }
}
