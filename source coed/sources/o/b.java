package o;

import android.os.Looper;

/* JADX INFO: loaded from: classes.dex */
public final class b extends k7.c {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static volatile b f29248b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final a f29249c = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final c f29250a = new c();

    public static b s() {
        if (f29248b != null) {
            return f29248b;
        }
        synchronized (b.class) {
            try {
                if (f29248b == null) {
                    f29248b = new b();
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return f29248b;
    }

    public final void t(Runnable runnable) {
        c cVar = this.f29250a;
        if (cVar.f29253c == null) {
            synchronized (cVar.f29251a) {
                try {
                    if (cVar.f29253c == null) {
                        cVar.f29253c = c.s(Looper.getMainLooper());
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        cVar.f29253c.post(runnable);
    }
}
