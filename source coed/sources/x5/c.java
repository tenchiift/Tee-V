package x5;

import android.media.MediaCodec;
import android.media.MediaCrypto;
import android.media.MediaFormat;
import android.os.Bundle;
import android.os.Handler;
import android.view.Surface;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
public interface c {

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final e f36713a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final MediaFormat f36714b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Surface f36715c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final MediaCrypto f36716d;

        public a(e eVar, MediaFormat mediaFormat, Surface surface, MediaCrypto mediaCrypto) {
            this.f36713a = eVar;
            this.f36714b = mediaFormat;
            this.f36715c = surface;
            this.f36716d = mediaCrypto;
        }
    }

    public interface b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final k.a f36717a = new k.a();
    }

    MediaFormat a();

    void b(int i10);

    ByteBuffer c(int i10);

    void d(Surface surface);

    void e(e7.e.b bVar, Handler handler);

    void f(int i10, f5.c cVar, long j);

    void flush();

    void g(Bundle bundle);

    void h(long j, int i10, int i11, int i12);

    void i(int i10, long j);

    int j();

    int k(MediaCodec.BufferInfo bufferInfo);

    void l(int i10, boolean z10);

    ByteBuffer m(int i10);

    void release();
}
