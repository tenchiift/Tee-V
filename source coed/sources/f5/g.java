package f5;

import androidx.mediarouter.media.x;
import java.nio.ByteBuffer;
import org.checkerframework.checker.nullness.qual.EnsuresNonNull;

/* JADX INFO: loaded from: classes.dex */
public class g extends f5.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final c f22712b = new c();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public ByteBuffer f22713c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public boolean f22714d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public long f22715e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public ByteBuffer f22716f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f22717g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f22718h;

    public static final class a extends IllegalStateException {
    }

    public g(int i10, int i11) {
        this.f22717g = i10;
        this.f22718h = i11;
    }

    @Override // f5.a
    public void f() {
        this.f22699a = 0;
        ByteBuffer byteBuffer = this.f22713c;
        if (byteBuffer != null) {
            byteBuffer.clear();
        }
        ByteBuffer byteBuffer2 = this.f22716f;
        if (byteBuffer2 != null) {
            byteBuffer2.clear();
        }
        this.f22714d = false;
    }

    public final ByteBuffer h(int i10) {
        int i11 = this.f22717g;
        if (i11 == 1) {
            return ByteBuffer.allocate(i10);
        }
        if (i11 == 2) {
            return ByteBuffer.allocateDirect(i10);
        }
        ByteBuffer byteBuffer = this.f22713c;
        throw new a(x.c("Buffer too small (", byteBuffer == null ? 0 : byteBuffer.capacity(), " < ", i10, ")"));
    }

    @EnsuresNonNull({"data"})
    public final void i(int i10) {
        int i11 = i10 + this.f22718h;
        ByteBuffer byteBuffer = this.f22713c;
        if (byteBuffer == null) {
            this.f22713c = h(i11);
            return;
        }
        int iCapacity = byteBuffer.capacity();
        int iPosition = byteBuffer.position();
        int i12 = i11 + iPosition;
        if (iCapacity >= i12) {
            this.f22713c = byteBuffer;
            return;
        }
        ByteBuffer byteBufferH = h(i12);
        byteBufferH.order(byteBuffer.order());
        if (iPosition > 0) {
            byteBuffer.flip();
            byteBufferH.put(byteBuffer);
        }
        this.f22713c = byteBufferH;
    }

    public final void j() {
        ByteBuffer byteBuffer = this.f22713c;
        if (byteBuffer != null) {
            byteBuffer.flip();
        }
        ByteBuffer byteBuffer2 = this.f22716f;
        if (byteBuffer2 != null) {
            byteBuffer2.flip();
        }
    }
}
