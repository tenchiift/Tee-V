package com.simpleiptv.tv.ui

import android.view.KeyEvent
import androidx.activity.compose.BackHandler
import androidx.compose.animation.AnimatedVisibility
import androidx.compose.animation.fadeIn
import androidx.compose.animation.fadeOut
import androidx.compose.foundation.background
import androidx.compose.foundation.focusable
import androidx.compose.foundation.layout.Arrangement
import androidx.compose.foundation.layout.Box
import androidx.compose.foundation.layout.Column
import androidx.compose.foundation.layout.Row
import androidx.compose.foundation.layout.Spacer
import androidx.compose.foundation.layout.fillMaxSize
import androidx.compose.foundation.layout.fillMaxWidth
import androidx.compose.foundation.layout.height
import androidx.compose.foundation.layout.padding
import androidx.compose.foundation.layout.width
import androidx.compose.foundation.shape.RoundedCornerShape
import androidx.compose.material.icons.Icons
import androidx.compose.material.icons.filled.Star
import androidx.compose.material.icons.outlined.StarBorder
import androidx.compose.material3.Icon
import androidx.compose.material3.Text
import androidx.compose.runtime.Composable
import androidx.compose.runtime.DisposableEffect
import androidx.compose.runtime.LaunchedEffect
import androidx.compose.runtime.getValue
import androidx.compose.runtime.mutableStateOf
import androidx.compose.runtime.remember
import androidx.compose.runtime.rememberUpdatedState
import androidx.compose.runtime.setValue
import androidx.compose.ui.Alignment
import androidx.compose.ui.Modifier
import androidx.compose.ui.focus.FocusRequester
import androidx.compose.ui.focus.focusRequester
import androidx.compose.ui.graphics.Color
import androidx.compose.ui.input.key.onKeyEvent
import androidx.compose.ui.platform.LocalContext
import androidx.compose.ui.text.font.FontWeight
import androidx.compose.ui.tooling.preview.Preview
import androidx.compose.ui.unit.dp
import androidx.compose.ui.unit.sp
import androidx.compose.ui.viewinterop.AndroidView
import androidx.media3.common.MediaItem
import androidx.media3.common.PlaybackException
import androidx.media3.common.Player
import androidx.media3.common.util.UnstableApi
import androidx.media3.datasource.DefaultHttpDataSource
import androidx.media3.exoplayer.ExoPlayer
import androidx.media3.exoplayer.analytics.AnalyticsListener
import androidx.media3.exoplayer.source.DefaultMediaSourceFactory
import androidx.media3.exoplayer.source.LoadEventInfo
import androidx.media3.exoplayer.source.MediaLoadData
import androidx.media3.ui.PlayerView
import androidx.tv.material3.Button
import androidx.tv.material3.ButtonDefaults
import androidx.tv.material3.ExperimentalTvMaterial3Api
import com.simpleiptv.tv.data.Channel
import com.simpleiptv.tv.data.EpgParser
import com.simpleiptv.tv.data.EpgProgram
import com.simpleiptv.tv.data.M3uParser
import com.simpleiptv.tv.data.NowNextInfo
import com.simpleiptv.tv.data.StreamLogger
import com.simpleiptv.tv.ui.theme.SimpleIptvTheme
import kotlinx.coroutines.delay
import java.text.SimpleDateFormat
import java.util.Date
import java.util.Locale

