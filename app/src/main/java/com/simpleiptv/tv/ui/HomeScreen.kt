package com.simpleiptv.tv.ui

import androidx.activity.compose.BackHandler
import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.core.animateDpAsState
import androidx.compose.animation.core.tween
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.animation.slideInHorizontally
import androidx.compose.animation.slideOutHorizontally
import androidx.compose.foundation.BorderStroke
import androidx.compose.foundation.Image
import androidx.compose.foundation.background
import androidx.compose.foundation.clickable
import androidx.compose.foundation.interaction.MutableInteractionSource
import androidx.compose.foundation.interaction.PressInteraction
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.PaddingValues
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxHeight
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.heightIn
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.size
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.lazy.LazyColumn
import androidx.compose.foundation.lazy.LazyRow
import androidx.compose.foundation.lazy.grid.GridCells
import androidx.compose.foundation.lazy.grid.LazyVerticalGrid
import androidx.compose.foundation.lazy.grid.itemsIndexed as gridItemsIndexed
import androidx.compose.foundation.lazy.grid.rememberLazyGridState
import androidx.compose.foundation.lazy.items
import androidx.compose.foundation.lazy.itemsIndexed
import androidx.compose.foundation.shape.CircleShape
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Star
import androidx.compose.material.icons.outlined.StarBorder
import androidx.compose.material.icons.rounded.Add
import androidx.compose.material.icons.rounded.ArrowDownward
import androidx.compose.material.icons.rounded.ArrowUpward
import androidx.compose.material.icons.rounded.AutoAwesome
import androidx.compose.material.icons.rounded.Check
import androidx.compose.material.icons.rounded.ChildCare
import androidx.compose.material.icons.rounded.Close
import androidx.compose.material.icons.rounded.CreateNewFolder
import androidx.compose.material.icons.rounded.Delete
import androidx.compose.material.icons.rounded.Edit
import androidx.compose.material.icons.rounded.ExpandLess
import androidx.compose.material.icons.rounded.ExpandMore
import androidx.compose.material.icons.rounded.Explore
import androidx.compose.material.icons.rounded.Folder
import androidx.compose.material.icons.rounded.FolderOpen
import androidx.compose.material.icons.rounded.Home
import androidx.compose.material.icons.rounded.Link
import androidx.compose.material.icons.rounded.LiveTv
import androidx.compose.material.icons.rounded.Menu
import androidx.compose.material.icons.rounded.Movie
import androidx.compose.material.icons.rounded.MusicNote
import androidx.compose.material.icons.rounded.Public
import androidx.compose.material.icons.rounded.PushPin
import androidx.compose.material.icons.rounded.Refresh
import androidx.compose.material.icons.rounded.Restaurant
import androidx.compose.material.icons.rounded.Schedule
import androidx.compose.material.icons.rounded.Search
import androidx.compose.material.icons.rounded.Settings
import androidx.compose.material.icons.rounded.SportsSoccer
import androidx.compose.material.icons.rounded.Star
import androidx.compose.material.icons.rounded.SwapVert
import androidx.compose.material.icons.rounded.Terminal
import androidx.compose.material.icons.rounded.Theaters
import androidx.compose.material.icons.rounded.Tv
import androidx.compose.material3.AlertDialog
import androidx.compose.material3.Button
import androidx.compose.material3.ButtonDefaults
import androidx.compose.material3.Checkbox
import androidx.compose.material3.CircularProgressIndicator
import androidx.compose.material3.HorizontalDivider
import androidx.compose.material3.Icon
import androidx.compose.material3.IconButton
import androidx.compose.material3.MaterialTheme
import androidx.compose.material3.OutlinedTextField
import androidx.compose.material3.OutlinedTextFieldDefaults
import androidx.compose.material3.Surface
import androidx.compose.material3.Switch
import androidx.compose.material3.Text
import androidx.compose.material3.TextButton
import androidx.compose.runtime.Composable
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.collectAsState
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.saveable.rememberSaveable
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.draw.clip
import androidx.compose.ui.focus.FocusRequester
import androidx.compose.ui.focus.focusProperties
import androidx.compose.ui.focus.focusRequester
import androidx.compose.ui.focus.onFocusChanged
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.graphics.vector.ImageVector
import androidx.compose.ui.input.key.Key
import androidx.compose.ui.input.key.KeyEventType
import androidx.compose.ui.input.key.key
import androidx.compose.ui.input.key.onPreviewKeyEvent
import androidx.compose.ui.input.key.type
import androidx.compose.ui.layout.ContentScale
import androidx.compose.ui.platform.LocalFocusManager
import androidx.compose.ui.platform.LocalSoftwareKeyboardController
import androidx.compose.ui.res.painterResource
import androidx.compose.ui.text.TextStyle
import androidx.compose.ui.text.style.TextAlign
import androidx.compose.ui.text.style.TextOverflow
import androidx.compose.ui.tooling.preview.Preview
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.window.DialogProperties
import androidx.tv.material3.Border
import androidx.tv.material3.Card
import androidx.tv.material3.CardDefaults
import androidx.tv.material3.ExperimentalTvMaterial3Api
import coil.compose.AsyncImage
import com.simpleiptv.tv.R
import com.simpleiptv.tv.data.Channel
import com.simpleiptv.tv.data.CustomFolder
import com.simpleiptv.tv.data.EpgParser
import com.simpleiptv.tv.data.EpgProgram
import com.simpleiptv.tv.data.M3uParser
import com.simpleiptv.tv.data.StreamLogger
import com.simpleiptv.tv.ui.theme.AppMonoFontFamily
import com.simpleiptv.tv.ui.theme.SimpleIptvTheme
import kotlinx.coroutines.delay
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

private val AccentGold = Color(0xFFFBBF24)

private data class FolderItem(
    val id: String,
    val title: String,
    val icon: ImageVector,
    val accentColor: Color,
    val isCustom: Boolean = false,
    val isPinned: Boolean = false
)

private val folderIconOptions = listOf(
    "folder" to Icons.Rounded.Folder,
    "news" to Icons.Rounded.Public,
    "sports" to Icons.Rounded.SportsSoccer,
    "movie" to Icons.Rounded.Movie,
    "music" to Icons.Rounded.MusicNote,
    "kids" to Icons.Rounded.ChildCare,
    "tv" to Icons.Rounded.Tv,
    "star" to Icons.Rounded.Star
)

