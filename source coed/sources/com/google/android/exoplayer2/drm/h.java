package com.google.android.exoplayer2.drm;

import android.media.DeniedByServerException;
import android.media.MediaCryptoException;
import android.media.MediaDrmException;
import android.media.NotProvisionedException;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public interface h {

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final byte[] f9535a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f9536b;

        public a(String str, byte[] bArr) {
            this.f9535a = bArr;
            this.f9536b = str;
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final byte[] f9537a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f9538b;

        public b(String str, byte[] bArr) {
            this.f9537a = bArr;
            this.f9538b = str;
        }
    }

    Class<? extends h5.i> a();

    Map<String, String> b(byte[] bArr);

    h5.i c(byte[] bArr) throws MediaCryptoException;

    b d();

    byte[] e() throws MediaDrmException;

    void f(byte[] bArr, byte[] bArr2);

    void g(byte[] bArr) throws DeniedByServerException;

    void h(com.google.android.exoplayer2.drm.b.a aVar);

    void i(byte[] bArr);

    byte[] j(byte[] bArr, byte[] bArr2) throws DeniedByServerException, NotProvisionedException;

    a k(byte[] bArr, List<DrmInitData.SchemeData> list, int i10, HashMap<String, String> map) throws NotProvisionedException;

    void release();
}
