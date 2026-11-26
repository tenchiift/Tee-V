package ig;

import ag.g0;
import android.os.Handler;
import cc.n;

/* JADX INFO: loaded from: classes.dex */
public final class f implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ b f24582a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ h f24583b;

    public f(b bVar, h hVar) {
        this.f24582a = bVar;
        this.f24583b = hVar;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            n nVar = g0.f588c;
            Integer num = -1;
            long jLongValue = num.longValue();
            g gVar = new g(this.f24583b);
            if (jLongValue <= 0) {
                ((Handler) g0.f588c.getValue()).post(gVar);
            } else {
                ((Handler) g0.f588c.getValue()).postDelayed(gVar, jLongValue);
            }
            this.f24582a.invoke();
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
