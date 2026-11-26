package qa;

import android.os.Handler;
import h3.k;

/* JADX INFO: loaded from: classes3.dex */
public final class h implements d.a {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static h f31620e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public float f31621a = 0.0f;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final jd.a f31622b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public pa.a f31623c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public c f31624d;

    public h(k kVar, jd.a aVar) {
        this.f31622b = aVar;
    }

    public static h b() {
        if (f31620e == null) {
            f31620e = new h(new k(), new jd.a());
        }
        return f31620e;
    }

    @Override // qa.d.a
    public final void a(boolean z10) {
        if (z10) {
            ua.a.f34723h.getClass();
            ua.a.b();
            return;
        }
        ua.a.f34723h.getClass();
        Handler handler = ua.a.j;
        if (handler != null) {
            handler.removeCallbacks(ua.a.f34726l);
            ua.a.j = null;
        }
    }
}
