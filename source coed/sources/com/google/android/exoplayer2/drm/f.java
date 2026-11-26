package com.google.android.exoplayer2.drm;

import android.media.MediaDrmException;
import h5.o;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class f implements h {
    @Override // com.google.android.exoplayer2.drm.h
    public final Class<o> a() {
        return o.class;
    }

    @Override // com.google.android.exoplayer2.drm.h
    public final Map<String, String> b(byte[] bArr) {
        throw new IllegalStateException();
    }

    @Override // com.google.android.exoplayer2.drm.h
    public final h5.i c(byte[] bArr) {
        throw new IllegalStateException();
    }

    @Override // com.google.android.exoplayer2.drm.h
    public final h.b d() {
        throw new IllegalStateException();
    }

    @Override // com.google.android.exoplayer2.drm.h
    public final byte[] e() throws MediaDrmException {
        throw new MediaDrmException("Attempting to open a session using a dummy ExoMediaDrm.");
    }

    @Override // com.google.android.exoplayer2.drm.h
    public final void f(byte[] bArr, byte[] bArr2) {
        throw new IllegalStateException();
    }

    @Override // com.google.android.exoplayer2.drm.h
    public final void g(byte[] bArr) {
        throw new IllegalStateException();
    }

    @Override // com.google.android.exoplayer2.drm.h
    public final void h(b.a aVar) {
    }

    @Override // com.google.android.exoplayer2.drm.h
    public final void i(byte[] bArr) {
    }

    @Override // com.google.android.exoplayer2.drm.h
    public final byte[] j(byte[] bArr, byte[] bArr2) {
        throw new IllegalStateException();
    }

    @Override // com.google.android.exoplayer2.drm.h
    public final h.a k(byte[] bArr, List<DrmInitData.SchemeData> list, int i10, HashMap<String, String> map) {
        throw new IllegalStateException();
    }

    @Override // com.google.android.exoplayer2.drm.h
    public final void release() {
    }
}
