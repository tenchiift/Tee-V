package k5;

import android.net.Uri;
import c5.n0;
import c7.e;
import c7.l;
import d7.j0;
import java.io.IOException;
import net.butterflytv.rtmp_client.RtmpClient;

/* JADX INFO: loaded from: classes.dex */
public final class a extends e {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final /* synthetic */ int f26232g = 0;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public RtmpClient f26233e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public Uri f26234f;

    static {
        n0.a("goog.exo.rtmp");
    }

    public a() {
        super(true);
    }

    @Override // c7.i
    public final void close() {
        if (this.f26234f != null) {
            this.f26234f = null;
            r();
        }
        RtmpClient rtmpClient = this.f26233e;
        if (rtmpClient != null) {
            rtmpClient.a();
            this.f26233e = null;
        }
    }

    @Override // c7.i
    public final Uri getUri() {
        return this.f26234f;
    }

    @Override // c7.i
    public final long m(l lVar) throws RtmpClient.a {
        s(lVar);
        RtmpClient rtmpClient = new RtmpClient();
        rtmpClient.f29000a = 0L;
        this.f26233e = rtmpClient;
        rtmpClient.b(lVar.f5414a.toString());
        this.f26234f = lVar.f5414a;
        t(lVar);
        return -1L;
    }

    @Override // c7.g
    public final int read(byte[] bArr, int i10, int i11) throws IOException {
        RtmpClient rtmpClient = this.f26233e;
        int i12 = j0.f21513a;
        int iC = rtmpClient.c(bArr, i10, i11);
        if (iC == -1) {
            return -1;
        }
        q(iC);
        return iC;
    }
}
