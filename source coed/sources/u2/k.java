package u2;

import androidx.work.impl.WorkDatabase;
import t2.z;

/* JADX INFO: loaded from: classes.dex */
public final class k implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final l2.j f34579a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f34580b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f34581c;

    static {
        k2.k.e("StopWorkRunnable");
    }

    public k(l2.j jVar, String str, boolean z10) {
        this.f34579a = jVar;
        this.f34580b = str;
        this.f34581c = z10;
    }

    @Override // java.lang.Runnable
    public final void run() {
        boolean zContainsKey;
        l2.j jVar = this.f34579a;
        WorkDatabase workDatabase = jVar.f27098c;
        l2.c cVar = jVar.f27101f;
        t2.q qVarN = workDatabase.n();
        workDatabase.c();
        try {
            String str = this.f34580b;
            synchronized (cVar.f27079k) {
                zContainsKey = cVar.f27075f.containsKey(str);
            }
            if (this.f34581c) {
                this.f34579a.f27101f.j(this.f34580b);
            } else {
                if (!zContainsKey) {
                    z zVar = (z) qVarN;
                    if (zVar.f(this.f34580b) == k2.p.f26189b) {
                        zVar.o(k2.p.f26188a, this.f34580b);
                    }
                }
                this.f34579a.f27101f.k(this.f34580b);
            }
            k2.k.c().a(new Throwable[0]);
            workDatabase.h();
            workDatabase.f();
        } catch (Throwable th2) {
            workDatabase.f();
            throw th2;
        }
    }
}