@androidx.annotation.OptIn(UnstableApi::class)
@OptIn(ExperimentalTvMaterial3Api::class)
@Composable
fun PlayerScreen(
    channel: Channel,
    isFavorite: Boolean,
    epgMap: Map<String, List<EpgProgram>>,
    onNextChannel: () -> Unit,
    onPrevChannel: () -> Unit,
    onToggleFavorite: () -> Unit,
    onBackToList: () -> Unit
) {
    val context = LocalContext.current
    var showOverlay by remember { mutableStateOf(true) }
    var playbackError by remember { mutableStateOf<String?>(null) }
    var retryCount by remember { mutableStateOf(0) }
    var pendingRetry by remember { mutableStateOf(false) }
    val focusRequester = remember { FocusRequester() }

    val httpFactory = remember {
        DefaultHttpDataSource.Factory()
            .setUserAgent("OTT Navigator/1.7.4 (Android TV)")
            .setAllowCrossProtocolRedirects(true)
            .setConnectTimeoutMs(15_000)
            .setReadTimeoutMs(20_000)
    }

    val exoPlayer = remember {
        ExoPlayer.Builder(context)
            .setMediaSourceFactory(DefaultMediaSourceFactory(context).setDataSourceFactory(httpFactory))
            .build()
            .apply {
                playWhenReady = true
            }
    }

    val currentChannel by rememberUpdatedState(channel)

    DisposableEffect(exoPlayer) {
        val listener = object : Player.Listener {
            override fun onPlayerError(error: PlaybackException) {
                if (currentChannel.streamUrl.isNotBlank() && retryCount < 3) {
                    retryCount += 1
                    playbackError = "Reconnecting... ($retryCount/3)"
                    pendingRetry = true
                } else {
                    pendingRetry = false
                    playbackError = "Stream error: ${error.errorCodeName}"
                    showOverlay = true
                }
            }

            override fun onPlaybackStateChanged(playbackState: Int) {
                if (playbackState == Player.STATE_READY) {
                    retryCount = 0
                    pendingRetry = false
                    playbackError = null
                    StreamLogger.logChannelStream(
                        context = context,
                        channelName = currentChannel.name,
                        group = currentChannel.group,
                        streamUrl = currentChannel.streamUrl,
                        status = "LIVE"
                    )
                }
            }
        }
        val analyticsListener = object : AnalyticsListener {
            override fun onLoadCompleted(
                eventTime: AnalyticsListener.EventTime,
                loadEventInfo: LoadEventInfo,
                mediaLoadData: MediaLoadData
            ) {
                val fetchedUrl = loadEventInfo.uri.toString()
                if (fetchedUrl.contains(".m3u", ignoreCase = true) ||
                    fetchedUrl == currentChannel.streamUrl
                ) {
                    StreamLogger.logChannelStream(
                        context = context,
                        channelName = currentChannel.name,
                        group = currentChannel.group,
                        streamUrl = fetchedUrl,
                        status = "M3U"
                    )
                }
            }
        }
        exoPlayer.addListener(listener)
        exoPlayer.addAnalyticsListener(analyticsListener)
        onDispose {
            exoPlayer.removeListener(listener)
            exoPlayer.removeAnalyticsListener(analyticsListener)
            exoPlayer.release()
        }
    }

    LaunchedEffect(pendingRetry, retryCount) {
        if (pendingRetry && channel.streamUrl.isNotBlank()) {
            val delayMs = when (retryCount) {
                1 -> 1_500L
                2 -> 3_000L
                else -> 5_000L
            }
            delay(delayMs)
            pendingRetry = false
            exoPlayer.prepare()
            exoPlayer.playWhenReady = true
        }
    }

    LaunchedEffect(channel.streamUrl, channel.headers) {
        retryCount = 0
        pendingRetry = false
        playbackError = null
        if (channel.streamUrl.isNotBlank()) {
            runCatching {
                val customUa = channel.headers["User-Agent"] ?: "OTT Navigator/1.7.4 (Android TV)"
                val extraHeaders = channel.headers.filterKeys { !it.equals("User-Agent", ignoreCase = true) }
                httpFactory.setUserAgent(customUa)
                httpFactory.setDefaultRequestProperties(extraHeaders)

                exoPlayer.setMediaItem(MediaItem.fromUri(channel.streamUrl))
                exoPlayer.prepare()
                exoPlayer.playWhenReady = true
            }.onFailure { err ->
                playbackError = "Cannot open stream: ${err.localizedMessage ?: "Invalid URL"}"
            }
        } else {
            exoPlayer.stop()
            playbackError = "No URL inserted"
        }
        showOverlay = true
    }

    LaunchedEffect(showOverlay, channel.id) {
        if (showOverlay) {
            delay(5_000)
            showOverlay = false
        }
    }

    LaunchedEffect(Unit) {
        delay(50)
        runCatching { focusRequester.requestFocus() }
    }

    BackHandler {
        onBackToList()
    }

    val nowNext = remember(epgMap, channel.id) { EpgParser.getNowNext(epgMap, channel) }
    val timeFormat = remember { SimpleDateFormat("HH:mm", Locale.getDefault()) }

    Box(
        modifier = Modifier
            .fillMaxSize()
            .background(Color.Black)
            .focusRequester(focusRequester)
            .focusable()
            .onKeyEvent { keyEvent ->
                if (keyEvent.nativeKeyEvent.action == KeyEvent.ACTION_DOWN) {
                    when (keyEvent.nativeKeyEvent.keyCode) {
                        KeyEvent.KEYCODE_DPAD_RIGHT, KeyEvent.KEYCODE_DPAD_UP, KeyEvent.KEYCODE_CHANNEL_UP -> {
                            onNextChannel()
                            true
                        }
                        KeyEvent.KEYCODE_DPAD_LEFT, KeyEvent.KEYCODE_DPAD_DOWN, KeyEvent.KEYCODE_CHANNEL_DOWN -> {
                            onPrevChannel()
                            true
                        }
                        KeyEvent.KEYCODE_DPAD_CENTER, KeyEvent.KEYCODE_ENTER -> {
                            showOverlay = !showOverlay
                            true
                        }
                        else -> false
                    }
                } else {
                    false
                }
            }
    ) {
        AndroidView(
            factory = { ctx ->
                PlayerView(ctx).apply {
                    player = exoPlayer
                    useController = false
                }
            },
            modifier = Modifier.fillMaxSize()
        )

        if (!playbackError.isNullOrBlank()) {
            Text(
                text = playbackError.orEmpty(),
                color = Color(0xFFFCA5A5),
                fontSize = 18.sp,
                fontWeight = FontWeight.SemiBold,
                modifier = Modifier
                    .align(Alignment.Center)
                    .background(Color(0xCC111827), RoundedCornerShape(12.dp))
                    .padding(horizontal = 20.dp, vertical = 12.dp)
            )
        }

        AnimatedVisibility(
            visible = showOverlay,
            enter = fadeIn(),
            exit = fadeOut(),
            modifier = Modifier
                .align(Alignment.BottomCenter)
                .padding(32.dp)
        ) {
            PlayerOverlay(
                channel = channel,
                isFavorite = isFavorite,
                nowNext = nowNext,
                timeFormat = timeFormat,
                onToggleFavorite = onToggleFavorite,
                onBackToList = onBackToList
            )
        }
    }
}