@OptIn(ExperimentalTvMaterial3Api::class)
@Composable
fun HomeScreen(
    channels: List<Channel>,
    favoriteIds: Set<String>,
    customFolders: List<CustomFolder>,
    customChannelUrls: Map<String, String> = emptyMap(),
    pinnedFolderIds: List<String> = emptyList(),
    epgMap: Map<String, List<EpgProgram>>,
    isLoading: Boolean,
    isBootCoverVisible: Boolean = false,
    errorMessage: String?,
    playlistUrl: String,
    epgUrl: String,
    autoPlayLast: Boolean,
    isPlayerActive: Boolean = false,
    restoreFocusChannelId: String? = null,
    onChannelClick: (Channel, List<Channel>) -> Unit,
    onToggleFavorite: (Channel) -> Unit,
    onSetCustomChannelUrl: (channelId: String, customUrl: String) -> Unit = { _, _ -> },
    onCreateFolder: (name: String, iconKey: String, channelIds: Set<String>) -> Unit,
    onUpdateFolder: (folderId: String, newName: String, newChannelIds: Set<String>) -> Unit,
    onDeleteFolder: (folderId: String) -> Unit,
    onAddChannelToFolder: (folderId: String, channelId: String) -> Unit,
    onTogglePinFolder: (folderId: String) -> Unit = {},
    onSavePinnedFolderOrder: (orderedIds: List<String>) -> Unit = {},
    onRefresh: () -> Unit,
    onSaveSettings: (String, String, Boolean) -> Unit,
    onResetApp: () -> Unit
) {
    val folders = remember(channels, favoriteIds, customFolders, pinnedFolderIds) {
        val candidates = buildList {
            add(
                FolderItem(
                    id = "__all__",
                    title = "All Channels",
                    icon = Icons.Rounded.LiveTv,
                    accentColor = Color(0xFFA8C7FA)
                )
            )
            customFolders.forEach { cf ->
                add(
                    FolderItem(
                        id = cf.id,
                        title = cf.name,
                        icon = iconForKey(cf.iconKey),
                        accentColor = Color(0xFF81C995),
                        isCustom = true
                    )
                )
            }
            channels.map { it.group }.distinct().forEach { groupName ->
                add(
                    FolderItem(
                        id = "group:$groupName",
                        title = groupName,
                        icon = iconForCategory(groupName),
                        accentColor = colorForCategory(groupName)
                    )
                )
            }
        }
        val candidateMap = candidates.associateBy { it.id }
        val pinnedSet = pinnedFolderIds.toSet()
        buildList {
            if (favoriteIds.isNotEmpty()) {
                add(
                    FolderItem(
                        id = "__favorites__",
                        title = "Favorites",
                        icon = Icons.Rounded.Star,
                        accentColor = AccentGold
                    )
                )
            }
            pinnedFolderIds.forEach { pinnedId ->
                val match = candidateMap[pinnedId]
                if (match != null) {
                    add(match.copy(isPinned = true))
                }
            }
            candidates.forEach { item ->
                if (item.id !in pinnedSet) {
                    add(item)
                }
            }
        }
    }

    var selectedFolderId by remember { mutableStateOf("__all__") }
    var isMenuOpen by remember { mutableStateOf(false) }
    var showSettings by remember { mutableStateOf(false) }
    var showLogger by remember { mutableStateOf(false) }
    var showCreateFolder by remember { mutableStateOf(false) }
    var showManageFolders by remember { mutableStateOf(false) }
    var showReorderPinnedFolders by remember { mutableStateOf(false) }
    val homeContext = androidx.compose.ui.platform.LocalContext.current

    // Hold-click on channel -> action popup
    var channelActionTarget by remember { mutableStateOf<Channel?>(null) }
    // Hold-click on folder -> action popup (pin/unpin, reorder, edit)
    var folderActionTarget by remember { mutableStateOf<FolderItem?>(null) }
    // Direct customize popup for custom folder
    var directEditingFolder by remember { mutableStateOf<CustomFolder?>(null) }

    var searchQuery by rememberSaveable { mutableStateOf("") }
    var isSearchFocused by remember { mutableStateOf(false) }
    var isSearchEditing by remember { mutableStateOf(false) }
    var isChannelAreaFocused by remember { mutableStateOf(false) }
    val focusManager = LocalFocusManager.current
    val keyboardController = LocalSoftwareKeyboardController.current
    val searchInteractionSource = remember { MutableInteractionSource() }

    LaunchedEffect(searchInteractionSource) {
        searchInteractionSource.interactions.collect { interaction ->
            if (interaction is PressInteraction.Release) {
                isSearchEditing = true
                keyboardController?.show()
            }
        }
    }

    LaunchedEffect(folders) {
        if (folders.none { it.id == selectedFolderId }) {
            selectedFolderId = folders.firstOrNull()?.id ?: "__all__"
        }
    }

    val selectedFolder = remember(folders, selectedFolderId) {
        folders.firstOrNull { it.id == selectedFolderId } ?: folders.firstOrNull()
    }

    val displayedChannels = remember(channels, favoriteIds, customFolders, selectedFolderId, searchQuery) {
        val q = searchQuery.trim()
        if (q.isNotEmpty()) {
            channels.filter {
                it.name.contains(q, ignoreCase = true) || it.group.contains(q, ignoreCase = true)
            }
        } else {
            when {
                selectedFolderId == "__favorites__" -> channels.filter { it.id in favoriteIds }
                selectedFolderId == "__all__" -> channels
                selectedFolderId.startsWith("custom_") -> {
                    val cf = customFolders.firstOrNull { it.id == selectedFolderId }
                    if (cf == null) emptyList() else channels.filter { it.id in cf.channelIds }
                }
                selectedFolderId.startsWith("group:") -> {
                    val grp = selectedFolderId.removePrefix("group:")
                    channels.filter { it.group.equals(grp, ignoreCase = true) }
                }
                else -> channels
            }
        }
    }

    val firstFolderFocus = remember { FocusRequester() }
    val selectedFolderFocus = remember { FocusRequester() }
    val firstChannelFocus = remember { FocusRequester() }
    val restoreCardFocus = remember { FocusRequester() }
    val menuHomeFocus = remember { FocusRequester() }
    var wasPlayerActive by remember { mutableStateOf(false) }
    var wasBootCoverVisible by remember { mutableStateOf(isBootCoverVisible) }

    LaunchedEffect(isBootCoverVisible) {
        if (wasBootCoverVisible && !isBootCoverVisible) {
            delay(60)
            runCatching { firstFolderFocus.requestFocus() }
        }
        wasBootCoverVisible = isBootCoverVisible
    }

    LaunchedEffect(isPlayerActive) {
        if (wasPlayerActive && !isPlayerActive) {
            delay(60)
            if (restoreFocusChannelId != null && displayedChannels.any { it.id == restoreFocusChannelId }) {
                runCatching { restoreCardFocus.requestFocus() }
            } else {
                runCatching { firstChannelFocus.requestFocus() }
            }
        }
        wasPlayerActive = isPlayerActive
    }

    BackHandler(enabled = searchQuery.isNotEmpty() || isSearchFocused) {
        searchQuery = ""
        isSearchEditing = false
        keyboardController?.hide()
        focusManager.clearFocus()
        runCatching { firstFolderFocus.requestFocus() }
    }

    BackHandler(enabled = isMenuOpen) {
        isMenuOpen = false
        runCatching { firstFolderFocus.requestFocus() }
    }

    BackHandler(enabled = isChannelAreaFocused && !isMenuOpen && searchQuery.isEmpty() && !isSearchFocused) {
        runCatching {
            if (folders.any { it.id == selectedFolderId }) {
                selectedFolderFocus.requestFocus()
            } else {
                firstFolderFocus.requestFocus()
            }
        }
    }

    val contentStartPadding by animateDpAsState(
        targetValue = if (isMenuOpen) 196.dp else 36.dp,
        animationSpec = tween(durationMillis = 200),
        label = "contentPadding"
    )

    Box(
        modifier = Modifier
            .fillMaxSize()
            .background(MaterialTheme.colorScheme.background)
    ) {
        Column(
            modifier = Modifier
                .fillMaxSize()
                .padding(start = contentStartPadding, end = 36.dp, top = 14.dp, bottom = 14.dp)
        ) {
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.spacedBy(16.dp),
                verticalAlignment = Alignment.CenterVertically
            ) {
                if (!isMenuOpen) {
                    Surface(
                        onClick = { isMenuOpen = true },
                        color = MaterialTheme.colorScheme.surfaceContainer,
                        shape = CircleShape
                    ) {
                        Row(
                            modifier = Modifier.padding(horizontal = 14.dp, vertical = 10.dp),
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.spacedBy(8.dp)
                        ) {
                            Icon(
                                imageVector = Icons.Rounded.Menu,
                                contentDescription = "Open Menu",
                                tint = MaterialTheme.colorScheme.onSurfaceVariant,
                                modifier = Modifier.size(18.dp)
                            )
                            Text(
                                text = "Menu",
                                style = MaterialTheme.typography.labelLarge,
                                color = MaterialTheme.colorScheme.onSurfaceVariant
                            )
                        }
                    }
                }

                OutlinedTextField(
                    value = searchQuery,
                    onValueChange = { searchQuery = it },
                    readOnly = !isSearchEditing,
                    interactionSource = searchInteractionSource,
                    placeholder = {
                        Text(
                            text = "Search TV channels...",
                            style = MaterialTheme.typography.bodyMedium,
                            color = MaterialTheme.colorScheme.onSurfaceVariant
                        )
                    },
                    leadingIcon = {
                        Icon(
                            imageVector = Icons.Rounded.Search,
                            contentDescription = "Search",
                            tint = MaterialTheme.colorScheme.onSurfaceVariant
                        )
                    },
                    trailingIcon = {
                        if (searchQuery.isNotEmpty()) {
                            IconButton(
                                onClick = {
                                    searchQuery = ""
                                    isSearchEditing = false
                                    keyboardController?.hide()
                                    focusManager.clearFocus()
                                    runCatching { firstFolderFocus.requestFocus() }
                                }
                            ) {
                                Icon(
                                    imageVector = Icons.Rounded.Close,
                                    contentDescription = "Clear search",
                                    tint = MaterialTheme.colorScheme.onSurfaceVariant
                                )
                            }
                        }
                    },
                    singleLine = true,
                    shape = RoundedCornerShape(28.dp),
                    colors = OutlinedTextFieldDefaults.colors(
                        focusedContainerColor = MaterialTheme.colorScheme.surfaceContainerHigh,
                        unfocusedContainerColor = MaterialTheme.colorScheme.surfaceContainer,
                        focusedBorderColor = MaterialTheme.colorScheme.primary,
                        unfocusedBorderColor = Color.Transparent
                    ),
                    modifier = Modifier
                        .weight(1f)
                        .onFocusChanged {
                            isSearchFocused = it.isFocused
                            if (!it.isFocused) {
                                isSearchEditing = false
                                keyboardController?.hide()
                            }
                        }
                        .onPreviewKeyEvent { keyEvent ->
                            if (keyEvent.type == KeyEventType.KeyDown) {
                                when (keyEvent.key) {
                                    Key.DirectionCenter, Key.Enter, Key.NumPadEnter -> {
                                        if (!isSearchEditing) {
                                            isSearchEditing = true
                                            keyboardController?.show()
                                            true
                                        } else {
                                            false
                                        }
                                    }
                                    Key.Back, Key.Escape -> {
                                        if (isSearchEditing) {
                                            isSearchEditing = false
                                            keyboardController?.hide()
                                            if (searchQuery.isEmpty()) {
                                                focusManager.clearFocus()
                                                runCatching { firstFolderFocus.requestFocus() }
                                            }
                                            true
                                        } else {
                                            searchQuery = ""
                                            focusManager.clearFocus()
                                            runCatching { firstFolderFocus.requestFocus() }
                                            true
                                        }
                                    }
                                    Key.DirectionDown -> {
                                        isSearchEditing = false
                                        keyboardController?.hide()
                                        focusManager.clearFocus()
                                        runCatching { firstFolderFocus.requestFocus() }
                                        true
                                    }
                                    else -> false
                                }
                            } else {
                                false
                            }
                        }
                )

                ClockBadge()
            }
            Spacer(Modifier.height(12.dp))

            // ROW 1: Channel Folders (long-click opens Pin/Reorder/Edit options)
            LazyRow(
                horizontalArrangement = Arrangement.spacedBy(14.dp),
                contentPadding = PaddingValues(horizontal = 10.dp, vertical = 6.dp)
            ) {
                itemsIndexed(folders, key = { _, folder -> folder.id }) { index, folder ->
                    val isSelected = folder.id == selectedFolderId
                    FolderCard(
                        folder = folder,
                        isSelected = isSelected,
                        modifier = Modifier
                            .then(
                                if (index == 0) {
                                    Modifier
                                        .focusRequester(firstFolderFocus)
                                        .onPreviewKeyEvent { keyEvent ->
                                            if (keyEvent.type == KeyEventType.KeyDown &&
                                                keyEvent.key == Key.DirectionLeft
                                            ) {
                                                isMenuOpen = true
                                                true
                                            } else {
                                                false
                                            }
                                        }
                                } else {
                                    Modifier
                                }
                            )
                            .then(
                                if (isSelected) Modifier.focusRequester(selectedFolderFocus) else Modifier
                            )
                            .focusProperties {
                                down = firstChannelFocus
                            },
                        onFocused = { selectedFolderId = folder.id },
                        onClick = {
                            searchQuery = ""
                            focusManager.clearFocus()
                            selectedFolderId = folder.id
                            runCatching { firstChannelFocus.requestFocus() }
                        },
                        onLongClick = {
                            folderActionTarget = folder
                        }
                    )
                }
            }

            Spacer(Modifier.height(14.dp))

            Row(
                modifier = Modifier
                    .fillMaxWidth()
                    .padding(horizontal = 4.dp),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically
            ) {
                Text(
                    text = if (searchQuery.isNotBlank()) "Search: \"$searchQuery\"" else (selectedFolder?.title ?: "Channels"),
                    style = MaterialTheme.typography.headlineMedium,
                    color = MaterialTheme.colorScheme.onSurface
                )
                if (!isLoading && errorMessage.isNullOrBlank()) {
                    Text(
                        text = "${displayedChannels.size} channels",
                        style = MaterialTheme.typography.bodyMedium,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                }
            }

            Spacer(Modifier.height(10.dp))

            when {
                isLoading -> {
                    Box(
                        modifier = Modifier
                            .fillMaxWidth()
                            .weight(1f),
                        contentAlignment = Alignment.Center
                    ) {
                        CircularProgressIndicator(
                            color = MaterialTheme.colorScheme.primary,
                            modifier = Modifier.size(48.dp)
                        )
                    }
                }

                !errorMessage.isNullOrBlank() -> {
                    Box(
                        modifier = Modifier
                            .fillMaxWidth()
                            .weight(1f),
                        contentAlignment = Alignment.Center
                    ) {
                        Text(
                            text = errorMessage,
                            style = MaterialTheme.typography.titleMedium,
                            color = MaterialTheme.colorScheme.error
                        )
                    }
                }

                displayedChannels.isEmpty() -> {
                    Box(
                        modifier = Modifier
                            .fillMaxWidth()
                            .weight(1f),
                        contentAlignment = Alignment.Center
                    ) {
                        Text(
                            text = "No channels in this folder yet",
                            style = MaterialTheme.typography.titleMedium,
                            color = MaterialTheme.colorScheme.onSurfaceVariant
                        )
                    }
                }

                else -> {
                    val gridState = rememberLazyGridState()
                    LazyVerticalGrid(
                        state = gridState,
                        columns = GridCells.Adaptive(minSize = 185.dp),
                        horizontalArrangement = Arrangement.spacedBy(16.dp),
                        verticalArrangement = Arrangement.spacedBy(16.dp),
                        contentPadding = PaddingValues(horizontal = 12.dp, vertical = 10.dp),
                        modifier = Modifier
                            .fillMaxWidth()
                            .weight(1f)
                            .onFocusChanged { isChannelAreaFocused = it.hasFocus }
                    ) {
                        gridItemsIndexed(
                            displayedChannels,
                            key = { _, ch -> "${selectedFolderId}_${ch.id}" }
                        ) { index, channel ->
                            ChannelPosterCard(
                                channel = channel,
                                isFavorite = channel.id in favoriteIds,
                                hasCustomM3u = channel.id in customChannelUrls,
                                epgMap = epgMap,
                                modifier = Modifier
                                    .then(
                                        if (channel.id == restoreFocusChannelId) {
                                            Modifier.focusRequester(restoreCardFocus)
                                        } else {
                                            Modifier
                                        }
                                    )
                                    .then(
                                        if (index == 0) {
                                            Modifier
                                                .focusRequester(firstChannelFocus)
                                                .onPreviewKeyEvent { keyEvent ->
                                                    if (keyEvent.type == KeyEventType.KeyDown &&
                                                        keyEvent.key == Key.DirectionLeft
                                                    ) {
                                                        isMenuOpen = true
                                                        true
                                                    } else {
                                                        false
                                                    }
                                                }
                                        } else {
                                            Modifier
                                        }
                                    )
                                    .focusProperties {
                                        val isTopRow = gridState.layoutInfo.visibleItemsInfo
                                            .firstOrNull { it.index == index }
                                            ?.row == 0
                                        if (isTopRow) {
                                            up = if (folders.any { it.id == selectedFolderId }) selectedFolderFocus else firstFolderFocus
                                        }
                                    },
                                onClick = { onChannelClick(channel, displayedChannels) },
                                onLongClick = { channelActionTarget = channel }
                            )
                        }
                    }
                }
            }
        }

        AnimatedVisibility(
            visible = isMenuOpen,
            enter = slideInHorizontally(initialOffsetX = { -it }) + fadeIn(tween(180)),
            exit = slideOutHorizontally(targetOffsetX = { -it }) + fadeOut(tween(180)),
            modifier = Modifier
                .align(Alignment.TopStart)
                .padding(start = 20.dp, top = 20.dp, bottom = 24.dp)
        ) {
            Column(
                modifier = Modifier
                    .fillMaxHeight()
                    .width(156.dp),
                horizontalAlignment = Alignment.CenterHorizontally
            ) {
                Image(
                    painter = painterResource(id = R.drawable.app_logo),
                    contentDescription = "SimpleIPTV",
                    contentScale = ContentScale.Fit,
                    modifier = Modifier
                        .fillMaxWidth()
                        .height(56.dp)
                        .clip(RoundedCornerShape(14.dp))
                )
                Spacer(Modifier.weight(1f))
                FloatingMenuPillBar(
                    firstItemFocus = menuHomeFocus,
                    exitTargetFocus = firstFolderFocus,
                    onDismissMenu = {
                        isMenuOpen = false
                        runCatching { firstFolderFocus.requestFocus() }
                    },
                    onSelectAll = {
                        searchQuery = ""
                        focusManager.clearFocus()
                        selectedFolderId = "__all__"
                        isMenuOpen = false
                        runCatching { firstFolderFocus.requestFocus() }
                    },
                    onSelectFavorites = {
                        searchQuery = ""
                        focusManager.clearFocus()
                        if (favoriteIds.isNotEmpty()) {
                            selectedFolderId = "__favorites__"
                        }
                        isMenuOpen = false
                        runCatching { firstFolderFocus.requestFocus() }
                    },
                    onCreateFolder = {
                        isMenuOpen = false
                        showCreateFolder = true
                    },
                    onRefresh = {
                        isMenuOpen = false
                        onRefresh()
                        runCatching { firstFolderFocus.requestFocus() }
                    },
                    onOpenLogger = {
                        isMenuOpen = false
                        showLogger = true
                    },
                    onOpenSettings = {
                        isMenuOpen = false
                        showSettings = true
                    }
                )
                Spacer(Modifier.weight(1f))
            }
        }

        // 1. Create Folder Dialog with Channel Search + Expandable Channel Folder Directory
        if (showCreateFolder) {
            CreateFolderDialog(
                channels = channels,
                onDismiss = {
                    showCreateFolder = false
                    runCatching { firstFolderFocus.requestFocus() }
                },
                onCreate = { name, iconKey, selectedIds ->
                    onCreateFolder(name, iconKey, selectedIds)
                    showCreateFolder = false
                    runCatching { firstFolderFocus.requestFocus() }
                },
                onOpenEditFolders = {
                    showCreateFolder = false
                    showManageFolders = true
                }
            )
        }

        // 2. Hold on Channel -> Action Popup (Favorites / Add to Folder / Insert Custom M3U)
        val actionChannel = channelActionTarget
        if (actionChannel != null) {
            ChannelHoldActionDialog(
                channel = actionChannel,
                isFavorite = actionChannel.id in favoriteIds,
                hasCustomM3u = actionChannel.id in customChannelUrls,
                currentCustomM3u = customChannelUrls[actionChannel.id] ?: "",
                customFolders = customFolders,
                onDismiss = { channelActionTarget = null },
                onToggleFavorite = {
                    onToggleFavorite(actionChannel)
                    channelActionTarget = null
                },
                onAddToFolder = { folderId ->
                    onAddChannelToFolder(folderId, actionChannel.id)
                    channelActionTarget = null
                },
                onSaveCustomM3u = { newUrl ->
                    onSetCustomChannelUrl(actionChannel.id, newUrl)
                    channelActionTarget = null
                },
                onCreateNewFolder = {
                    channelActionTarget = null
                    showCreateFolder = true
                }
            )
        }

        // 3. Hold on Folder -> Pin / Unpin / Reorder Pinned / Edit Folder
        val actionFolder = folderActionTarget
        if (actionFolder != null) {
            FolderHoldActionDialog(
                folder = actionFolder,
                hasPinnedFolders = folders.any { it.isPinned },
                onDismiss = { folderActionTarget = null },
                onTogglePin = {
                    onTogglePinFolder(actionFolder.id)
                    folderActionTarget = null
                },
                onReorderPinned = {
                    folderActionTarget = null
                    showReorderPinnedFolders = true
                },
                onEditCustomFolder = {
                    folderActionTarget = null
                    directEditingFolder = customFolders.firstOrNull { it.id == actionFolder.id }
                },
                onManageFolders = {
                    folderActionTarget = null
                    showManageFolders = true
                }
            )
        }

        // 4. Reorder Pinned Folders Popup
        if (showReorderPinnedFolders) {
            val pinnedFoldersList = remember(folders) { folders.filter { it.isPinned } }
            ReorderPinnedFoldersDialog(
                pinnedFolders = pinnedFoldersList,
                onDismiss = {
                    showReorderPinnedFolders = false
                    runCatching { firstFolderFocus.requestFocus() }
                },
                onSaveOrder = { orderedIds ->
                    onSavePinnedFolderOrder(orderedIds)
                    showReorderPinnedFolders = false
                    runCatching { firstFolderFocus.requestFocus() }
                }
            )
        }

        // 5. Hold on Custom Folder -> Direct Customize Folder Dialog
        val directFolder = directEditingFolder
        if (directFolder != null) {
            EditSingleFolderDialog(
                folder = directFolder,
                allChannels = channels,
                onDismiss = { directEditingFolder = null },
                onSave = { newName, newIds ->
                    onUpdateFolder(directFolder.id, newName, newIds)
                    directEditingFolder = null
                },
                onDeleteFolder = {
                    onDeleteFolder(directFolder.id)
                    directEditingFolder = null
                }
            )
        }

        if (showManageFolders) {
            ManageFoldersDialog(
                customFolders = customFolders,
                allChannels = channels,
                onDismiss = {
                    showManageFolders = false
                    runCatching { firstFolderFocus.requestFocus() }
                },
                onUpdateFolder = onUpdateFolder,
                onDeleteFolder = onDeleteFolder
            )
        }

        if (showSettings) {
            SettingsDialog(
                initialPlaylistUrl = playlistUrl,
                initialEpgUrl = epgUrl,
                initialAutoPlay = autoPlayLast,
                onDismiss = {
                    showSettings = false
                    runCatching { firstFolderFocus.requestFocus() }
                },
                onSave = { newPlaylist, newEpg, newAutoPlay ->
                    onSaveSettings(newPlaylist, newEpg, newAutoPlay)
                    showSettings = false
                    runCatching { firstFolderFocus.requestFocus() }
                },
                onReset = {
                    onResetApp()
                    selectedFolderId = "__all__"
                    showSettings = false
                    runCatching { firstFolderFocus.requestFocus() }
                }
            )
        }

        if (showLogger) {
            StreamLogsDialog(
                onDismiss = {
                    showLogger = false
                    runCatching { firstFolderFocus.requestFocus() }
                },
                onClear = { StreamLogger.clear(homeContext) }
            )
        }
    }
}

