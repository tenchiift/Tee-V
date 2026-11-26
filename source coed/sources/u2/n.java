package u2;

import android.content.Context;
import java.util.UUID;
import t2.z;

/* JADX INFO: loaded from: classes.dex */
public final class n implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ v2.c f34595a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ UUID f34596b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ k2.g f34597c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Context f34598d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ o f34599e;

    public n(o oVar, v2.c cVar, UUID uuid, k2.g gVar, Context context) {
        this.f34599e = oVar;
        this.f34595a = cVar;
        this.f34596b = uuid;
        this.f34597c = gVar;
        this.f34598d = context;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            if (!(this.f34595a.f34965a instanceof v2.a.b)) {
                String string = this.f34596b.toString();
                k2.p pVarF = ((z) this.f34599e.f34602c).f(string);
                if (pVarF == null || pVarF.k()) {
                    throw new IllegalStateException("Calls to setForegroundAsync() must complete before a ListenableWorker signals completion of work by returning an instance of Result.");
                }
                ((l2.c) this.f34599e.f34601b).g(string, this.f34597c);
                this.f34598d.startService(s2.c.a(this.f34598d, string, this.f34597c));
            }
            this.f34595a.i(null);
        } catch (Throwable th2) {
            this.f34595a.j(th2);
        }
    }
}
