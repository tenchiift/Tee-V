package f5;

import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
public final class k extends i {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final com.google.android.exoplayer2.ext.ffmpeg.a f22727d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public ByteBuffer f22728e;

    public k(com.google.android.exoplayer2.ext.ffmpeg.a aVar) {
        this.f22727d = aVar;
    }

    @Override // f5.a
    public final void f() {
        this.f22699a = 0;
        ByteBuffer byteBuffer = this.f22728e;
        if (byteBuffer != null) {
            byteBuffer.clear();
        }
    }

    @Override // f5.i
    public final void h() {
        this.f22727d.a(this);
    }
}