@OptIn(ExperimentalTvMaterial3Api::class)
@Composable
private fun FolderCard(
    folder: FolderItem,
    isSelected: Boolean,
    modifier: Modifier = Modifier,
    onFocused: () -> Unit,
    onClick: () -> Unit,
    onLongClick: () -> Unit
) {
    var isFocused by remember { mutableStateOf(false) }

    Card(
        onClick = onClick,
        onLongClick = onLongClick,
        modifier = modifier
            .size(width = 120.dp, height = 96.dp)
            .onFocusChanged { state ->
                isFocused = state.isFocused
                if (state.isFocused) onFocused()
            },
        colors = CardDefaults.colors(
            containerColor = if (isSelected) MaterialTheme.colorScheme.primaryContainer else MaterialTheme.colorScheme.surfaceContainer,
            contentColor = MaterialTheme.colorScheme.onSurface
        ),
        border = CardDefaults.border(
            focusedBorder = Border(
                border = BorderStroke(2.5.dp, MaterialTheme.colorScheme.primary),
                shape = RoundedCornerShape(20.dp)
            )
        ),
        scale = CardDefaults.scale(focusedScale = 1.06f),
        shape = CardDefaults.shape(RoundedCornerShape(20.dp))
    ) {
        Box(modifier = Modifier.fillMaxSize()) {
            if (folder.isPinned) {
                Icon(
                    imageVector = Icons.Rounded.PushPin,
                    contentDescription = "Pinned",
                    tint = if (isFocused || isSelected) MaterialTheme.colorScheme.onPrimaryContainer else AccentGold,
                    modifier = Modifier
                        .align(Alignment.TopEnd)
                        .padding(top = 8.dp, end = 8.dp)
                        .size(14.dp)
                )
            }
            Column(
                modifier = Modifier
                    .fillMaxSize()
                    .padding(12.dp),
                horizontalAlignment = Alignment.CenterHorizontally,
                verticalArrangement = Arrangement.Center
            ) {
                Icon(
                    imageVector = folder.icon,
                    contentDescription = folder.title,
                    tint = if (isFocused || isSelected) MaterialTheme.colorScheme.onPrimaryContainer else folder.accentColor,
                    modifier = Modifier.size(44.dp)
                )
                Spacer(Modifier.height(8.dp))
                Text(
                    text = folder.title,
                    style = MaterialTheme.typography.labelLarge,
                    color = if (isSelected) MaterialTheme.colorScheme.onPrimaryContainer else MaterialTheme.colorScheme.onSurface,
                    maxLines = 1,
                    overflow = TextOverflow.Ellipsis,
                    textAlign = TextAlign.Center
                )
            }
        }
    }
}

