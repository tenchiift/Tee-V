package e7;

import android.os.Handler;
import c5.n1;

/* JADX INFO: loaded from: classes.dex */
public final class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Handler f22430a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final n1.b f22431b;

    public p(Handler handler, n1.b bVar) {
        this.f22430a = handler;
        this.f22431b = bVar;
    }

    public final void a(f5.e eVar) {
        synchronized (eVar) {
        }
        Handler handler = this.f22430a;
        if (handler != null) {
            handler.post(new cb.e(3, this, eVar));
        }
    }
}
