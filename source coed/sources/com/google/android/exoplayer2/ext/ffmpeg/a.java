package com.google.android.exoplayer2.ext.ffmpeg;

import f5.i;
import f5.k;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ FfmpegAudioDecoder f9547a;

    public /* synthetic */ a(FfmpegAudioDecoder ffmpegAudioDecoder) {
        this.f9547a = ffmpegAudioDecoder;
    }

    public final void a(i iVar) {
        this.f9547a.releaseOutputBuffer((k) iVar);
    }
}