@OptIn(ExperimentalTvMaterial3Api::class)
@Composable
private fun ChannelPosterCard(
    channel: Channel,
    isFavorite: Boolean,
    hasCustomM3u: Boolean = false,
    epgMap: Map<String, List<EpgProgram>>,
    modifier: Modifier = Modifier,
    onClick: () -> Unit,
    onLongClick: () -> Unit
) {
    val nowNext = remember(epgMap, channel.id) { EpgParser.getNowNext(epgMap, channel) }
    val timeFormat = remember { SimpleDateFormat("HH:mm", Locale.getDefault()) }

    Card(
        onClick = onClick,
        onLongClick = onLongClick,
        modifier = modifier
            .fillMaxWidth()
            .height(218.dp),
        colors = CardDefaults.colors(
            containerColor = MaterialTheme.colorScheme.surfaceContainer,
            contentColor = MaterialTheme.colorScheme.onSurface
        ),
        border = CardDefaults.border(
            focusedBorder = Border(
                border = BorderStroke(2.5.dp, MaterialTheme.colorScheme.primary),
                shape = RoundedCornerShape(20.dp)
            )
        ),
        scale = CardDefaults.scale(focusedScale = 1.05f),
        shape = CardDefaults.shape(RoundedCornerShape(20.dp))
    ) {
        Box(
            modifier = Modifier
                .fillMaxSize()
                .padding(12.dp)
        ) {
            Row(
                modifier = Modifier.align(Alignment.TopEnd),
                horizontalArrangement = Arrangement.spacedBy(6.dp),
                verticalAlignment = Alignment.CenterVertically
            ) {
                if (hasCustomM3u) {
                    Icon(
                        imageVector = Icons.Rounded.Link,
                        contentDescription = "Custom M3U",
                        tint = MaterialTheme.colorScheme.primary,
                        modifier = Modifier.size(18.dp)
                    )
                }
                Icon(
                    imageVector = if (isFavorite) Icons.Filled.Star else Icons.Outlined.StarBorder,
                    contentDescription = "Favorite",
                    tint = if (isFavorite) AccentGold else MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.5f),
                    modifier = Modifier.size(20.dp)
                )
            }

            Column(
                modifier = Modifier.fillMaxSize(),
                horizontalAlignment = Alignment.CenterHorizontally,
                verticalArrangement = Arrangement.SpaceBetween
            ) {
                Spacer(Modifier.height(6.dp))

                if (!channel.logoUrl.isNullOrBlank()) {
                    Box(
                        modifier = Modifier
                            .size(88.dp)
                            .clip(RoundedCornerShape(18.dp))
                            .background(MaterialTheme.colorScheme.surfaceContainerHigh)
                            .padding(8.dp),
                        contentAlignment = Alignment.Center
                    ) {
                        AsyncImage(
                            model = channel.logoUrl,
                            contentDescription = channel.name,
                            modifier = Modifier.fillMaxSize(),
                            contentScale = ContentScale.Fit
                        )
                    }
                } else {
                    Box(
                        modifier = Modifier
                            .size(88.dp)
                            .clip(RoundedCornerShape(18.dp))
                            .background(MaterialTheme.colorScheme.surfaceContainerHigh),
                        contentAlignment = Alignment.Center
                    ) {
                        Text(
                            text = channel.name
                                .split(" ")
                                .filter { it.isNotBlank() }
                                .take(2)
                                .joinToString("") { it.take(1).uppercase() }
                                .ifBlank { channel.name.take(3).uppercase() },
                            style = MaterialTheme.typography.headlineMedium,
                            color = MaterialTheme.colorScheme.primary
                        )
                    }
                }

                Column(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalAlignment = Alignment.CenterHorizontally
                ) {
                    Text(
                        text = channel.name,
                        style = MaterialTheme.typography.titleSmall,
                        color = MaterialTheme.colorScheme.onSurface,
                        maxLines = 2,
                        overflow = TextOverflow.Ellipsis,
                        textAlign = TextAlign.Center
                    )
                    Spacer(Modifier.height(4.dp))
                    val subText = nowNext.now?.let {
                        "${timeFormat.format(Date(it.startTimeMs))} · ${it.title}"
                    } ?: channel.group
                    Text(
                        text = subText,
                        style = MaterialTheme.typography.bodySmall,
                        color = MaterialTheme.colorScheme.onSurfaceVariant,
                        maxLines = 1,
                        overflow = TextOverflow.Ellipsis,
                        textAlign = TextAlign.Center
                    )
                }
            }
        }
    }
}

@Composable
private fun ClockBadge(compact: Boolean = false) {
    var currentTimeText by remember { mutableStateOf("") }
    var currentDateText by remember { mutableStateOf("") }

    LaunchedEffect(Unit) {
        val timeFmt = SimpleDateFormat("hh:mm a", Locale.getDefault())
        val dateFmt = SimpleDateFormat("EEE, d MMM", Locale.getDefault())
        while (true) {
            val now = Date()
            currentTimeText = timeFmt.format(now)
            currentDateText = dateFmt.format(now)
            delay(15_000)
        }
    }

    if (compact) {
        Column(horizontalAlignment = Alignment.CenterHorizontally) {
            Text(
                text = currentTimeText,
                style = MaterialTheme.typography.titleSmall,
                color = MaterialTheme.colorScheme.onSurface
            )
            Text(
                text = currentDateText,
                style = MaterialTheme.typography.bodySmall,
                color = MaterialTheme.colorScheme.onSurfaceVariant
            )
        }
    } else {
        Surface(
            color = MaterialTheme.colorScheme.surfaceContainer,
            shape = RoundedCornerShape(20.dp)
        ) {
            Row(
                modifier = Modifier.padding(horizontal = 14.dp, vertical = 10.dp),
                verticalAlignment = Alignment.CenterVertically,
                horizontalArrangement = Arrangement.spacedBy(8.dp)
            ) {
                Icon(
                    imageVector = Icons.Rounded.Schedule,
                    contentDescription = "Clock",
                    tint = MaterialTheme.colorScheme.primary,
                    modifier = Modifier.size(18.dp)
                )
                Text(
                    text = "$currentTimeText · $currentDateText",
                    style = MaterialTheme.typography.titleSmall,
                    color = MaterialTheme.colorScheme.onSurface
                )
            }
        }
    }
}

@Composable
private fun FloatingMenuPillBar(
    firstItemFocus: FocusRequester,
    exitTargetFocus: FocusRequester,
    onDismissMenu: () -> Unit,
    onSelectAll: () -> Unit,
    onSelectFavorites: () -> Unit,
    onCreateFolder: () -> Unit,
    onRefresh: () -> Unit,
    onOpenLogger: () -> Unit,
    onOpenSettings: () -> Unit
) {
    val favFocus = remember { FocusRequester() }
    val folderFocus = remember { FocusRequester() }
    val reloadFocus = remember { FocusRequester() }
    val loggerFocus = remember { FocusRequester() }
    val settingsFocus = remember { FocusRequester() }

    LaunchedEffect(Unit) {
        runCatching { firstItemFocus.requestFocus() }
    }

    Surface(
        color = MaterialTheme.colorScheme.surfaceContainerHigh,
        shape = RoundedCornerShape(28.dp),
        modifier = Modifier
            .width(156.dp)
            .onPreviewKeyEvent { keyEvent ->
                if (keyEvent.type == KeyEventType.KeyDown &&
                    (keyEvent.key == Key.DirectionRight || keyEvent.key == Key.Back)
                ) {
                    onDismissMenu()
                    true
                } else {
                    false
                }
            }
    ) {
        Column(
            modifier = Modifier.padding(vertical = 14.dp, horizontal = 10.dp),
            verticalArrangement = Arrangement.spacedBy(8.dp),
            horizontalAlignment = Alignment.CenterHorizontally
        ) {
            PillMenuItem(
                icon = Icons.Rounded.Home,
                label = "Home",
                modifier = Modifier
                    .focusRequester(firstItemFocus)
                    .focusProperties {
                        up = firstItemFocus
                        down = favFocus
                        left = firstItemFocus
                        right = exitTargetFocus
                    },
                onClick = onSelectAll
            )
            PillMenuItem(
                icon = Icons.Rounded.Star,
                label = "Favorites",
                modifier = Modifier
                    .focusRequester(favFocus)
                    .focusProperties {
                        up = firstItemFocus
                        down = folderFocus
                        left = favFocus
                        right = exitTargetFocus
                    },
                onClick = onSelectFavorites
            )
            PillMenuItem(
                icon = Icons.Rounded.CreateNewFolder,
                label = "Folder",
                modifier = Modifier
                    .focusRequester(folderFocus)
                    .focusProperties {
                        up = favFocus
                        down = reloadFocus
                        left = folderFocus
                        right = exitTargetFocus
                    },
                onClick = onCreateFolder
            )
            PillMenuItem(
                icon = Icons.Rounded.Refresh,
                label = "Reload",
                modifier = Modifier
                    .focusRequester(reloadFocus)
                    .focusProperties {
                        up = folderFocus
                        down = loggerFocus
                        left = reloadFocus
                        right = exitTargetFocus
                    },
                onClick = onRefresh
            )
            PillMenuItem(
                icon = Icons.Rounded.Terminal,
                label = "Logger",
                modifier = Modifier
                    .focusRequester(loggerFocus)
                    .focusProperties {
                        up = reloadFocus
                        down = settingsFocus
                        left = loggerFocus
                        right = exitTargetFocus
                    },
                onClick = onOpenLogger
            )
            PillMenuItem(
                icon = Icons.Rounded.Settings,
                label = "Settings",
                modifier = Modifier
                    .focusRequester(settingsFocus)
                    .focusProperties {
                        up = loggerFocus
                        down = settingsFocus
                        left = settingsFocus
                        right = exitTargetFocus
                    },
                onClick = onOpenSettings
            )
        }
    }
}

@OptIn(ExperimentalTvMaterial3Api::class)
@Composable
private fun PillMenuItem(
    icon: ImageVector,
    label: String,
    modifier: Modifier = Modifier,
    onClick: () -> Unit
) {
    var isFocused by remember { mutableStateOf(false) }

    Card(
        onClick = onClick,
        modifier = modifier
            .fillMaxWidth()
            .onFocusChanged { isFocused = it.isFocused },
        colors = CardDefaults.colors(
            containerColor = Color.Transparent,
            focusedContainerColor = MaterialTheme.colorScheme.primary,
            contentColor = MaterialTheme.colorScheme.onSurface,
            focusedContentColor = MaterialTheme.colorScheme.onPrimary
        ),
        shape = CardDefaults.shape(CircleShape),
        scale = CardDefaults.scale(focusedScale = 1.03f)
    ) {
        Row(
            modifier = Modifier
                .fillMaxWidth()
                .padding(horizontal = 12.dp, vertical = 10.dp),
            verticalAlignment = Alignment.CenterVertically
        ) {
            Icon(
                imageVector = icon,
                contentDescription = label,
                tint = if (isFocused) MaterialTheme.colorScheme.onPrimary else MaterialTheme.colorScheme.onSurface,
                modifier = Modifier.size(18.dp)
            )
            Spacer(Modifier.width(10.dp))
            Text(
                text = label,
                style = MaterialTheme.typography.labelLarge,
                color = if (isFocused) MaterialTheme.colorScheme.onPrimary else MaterialTheme.colorScheme.onSurface,
                maxLines = 1
            )
        }
    }
}