@OptIn(ExperimentalTvMaterial3Api::class)
@Composable
private fun PlayerOverlay(
    channel: Channel,
    isFavorite: Boolean,
    nowNext: NowNextInfo,
    timeFormat: SimpleDateFormat,
    onToggleFavorite: () -> Unit,
    onBackToList: () -> Unit
) {
    Column(
        modifier = Modifier
            .fillMaxWidth()
            .background(Color(0xE6111827), RoundedCornerShape(16.dp))
            .padding(24.dp)
    ) {
        Row(
            modifier = Modifier.fillMaxWidth(),
            horizontalArrangement = Arrangement.SpaceBetween,
            verticalAlignment = Alignment.CenterVertically
        ) {
            Column(modifier = Modifier.weight(1f)) {
                Text(
                    text = channel.name,
                    color = Color.White,
                    fontSize = 28.sp,
                    fontWeight = FontWeight.Bold
                )
                Text(
                    text = channel.group,
                    color = Color(0xFFFBBF24),
                    fontSize = 16.sp,
                    fontWeight = FontWeight.SemiBold
                )
            }

            Row(horizontalArrangement = Arrangement.spacedBy(12.dp)) {
                Button(
                    onClick = onToggleFavorite,
                    colors = ButtonDefaults.colors(
                        containerColor = Color(0xFF1F2937),
                        contentColor = Color(0xFFFBBF24)
                    )
                ) {
                    Icon(
                        imageVector = if (isFavorite) Icons.Filled.Star else Icons.Outlined.StarBorder,
                        contentDescription = "Favorite"
                    )
                    Spacer(Modifier.width(8.dp))
                    Text(if (isFavorite) "Favorited" else "Favorite", fontSize = 16.sp)
                }

                Button(
                    onClick = onBackToList,
                    colors = ButtonDefaults.colors(
                        containerColor = Color(0xFF1F2937),
                        contentColor = Color.White
                    )
                ) {
                    Text("Channels", fontSize = 16.sp)
                }
            }
        }

        Spacer(Modifier.height(12.dp))

        val nowText = nowNext.now?.let {
            "Now (${timeFormat.format(Date(it.startTimeMs))}): ${it.title}"
        } ?: "Use UP / DOWN on remote to switch channels"
        val nextText = nowNext.next?.let {
            "Next (${timeFormat.format(Date(it.startTimeMs))}): ${it.title}"
        } ?: "Press BACK for channel list"

        Text(text = nowText, color = Color.White, fontSize = 18.sp)
        Text(text = nextText, color = Color(0xFFCBD5E1), fontSize = 15.sp)
    }
}

@Preview(device = "id:tv_1080p", showBackground = true)
@Composable
private fun PlayerScreenPreview() {
    SimpleIptvTheme {
        val sampleChannel = M3uParser.loadSampleChannels().first()
        val timeFormat = remember { SimpleDateFormat("HH:mm", Locale.getDefault()) }
        Box(
            modifier = Modifier
                .fillMaxSize()
                .background(Color.Black)
        ) {
            Box(
                modifier = Modifier
                    .align(Alignment.BottomCenter)
                    .padding(32.dp)
            ) {
                PlayerOverlay(
                    channel = sampleChannel,
                    isFavorite = true,
                    nowNext = NowNextInfo(),
                    timeFormat = timeFormat,
                    onToggleFavorite = {},
                    onBackToList = {}
                )
            }
        }
    }
}
