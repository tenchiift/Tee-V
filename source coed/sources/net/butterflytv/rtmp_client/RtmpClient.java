package net.butterflytv.rtmp_client;

import androidx.appcompat.view.menu.r;
import java.io.IOException;

/* JADX INFO: loaded from: classes3.dex */
public class RtmpClient {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public long f29000a;

    public static class a extends IOException {
        public a(int i10) {
            super(r.f(i10, "RTMP error: "));
        }
    }

    static {
        System.loadLibrary("rtmp-jni");
    }

    private native long nativeAlloc();

    private native void nativeClose(long j);

    private native int nativeOpen(String str, boolean z10, long j, int i10, int i11);

    private native int nativeRead(byte[] bArr, int i10, int i11, long j) throws IllegalStateException;

    public final void a() {
        nativeClose(this.f29000a);
        this.f29000a = 0L;
    }

    public final void b(String str) throws a {
        long jNativeAlloc = nativeAlloc();
        this.f29000a = jNativeAlloc;
        if (jNativeAlloc == 0) {
            throw new a(-2);
        }
        int iNativeOpen = nativeOpen(str, false, jNativeAlloc, 10000, 10000);
        if (iNativeOpen == 0) {
            return;
        }
        this.f29000a = 0L;
        throw new a(iNativeOpen);
    }

    public final int c(byte[] bArr, int i10, int i11) throws a, IllegalStateException {
        int iNativeRead = nativeRead(bArr, i10, i11, this.f29000a);
        if (iNativeRead >= 0 || iNativeRead == -1) {
            return iNativeRead;
        }
        throw new a(iNativeRead);
    }
}
