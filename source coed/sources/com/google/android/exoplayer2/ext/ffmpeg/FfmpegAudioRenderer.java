package com.google.android.exoplayer2.ext.ffmpeg;

import a4.c;
import android.os.Handler;
import com.google.android.exoplayer2.Format;
import d7.j0;
import e5.e;
import e5.g;
import e5.l;
import e5.m;
import e5.s;
import e5.t;
import h5.i;

/* JADX INFO: loaded from: classes.dex */
public final class FfmpegAudioRenderer extends s {
    private static final int DEFAULT_INPUT_BUFFER_SIZE = 5760;
    private static final int NUM_BUFFERS = 16;
    private static final String TAG = "FfmpegAudioRenderer";

    public FfmpegAudioRenderer() {
        this((Handler) null, (l) null, new g[0]);
    }

    public FfmpegAudioRenderer(Handler handler, l lVar, m mVar) {
        super(handler, lVar, mVar);
    }

    public FfmpegAudioRenderer(Handler handler, l lVar, g... gVarArr) {
        this(handler, lVar, new t((e) null, gVarArr));
    }

    private boolean shouldOutputFloat(Format format) {
        if (!sinkSupportsFormat(format, 2)) {
            return true;
        }
        if (getSinkFormatSupport(j0.w(4, format.f9437y, format.f9438z)) != 2) {
            return false;
        }
        return !"audio/ac3".equals(format.f9425l);
    }

    private boolean sinkSupportsFormat(Format format, int i10) {
        return sinkSupportsFormat(j0.w(i10, format.f9437y, format.f9438z));
    }

    @Override // e5.s
    public FfmpegAudioDecoder createDecoder(Format format, i iVar) throws FfmpegDecoderException {
        c.c("createFfmpegAudioDecoder");
        int i10 = format.f9426m;
        FfmpegAudioDecoder ffmpegAudioDecoder = new FfmpegAudioDecoder(format, 16, 16, i10 != -1 ? i10 : DEFAULT_INPUT_BUFFER_SIZE, shouldOutputFloat(format));
        c.h();
        return ffmpegAudioDecoder;
    }

    @Override // c5.j1, c5.k1
    public String getName() {
        return TAG;
    }

    @Override // e5.s
    public Format getOutputFormat(FfmpegAudioDecoder ffmpegAudioDecoder) {
        ffmpegAudioDecoder.getClass();
        Format.b bVar = new Format.b();
        bVar.f9448k = "audio/raw";
        bVar.f9460x = ffmpegAudioDecoder.getChannelCount();
        bVar.f9461y = ffmpegAudioDecoder.getSampleRate();
        bVar.f9462z = ffmpegAudioDecoder.getEncoding();
        return new Format(bVar);
    }

    @Override // com.google.android.exoplayer2.a, c5.j1
    public /* bridge */ /* synthetic */ void setPlaybackSpeed(float f10, float f11) throws c5.m {
    }

    @Override // e5.s
    public int supportsFormatInternal(Format format) {
        String str = format.f9425l;
        str.getClass();
        if (!FfmpegLibrary.isAvailable() || !d7.s.j(str)) {
            return 0;
        }
        if (!FfmpegLibrary.supportsFormat(str)) {
            return 1;
        }
        if (sinkSupportsFormat(format, 2) || sinkSupportsFormat(format, 4)) {
            return format.E != null ? 2 : 4;
        }
        return 1;
    }

    @Override // com.google.android.exoplayer2.a, c5.k1
    public final int supportsMixedMimeTypeAdaptation() {
        return 8;
    }
}
