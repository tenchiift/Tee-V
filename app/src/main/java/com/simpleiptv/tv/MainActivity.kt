package com.simpleiptv.tv

import android.os.Bundle
import androidx.activity.ComponentActivity
import androidx.activity.compose.setContent
import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.core.tween
import androidx.compose.animation.fadeOut
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.Text
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberCoroutineScope
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.unit.dp
import com.simpleiptv.tv.data.Channel
import com.simpleiptv.tv.data.EpgParser
import com.simpleiptv.tv.data.EpgProgram
import com.simpleiptv.tv.data.M3uParser
import com.simpleiptv.tv.data.PreferencesManager
import com.simpleiptv.tv.ui.HomeScreen
import com.simpleiptv.tv.ui.PlayerScreen
import com.simpleiptv.tv.ui.theme.SimpleIptvTheme
import kotlinx.coroutines.delay
import kotlinx.coroutines.launch

class MainActivity : ComponentActivity() {

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        val prefs = PreferencesManager(applicationContext)

        setContent {
            SimpleIptvTheme {
                val scope = rememberCoroutineScope()
                val playlistUrlState by prefs.playlistUrl.collectAsState(initial = null)
                val epgUrlState by prefs.epgUrl.collectAsState(initial = null)
                val prefsReady = playlistUrlState != null && epgUrlState != null
                val playlistUrl = playlistUrlState ?: ""
                val epgUrl = epgUrlState ?: ""

                val favoriteIds by prefs.favoriteIds.collectAsState(initial = emptySet())
                val lastChannelUrl by prefs.lastChannelUrl.collectAsState(initial = null)
                val autoPlayLast by prefs.autoPlayLast.collectAsState(initial = true)
                val customFolders by prefs.customFolders.collectAsState(initial = emptyList())
                val customChannelUrls by prefs.customChannelUrls.collectAsState(initial = emptyMap())
                val pinnedFolderIds by prefs.pinnedFolderIds.collectAsState(initial = emptyList())

                var channels by remember { mutableStateOf<List<Channel>>(emptyList()) }
                var activePlaylist by remember { mutableStateOf<List<Channel>>(emptyList()) }
                var epgMap by remember { mutableStateOf<Map<String, List<EpgProgram>>>(emptyMap()) }
                var activeChannel by remember { mutableStateOf<Channel?>(null) }
                var lastSelectedChannelId by remember { mutableStateOf<String?>(null) }
                var isLoading by remember { mutableStateOf(true) }
                var showBootCover by remember { mutableStateOf(true) }
                var errorMessage by remember { mutableStateOf<String?>(null) }
                var loadJob by remember { mutableStateOf<kotlinx.coroutines.Job?>(null) }

                val effectiveChannels = remember(channels, customChannelUrls) {
                    if (customChannelUrls.isEmpty()) {
                        channels
                    } else {
                        channels.map { ch ->
                            val customUrl = customChannelUrls[ch.id]
                            if (!customUrl.isNullOrBlank()) ch.copy(streamUrl = customUrl) else ch
                        }
                    }
                }

                fun loadData(
                    url: String,
                    guideUrl: String,
                    forceNetwork: Boolean = false,
                    isBackgroundRefresh: Boolean = false
                ) {
                    loadJob?.cancel()
                    loadJob = scope.launch {
                        var resolvedEpgUrl = guideUrl.trim()
                        val trimmedUrl = url.trim()

                        if (trimmedUrl.isBlank()) {
                            channels = M3uParser.loadSampleChannels()
                            errorMessage = null
                            isLoading = false
                            if (resolvedEpgUrl.isNotBlank()) {
                                runCatching { epgMap = EpgParser.loadFromUrl(resolvedEpgUrl) }
                            }
                            return@launch
                        }

                        val cached = if (!forceNetwork && !isBackgroundRefresh) {
                            prefs.loadCachedPlaylist(trimmedUrl)
                        } else {
                            null
                        }

                        if (cached != null) {
                            channels = cached.first
                            errorMessage = null
                            isLoading = false
                            if (resolvedEpgUrl.isBlank() && !cached.second.isNullOrBlank()) {
                                resolvedEpgUrl = cached.second!!
                            }
                            if (resolvedEpgUrl.isNotBlank()) {
                                runCatching { epgMap = EpgParser.loadFromUrl(resolvedEpgUrl) }
                            }
                            val cacheAgeMs = System.currentTimeMillis() - cached.third
                            if (cacheAgeMs < 5 * 60 * 60 * 1000L) {
                                return@launch
                            }
                        } else if (!isBackgroundRefresh) {
                            isLoading = true
                            errorMessage = null
                        }

                        try {
                            val deviceId = prefs.getOrCreateDeviceId()
                            val result = M3uParser.loadPlaylistFromUrl(trimmedUrl, deviceId, applicationContext)
                            if (result.billboardStatus != null) {
                                channels = emptyList()
                                prefs.clearCachedPlaylist()
                                errorMessage = "Subscription issue (${result.billboardStatus}): ${result.billboardMessage ?: "Access blocked"}"
                            } else {
                                channels = result.channels
                                errorMessage = null
                                prefs.saveCachedPlaylist(trimmedUrl, result.channels, result.epgUrl)
                                if (resolvedEpgUrl.isBlank() && !result.epgUrl.isNullOrBlank()) {
                                    resolvedEpgUrl = result.epgUrl
                                }
                            }
                        } catch (e: Exception) {
                            if (channels.isEmpty() || (!isBackgroundRefresh && cached == null)) {
                                errorMessage = "Could not load playlist: ${e.localizedMessage}"
                            }
                        } finally {
                            isLoading = false
                        }

                        if (resolvedEpgUrl.isNotBlank()) {
                            runCatching {
                                epgMap = EpgParser.loadFromUrl(resolvedEpgUrl)
                            }
                        }
                    }
                }

                LaunchedEffect(prefsReady, playlistUrl, epgUrl) {
                    if (!prefsReady) return@LaunchedEffect
                    loadData(playlistUrl, epgUrl, forceNetwork = false, isBackgroundRefresh = false)
                    if (playlistUrl.isNotBlank()) {
                        while (true) {
                            delay(5 * 60 * 60 * 1000L)
                            loadData(playlistUrl, epgUrl, forceNetwork = true, isBackgroundRefresh = true)
                        }
                    }
                }

                LaunchedEffect(prefsReady, isLoading) {
                    if (showBootCover && prefsReady && !isLoading) {
                        delay(250)
                        showBootCover = false
                    }
                }

                val current = activeChannel
                Box(modifier = Modifier.fillMaxSize()) {
                    HomeScreen(
                        channels = effectiveChannels,
                        favoriteIds = favoriteIds,
                        customFolders = customFolders,
                        customChannelUrls = customChannelUrls,
                        pinnedFolderIds = pinnedFolderIds,
                        epgMap = epgMap,
                        isLoading = isLoading,
                        isBootCoverVisible = showBootCover,
                        errorMessage = errorMessage,
                        playlistUrl = playlistUrl,
                        epgUrl = epgUrl,
                        autoPlayLast = autoPlayLast,
                        isPlayerActive = current != null,
                        restoreFocusChannelId = lastSelectedChannelId,
                        onChannelClick = { ch, folderChannels ->
                            lastSelectedChannelId = ch.id
                            activePlaylist = folderChannels
                            activeChannel = ch
                            scope.launch { prefs.saveLastChannelUrl(ch.streamUrl) }
                        },
                        onToggleFavorite = { ch ->
                            scope.launch { prefs.toggleFavorite(ch.id) }
                        },
                        onSetCustomChannelUrl = { channelId, customUrl ->
                            scope.launch { prefs.setCustomChannelUrl(channelId, customUrl) }
                        },
                        onCreateFolder = { name, iconKey, channelIds ->
                            scope.launch { prefs.createCustomFolder(name, iconKey, channelIds) }
                        },
                        onUpdateFolder = { folderId, newName, newChannelIds ->
                            scope.launch { prefs.updateCustomFolder(folderId, newName, newChannelIds) }
                        },
                        onDeleteFolder = { folderId ->
                            scope.launch { prefs.deleteCustomFolder(folderId) }
                        },
                        onAddChannelToFolder = { folderId, channelId ->
                            scope.launch { prefs.addChannelToFolder(folderId, channelId) }
                        },
                        onTogglePinFolder = { folderId ->
                            scope.launch { prefs.togglePinFolder(folderId) }
                        },
                        onSavePinnedFolderOrder = { orderedIds ->
                            scope.launch { prefs.savePinnedFolderOrder(orderedIds) }
                        },
                        onRefresh = { loadData(playlistUrl, epgUrl, forceNetwork = true) },
                        onSaveSettings = { newPlaylist, newEpg, newAutoPlay ->
                            scope.launch {
                                prefs.clearCachedPlaylist()
                                prefs.saveProviderUrls(newPlaylist, newEpg)
                                prefs.setAutoPlayLast(newAutoPlay)
                            }
                        },
                        onResetApp = {
                            scope.launch {
                                prefs.resetAll()
                                epgMap = emptyMap()
                                activePlaylist = emptyList()
                                activeChannel = null
                                lastSelectedChannelId = null
                            }
                        }
                    )

                    if (current != null) {
                        val zapList = if (activePlaylist.isNotEmpty()) activePlaylist else effectiveChannels
                        PlayerScreen(
                            channel = current,
                            isFavorite = current.id in favoriteIds,
                            epgMap = epgMap,
                            onNextChannel = {
                                if (zapList.isNotEmpty()) {
                                    val idx = zapList.indexOfFirst { it.id == current.id }
                                    val next = zapList[(idx + 1) % zapList.size]
                                    lastSelectedChannelId = next.id
                                    activeChannel = next
                                    scope.launch { prefs.saveLastChannelUrl(next.streamUrl) }
                                }
                            },
                            onPrevChannel = {
                                if (zapList.isNotEmpty()) {
                                    val idx = zapList.indexOfFirst { it.id == current.id }
                                    val prev = zapList[if (idx <= 0) zapList.lastIndex else idx - 1]
                                    lastSelectedChannelId = prev.id
                                    activeChannel = prev
                                    scope.launch { prefs.saveLastChannelUrl(prev.streamUrl) }
                                }
                            },
                            onToggleFavorite = {
                                scope.launch { prefs.toggleFavorite(current.id) }
                            },
                            onBackToList = {
                                activeChannel = null
                            }
                        )
                    }

                    AnimatedVisibility(
                        visible = showBootCover,
                        exit = fadeOut(animationSpec = tween(durationMillis = 350))
                    ) {
                        Box(
                            modifier = Modifier
                                .fillMaxSize()
                                .background(MaterialTheme.colorScheme.background),
                            contentAlignment = Alignment.Center
                        ) {
                            Column(
                                horizontalAlignment = Alignment.CenterHorizontally,
                                verticalArrangement = Arrangement.Center
                            ) {
                                Image(
                                    painter = painterResource(id = R.drawable.app_logo),
                                    contentDescription = "Tee-V",
                                    contentScale = ContentScale.Fit,
                                    modifier = Modifier
                                        .width(220.dp)
                                        .height(90.dp)
                                )
                                Spacer(Modifier.height(24.dp))
                                CircularProgressIndicator(
                                    color = MaterialTheme.colorScheme.primary,
                                    modifier = Modifier.size(36.dp)
                                )
                                Spacer(Modifier.height(14.dp))
                                Text(
                                    text = "Loading channels...",
                                    style = MaterialTheme.typography.bodyMedium,
                                    color = MaterialTheme.colorScheme.onSurfaceVariant
                                )
                            }
                        }
                    }
                }
            }
        }
    }
}
