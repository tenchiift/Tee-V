package c4;

import android.media.MediaCodecInfo;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f4759a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final MediaCodecInfo.CodecCapabilities f4760b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f4761c;

    public e(String str, MediaCodecInfo.CodecCapabilities codecCapabilities) {
        this.f4759a = str;
        this.f4760b = codecCapabilities;
        this.f4761c = codecCapabilities != null && b5.r.f4539a >= 19 && codecCapabilities.isFeatureSupported("adaptive-playback");
    }
}
