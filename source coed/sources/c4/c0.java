package c4;

import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
public final class c0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d f4749a = new d();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ByteBuffer f4750b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f4751c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f4752d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f4753e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f4754f;

    public c0(int i10) {
        this.f4754f = i10;
    }

    public final void a() {
        ByteBuffer byteBuffer = this.f4750b;
        if (byteBuffer != null) {
            byteBuffer.clear();
        }
    }

    public final ByteBuffer b(int i10) {
        int i11 = this.f4754f;
        if (i11 == 1) {
            return ByteBuffer.allocate(i10);
        }
        if (i11 == 2) {
            return ByteBuffer.allocateDirect(i10);
        }
        ByteBuffer byteBuffer = this.f4750b;
        throw new IllegalStateException(androidx.mediarouter.media.x.c("Buffer too small (", byteBuffer == null ? 0 : byteBuffer.capacity(), " < ", i10, ")"));
    }
}
