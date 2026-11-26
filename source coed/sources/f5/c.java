package f5;

import android.media.MediaCodec;
import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public byte[] f22700a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public byte[] f22701b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int[] f22702c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int[] f22703d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22704e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f22705f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f22706g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final MediaCodec.CryptoInfo f22707h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final a f22708i;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final MediaCodec.CryptoInfo f22709a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final MediaCodec.CryptoInfo.Pattern f22710b = b.a();

        public a(MediaCodec.CryptoInfo cryptoInfo) {
            this.f22709a = cryptoInfo;
        }

        public static void a(a aVar, int i10, int i11) {
            aVar.f22710b.set(i10, i11);
            aVar.f22709a.setPattern(aVar.f22710b);
        }
    }

    public c() {
        MediaCodec.CryptoInfo cryptoInfo = new MediaCodec.CryptoInfo();
        this.f22707h = cryptoInfo;
        this.f22708i = j0.f21513a >= 24 ? new a(cryptoInfo) : null;
    }
}
