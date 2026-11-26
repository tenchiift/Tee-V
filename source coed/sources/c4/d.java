package c4;

import android.media.MediaCodec;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public byte[] f4755a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int[] f4756b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int[] f4757c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final MediaCodec.CryptoInfo f4758d;

    public d() {
        this.f4758d = b5.r.f4539a >= 16 ? new MediaCodec.CryptoInfo() : null;
    }
}