@Composable
private fun CreateFolderDialog(
    channels: List<Channel>,
    onDismiss: () -> Unit,
    onCreate: (String, String, Set<String>) -> Unit,
    onOpenEditFolders: () -> Unit
) {
    var folderName by remember { mutableStateOf("") }
    var selectedIconKey by remember { mutableStateOf("folder") }
    var channelSearch by remember { mutableStateOf("") }
    var selectedChannelIds by remember { mutableStateOf<Set<String>>(emptySet()) }
    var expandedGroups by remember { mutableStateOf<Set<String>>(emptySet()) }

    val grouped = remember(channels, channelSearch) {
        val q = channelSearch.trim()
        val filtered = if (q.isEmpty()) channels else {
            channels.filter {
                it.name.contains(q, ignoreCase = true) || it.group.contains(q, ignoreCase = true)
            }
        }
        filtered.groupBy { it.group }.toSortedMap()
    }

    AlertDialog(
        onDismissRequest = onDismiss,
        containerColor = MaterialTheme.colorScheme.surfaceContainerHigh,
        titleContentColor = MaterialTheme.colorScheme.onSurface,
        textContentColor = MaterialTheme.colorScheme.onSurface,
        title = {
            Row(
                modifier = Modifier.fillMaxWidth(),
                horizontalArrangement = Arrangement.SpaceBetween,
                verticalAlignment = Alignment.CenterVertically
            ) {
                Text("Create Folder", style = MaterialTheme.typography.headlineMedium)
                TextButton(onClick = onOpenEditFolders) {
                    Text(
                        text = "Edit Folders",
                        color = MaterialTheme.colorScheme.primary,
                        style = MaterialTheme.typography.labelLarge
                    )
                }
            }
        },
        text = {
            Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                OutlinedTextField(
                    value = folderName,
                    onValueChange = { folderName = it },
                    label = { Text("Folder Name") },
                    singleLine = true,
                    modifier = Modifier.fillMaxWidth()
                )

                // Search box directly under Folder Name
                OutlinedTextField(
                    value = channelSearch,
                    onValueChange = { channelSearch = it },
                    label = { Text("Search TV channel name...") },
                    leadingIcon = {
                        Icon(Icons.Rounded.Search, contentDescription = null)
                    },
                    trailingIcon = {
                        if (channelSearch.isNotEmpty()) {
                            IconButton(onClick = { channelSearch = "" }) {
                                Icon(Icons.Rounded.Close, contentDescription = "Clear")
                            }
                        }
                    },
                    singleLine = true,
                    modifier = Modifier.fillMaxWidth()
                )

                LazyRow(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                    items(folderIconOptions) { (key, icon) ->
                        val isPicked = key == selectedIconKey
                        Surface(
                            onClick = { selectedIconKey = key },
                            color = if (isPicked) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.surfaceContainer,
                            shape = RoundedCornerShape(12.dp)
                        ) {
                            Icon(
                                imageVector = icon,
                                contentDescription = key,
                                tint = if (isPicked) MaterialTheme.colorScheme.onPrimary else MaterialTheme.colorScheme.onSurface,
                                modifier = Modifier.padding(8.dp).size(20.dp)
                            )
                        }
                    }
                }

                // Channel Folder Directory (Expandable M3U folders containing channels)
                Text(
                    text = "Channel Folders (${selectedChannelIds.size} selected)",
                    style = MaterialTheme.typography.labelLarge,
                    color = MaterialTheme.colorScheme.primary
                )

                LazyColumn(
                    modifier = Modifier
                        .fillMaxWidth()
                        .heightIn(max = 220.dp),
                    verticalArrangement = Arrangement.spacedBy(6.dp)
                ) {
                    grouped.forEach { (groupName, groupChannels) ->
                        val isExpanded = channelSearch.isNotBlank() || groupName in expandedGroups
                        item(key = "dir_folder_$groupName") {
                            Surface(
                                onClick = {
                                    expandedGroups = if (groupName in expandedGroups) {
                                        expandedGroups - groupName
                                    } else {
                                        expandedGroups + groupName
                                    }
                                },
                                color = MaterialTheme.colorScheme.surfaceContainer,
                                shape = RoundedCornerShape(12.dp),
                                modifier = Modifier.fillMaxWidth()
                            ) {
                                Row(
                                    modifier = Modifier
                                        .fillMaxWidth()
                                        .padding(horizontal = 12.dp, vertical = 10.dp),
                                    verticalAlignment = Alignment.CenterVertically,
                                    horizontalArrangement = Arrangement.SpaceBetween
                                ) {
                                    Row(
                                        verticalAlignment = Alignment.CenterVertically,
                                        horizontalArrangement = Arrangement.spacedBy(10.dp)
                                    ) {
                                        Icon(
                                            imageVector = if (isExpanded) Icons.Rounded.FolderOpen else Icons.Rounded.Folder,
                                            contentDescription = null,
                                            tint = MaterialTheme.colorScheme.primary,
                                            modifier = Modifier.size(20.dp)
                                        )
                                        Text(
                                            text = "$groupName (${groupChannels.size})",
                                            style = MaterialTheme.typography.titleSmall,
                                            color = MaterialTheme.colorScheme.onSurface
                                        )
                                    }
                                    Icon(
                                        imageVector = if (isExpanded) Icons.Rounded.ExpandLess else Icons.Rounded.ExpandMore,
                                        contentDescription = null,
                                        tint = MaterialTheme.colorScheme.onSurfaceVariant
                                    )
                                }
                            }
                        }

                        if (isExpanded) {
                            items(groupChannels, key = { "dir_ch_${groupName}_${it.id}" }) { ch ->
                                val checked = ch.id in selectedChannelIds
                                Row(
                                    modifier = Modifier
                                        .fillMaxWidth()
                                        .padding(start = 16.dp)
                                        .clip(RoundedCornerShape(10.dp))
                                        .clickable {
                                            selectedChannelIds = if (checked) {
                                                selectedChannelIds - ch.id
                                            } else {
                                                selectedChannelIds + ch.id
                                            }
                                        }
                                        .padding(horizontal = 8.dp, vertical = 4.dp),
                                    verticalAlignment = Alignment.CenterVertically
                                ) {
                                    Checkbox(
                                        checked = checked,
                                        onCheckedChange = {
                                            selectedChannelIds = if (checked) {
                                                selectedChannelIds - ch.id
                                            } else {
                                                selectedChannelIds + ch.id
                                            }
                                        }
                                    )
                                    Spacer(Modifier.width(8.dp))
                                    Text(
                                        text = ch.name,
                                        style = MaterialTheme.typography.bodyMedium,
                                        color = MaterialTheme.colorScheme.onSurface,
                                        maxLines = 1,
                                        overflow = TextOverflow.Ellipsis
                                    )
                                }
                            }
                        }
                    }
                }
            }
        },
        confirmButton = {
            Button(
                onClick = { onCreate(folderName, selectedIconKey, selectedChannelIds) },
                enabled = folderName.isNotBlank()
            ) {
                Text("Create")
            }
        },
        dismissButton = {
            TextButton(onClick = onDismiss) {
                Text("Cancel")
            }
        }
    )
}

