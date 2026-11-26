package com.google.android.exoplayer2.drm;

import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public final class k implements l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final byte[] f9546a;

    public k(byte[] bArr) {
        this.f9546a = bArr;
    }

    @Override // com.google.android.exoplayer2.drm.l
    public final byte[] a(UUID uuid, h.b bVar) {
        throw new UnsupportedOperationException();
    }

    @Override // com.google.android.exoplayer2.drm.l
    public final byte[] b(UUID uuid, h.a aVar) {
        return this.f9546a;
    }
}