@Composable
private fun ChannelHoldActionDialog(
    channel: Channel,
    isFavorite: Boolean,
    hasCustomM3u: Boolean,
    currentCustomM3u: String,
    customFolders: List<CustomFolder>,
    onDismiss: () -> Unit,
    onToggleFavorite: () -> Unit,
    onAddToFolder: (folderId: String) -> Unit,
    onSaveCustomM3u: (customUrl: String) -> Unit,
    onCreateNewFolder: () -> Unit
) {
    var pickingFolder by remember { mutableStateOf(false) }
    var editingCustomM3u by remember { mutableStateOf(false) }
    var customM3uInput by remember(channel.id, currentCustomM3u) { mutableStateOf(currentCustomM3u) }
    var allowActions by remember { mutableStateOf(false) }
    val firstOptionFocus = remember { FocusRequester() }

    LaunchedEffect(Unit) {
        delay(150)
        runCatching { firstOptionFocus.requestFocus() }
        delay(350)
        allowActions = true
    }

    AlertDialog(
        onDismissRequest = {
            if (allowActions) onDismiss()
        },
        properties = DialogProperties(dismissOnClickOutside = false, dismissOnBackPress = true),
        containerColor = MaterialTheme.colorScheme.surfaceContainerHigh,
        titleContentColor = MaterialTheme.colorScheme.onSurface,
        textContentColor = MaterialTheme.colorScheme.onSurface,
        title = {
            Text(
                text = when {
                    pickingFolder -> "Add \"${channel.name}\" to Folder"
                    editingCustomM3u -> "Custom M3U · ${channel.name}"
                    else -> channel.name
                },
                style = MaterialTheme.typography.titleLarge
            )
        },
        text = {
            when {
                editingCustomM3u -> {
                    Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                        Text(
                            text = "Enter a custom stream / M3U URL to override this channel when the default stream errors.",
                            style = MaterialTheme.typography.bodySmall,
                            color = MaterialTheme.colorScheme.onSurfaceVariant
                        )
                        OutlinedTextField(
                            value = customM3uInput,
                            onValueChange = { customM3uInput = it },
                            label = { Text("Custom M3U / Stream URL") },
                            placeholder = { Text("https://.../stream.m3u8") },
                            textStyle = TextStyle(fontFamily = AppMonoFontFamily, fontSize = 13.sp),
                            singleLine = true,
                            modifier = Modifier.fillMaxWidth()
                        )
                    }
                }
                !pickingFolder -> {
                    Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                        Surface(
                            onClick = { if (allowActions) onToggleFavorite() },
                            color = MaterialTheme.colorScheme.surfaceContainer,
                            shape = RoundedCornerShape(14.dp),
                            modifier = Modifier
                                .fillMaxWidth()
                                .focusRequester(firstOptionFocus)
                        ) {
                            Row(
                                modifier = Modifier.padding(14.dp),
                                verticalAlignment = Alignment.CenterVertically,
                                horizontalArrangement = Arrangement.spacedBy(12.dp)
                            ) {
                                Icon(
                                    imageVector = if (isFavorite) Icons.Filled.Star else Icons.Outlined.StarBorder,
                                    contentDescription = null,
                                    tint = AccentGold
                                )
                                Text(
                                    text = if (isFavorite) "Remove from Favorites" else "Add to Favorites",
                                    style = MaterialTheme.typography.titleSmall
                                )
                            }
                        }

                        Surface(
                            onClick = { if (allowActions) pickingFolder = true },
                            color = MaterialTheme.colorScheme.surfaceContainer,
                            shape = RoundedCornerShape(14.dp),
                            modifier = Modifier.fillMaxWidth()
                        ) {
                            Row(
                                modifier = Modifier.padding(14.dp),
                                verticalAlignment = Alignment.CenterVertically,
                                horizontalArrangement = Arrangement.spacedBy(12.dp)
                            ) {
                                Icon(
                                    imageVector = Icons.Rounded.CreateNewFolder,
                                    contentDescription = null,
                                    tint = MaterialTheme.colorScheme.primary
                                )
                                Text(
                                    text = "Add to Folder",
                                    style = MaterialTheme.typography.titleSmall
                                )
                            }
                        }

                        Surface(
                            onClick = { if (allowActions) editingCustomM3u = true },
                            color = MaterialTheme.colorScheme.surfaceContainer,
                            shape = RoundedCornerShape(14.dp),
                            modifier = Modifier.fillMaxWidth()
                        ) {
                            Row(
                                modifier = Modifier.padding(14.dp),
                                verticalAlignment = Alignment.CenterVertically,
                                horizontalArrangement = Arrangement.spacedBy(12.dp)
                            ) {
                                Icon(
                                    imageVector = Icons.Rounded.Link,
                                    contentDescription = null,
                                    tint = if (hasCustomM3u) AccentGold else MaterialTheme.colorScheme.primary
                                )
                                Text(
                                    text = if (hasCustomM3u) "Edit Custom M3U (Active)" else "Insert Custom M3U",
                                    style = MaterialTheme.typography.titleSmall
                                )
                            }
                        }
                    }
                }
                else -> {
                    if (customFolders.isEmpty()) {
                        Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                            Text(
                                text = "No custom folders created yet.",
                                style = MaterialTheme.typography.bodyMedium,
                                color = MaterialTheme.colorScheme.onSurfaceVariant
                            )
                            Button(onClick = onCreateNewFolder, modifier = Modifier.fillMaxWidth()) {
                                Text("Create Folder")
                            }
                        }
                    } else {
                        LazyColumn(
                            modifier = Modifier
                                .fillMaxWidth()
                                .heightIn(max = 260.dp),
                            verticalArrangement = Arrangement.spacedBy(8.dp)
                        ) {
                            items(customFolders, key = { "add_to_${it.id}" }) { folder ->
                                val alreadyIn = channel.id in folder.channelIds
                                Surface(
                                    onClick = { onAddToFolder(folder.id) },
                                    color = MaterialTheme.colorScheme.surfaceContainer,
                                    shape = RoundedCornerShape(14.dp),
                                    modifier = Modifier.fillMaxWidth()
                                ) {
                                    Row(
                                        modifier = Modifier
                                            .fillMaxWidth()
                                            .padding(14.dp),
                                        verticalAlignment = Alignment.CenterVertically,
                                        horizontalArrangement = Arrangement.SpaceBetween
                                    ) {
                                        Row(
                                            verticalAlignment = Alignment.CenterVertically,
                                            horizontalArrangement = Arrangement.spacedBy(12.dp)
                                        ) {
                                            Icon(
                                                imageVector = iconForKey(folder.iconKey),
                                                contentDescription = null,
                                                tint = MaterialTheme.colorScheme.primary
                                            )
                                            Text(folder.name, style = MaterialTheme.typography.titleSmall)
                                        }
                                        if (alreadyIn) {
                                            Icon(
                                                imageVector = Icons.Rounded.Check,
                                                contentDescription = "Added",
                                                tint = MaterialTheme.colorScheme.primary
                                            )
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
        },
        confirmButton = {
            when {
                editingCustomM3u -> {
                    Button(
                        onClick = { onSaveCustomM3u(customM3uInput.trim()) },
                        enabled = customM3uInput.isNotBlank()
                    ) {
                        Text("Save")
                    }
                }
                pickingFolder -> {
                    TextButton(onClick = { pickingFolder = false }) {
                        Text("Back")
                    }
                }
            }
        },
        dismissButton = {
            when {
                editingCustomM3u -> {
                    Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                        if (hasCustomM3u) {
                            TextButton(onClick = { onSaveCustomM3u("") }) {
                                Text("Reset Default", color = MaterialTheme.colorScheme.error)
                            }
                        }
                        TextButton(onClick = { editingCustomM3u = false }) {
                            Text("Back")
                        }
                    }
                }
                else -> {
                    TextButton(onClick = { if (allowActions) onDismiss() }) {
                        Text("Close")
                    }
                }
            }
        }
    )
}

@Composable
private fun FolderHoldActionDialog(
    folder: FolderItem,
    hasPinnedFolders: Boolean,
    onDismiss: () -> Unit,
    onTogglePin: () -> Unit,
    onReorderPinned: () -> Unit,
    onEditCustomFolder: () -> Unit,
    onManageFolders: () -> Unit
) {
    var allowActions by remember { mutableStateOf(false) }
    val firstOptionFocus = remember { FocusRequester() }

    LaunchedEffect(Unit) {
        delay(150)
        runCatching { firstOptionFocus.requestFocus() }
        delay(350)
        allowActions = true
    }

    AlertDialog(
        onDismissRequest = { if (allowActions) onDismiss() },
        properties = DialogProperties(dismissOnClickOutside = false, dismissOnBackPress = true),
        containerColor = MaterialTheme.colorScheme.surfaceContainerHigh,
        titleContentColor = MaterialTheme.colorScheme.onSurface,
        textContentColor = MaterialTheme.colorScheme.onSurface,
        title = {
            Text(text = folder.title, style = MaterialTheme.typography.titleLarge)
        },
        text = {
            Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                if (folder.id != "__favorites__") {
                    Surface(
                        onClick = { if (allowActions) onTogglePin() },
                        color = MaterialTheme.colorScheme.surfaceContainer,
                        shape = RoundedCornerShape(14.dp),
                        modifier = Modifier
                            .fillMaxWidth()
                            .focusRequester(firstOptionFocus)
                    ) {
                        Row(
                            modifier = Modifier.padding(14.dp),
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.spacedBy(12.dp)
                        ) {
                            Icon(
                                imageVector = Icons.Rounded.PushPin,
                                contentDescription = null,
                                tint = AccentGold
                            )
                            Text(
                                text = if (folder.isPinned) "Unpin Folder" else "Pin Folder",
                                style = MaterialTheme.typography.titleSmall
                            )
                        }
                    }
                }

                if (folder.isPinned && hasPinnedFolders) {
                    Surface(
                        onClick = { if (allowActions) onReorderPinned() },
                        color = MaterialTheme.colorScheme.surfaceContainer,
                        shape = RoundedCornerShape(14.dp),
                        modifier = Modifier.fillMaxWidth()
                    ) {
                        Row(
                            modifier = Modifier.padding(14.dp),
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.spacedBy(12.dp)
                        ) {
                            Icon(
                                imageVector = Icons.Rounded.SwapVert,
                                contentDescription = null,
                                tint = MaterialTheme.colorScheme.primary
                            )
                            Text(
                                text = "Reorder Pinned Folders",
                                style = MaterialTheme.typography.titleSmall
                            )
                        }
                    }
                }

                if (folder.isCustom) {
                    Surface(
                        onClick = { if (allowActions) onEditCustomFolder() },
                        color = MaterialTheme.colorScheme.surfaceContainer,
                        shape = RoundedCornerShape(14.dp),
                        modifier = Modifier.fillMaxWidth()
                    ) {
                        Row(
                            modifier = Modifier.padding(14.dp),
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.spacedBy(12.dp)
                        ) {
                            Icon(
                                imageVector = Icons.Rounded.Edit,
                                contentDescription = null,
                                tint = MaterialTheme.colorScheme.primary
                            )
                            Text(
                                text = "Edit Folder",
                                style = MaterialTheme.typography.titleSmall
                            )
                        }
                    }
                } else {
                    Surface(
                        onClick = { if (allowActions) onManageFolders() },
                        color = MaterialTheme.colorScheme.surfaceContainer,
                        shape = RoundedCornerShape(14.dp),
                        modifier = Modifier
                            .fillMaxWidth()
                            .then(
                                if (folder.id == "__favorites__") Modifier.focusRequester(firstOptionFocus) else Modifier
                            )
                    ) {
                        Row(
                            modifier = Modifier.padding(14.dp),
                            verticalAlignment = Alignment.CenterVertically,
                            horizontalArrangement = Arrangement.spacedBy(12.dp)
                        ) {
                            Icon(
                                imageVector = Icons.Rounded.FolderOpen,
                                contentDescription = null,
                                tint = MaterialTheme.colorScheme.primary
                            )
                            Text(
                                text = "Manage Custom Folders",
                                style = MaterialTheme.typography.titleSmall
                            )
                        }
                    }
                }
            }
        },
        confirmButton = {},
        dismissButton = {
            TextButton(onClick = { if (allowActions) onDismiss() }) {
                Text("Close")
            }
        }
    )
}

@Composable
private fun ReorderPinnedFoldersDialog(
    pinnedFolders: List<FolderItem>,
    onDismiss: () -> Unit,
    onSaveOrder: (List<String>) -> Unit
) {
    var orderedList by remember(pinnedFolders) { mutableStateOf(pinnedFolders) }

    AlertDialog(
        onDismissRequest = onDismiss,
        properties = DialogProperties(dismissOnClickOutside = false, dismissOnBackPress = true),
        containerColor = MaterialTheme.colorScheme.surfaceContainerHigh,
        titleContentColor = MaterialTheme.colorScheme.onSurface,
        textContentColor = MaterialTheme.colorScheme.onSurface,
        title = {
            Text("Reorder Pinned Folders", style = MaterialTheme.typography.titleLarge)
        },
        text = {
            if (orderedList.isEmpty()) {
                Text(
                    text = "No pinned folders yet.",
                    style = MaterialTheme.typography.bodyMedium,
                    color = MaterialTheme.colorScheme.onSurfaceVariant
                )
            } else {
                LazyColumn(
                    modifier = Modifier
                        .fillMaxWidth()
                        .heightIn(max = 320.dp),
                    verticalArrangement = Arrangement.spacedBy(8.dp)
                ) {
                    itemsIndexed(orderedList, key = { _, item -> "reorder_${item.id}" }) { index, item ->
                        Surface(
                            color = MaterialTheme.colorScheme.surfaceContainer,
                            shape = RoundedCornerShape(14.dp),
                            modifier = Modifier.fillMaxWidth()
                        ) {
                            Row(
                                modifier = Modifier
                                    .fillMaxWidth()
                                    .padding(horizontal = 14.dp, vertical = 8.dp),
                                verticalAlignment = Alignment.CenterVertically,
                                horizontalArrangement = Arrangement.SpaceBetween
                            ) {
                                Row(
                                    verticalAlignment = Alignment.CenterVertically,
                                    horizontalArrangement = Arrangement.spacedBy(12.dp),
                                    modifier = Modifier.weight(1f)
                                ) {
                                    Icon(
                                        imageVector = item.icon,
                                        contentDescription = null,
                                        tint = item.accentColor,
                                        modifier = Modifier.size(22.dp)
                                    )
                                    Text(
                                        text = item.title,
                                        style = MaterialTheme.typography.titleSmall,
                                        maxLines = 1,
                                        overflow = TextOverflow.Ellipsis
                                    )
                                }

                                Row(horizontalArrangement = Arrangement.spacedBy(2.dp)) {
                                    IconButton(
                                        onClick = {
                                            if (index > 0) {
                                                val mutable = orderedList.toMutableList()
                                                val moved = mutable.removeAt(index)
                                                mutable.add(index - 1, moved)
                                                orderedList = mutable
                                            }
                                        },
                                        enabled = index > 0
                                    ) {
                                        Icon(
                                            imageVector = Icons.Rounded.ArrowUpward,
                                            contentDescription = "Move Up",
                                            tint = if (index > 0) {
                                                MaterialTheme.colorScheme.primary
                                            } else {
                                                MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.3f)
                                            }
                                        )
                                    }
                                    IconButton(
                                        onClick = {
                                            if (index < orderedList.lastIndex) {
                                                val mutable = orderedList.toMutableList()
                                                val moved = mutable.removeAt(index)
                                                mutable.add(index + 1, moved)
                                                orderedList = mutable
                                            }
                                        },
                                        enabled = index < orderedList.lastIndex
                                    ) {
                                        Icon(
                                            imageVector = Icons.Rounded.ArrowDownward,
                                            contentDescription = "Move Down",
                                            tint = if (index < orderedList.lastIndex) {
                                                MaterialTheme.colorScheme.primary
                                            } else {
                                                MaterialTheme.colorScheme.onSurfaceVariant.copy(alpha = 0.3f)
                                            }
                                        )
                                    }
                                }
                            }
                        }
                    }
                }
            }
        },
        confirmButton = {
            Button(
                onClick = { onSaveOrder(orderedList.map { it.id }) },
                enabled = orderedList.isNotEmpty()
            ) {
                Text("Save")
            }
        },
        dismissButton = {
            TextButton(onClick = onDismiss) {
                Text("Cancel")
            }
        }
    )
}

@Composable
private fun ManageFoldersDialog(
    customFolders: List<CustomFolder>,
    allChannels: List<Channel>,
    onDismiss: () -> Unit,
    onUpdateFolder: (folderId: String, newName: String, newChannelIds: Set<String>) -> Unit,
    onDeleteFolder: (folderId: String) -> Unit
) {
    var editingFolder by remember { mutableStateOf<CustomFolder?>(null) }

    val activeEdit = editingFolder
    if (activeEdit != null) {
        EditSingleFolderDialog(
            folder = activeEdit,
            allChannels = allChannels,
            onDismiss = { editingFolder = null },
            onSave = { newName, newIds ->
                onUpdateFolder(activeEdit.id, newName, newIds)
                editingFolder = null
            },
            onDeleteFolder = {
                onDeleteFolder(activeEdit.id)
                editingFolder = null
            }
        )
    }

    var allowDismiss by remember { mutableStateOf(false) }
    LaunchedEffect(Unit) {
        delay(500)
        allowDismiss = true
    }

    AlertDialog(
        onDismissRequest = { if (allowDismiss) onDismiss() },
        properties = DialogProperties(dismissOnClickOutside = false, dismissOnBackPress = true),
        containerColor = MaterialTheme.colorScheme.surfaceContainerHigh,
        titleContentColor = MaterialTheme.colorScheme.onSurface,
        textContentColor = MaterialTheme.colorScheme.onSurface,
        title = { Text("Manage Folders", style = MaterialTheme.typography.headlineMedium) },
        text = {
            if (customFolders.isEmpty()) {
                Text(
                    text = "No custom folders yet. Use '+ Folder' in the menu to create one.",
                    style = MaterialTheme.typography.bodyMedium,
                    color = MaterialTheme.colorScheme.onSurfaceVariant
                )
            } else {
                LazyColumn(
                    modifier = Modifier
                        .fillMaxWidth()
                        .heightIn(max = 320.dp),
                    verticalArrangement = Arrangement.spacedBy(8.dp)
                ) {
                    items(customFolders, key = { it.id }) { folder ->
                        Surface(
                            color = MaterialTheme.colorScheme.surfaceContainer,
                            shape = RoundedCornerShape(14.dp),
                            modifier = Modifier.fillMaxWidth()
                        ) {
                            Row(
                                modifier = Modifier
                                    .fillMaxWidth()
                                    .padding(horizontal = 14.dp, vertical = 10.dp),
                                horizontalArrangement = Arrangement.SpaceBetween,
                                verticalAlignment = Alignment.CenterVertically
                            ) {
                                Row(
                                    verticalAlignment = Alignment.CenterVertically,
                                    horizontalArrangement = Arrangement.spacedBy(12.dp),
                                    modifier = Modifier.weight(1f)
                                ) {
                                    Icon(
                                        imageVector = iconForKey(folder.iconKey),
                                        contentDescription = null,
                                        tint = MaterialTheme.colorScheme.primary
                                    )
                                    Column {
                                        Text(folder.name, style = MaterialTheme.typography.titleSmall)
                                        Text(
                                            text = "${folder.channelIds.size} channels",
                                            style = MaterialTheme.typography.bodySmall,
                                            color = MaterialTheme.colorScheme.onSurfaceVariant
                                        )
                                    }
                                }

                                Row(horizontalArrangement = Arrangement.spacedBy(4.dp)) {
                                    IconButton(onClick = { editingFolder = folder }) {
                                        Icon(
                                            imageVector = Icons.Rounded.Edit,
                                            contentDescription = "Edit folder",
                                            tint = MaterialTheme.colorScheme.primary
                                        )
                                    }
                                    IconButton(onClick = { onDeleteFolder(folder.id) }) {
                                        Icon(
                                            imageVector = Icons.Rounded.Delete,
                                            contentDescription = "Delete folder",
                                            tint = MaterialTheme.colorScheme.error
                                        )
                                    }
                                }
                            }
                        }
                    }
                }
            }
        },
        confirmButton = {
            TextButton(onClick = { if (allowDismiss) onDismiss() }) {
                Text("Done")
            }
        }
    )
}

@Composable
private fun EditSingleFolderDialog(
    folder: CustomFolder,
    allChannels: List<Channel>,
    onDismiss: () -> Unit,
    onSave: (String, Set<String>) -> Unit,
    onDeleteFolder: () -> Unit
) {
    var name by remember { mutableStateOf(folder.name) }
    var channelIds by remember { mutableStateOf(folder.channelIds) }
    var showAddChannels by remember { mutableStateOf(false) }

    val currentChannels = remember(allChannels, channelIds) {
        allChannels.filter { it.id in channelIds }
    }

    if (showAddChannels) {
        ChannelPickerGroupedDialog(
            allChannels = allChannels,
            initialSelectedIds = channelIds,
            onDismiss = { showAddChannels = false },
            onConfirm = { updatedIds ->
                channelIds = updatedIds
                showAddChannels = false
            }
        )
    }

    var allowDismiss by remember { mutableStateOf(false) }
    LaunchedEffect(Unit) {
        delay(500)
        allowDismiss = true
    }

    AlertDialog(
        onDismissRequest = { if (allowDismiss) onDismiss() },
        properties = DialogProperties(dismissOnClickOutside = false, dismissOnBackPress = true),
        containerColor = MaterialTheme.colorScheme.surfaceContainerHigh,
        titleContentColor = MaterialTheme.colorScheme.onSurface,
        textContentColor = MaterialTheme.colorScheme.onSurface,
        title = { Text("Customize \"${folder.name}\"", style = MaterialTheme.typography.titleLarge) },
        text = {
            Column(verticalArrangement = Arrangement.spacedBy(12.dp)) {
                OutlinedTextField(
                    value = name,
                    onValueChange = { name = it },
                    label = { Text("Folder Name") },
                    singleLine = true,
                    modifier = Modifier.fillMaxWidth()
                )

                Button(
                    onClick = { showAddChannels = true },
                    colors = ButtonDefaults.buttonColors(
                        containerColor = MaterialTheme.colorScheme.primaryContainer,
                        contentColor = MaterialTheme.colorScheme.onPrimaryContainer
                    ),
                    modifier = Modifier.fillMaxWidth()
                ) {
                    Icon(Icons.Rounded.Add, contentDescription = null, modifier = Modifier.size(18.dp))
                    Spacer(Modifier.width(8.dp))
                    Text("+ Channel (${channelIds.size} in folder)")
                }

                // Current channels in folder with delete button per channel
                if (currentChannels.isEmpty()) {
                    Text(
                        text = "No channels in this folder yet. Tap '+ Channel' to add.",
                        style = MaterialTheme.typography.bodySmall,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                } else {
                    LazyColumn(
                        modifier = Modifier
                            .fillMaxWidth()
                            .heightIn(max = 200.dp),
                        verticalArrangement = Arrangement.spacedBy(6.dp)
                    ) {
                        items(currentChannels, key = { "cur_${it.id}" }) { ch ->
                            Surface(
                                color = MaterialTheme.colorScheme.surfaceContainer,
                                shape = RoundedCornerShape(10.dp),
                                modifier = Modifier.fillMaxWidth()
                            ) {
                                Row(
                                    modifier = Modifier
                                        .fillMaxWidth()
                                        .padding(horizontal = 12.dp, vertical = 6.dp),
                                    horizontalArrangement = Arrangement.SpaceBetween,
                                    verticalAlignment = Alignment.CenterVertically
                                ) {
                                    Text(
                                        text = ch.name,
                                        style = MaterialTheme.typography.bodyMedium,
                                        maxLines = 1,
                                        overflow = TextOverflow.Ellipsis,
                                        modifier = Modifier.weight(1f)
                                    )
                                    IconButton(
                                        onClick = { channelIds = channelIds - ch.id },
                                        modifier = Modifier.size(32.dp)
                                    ) {
                                        Icon(
                                            imageVector = Icons.Rounded.Delete,
                                            contentDescription = "Remove channel",
                                            tint = MaterialTheme.colorScheme.error,
                                            modifier = Modifier.size(18.dp)
                                        )
                                    }
                                }
                            }
                        }
                    }
                }
            }
        },
        confirmButton = {
            Button(
                onClick = { onSave(name, channelIds) },
                enabled = name.isNotBlank()
            ) {
                Text("Save")
            }
        },
        dismissButton = {
            Row(horizontalArrangement = Arrangement.spacedBy(6.dp)) {
                TextButton(onClick = onDeleteFolder) {
                    Text("Delete Folder", color = MaterialTheme.colorScheme.error)
                }
                TextButton(onClick = { if (allowDismiss) onDismiss() }) {
                    Text("Cancel")
                }
            }
        }
    )
}

@Composable
private fun ChannelPickerGroupedDialog(
    allChannels: List<Channel>,
    initialSelectedIds: Set<String>,
    onDismiss: () -> Unit,
    onConfirm: (Set<String>) -> Unit
) {
    var selectedIds by remember { mutableStateOf(initialSelectedIds) }
    val grouped = remember(allChannels) {
        allChannels.groupBy { it.group }.toSortedMap()
    }

    AlertDialog(
        onDismissRequest = onDismiss,
        containerColor = MaterialTheme.colorScheme.surfaceContainerHigh,
        titleContentColor = MaterialTheme.colorScheme.onSurface,
        textContentColor = MaterialTheme.colorScheme.onSurface,
        title = { Text("Add Channels (Sorted by Folder)", style = MaterialTheme.typography.titleLarge) },
        text = {
            LazyColumn(
                modifier = Modifier
                    .fillMaxWidth()
                    .heightIn(max = 360.dp),
                verticalArrangement = Arrangement.spacedBy(6.dp)
            ) {
                grouped.forEach { (groupName, groupChannels) ->
                    item(key = "hdr_$groupName") {
                        Text(
                            text = groupName,
                            style = MaterialTheme.typography.labelLarge,
                            color = MaterialTheme.colorScheme.primary,
                            modifier = Modifier.padding(top = 8.dp, bottom = 4.dp)
                        )
                        HorizontalDivider(color = MaterialTheme.colorScheme.outline)
                    }
                    items(groupChannels, key = { "pick_${groupName}_${it.id}" }) { ch ->
                        val checked = ch.id in selectedIds
                        Row(
                            modifier = Modifier
                                .fillMaxWidth()
                                .clip(RoundedCornerShape(10.dp))
                                .clickable {
                                    selectedIds = if (checked) selectedIds - ch.id else selectedIds + ch.id
                                }
                                .padding(horizontal = 8.dp, vertical = 6.dp),
                            verticalAlignment = Alignment.CenterVertically
                        ) {
                            Checkbox(
                                checked = checked,
                                onCheckedChange = {
                                    selectedIds = if (checked) selectedIds - ch.id else selectedIds + ch.id
                                }
                            )
                            Spacer(Modifier.width(8.dp))
                            Text(
                                text = ch.name,
                                style = MaterialTheme.typography.bodyMedium,
                                color = MaterialTheme.colorScheme.onSurface,
                                maxLines = 1,
                                overflow = TextOverflow.Ellipsis,
                                modifier = Modifier.weight(1f)
                            )
                            if (checked) {
                                Icon(
                                    imageVector = Icons.Rounded.Check,
                                    contentDescription = null,
                                    tint = MaterialTheme.colorScheme.primary,
                                    modifier = Modifier.size(16.dp)
                                )
                            }
                        }
                    }
                }
            }
        },
        confirmButton = {
            Button(onClick = { onConfirm(selectedIds) }) {
                Text("Save (${selectedIds.size})")
            }
        },
        dismissButton = {
            TextButton(onClick = onDismiss) {
                Text("Cancel")
            }
        }
    )
}

@Composable
private fun SettingsDialog(
    initialPlaylistUrl: String,
    initialEpgUrl: String,
    initialAutoPlay: Boolean,
    onDismiss: () -> Unit,
    onSave: (String, String, Boolean) -> Unit,
    onReset: () -> Unit
) {
    val parsedXtream = remember(initialPlaylistUrl) {
        parseXtreamFromUrl(initialPlaylistUrl)
    }
    var useXtream by remember { mutableStateOf(parsedXtream != null) }
    var playlist by remember { mutableStateOf(initialPlaylistUrl) }
    var epg by remember { mutableStateOf(initialEpgUrl) }
    var xtreamServer by remember { mutableStateOf(parsedXtream?.first ?: "") }
    var xtreamUser by remember { mutableStateOf(parsedXtream?.second ?: "") }
    var xtreamPass by remember { mutableStateOf(parsedXtream?.third ?: "") }
    var autoPlay by remember { mutableStateOf(initialAutoPlay) }
    var showResetConfirm by remember { mutableStateOf(false) }
    var showStreamLogs by remember { mutableStateOf(false) }
    val context = androidx.compose.ui.platform.LocalContext.current

    if (showStreamLogs) {
        StreamLogsDialog(
            onDismiss = { showStreamLogs = false },
            onClear = { StreamLogger.clear(context) }
        )
    }

    if (showResetConfirm) {
        AlertDialog(
            onDismissRequest = { showResetConfirm = false },
            containerColor = MaterialTheme.colorScheme.surfaceContainerHigh,
            titleContentColor = MaterialTheme.colorScheme.onSurface,
            textContentColor = MaterialTheme.colorScheme.onSurface,
            title = { Text("Reset App?", style = MaterialTheme.typography.titleLarge) },
            text = {
                Text(
                    text = "This will remove all custom folders, favorites, and saved playlist/EPG settings.",
                    style = MaterialTheme.typography.bodyMedium
                )
            },
            confirmButton = {
                Button(
                    onClick = {
                        showResetConfirm = false
                        onReset()
                    },
                    colors = ButtonDefaults.buttonColors(
                        containerColor = MaterialTheme.colorScheme.error,
                        contentColor = MaterialTheme.colorScheme.onError
                    )
                ) {
                    Text("Reset Everything")
                }
            },
            dismissButton = {
                TextButton(onClick = { showResetConfirm = false }) {
                    Text("Cancel")
                }
            }
        )
    }

    AlertDialog(
        onDismissRequest = onDismiss,
        containerColor = MaterialTheme.colorScheme.surfaceContainerHigh,
        titleContentColor = MaterialTheme.colorScheme.onSurface,
        textContentColor = MaterialTheme.colorScheme.onSurface,
        title = { Text("Provider Settings", style = MaterialTheme.typography.headlineMedium) },
        text = {
            Column(verticalArrangement = Arrangement.spacedBy(12.dp)) {
                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.spacedBy(8.dp)
                ) {
                    Surface(
                        onClick = { useXtream = false },
                        color = if (!useXtream) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.surfaceContainer,
                        shape = RoundedCornerShape(12.dp),
                        modifier = Modifier.weight(1f)
                    ) {
                        Text(
                            text = "M3U / Panel Link",
                            style = MaterialTheme.typography.labelLarge,
                            color = if (!useXtream) MaterialTheme.colorScheme.onPrimary else MaterialTheme.colorScheme.onSurface,
                            textAlign = TextAlign.Center,
                            modifier = Modifier.padding(vertical = 10.dp)
                        )
                    }
                    Surface(
                        onClick = { useXtream = true },
                        color = if (useXtream) MaterialTheme.colorScheme.primary else MaterialTheme.colorScheme.surfaceContainer,
                        shape = RoundedCornerShape(12.dp),
                        modifier = Modifier.weight(1f)
                    ) {
                        Text(
                            text = "Xtream Codes",
                            style = MaterialTheme.typography.labelLarge,
                            color = if (useXtream) MaterialTheme.colorScheme.onPrimary else MaterialTheme.colorScheme.onSurface,
                            textAlign = TextAlign.Center,
                            modifier = Modifier.padding(vertical = 10.dp)
                        )
                    }
                }

                if (!useXtream) {
                    Text(
                        text = "Leave blank to use safe sample streams. Only enter your live 1-device URL on your father's TV.",
                        style = MaterialTheme.typography.bodySmall,
                        color = AccentGold
                    )
                    OutlinedTextField(
                        value = playlist,
                        onValueChange = { playlist = it },
                        label = { Text("Playlist URL (M3U)") },
                        textStyle = TextStyle(fontFamily = AppMonoFontFamily, fontSize = 13.sp),
                        singleLine = true,
                        modifier = Modifier.fillMaxWidth()
                    )
                    OutlinedTextField(
                        value = epg,
                        onValueChange = { epg = it },
                        label = { Text("EPG URL (Optional — auto-detected from M3U)") },
                        textStyle = TextStyle(fontFamily = AppMonoFontFamily, fontSize = 13.sp),
                        singleLine = true,
                        modifier = Modifier.fillMaxWidth()
                    )
                } else {
                    Text(
                        text = "Enter your Xtream server, username, and password to load M3U + EPG automatically.",
                        style = MaterialTheme.typography.bodySmall,
                        color = AccentGold
                    )
                    OutlinedTextField(
                        value = xtreamServer,
                        onValueChange = { xtreamServer = it },
                        label = { Text("Server URL (e.g. http://host:8080)") },
                        textStyle = TextStyle(fontFamily = AppMonoFontFamily, fontSize = 13.sp),
                        singleLine = true,
                        modifier = Modifier.fillMaxWidth()
                    )
                    OutlinedTextField(
                        value = xtreamUser,
                        onValueChange = { xtreamUser = it },
                        label = { Text("Username") },
                        textStyle = TextStyle(fontFamily = AppMonoFontFamily, fontSize = 13.sp),
                        singleLine = true,
                        modifier = Modifier.fillMaxWidth()
                    )
                    OutlinedTextField(
                        value = xtreamPass,
                        onValueChange = { xtreamPass = it },
                        label = { Text("Password") },
                        textStyle = TextStyle(fontFamily = AppMonoFontFamily, fontSize = 13.sp),
                        singleLine = true,
                        modifier = Modifier.fillMaxWidth()
                    )
                }

                Row(
                    modifier = Modifier.fillMaxWidth(),
                    horizontalArrangement = Arrangement.SpaceBetween,
                    verticalAlignment = Alignment.CenterVertically
                ) {
                    Text("Auto-play last channel on launch", style = MaterialTheme.typography.bodyLarge)
                    Switch(checked = autoPlay, onCheckedChange = { autoPlay = it })
                }
            }
        },
        confirmButton = {
            Button(
                onClick = {
                    if (useXtream) {
                        val cleanServer = xtreamServer.trim().trimEnd('/')
                        if (cleanServer.isNotEmpty() && xtreamUser.isNotBlank() && xtreamPass.isNotBlank()) {
                            val u = java.net.URLEncoder.encode(xtreamUser.trim(), "UTF-8")
                            val p = java.net.URLEncoder.encode(xtreamPass.trim(), "UTF-8")
                            val xtreamM3u = "$cleanServer/get.php?username=$u&password=$p&type=m3u_plus&output=ts"
                            val xtreamEpg = "$cleanServer/xmltv.php?username=$u&password=$p"
                            onSave(xtreamM3u, xtreamEpg, autoPlay)
                        } else {
                            onSave("", "", autoPlay)
                        }
                    } else {
                        onSave(playlist, epg, autoPlay)
                    }
                }
            ) {
                Text("Save")
            }
        },
        dismissButton = {
            Row(horizontalArrangement = Arrangement.spacedBy(8.dp)) {
                TextButton(onClick = { showStreamLogs = true }) {
                    Text("Stream Logs", color = MaterialTheme.colorScheme.primary)
                }
                TextButton(onClick = { showResetConfirm = true }) {
                    Text("Reset App", color = MaterialTheme.colorScheme.error)
                }
                TextButton(onClick = onDismiss) {
                    Text("Cancel")
                }
            }
        }
    )
}

private fun parseXtreamFromUrl(rawUrl: String): Triple<String, String, String>? {
    if (!rawUrl.contains("get.php", ignoreCase = true)) return null
    return runCatching {
        val uri = android.net.Uri.parse(rawUrl)
        val user = uri.getQueryParameter("username") ?: return null
        val pass = uri.getQueryParameter("password") ?: return null
        val scheme = uri.scheme ?: return null
        val authority = uri.authority ?: return null
        Triple("$scheme://$authority", user, pass)
    }.getOrNull()
}

@Composable
private fun StreamLogsDialog(
    onDismiss: () -> Unit,
    onClear: () -> Unit
) {
    val logs by StreamLogger.logs.collectAsState()
    val context = androidx.compose.ui.platform.LocalContext.current
    val logFilePath = remember(context) { StreamLogger.getLogFilePath(context) }

    AlertDialog(
        onDismissRequest = onDismiss,
        containerColor = MaterialTheme.colorScheme.surfaceContainerHigh,
        titleContentColor = MaterialTheme.colorScheme.onSurface,
        textContentColor = MaterialTheme.colorScheme.onSurface,
        title = { Text("M3U Stream Logs (${logs.size})", style = MaterialTheme.typography.titleLarge) },
        text = {
            Column(verticalArrangement = Arrangement.spacedBy(10.dp)) {
                Text(
                    text = "Saved to: $logFilePath",
                    style = TextStyle(fontFamily = AppMonoFontFamily, fontSize = 11.sp),
                    color = MaterialTheme.colorScheme.primary
                )
                if (logs.isEmpty()) {
                    Text(
                        text = "No streams logged yet. Play a channel (e.g. TV3 A) to automatically log its M3U / stream URL.",
                        style = MaterialTheme.typography.bodyMedium,
                        color = MaterialTheme.colorScheme.onSurfaceVariant
                    )
                } else {
                    LazyColumn(
                        modifier = Modifier
                            .fillMaxWidth()
                            .heightIn(max = 300.dp),
                        verticalArrangement = Arrangement.spacedBy(8.dp)
                    ) {
                        items(logs) { entry ->
                            Surface(
                                color = MaterialTheme.colorScheme.surfaceContainer,
                                shape = RoundedCornerShape(10.dp),
                                modifier = Modifier.fillMaxWidth()
                            ) {
                                Column(modifier = Modifier.padding(10.dp)) {
                                    Text(
                                        text = "[${entry.timestamp}] [${entry.status}] ${entry.label} (${entry.group})",
                                        style = MaterialTheme.typography.labelLarge,
                                        color = AccentGold
                                    )
                                    Spacer(Modifier.height(4.dp))
                                    Text(
                                        text = entry.url,
                                        style = TextStyle(fontFamily = AppMonoFontFamily, fontSize = 12.sp),
                                        color = MaterialTheme.colorScheme.onSurfaceVariant
                                    )
                                }
                            }
                        }
                    }
                }
            }
        },
        confirmButton = {
            TextButton(onClick = onDismiss) {
                Text("Close")
            }
        },
        dismissButton = {
            TextButton(onClick = onClear, enabled = logs.isNotEmpty()) {
                Text("Clear Logs", color = MaterialTheme.colorScheme.error)
            }
        }
    )
}

private fun iconForKey(iconKey: String): ImageVector = when (iconKey) {
    "news" -> Icons.Rounded.Public
    "sports" -> Icons.Rounded.SportsSoccer
    "movie" -> Icons.Rounded.Movie
    "music" -> Icons.Rounded.MusicNote
    "kids" -> Icons.Rounded.ChildCare
    "tv" -> Icons.Rounded.Tv
    "star" -> Icons.Rounded.Star
    else -> Icons.Rounded.Folder
}

private fun iconForCategory(category: String): ImageVector {
    val key = category.lowercase(Locale.getDefault())
    return when {
        "news" in key || "berita" in key -> Icons.Rounded.Public
        "sport" in key || "sukan" in key || "football" in key -> Icons.Rounded.SportsSoccer
        "movie" in key || "film" in key || "cinema" in key -> Icons.Rounded.Movie
        "kid" in key || "cartoon" in key || "anime" in key -> Icons.Rounded.ChildCare
        "music" in key || "radio" in key -> Icons.Rounded.MusicNote
        "doc" in key || "science" in key || "nature" in key -> Icons.Rounded.Explore
        "show" in key || "drama" in key || "entertain" in key -> Icons.Rounded.Theaters
        "relig" in key || "islam" in key -> Icons.Rounded.AutoAwesome
        "cook" in key || "food" in key || "life" in key -> Icons.Rounded.Restaurant
        "live" in key || "tv" in key -> Icons.Rounded.Tv
        else -> Icons.Rounded.Folder
    }
}

private fun colorForCategory(category: String): Color {
    val key = category.lowercase(Locale.getDefault())
    return when {
        "news" in key || "berita" in key -> Color(0xFF7DD3FC)
        "sport" in key || "sukan" in key -> Color(0xFF86EFAC)
        "movie" in key || "film" in key || "cinema" in key -> Color(0xFFD8B4FE)
        "kid" in key || "cartoon" in key -> Color(0xFFF9A8D4)
        "music" in key || "radio" in key -> Color(0xFFFDA4AF)
        "doc" in key || "science" in key -> Color(0xFF5EEAD4)
        "show" in key || "drama" in key -> Color(0xFFFDBA74)
        else -> Color(0xFFA8C7FA)
    }
}

@Preview(device = "id:tv_1080p", showBackground = true)
@Composable
private fun HomeScreenPreview() {
    SimpleIptvTheme {
        HomeScreen(
            channels = M3uParser.loadSampleChannels(),
            favoriteIds = emptySet(),
            customFolders = emptyList(),
            epgMap = emptyMap(),
            isLoading = false,
            errorMessage = null,
            playlistUrl = "",
            epgUrl = "",
            autoPlayLast = true,
            onChannelClick = { _, _ -> },
            onToggleFavorite = {},
            onCreateFolder = { _, _, _ -> },
            onUpdateFolder = { _, _, _ -> },
            onDeleteFolder = {},
            onAddChannelToFolder = { _, _ -> },
            onRefresh = {},
            onSaveSettings = { _, _, _ -> },
            onResetApp = {}
        )
    }
}
